package com.nhl.controller.web;

import com.nhl.dto.CartItemDTO;
import com.nhl.dto.CheckoutRequest;
import com.nhl.dto.CustomerInfoDTO;
import com.nhl.model.Cart;
import com.nhl.model.CartItem;
import com.nhl.model.CustomerOrder;
import com.nhl.model.CustomerOrderItem;
import com.nhl.model.Product;
import com.nhl.repository.CustomerOrderItemRepository;
import com.nhl.repository.CustomerOrderRepository;
import com.nhl.repository.ProductRepository;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.sql.Timestamp;
import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/cart")
public class CartController {

    @Autowired
    private ProductRepository productRepository;

    @Autowired
    private CustomerOrderRepository customerOrderRepository;

    @Autowired
    private CustomerOrderItemRepository customerOrderItemRepository;

    @PostMapping("/add")
    @ResponseBody
    public Map<String, Object> addToCart(@RequestParam("productId") Long productId, HttpServletRequest servletRequest) {
        Map<String, Object> result = new HashMap<>();

        // Kiểm tra đăng nhập
        Object userObj = servletRequest.getSession().getAttribute("user");
        if (userObj == null) {
            result.put("success", false);
            result.put("message", "Vui lòng đăng nhập trước khi thêm vào giỏ hàng!");
            return result;
        }

        // Lấy giỏ hàng từ session
        Cart cart = (Cart) servletRequest.getSession().getAttribute("cart");
        if (cart == null) {
            cart = new Cart();
            servletRequest.getSession().setAttribute("cart", cart);
        }

        // Kiểm tra sản phẩm có tồn tại không
        Product product = productRepository.findById(productId).orElse(null);
        if (product == null) {
            result.put("success", false);
            result.put("message", "Sản phẩm không tồn tại!");
            return result;
        }

        // Thêm vào giỏ hàng
        cart.add(product);

        result.put("success", true);
        result.put("message", "Đã thêm vào giỏ hàng!");
        result.put("totalQuantity", cart.getTotalQuantity());
        return result;
    }

    @GetMapping("/remove")
    @ResponseBody
    public Map<String, Object> removeFromCart(@RequestParam("id") Long productId, HttpServletRequest servletRequest) {
        Map<String, Object> result = new HashMap<>();

        Cart cart = (Cart) servletRequest.getSession().getAttribute("cart");
        if (cart == null) {
            result.put("success", false);
            result.put("message", "Giỏ hàng trống!");
            return result;
        }

        cart.remove(productId);

        result.put("success", true);
        result.put("message", "Đã xóa khỏi giỏ hàng!");
        result.put("totalQuantity", cart.getTotalQuantity());
        result.put("thanhTien", cart.getTotalPrice());
        result.put("totalPrice", cart.getTotalPrice());
        result.put("html", renderCartHtml(cart));
        return result;
    }

    @GetMapping("/update")
    @ResponseBody
    public Map<String, Object> updateCart(@RequestParam("id") Long productId, @RequestParam("quantity") int quantity, HttpServletRequest servletRequest) {
        Map<String, Object> result = new HashMap<>();

        Cart cart = (Cart) servletRequest.getSession().getAttribute("cart");
        if (cart == null) {
            result.put("success", false);
            result.put("message", "Giỏ hàng trống!");
            return result;
        }

        cart.update(productId, quantity);

        result.put("success", true);
        result.put("message", "Đã cập nhật giỏ hàng!");
        result.put("totalQuantity", cart.getTotalQuantity());
        result.put("thanhTien", cart.getTotalPrice());
        result.put("totalPrice", cart.getTotalPrice());
        result.put("html", renderCartHtml(cart));
        return result;
    }

    @PostMapping("/checkout")
    @ResponseBody
    public Map<String, Object> checkout(@RequestBody CheckoutRequest request, HttpServletRequest servletRequest) {
        // Kiểm tra giỏ hàng trong session
        Cart cart = (Cart) servletRequest.getSession().getAttribute("cart");
        if (cart == null || cart.getItems() == null || cart.getItems().isEmpty()) {
            Map<String, Object> result = new HashMap<>();
            result.put("success", false);
            result.put("message", "Giỏ hàng đã trống hoặc đã được đặt!");
            return result;
        }

        // Lưu vào customer_orders
        CustomerInfoDTO info = request.getInfo();
        CustomerOrder order = new CustomerOrder();
        order.setFullname(info.getFullname());
        order.setPhone(info.getPhone());
        order.setAddress(info.getAddress());
        order.setNote(info.getNote());

        // Set thời gian tạo
        order.setCreatedAt(new Timestamp(System.currentTimeMillis()));

        // Gán user nếu đã đăng nhập
        Object userObj = servletRequest.getSession().getAttribute("user");
        if (userObj != null && userObj instanceof com.nhl.model.User) {
            order.setUser((com.nhl.model.User) userObj);
        }

        char randomChar = (char) ('A' + (int)(Math.random() * 26));
        int randomNumber = (int) (Math.random() * 10000);
        String orderCode = randomChar + String.valueOf(randomNumber);
        order.setCode(orderCode);
        order.setBan(info.getBan());
        customerOrderRepository.save(order);

        // Lưu từng món vào customer_order_items
        for (CartItemDTO item : request.getItems()) {
            CustomerOrderItem orderItem = new CustomerOrderItem();
            orderItem.setOrderId(order.getId());
            orderItem.setProductId(item.getProductId());
            orderItem.setQuantity(item.getQuantity());
            // Lấy giá sản phẩm từ DB thay vì lấy từ client
            Product product = productRepository.findById(item.getProductId()).orElse(null);
            if (product != null) {
                orderItem.setPrice(product.getPrice());
            } else {
                orderItem.setPrice(0); // hoặc xử lý lỗi nếu cần
            }
            customerOrderItemRepository.save(orderItem);
        }

        // Xóa giỏ hàng trong session NGAY SAU KHI TẠO ĐƠN
        servletRequest.getSession().removeAttribute("cart");

        Map<String, Object> result = new HashMap<>();
        result.put("success", true);
        result.put("orderCode", order.getCode());
        return result;
    }

    private String renderCartHtml(Cart cart) {
        StringBuilder html = new StringBuilder();

        if (cart.getItems() == null || cart.getItems().isEmpty()) {
            html.append("<tr><td colspan=\"6\" class=\"text-center\">Chưa có sản phẩm nào trong giỏ.</td></tr>");
        } else {
            for (CartItem item : cart.getItems().values()) {
                html.append("<tr class=\"text-center\">");
                html.append("<td class=\"product-remove\">");
                html.append("<a href=\"javascript:void(0)\" id=\"xoa_cart_").append(item.getProduct().getId()).append("\">");
                html.append("<span class=\"icon-close\"></span>");
                html.append("</a>");
                html.append("</td>");
                html.append("<td class=\"image-prod\">");
                html.append("<div class=\"img\" style=\"background-image: url('").append("/template/products/").append(item.getProduct().getImage()).append("'); width:60px; height:60px; background-size:cover;\"></div>");
                html.append("</td>");
                html.append("<td class=\"product-name\">");
                html.append("<h3>").append(item.getProduct().getName()).append("</h3>");
                html.append("</td>");
                html.append("<td class=\"price\">");
                html.append(String.format("%,d", item.getProduct().getPrice())).append(" VNĐ");
                html.append("</td>");
                html.append("<td class=\"quantity\">");
                html.append("<div class=\"input-group mb-3\">");
                html.append("<input type=\"text\" id=\"quantity_cart_").append(item.getProduct().getId()).append("\" name=\"quantity\" class=\"quantity form-control input-number\" value=\"").append(item.getQuantity()).append("\" min=\"1\" max=\"100\" data-price=\"").append(item.getProduct().getPrice()).append("\">");
                html.append("</div>");
                html.append("</td>");
                html.append("<td id=\"total_").append(item.getProduct().getId()).append("\" class=\"total\">");
                html.append(String.format("%,d", item.getProduct().getPrice() * item.getQuantity())).append(" VNĐ");
                html.append("</td>");
                html.append("</tr>");
            }
        }

        return html.toString();
    }
}