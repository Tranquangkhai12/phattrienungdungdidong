package com.nhl.controller.web;

import com.nhl.model.User;
import com.nhl.repository.UserRepository;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;

import java.util.Arrays;
import java.util.List;

@Controller
public class UserController {

    @Autowired
    private UserRepository userRepository;

    @GetMapping("/admin/users")
    public String userList(Model model, HttpSession session) {
        // Kiểm tra đăng nhập
        User currentUser = (User) session.getAttribute("user");
        if (currentUser == null) {
            return "redirect:/login";
        }
        // Lấy danh sách user
        List<User> users = userRepository.findAll();
        model.addAttribute("users", users);

        // Lấy user hiện tại từ session
        model.addAttribute("currentUser", currentUser);

        // Lấy danh sách cấp độ (level) - ví dụ cứng, bạn có thể lấy từ DB nếu có bảng riêng
        List<UserLevel> userLevels = Arrays.asList(
                new UserLevel(1, "Khách hàng"),
                new UserLevel(2, "Nhân viên"),
                new UserLevel(3, "Quản lý"),
                new UserLevel(4, "Admin")
        );
        model.addAttribute("userLevels", userLevels);

        // Thông báo nếu có
        Object notice = session.getAttribute("notice");
        Object status = session.getAttribute("status");
        if (notice != null) {
            model.addAttribute("notice", notice);
            model.addAttribute("status", status);
            session.removeAttribute("notice");
            session.removeAttribute("status");
        }

        // Đặt tiêu đề trang
        model.addAttribute("pageTitle", "Quản lý người dùng");
        model.addAttribute("activePage", "users");

        return "web/back/users";
    }

    @PostMapping("/admin/users/edit/{id}")
    public String editUser(
            @PathVariable("id") Long id,
            @RequestParam("fullname") String fullname,
            @RequestParam("email") String email,
            @RequestParam("phone") String phone,
            @RequestParam("password") String password,
            @RequestParam("level") Integer level,
            HttpSession session
    ) {
        // Kiểm tra số điện thoại
        if (phone.length() < 11) {
            session.setAttribute("notice", "Số điện thoại không hợp lệ!");
            session.setAttribute("status", "danger");
            return "redirect:/admin/users";
        }

        User user = userRepository.findById(id).orElse(null);
        if (user == null) {
            session.setAttribute("notice", "Không tìm thấy người dùng!");
            session.setAttribute("status", "danger");
            return "redirect:/admin/users";
        }

        // Kiểm tra email đã tồn tại chưa (trừ user hiện tại)
        User existingUser = userRepository.findByEmail(email);
        if (existingUser != null && !existingUser.getId().equals(id)) {
            session.setAttribute("notice", "Email đã được sử dụng!");
            session.setAttribute("status", "danger");
            return "redirect:/admin/users";
        }

        // Kiểm tra số điện thoại đã tồn tại chưa (trừ user hiện tại)
        User existingUserByPhone = userRepository.findByPhone(phone);
        if (existingUserByPhone != null && !existingUserByPhone.getId().equals(id)) {
            session.setAttribute("notice", "Số điện thoại đã được sử dụng!");
            session.setAttribute("status", "danger");
            return "redirect:/admin/users";
        }

        user.setFullname(fullname);
        user.setEmail(email);
        user.setPhone(phone);
        if (password != null && !password.isEmpty()) {
            user.setPassword(new BCryptPasswordEncoder().encode(password));
        }
        user.setLevel(level);
        userRepository.save(user);
        session.setAttribute("notice", "Cập nhật thành công!");
        session.setAttribute("status", "success");
        return "redirect:/admin/users";
    }

    @PostMapping("/admin/users/delete/{id}")
    public String deleteUser(@PathVariable("id") Long id, HttpSession session) {
        if (!userRepository.existsById(id)) {
            session.setAttribute("notice", "Không tìm thấy người dùng!");
            session.setAttribute("status", "danger");
            return "redirect:/admin/users";
        }
        userRepository.deleteById(id);
        session.setAttribute("notice", "Xóa người dùng thành công!");
        session.setAttribute("status", "success");
        return "redirect:/admin/users";
    }

    // Tạo class UserLevel nội bộ (hoặc tách file riêng nếu cần)
    public static class UserLevel {
        private int id;
        private String name;

        public UserLevel(int id, String name) {
            this.id = id;
            this.name = name;
        }

        public int getId() {
            return id;
        }

        public void setId(int id) {
            this.id = id;
        }

        public String getName() {
            return name;
        }

        public void setName(String name) {
            this.name = name;
        }
    }
} 