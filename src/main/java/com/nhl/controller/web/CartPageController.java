package com.nhl.controller.web;

import com.nhl.model.Cart;
import com.nhl.model.CartItem;
import com.nhl.model.Product;
import com.nhl.model.WebsiteInfo;
import com.nhl.repository.ProductRepository;
import com.nhl.repository.WebsiteInfoRepository;
import com.nhl.service.WebsiteInfoService;
import com.nhl.repository.CustomerOrderRepository;
import com.nhl.model.CustomerOrder;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.List;
import java.util.Map;

@Controller
public class CartPageController {

    @Autowired
    private WebsiteInfoService websiteInfoService;

    @Autowired
    private ProductRepository productRepository;

    @Autowired
    private CustomerOrderRepository customerOrderRepository;

    @GetMapping("/cart")
    public String showCartPage(HttpServletRequest request, Model model) {
        Cart cart = (Cart) request.getSession().getAttribute("cart");

        if (cart == null) {
            cart = new Cart();
            request.getSession().setAttribute("cart", cart);
        } else {
            // Refresh cart từ database để đảm bảo dữ liệu đầy đủ
            refreshCartFromDatabase(cart);
            request.getSession().setAttribute("cart", cart);
        }

        // Lấy đơn hàng của user hiện tại, phân loại theo status
        Object userObj = request.getSession().getAttribute("user");
        if (userObj != null && userObj instanceof com.nhl.model.User) {
            Long userId = ((com.nhl.model.User) userObj).getId();
            List<CustomerOrder> ordersPending = customerOrderRepository.findByUserIdAndStatus(userId, 0);
            List<CustomerOrder> ordersConfirmed = customerOrderRepository.findByUserIdAndStatus(userId, 1);
            List<CustomerOrder> ordersCancelled = customerOrderRepository.findByUserIdAndStatus(userId, 2);
            model.addAttribute("ordersPending", ordersPending);
            model.addAttribute("ordersConfirmed", ordersConfirmed);
            model.addAttribute("ordersCancelled", ordersCancelled);
        }

        Map<String, String> infoMap = websiteInfoService.getInfoWebsiteMap();
        model.addAttribute("infoWebsite", infoMap);

        model.addAttribute("cart", cart);
        model.addAttribute("pageTitle", "Giỏ hàng");
        model.addAttribute("activePage", "cart");

        return "web/front/cart"; // trỏ đến /WEB-INF/views/web/cart.jsp
    }

    // Phương thức để refresh cart từ database
    private void refreshCartFromDatabase(Cart cart) {
        if (cart.getItems() != null && !cart.getItems().isEmpty()) {
            for (CartItem item : cart.getItems().values()) {
                Product product = item.getProduct();
                if (product != null && product.getId() != null) {
                    // Reload product từ database để đảm bảo dữ liệu đầy đủ
                    Product freshProduct = productRepository.findById(product.getId()).orElse(null);
                    if (freshProduct != null) {
                        item.setProduct(freshProduct);
                    }
                }
            }
        }
    }
}
