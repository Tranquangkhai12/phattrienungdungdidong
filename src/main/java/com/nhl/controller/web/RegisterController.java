package com.nhl.controller.web;

import com.nhl.model.User;
import com.nhl.repository.UserRepository;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;

@Controller
public class RegisterController {

    @Autowired
    private UserRepository userRepository;

    private BCryptPasswordEncoder passwordEncoder = new BCryptPasswordEncoder();

    @GetMapping("/register")
    public String registerPage() {
        return "web/auth/register";
    }

    @PostMapping("/register")
    public String doRegister(
            @RequestParam("fullname") String fullname,
            @RequestParam("phone") String phone,
            @RequestParam("email") String email,
            @RequestParam("password") String password,
            @RequestParam("confirm_password") String confirmPassword,
            HttpSession session
    ) {
        // Kiểm tra mật khẩu xác nhận
        if (!password.equals(confirmPassword)) {
            session.setAttribute("notice", "Mật khẩu xác nhận không khớp");
            session.setAttribute("status", "danger");
            return "redirect:/register";
        }

        // Kiểm tra mật khẩu mạnh
        String passwordPattern = "^(?=.*[a-z])(?=.*[A-Z])(?=.*\\W).{8,}$";
        if (!password.matches(passwordPattern)) {
            session.setAttribute("notice", "Mật khẩu phải tối thiểu 8 ký tự, có ít nhất 1 chữ hoa, 1 chữ thường, 1 ký tự đặc biệt!");
            session.setAttribute("status", "danger");
            return "redirect:/register";
        }

        // Kiểm tra số điện thoại
        if (phone.length() < 11) {
            session.setAttribute("notice", "Số điện thoại không hợp lệ!");
            session.setAttribute("status", "danger");
            return "redirect:/register";
        }

        // Kiểm tra email đã tồn tại chưa
        User existingUser = userRepository.findByEmail(email);
        if (existingUser != null) {
            session.setAttribute("notice", "Email đã được sử dụng");
            session.setAttribute("status", "danger");
            return "redirect:/register";
        }

        // Kiểm tra số điện thoại đã tồn tại chưa
        User existingUserByPhone = userRepository.findByPhone(phone);
        if (existingUserByPhone != null) {
            session.setAttribute("notice", "Số điện thoại đã được sử dụng");
            session.setAttribute("status", "danger");
            return "redirect:/register";
        }

        // Tạo user mới
        User user = new User();
        user.setFullname(fullname);
        user.setPhone(phone);
        user.setEmail(email);
        user.setPassword(passwordEncoder.encode(password));
        user.setLevel(1); // Khách hàng

        try {
            userRepository.save(user);
            session.setAttribute("notice", "Đăng ký thành công! Vui lòng đăng nhập");
            session.setAttribute("status", "success");
            return "redirect:/login";
        } catch (Exception e) {
            session.setAttribute("notice", "Có lỗi xảy ra khi đăng ký");
            session.setAttribute("status", "danger");
            return "redirect:/register";
        }
    }
}