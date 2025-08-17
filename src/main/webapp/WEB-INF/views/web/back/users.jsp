<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<c:set var="pageTitle" value="Quản lý người dùng" scope="request" />
<%@ include file="includes/header.jsp" %>

<main class="main-wrapper">
    <div class="main-content">
        <div class="modal fade text-start" id="AvatarPreview" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog text-center">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5>Avatar của bạn</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <div id="AvatarPreviewImg"></div>
                    </div>
                    <div class="modal-footer">
                        <button class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
                    </div>
                </div>
            </div>
        </div>
        <div class="page-breadcrumb d-none d-sm-flex align-items-center mb-3">
          <h5 class="pe-3">Quản lý người dùng</h5>
        </div>

        <c:if test="${not empty notice}">
            <div class="mt-2 alert alert-${status} border-0 bg-${status} alert-dismissible">
                <div class="text-white">${notice}</div>
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        </c:if>

      <div class="card">
          <div class="card-body">
              <div class="table-responsive">
                  <table id="user" class="table table-bordered mb-0" style="width:100%">
                      <thead id="tableHead" class="table-dark">
                          <tr>
                              <th>Họ và tên</th>
                              <th>Email</th>
                              <th>Số điện thoại</th>
                              <th>Chức vụ</th>
                              <th></th>
                          </tr>
                      </thead>
                      <tbody>
                          <c:forEach var="user" items="${users}">
                            <c:if test="${user.level < 3}">
                              <tr>
                                <td width="25%">${user.fullname}</td>
                                <td width="25%">${user.email}</td>
                                <td width="20%">${user.phone}</td>
                                <td width="15%">
                                  <c:forEach var="level" items="${userLevels}">
                                    <c:if test="${level.id == user.level}">
                                      ${level.name}
                                    </c:if>
                                  </c:forEach>
                                </td>
                                <td class="text-center" width="15%">
                                  <button type="button" data-bs-toggle="modal" data-bs-target="#edit_user_${user.id}" class="btn btn-success"><i class="material-icons-outlined">edit</i></button>
                                  <div class="modal fade text-start" id="edit_user_${user.id}" tabindex="-1"
                                      aria-hidden="true">
                                      <div class="modal-dialog modal-dialog-scrollable">
                                          <div class="modal-content">
                                              <div class="modal-header">
                                                  <h5 class="modal-title" id="exampleModalLabel">Sửa thông tin người dùng</h5>
                                                  <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                                              </div>
                                              <div class="modal-body">
                                                  <form method="post" action="${pageContext.request.contextPath}/admin/users/edit/${user.id}" class="edit-user-form">
                                                      <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                                                      <div class="mb-3">
                                                          <label for="fullname" class="form-label">Họ và tên</label>
                                                          <input name="fullname" type="text" class="form-control" value="${user.fullname}" required>
                                                      </div>
                                                      <div class="mb-3">
                                                          <label for="email" class="form-label">Email</label>
                                                          <input name="email" type="email" class="form-control" value="${user.email}" required>
                                                      </div>
                                                      <div class="mb-3">
                                                          <label for="phone" class="form-label">Số điện thoại</label>
                                                          <input name="phone" type="text" class="form-control input-phonevn" value="${user.phone}" required>
                                                      </div>
                                                      <div class="mb-3">
                                                          <label for="password" class="form-label">Mật khẩu</label>
                                                          <input name="password" type="text" class="form-control">
                                                      </div>
                                                      <div class="input-group mb-3">
                                                          <label class="input-group-text" for="inputGroupSelect01">Chức vụ</label>
                                                          <select name="level" class="form-select" data-placeholder="Chọn chức vụ" required>
                                                              <c:if test="${not empty userLevels}">
                                                                  <c:forEach var="level" items="${userLevels}">
                                                                      <c:if test="${level.id <= currentUser.level}">
                                                                          <option value="${level.id}" <c:if test="${level.id == user.level}">selected</c:if>>
                                                                              ${level.name}
                                                                          </option>
                                                                      </c:if>
                                                                  </c:forEach>
                                                              </c:if>
                                                          </select>
                                                      </div>
                                                      <div class="modal-footer">
                                                          <button type="button" class="btn btn-secondary"
                                                              data-bs-dismiss="modal">Đóng</button>
                                                          <button type="submit" class="btn btn-primary">Sửa</button>
                                                      </div>
                                                  </form>
                                              </div>
                                          </div>
                                      </div>
                                  </div>
                                  <button type="button" data-bs-toggle="modal" data-bs-target="#delete_user_${user.id}" class="btn ripple btn-danger"><i class="material-icons-outlined">delete</i></button>
                                  <div class="modal fade" id="delete_user_${user.id}" tabindex="-1"
                                      aria-hidden="true">
                                      <div class="modal-dialog">
                                          <div class="modal-content">
                                              <div class="modal-header">
                                                  <h5 class="modal-title" id="exampleModalLabel">Bạn có chắc chắn xoá không?</h5>
                                                  <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                                              </div>
                                              <div class="modal-body">
                                                  <form method="post" action="${pageContext.request.contextPath}/admin/users/delete/${user.id}">
                                                      <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                                                      <h5>Bạn có chắc chắn muốn xoá người dùng <b>${user.fullname}</b> không?</h5>
                                                      <div class="modal-footer d-flex justify-content-center">
                                                          <button type="button" class="btn btn-secondary"
                                                              data-bs-dismiss="modal">Không</button>
                                                          <button type="submit" class="btn btn-primary">Đồng ý</button>
                                                      </div>
                                                  </form>
                                              </div>
                                          </div>
                                      </div>
                                  </div>
                                  </c:if>
                                </td>
                              </tr>
                          </c:forEach>
                      </tbody>
                  </table>
              </div>
          </div>
      </div>
    </div>
</main>

<%@ include file="includes/footer.jsp" %>

<script>
    $(document).ready(function () {
        var dataTableAllText = "Tất cả";

        $('#user').DataTable({
            language: {
                oPaginate: {
                    sNext: "Tiếp",
                    sPrevious: "Trước"
                },
                sEmptyTable: "Không có dữ liệu trong bảng",
                sInfo: "Hiển thị _START_ đến _END_ trong số _TOTAL_ mục",
                sInfoEmpty: "Hiển thị 0 đến 0 trong 0 mục",
                infoFiltered: '(được lọc từ tổng số _MAX_ mục)',
                sSearch: "Tìm kiếm",
                sLengthMenu: "Hiển thị _MENU_",
                zeroRecords: 'Không tìm thấy dữ liệu',
            },
            searching: true,
            autoWidth: true,
            ordering:  false,
            "lengthMenu": [
                [10, 25, 50, 100, -1],
                [10, 25, 50, 100, dataTableAllText]
            ]
        });

        const savedTheme = localStorage.getItem("theme") || "light";

        if(savedTheme === "dark") {
            $('#tableHead').removeClass('table-dark');
            $('#tableHead').addClass('table-light');
        } else {
            $('#tableHead').removeClass('table-light');
            $('#tableHead').addClass('table-dark');
        }

        // Validation cho form edit user
        $('.edit-user-form').on('submit', function(e) {
            var phone = $(this).find('input[name="phone"]').val().trim();

            if (phone.length < 11) {
                alert('Số điện thoại không hợp lệ!');
                e.preventDefault();
                return false;
            }
        });
    });
</script>