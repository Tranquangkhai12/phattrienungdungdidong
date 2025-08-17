<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ include file="includes/header.jsp" %>

<div class="container-fluid my-5">
    <div class="row">
        <div class="col-12 col-md-8 col-lg-6 col-xl-5 col-xxl-4 mx-auto">
            <div class="card rounded-4">
                <div class="card-body p-5">
                    <h4 class="fw-bold">Đăng ký</h4>
                    <p class="mb-0">Tạo tài khoản mới</p>

                    <!-- Thông báo -->
                    <c:if test="${not empty sessionScope.notice}">
                        <div class="mt-2 alert alert-${sessionScope.status} border-0 bg-${sessionScope.status} alert-dismissible fade show">
                            <div class="text-white">${sessionScope.notice}</div>
                            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                        </div>
                    </c:if>

                    <div class="form-body my-4">
                        <form class="row g-3" method="POST" action="${pageContext.request.contextPath}/register">
                            <div class="col-12">
                                <label for="inputFullname" class="form-label">Họ và tên</label>
                                <input type="text" class="form-control" name="fullname" placeholder="Nhập họ và tên" required>
                            </div>
                            <div class="col-12">
                                <label for="inputPhone" class="form-label">Số điện thoại</label>
                                <input type="text" class="form-control input-phonevn" name="phone" id="phone" placeholder="Nhập số điện thoại" required>
                            </div>
                            <div class="col-12">
                                <label for="inputEmail" class="form-label">Email</label>
                                <input type="email" class="form-control" name="email" placeholder="Nhập email" required>
                            </div>
                            <div class="col-12">
                                <label for="inputPassword" class="form-label">Mật khẩu</label>
                                <div class="input-group" id="show_hide_password">
                                    <input type="password" class="form-control border-end-0" name="password" id="password" placeholder="Nhập mật khẩu" required
                                        pattern="^(?=.*[a-z])(?=.*[A-Z])(?=.*\W).{8,}$"
                                        title="Mật khẩu phải tối thiểu 8 ký tự, có ít nhất 1 chữ hoa, 1 chữ thường, 1 ký tự đặc biệt">
                                    <a href="javascript:;" class="input-group-text bg-transparent">
                                        <i class="bi bi-eye-slash-fill"></i>
                                    </a>
                                </div>
                            </div>
                            <div class="col-12">
                                <label for="inputConfirmPassword" class="form-label">Xác nhận mật khẩu</label>
                                <div class="input-group" id="show_hide_confirm_password">
                                    <input type="password" class="form-control border-end-0" name="confirm_password" placeholder="Nhập lại mật khẩu" required>
                                    <a href="javascript:;" class="input-group-text bg-transparent">
                                        <i class="bi bi-eye-slash-fill"></i>
                                    </a>
                                </div>
                            </div>
                            <div class="col-12">
                                <div class="d-grid">
                                    <button type="submit" class="btn btn-primary">Đăng ký</button>
                                </div>
                            </div>
                            <div class="col-12">
                                <div class="d-grid">
                                    <a href="${pageContext.request.contextPath}/" class="btn btn-danger">Quay lại trang chủ</a>
                                </div>
                            </div>
                            <div class="col-12 text-center">
                                <p class="mb-0">Đã có tài khoản? <a href="${pageContext.request.contextPath}/login">Đăng nhập</a></p>
                            </div>
                        </form>
                    </div>

                </div>
            </div>
        </div>
    </div>
</div>

<script>
    document.addEventListener("DOMContentLoaded", function () {
        let isRegisterPage = window.location.pathname.includes("register");

        if (isRegisterPage) {
            $(document).ajaxError(function(event, xhr) {
                if (xhr.status === 419) {
                    location.reload();
                }
            });
        }
    });
</script>

<script>
    // Kiểm tra mật khẩu và số điện thoại phía client
    document.querySelector('form').addEventListener('submit', function(e) {
        var password = document.getElementById('password').value;
        var phone = document.getElementById('phone').value;

        // Kiểm tra mật khẩu
        var passwordRegex = /^(?=.*[a-z])(?=.*[A-Z])(?=.*\W).{8,}$/;
        if (!passwordRegex.test(password)) {
            alert('Mật khẩu phải tối thiểu 8 ký tự, có ít nhất 1 chữ hoa, 1 chữ thường, 1 ký tự đặc biệt!');
            e.preventDefault();
            return;
        }

        // Kiểm tra số điện thoại (giống với cart.jsp)
        if (phone.length < 11) {
            alert('Số điện thoại không hợp lệ!');
            e.preventDefault();
            return;
        }
    });
</script>

<%@ include file="includes/footer.jsp" %>