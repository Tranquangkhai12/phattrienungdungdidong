package com.nhl.controller.web;

import com.nhl.model.Cart;
import com.nhl.service.WebsiteInfoService;
import com.nhl.repository.CustomerOrderRepository;
import com.nhl.repository.CustomerOrderItemRepository;
import com.nhl.repository.ProductRepository;
import com.nhl.model.CustomerOrder;
import com.nhl.model.CustomerOrderItem;
import com.nhl.model.Product;
import com.nhl.model.User;
import com.nhl.dto.OrderItemWithProduct;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.List;
import java.util.Map;
import java.util.HashMap;
import java.util.ArrayList;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.node.ObjectNode;
import com.fasterxml.jackson.databind.node.ArrayNode;
import org.springframework.web.bind.annotation.ResponseBody;

@Controller
public class MyCartController {
    @Autowired
    private WebsiteInfoService websiteInfoService;

    @Autowired
    private CustomerOrderRepository customerOrderRepository;

    @Autowired
    private CustomerOrderItemRepository customerOrderItemRepository;

    @Autowired
    private ProductRepository productRepository;

    @GetMapping("/mycart")
    public String showMyCartPage(HttpServletRequest request, Model model) {
        Cart cart = (Cart) request.getSession().getAttribute("cart");
        if (cart == null) {
            cart = new Cart();
            request.getSession().setAttribute("cart", cart);
        }
        // Lấy đơn hàng của user hiện tại, phân loại theo status
        Object userObj = request.getSession().getAttribute("user");
        if (userObj != null && userObj instanceof User) {
            Long userId = ((User) userObj).getId();
            List<CustomerOrder> ordersPending = customerOrderRepository.findByUserIdAndStatus(userId, 0);
            List<CustomerOrder> ordersConfirmed = customerOrderRepository.findByUserIdAndStatus(userId, 1);
            List<CustomerOrder> ordersCancelled = customerOrderRepository.findByUserIdAndStatus(userId, 2);

            // Build map: orderId -> List<OrderItemWithProduct> cho tất cả đơn hàng
            Map<Long, List<OrderItemWithProduct>> orderItemsMap = new HashMap<>();
            Map<Long, Integer> orderTotalMap = new HashMap<>(); // orderId -> tổng tiền

            List<CustomerOrder> allOrders = new ArrayList<>();
            allOrders.addAll(ordersPending);
            allOrders.addAll(ordersConfirmed);
            allOrders.addAll(ordersCancelled);

            for (CustomerOrder order : allOrders) {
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

            model.addAttribute("ordersPending", ordersPending);
            model.addAttribute("ordersConfirmed", ordersConfirmed);
            model.addAttribute("ordersCancelled", ordersCancelled);
            model.addAttribute("order_items_map", orderItemsMap);
            model.addAttribute("order_total_map", orderTotalMap);
        }
        Map<String, String> infoMap = websiteInfoService.getInfoWebsiteMap();
        model.addAttribute("infoWebsite", infoMap);
        model.addAttribute("cart", cart);
        model.addAttribute("pageTitle", "Giỏ hàng của tôi");
        model.addAttribute("activePage", "mycart");
        return "web/front/mycart";
    }

    @GetMapping(value = "/mycart/get-orders", produces = "application/json; charset=UTF-8")
    @ResponseBody
    public String getMyOrders(HttpServletRequest request) {
        Object userObj = request.getSession().getAttribute("user");
        if (userObj == null || !(userObj instanceof User)) {
            return "{\"error\": \"Unauthorized\"}";
        }

        try {
            Long userId = ((User) userObj).getId();
            List<CustomerOrder> ordersPending = customerOrderRepository.findByUserIdAndStatus(userId, 0);
            List<CustomerOrder> ordersConfirmed = customerOrderRepository.findByUserIdAndStatus(userId, 1);
            List<CustomerOrder> ordersCancelled = customerOrderRepository.findByUserIdAndStatus(userId, 2);

            ObjectMapper mapper = new ObjectMapper();
            mapper.configure(com.fasterxml.jackson.core.JsonGenerator.Feature.ESCAPE_NON_ASCII, false);
            mapper.configure(com.fasterxml.jackson.databind.SerializationFeature.WRITE_DATES_AS_TIMESTAMPS, false);

            // Tạo response object
            ObjectNode result = mapper.createObjectNode();

            // Xử lý đơn hàng chờ xác nhận
            ArrayNode pendingArray = mapper.createArrayNode();
            for (CustomerOrder order : ordersPending) {
                ObjectNode orderNode = mapper.createObjectNode();
                orderNode.put("id", order.getId());
                orderNode.put("code", order.getCode());
                orderNode.put("fullname", order.getFullname());
                orderNode.put("phone", order.getPhone());
                orderNode.put("address", order.getAddress());
                orderNode.put("note", order.getNote() != null ? order.getNote() : "");
                orderNode.put("createdAt", order.getCreatedAt() != null ? order.getCreatedAt().getTime() : 0);
                orderNode.put("status", order.getStatus());
                pendingArray.add(orderNode);
            }
            result.set("pending", pendingArray);

            // Xử lý đơn hàng đã xác nhận
            ArrayNode confirmedArray = mapper.createArrayNode();
            for (CustomerOrder order : ordersConfirmed) {
                ObjectNode orderNode = mapper.createObjectNode();
                orderNode.put("id", order.getId());
                orderNode.put("code", order.getCode());
                orderNode.put("fullname", order.getFullname());
                orderNode.put("phone", order.getPhone());
                orderNode.put("address", order.getAddress());
                orderNode.put("note", order.getNote() != null ? order.getNote() : "");
                orderNode.put("createdAt", order.getCreatedAt() != null ? order.getCreatedAt().getTime() : 0);
                orderNode.put("status", order.getStatus());
                confirmedArray.add(orderNode);
            }
            result.set("confirmed", confirmedArray);

            // Xử lý đơn hàng bị hủy
            ArrayNode cancelledArray = mapper.createArrayNode();
            for (CustomerOrder order : ordersCancelled) {
                ObjectNode orderNode = mapper.createObjectNode();
                orderNode.put("id", order.getId());
                orderNode.put("code", order.getCode());
                orderNode.put("fullname", order.getFullname());
                orderNode.put("phone", order.getPhone());
                orderNode.put("address", order.getAddress());
                orderNode.put("note", order.getNote() != null ? order.getNote() : "");
                orderNode.put("createdAt", order.getCreatedAt() != null ? order.getCreatedAt().getTime() : 0);
                orderNode.put("status", order.getStatus());
                orderNode.put("reason", order.getReason() != null ? order.getReason() : "");
                cancelledArray.add(orderNode);
            }
            result.set("cancelled", cancelledArray);

            // Thêm thông tin tổng quan
            result.put("pendingCount", ordersPending.size());
            result.put("confirmedCount", ordersConfirmed.size());
            result.put("cancelledCount", ordersCancelled.size());

            return mapper.writeValueAsString(result);
        } catch (Exception e) {
            return "{\"error\": \"" + e.getMessage() + "\"}";
        }
    }

    @GetMapping(value = "/mycart/order-detail", produces = "application/json; charset=UTF-8")
    @ResponseBody
    public String getOrderDetail(@RequestParam("orderId") Long orderId, HttpServletRequest request) {
        Object userObj = request.getSession().getAttribute("user");
        if (userObj == null || !(userObj instanceof User)) {
            return "{\"error\": \"Unauthorized\"}";
        }
        try {
            CustomerOrder order = customerOrderRepository.findById(orderId).orElse(null);
            if (order == null) {
                return "{\"error\": \"Not found\"}";
            }
            // Kiểm tra quyền user
            Long userId = order.getUser() != null ? order.getUser().getId() : null;
            Long sessionUserId = ((User) userObj).getId();
            if (userId == null || !userId.equals(sessionUserId)) {
                return "{\"error\": \"Forbidden\"}";
            }
            ObjectMapper mapper = new ObjectMapper();
            mapper.configure(com.fasterxml.jackson.core.JsonGenerator.Feature.ESCAPE_NON_ASCII, false);
            mapper.configure(com.fasterxml.jackson.databind.SerializationFeature.WRITE_DATES_AS_TIMESTAMPS, false);
            ObjectNode result = mapper.createObjectNode();
            result.put("id", order.getId());
            result.put("code", order.getCode());
            result.put("fullname", order.getFullname());
            result.put("phone", order.getPhone());
            result.put("address", order.getAddress());
            result.put("note", order.getNote() != null ? order.getNote() : "");
            result.put("createdAt", order.getCreatedAt() != null ? order.getCreatedAt().getTime() : 0);
            result.put("status", order.getStatus());
            result.put("reason", order.getReason() != null ? order.getReason() : "");
            // Lấy item
            List<CustomerOrderItem> items = customerOrderItemRepository.findAll()
                    .stream().filter(i -> i.getOrderId().equals(order.getId())).toList();
            ArrayNode itemsArray = mapper.createArrayNode();
            int total = 0;
            for (CustomerOrderItem item : items) {
                ObjectNode itemNode = mapper.createObjectNode();
                // Lấy tên sản phẩm từ Product
                Product product = productRepository.findById(item.getProductId()).orElse(null);
                itemNode.put("productName", product != null ? product.getName() : "");
                itemNode.put("quantity", item.getQuantity());
                itemNode.put("price", item.getPrice() * item.getQuantity());
                itemNode.put("unitPrice", item.getPrice());
                itemNode.put("productId", item.getProductId());
                // Lấy ảnh sản phẩm
                itemNode.put("image", product != null ? product.getImage() : "");
                itemsArray.add(itemNode);
                total += item.getPrice() * item.getQuantity();
            }
            result.set("items", itemsArray);
            result.put("total", total);
            return mapper.writeValueAsString(result);
        } catch (Exception e) {
            return "{\"error\": \"Server error\"}";
        }
    }
}