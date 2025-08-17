package com.nhl.controller.web;

import com.nhl.model.CustomerOrder;
import com.nhl.model.CustomerOrderItem;
import com.nhl.model.Product;
import com.nhl.repository.CustomerOrderItemRepository;
import com.nhl.repository.CustomerOrderRepository;
import com.nhl.repository.ProductRepository;
import com.nhl.dto.OrderItemWithProduct;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.bind.annotation.RestController;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.node.ObjectNode;
import com.fasterxml.jackson.databind.node.ArrayNode;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import jakarta.servlet.http.HttpSession;
import java.util.List;
import java.util.Map;
import java.util.HashMap;
import java.util.ArrayList;

@Controller
public class OrderConfirmController {
    @Autowired
    private CustomerOrderRepository customerOrderRepository;
    @Autowired
    private CustomerOrderItemRepository customerOrderItemRepository;
    @Autowired
    private ProductRepository productRepository;

    @GetMapping("/admin/orderconfirm")
    public String orderConfirmPage(Model model, HttpSession session, @RequestParam(value = "cancelledOrderCode", required = false) String cancelledOrderCode) {
        Object user = session.getAttribute("user");
        if (user == null) {
            return "redirect:/login";
        }
        List<CustomerOrder> customerOrders = customerOrderRepository.findByStatus(0);
        model.addAttribute("customer_orders", customerOrders);

        // Build map: orderId -> List<OrderItemWithProduct>
        Map<Long, List<OrderItemWithProduct>> orderItemsMap = new HashMap<>();
        Map<Long, Integer> orderTotalMap = new HashMap<>(); // orderId -> tổng tiền
        for (CustomerOrder order : customerOrders) {
            List<CustomerOrderItem> items = customerOrderItemRepository.findAll()
                    .stream().filter(i -> i.getOrderId().equals(order.getId())).toList();
            List<OrderItemWithProduct> itemWithProducts = new ArrayList<>();
            int total = 0;
            for (CustomerOrderItem item : items) {
                Product product = productRepository.findById(item.getProductId()).orElse(null);
                if (product != null) {
                    int unitPrice = item.getPrice();
                    int itemTotal = unitPrice * item.getQuantity();
                    itemWithProducts.add(new OrderItemWithProduct(
                            product.getName(),
                            item.getQuantity(),
                            itemTotal, // price = thành tiền
                            unitPrice, // unitPrice
                            product.getImage()
                    ));
                    total += itemTotal;
                }
            }
            orderItemsMap.put(order.getId(), itemWithProducts);
            orderTotalMap.put(order.getId(), total);
        }
        model.addAttribute("order_items_map", orderItemsMap);
        model.addAttribute("order_total_map", orderTotalMap);
        if (cancelledOrderCode != null && !cancelledOrderCode.isEmpty()) {
            model.addAttribute("cancelledOrderCode", cancelledOrderCode);
        }
        return "web/back/orderconfirm";
    }

    @PostMapping("/admin/approve-order")
    @ResponseBody
    public String approveOrder(@RequestParam("orderId") Long orderId) {
        CustomerOrder order = customerOrderRepository.findById(orderId).orElse(null);
        if (order != null) {
            order.setStatus(1);
            customerOrderRepository.save(order);
            return "success";
        } else {
            return "error";
        }
    }

    @PostMapping("/admin/cancel-order")
    @ResponseBody
    public String cancelOrder(@RequestParam("orderId") Long orderId, @RequestParam("reason") String reason) {
        CustomerOrder order = customerOrderRepository.findById(orderId).orElse(null);
        if (order != null) {
            order.setStatus(2);
            order.setReason(reason);
            customerOrderRepository.save(order);
            return "success";
        } else {
            return "error";
        }
    }

    @GetMapping("/admin/get-new-orders")
    @ResponseBody
    public String getNewOrders(HttpSession session) {
        Object user = session.getAttribute("user");
        if (user == null) {
            return "{\"error\": \"Unauthorized\"}";
        }

        try {
            List<CustomerOrder> customerOrders = customerOrderRepository.findByStatus(0);
            ObjectMapper mapper = new ObjectMapper();
            ArrayNode ordersArray = mapper.createArrayNode();

            for (CustomerOrder order : customerOrders) {
                ObjectNode orderNode = mapper.createObjectNode();
                orderNode.put("id", order.getId());
                orderNode.put("code", order.getCode());
                orderNode.put("fullname", order.getFullname());
                orderNode.put("phone", order.getPhone());
                orderNode.put("address", order.getAddress());
                orderNode.put("note", order.getNote() != null ? order.getNote() : "");
                orderNode.put("createdAt", order.getCreatedAt() != null ? order.getCreatedAt().getTime() : 0);

                // Build order items
                List<CustomerOrderItem> items = customerOrderItemRepository.findAll()
                        .stream().filter(i -> i.getOrderId().equals(order.getId())).toList();
                ArrayNode itemsArray = mapper.createArrayNode();
                int total = 0;

                for (CustomerOrderItem item : items) {
                    Product product = productRepository.findById(item.getProductId()).orElse(null);
                    if (product != null) {
                        ObjectNode itemNode = mapper.createObjectNode();
                        int unitPrice = item.getPrice();
                        int itemTotal = unitPrice * item.getQuantity();

                        itemNode.put("productName", product.getName());
                        itemNode.put("quantity", item.getQuantity());
                        itemNode.put("unitPrice", unitPrice);
                        itemNode.put("price", itemTotal);
                        itemNode.put("image", product.getImage());

                        itemsArray.add(itemNode);
                        total += itemTotal;
                    }
                }

                orderNode.put("total", total);
                orderNode.set("items", itemsArray);
                ordersArray.add(orderNode);
            }

            ObjectNode result = mapper.createObjectNode();
            result.set("orders", ordersArray);
            result.put("count", customerOrders.size());

            return mapper.writeValueAsString(result);
        } catch (Exception e) {
            return "{\"error\": \"" + e.getMessage() + "\"}";
        }
    }
} 