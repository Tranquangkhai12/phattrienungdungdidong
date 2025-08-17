<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<c:set var="pageTitle" value="Xác nhận đơn" scope="request" />
<%@ include file="includes/header.jsp" %>

<!-- Thông báo đơn hàng đã bị hủy -->
<c:if test="${not empty cancelledOrderCode}">
  <div class="alert alert-warning alert-dismissible fade show" role="alert" style="position: fixed; top: 20px; right: 20px; z-index: 9999; min-width: 300px;">
    <i class="fa fa-info-circle"></i>
    <strong>Thông báo!</strong> Đơn hàng <b>${cancelledOrderCode}</b> đã bị hủy.
    <button type="button" class="close" data-dismiss="alert" aria-label="Close">
      <span aria-hidden="true">&times;</span>
    </button>
  </div>
  <script>
    setTimeout(function() {
      $('.alert-warning').fadeOut(500);
    }, 4000);
  </script>
</c:if>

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
            <h5 class="pe-3">Quản lý đơn hàng</h5>
        </div>

        <div class="card">
            <div class="card-body">
                <div class="table-responsive">
                    <table id="payment" class="table table-bordered mb-0" style="width:100%">
                        <thead id="tableHead" class="table-dark">
                            <tr>
                                <th>Mã đơn hàng</th>
                                <th>Tạo lúc</th>
                                <th>Tên người mua đồ</th>
                                <th>Số điện thoại</th>
                                <th>Địa chỉ giao hàng</th>
                                <th></th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${empty customer_orders}">
                                    <tr>
                                        <td colspan="6" class="text-center">Không có dữ liệu trong bảng</td>
                                    </tr>
                                </c:when>
                                <c:otherwise>
                                    <c:forEach var="customer_order" items="${customer_orders}">
                                        <tr id="order-row-${customer_order.id}">
                                            <td>${customer_order.code}</td>
                                            <td><fmt:formatDate value="${customer_order.createdAt}" pattern="dd/MM/yyyy HH:mm" /></td>
                                            <td>${customer_order.fullname}</td>
                                            <td>${customer_order.phone}</td>
                                            <td>${customer_order.address}</td>
                                            <td class="text-center" width="15%">
                                                <button type="button" data-bs-toggle="modal" data-bs-target="#payment_${customer_order.id}" class="btn btn-success me-1" title="Xem chi tiết">
                                                    <i class="material-icons-outlined">visibility</i>
                                                </button>
                                                <button type="button" class="btn btn-primary me-1 btn-approve-order" data-order-id="${customer_order.id}" data-bs-toggle="modal" data-bs-target="#approve_order_${customer_order.id}" title="Duyệt đơn">
                                                    <i class="material-icons-outlined">check</i>
                                                </button>
                                                <!-- Modal xác nhận duyệt đơn -->
                                                <div class="modal fade" id="approve_order_${customer_order.id}" tabindex="-1" aria-hidden="true">
                                                    <div class="modal-dialog">
                                                        <div class="modal-content">
                                                            <div class="modal-header">
                                                                <h5 class="modal-title">Xác nhận duyệt đơn</h5>
                                                                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                                                            </div>
                                                            <div class="modal-body">
                                                                <h5>Bạn có chắc chắn muốn duyệt đơn <b>${customer_order.code}</b> không?</h5>
                                                                <div class="modal-footer d-flex justify-content-center">
                                                                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Không</button>
                                                                    <button type="button" class="btn btn-primary btn-approve-order-confirmed" data-order-id="${customer_order.id}" data-bs-dismiss="modal">Đồng ý</button>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <button type="button" class="btn btn-danger btn-cancel-order" data-order-id="${customer_order.id}" data-bs-toggle="modal" data-bs-target="#cancel_order_${customer_order.id}" title="Hủy đơn">
                                                    <i class="material-icons-outlined">close</i>
                                                </button>
                                                <!-- Modal nhập lý do huỷ đơn -->
                                                <div class="modal fade" id="cancel_order_${customer_order.id}" tabindex="-1" aria-hidden="true">
                                                    <div class="modal-dialog">
                                                        <div class="modal-content">
                                                            <div class="modal-header">
                                                                <h5 class="modal-title">Huỷ đơn hàng <b>${customer_order.code}</b></h5>
                                                                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                                                            </div>
                                                            <div class="modal-body">
                                                                <div class="mb-3">
                                                                    <label for="cancelReason_${customer_order.id}" class="form-label text-start" style="display:block;">Lý do huỷ đơn</label>
                                                                    <textarea class="form-control" id="cancelReason_${customer_order.id}" rows="3" placeholder="Nhập lý do huỷ đơn..."></textarea>
                                                                </div>
                                                            </div>
                                                            <div class="modal-footer d-flex justify-content-center">
                                                                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
                                                                <button type="button" class="btn btn-danger btn-cancel-order-confirmed" data-order-id="${customer_order.id}" data-order-code="${customer_order.code}" data-bs-dismiss="modal">Xác nhận huỷ</button>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="modal fade text-start" id="payment_${customer_order.id}" tabindex="-1" aria-hidden="true">
                                                    <div class="modal-dialog modal-dialog-scrollable">
                                                        <div class="modal-content">
                                                            <div class="modal-header">
                                                                <h5 class="modal-title">Đơn hàng <b>${customer_order.code}</b></h5>
                                                                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                                                            </div>
                                                            <div class="modal-body">
                                                                <div class="mb-3">
                                                                    <label class="form-label"><b>Mã đơn hàng:</b> ${customer_order.code}</label>
                                                                </div>
                                                                <div class="mb-3">
                                                                    <label class="form-label"><b>Tạo lúc:</b> <fmt:formatDate value="${customer_order.createdAt}" pattern="dd/MM/yyyy HH:mm" /></label>
                                                                </div>
                                                                <div class="mb-3">
                                                                    <label class="form-label"><b>Tên người mua đồ:</b> ${customer_order.fullname}</label>
                                                                </div>
                                                                <div class="mb-3">
                                                                    <label class="form-label"><b>Số điện thoại:</b> ${customer_order.phone}</label>
                                                                </div>
                                                                <div class="mb-3">
                                                                    <label class="form-label"><b>Địa chỉ giao hàng:</b> ${customer_order.address}</label>
                                                                </div>
                                                                <div class="mb-3">
                                                                    <label class="form-label"><b>Ghi chú:</b> ${customer_order.note}</label>
                                                                </div>
                                                                <div class="mb-3">
                                                                    <label class="form-label"><b>Danh sách món đã đặt:</b></label>
                                                                    <table class="table table-bordered">
                                                                        <thead>
                                                                            <tr>
                                                                                <th>STT</th>
                                                                                <th>Tên món</th>
                                                                                <th>Ảnh</th>
                                                                                <th>Đơn giá</th>
                                                                                <th>Số lượng</th>
                                                                                <th>Thành tiền</th>
                                                                            </tr>
                                                                        </thead>
                                                                        <tbody>
                                                                            <c:forEach var="item" items="${order_items_map[customer_order.id]}" varStatus="status">
                                                                                <tr>
                                                                                    <td>${status.index + 1}</td>
                                                                                    <td>${item.productName}</td>
                                                                                    <td>
                                                                                        <c:if test="${not empty item.image}">
                                                                                            <img src="/template/products/${item.image}" alt="${item.productName}" style="width: 60px; height: 60px; object-fit: cover;" />
                                                                                        </c:if>
                                                                                    </td>
                                                                                    <td><fmt:formatNumber value="${item.unitPrice}" pattern="#,##0" /> VNĐ</td>
                                                                                    <td>${item.quantity}</td>
                                                                                    <td><fmt:formatNumber value="${item.price}" pattern="#,##0" /> VNĐ</td>
                                                                                </tr>
                                                                            </c:forEach>
                                                                        </tbody>
                                                                    </table>
                                                                </div>
                                                                <div class="mb-3">
                                                                    <label class="form-label text-end" style="display:block; width:100%;"><b>Tổng tiền:</b> <span class="text-end"><fmt:formatNumber value="${order_total_map[customer_order.id]}" pattern="#,##0" /> VNĐ</span></label>
                                                                </div>
                                                                <div class="modal-footer">
                                                                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </c:otherwise>
                            </c:choose>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</main>

<%@ include file="includes/footer.jsp" %>

<script>
    var dataTable;
    var lastOrderCount = 0;
    var autoRefreshInterval;
    var cancelledOrderCount = 0; // Biến đếm số đơn hàng đã hủy

    $(document).ready(function () {
        var dataTableAllText = "Tất cả";

        dataTable = $('#payment').DataTable({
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

        // Khởi tạo auto-refresh
        startAutoRefresh();

        const savedTheme = localStorage.getItem("theme") || "light";

        if(savedTheme === "dark") {
            $('#tableHead').removeClass('table-dark');
            $('#tableHead').addClass('table-light');
        } else {
            $('#tableHead').removeClass('table-light');
            $('#tableHead').addClass('table-dark');
        }

        // Xử lý duyệt đơn xác nhận bằng modal
        $('.btn-approve-order-confirmed').click(function() {
            var orderId = $(this).data('order-id');
            $.post('/admin/approve-order', {orderId: orderId}, function(res) {
                if (res === 'success') {
                    toastr.success('Xác nhận đơn hàng thành công!', 'Thông báo');
                    $('#order-row-' + orderId).remove();
                    // Nếu không còn đơn nào thì hiển thị dòng không có dữ liệu
                    if ($('#payment tbody tr').length === 0) {
                        $('#payment tbody').append('<tr class="odd"><td valign="top" colspan="6" class="dataTables_empty text-center">Không có dữ liệu trong bảng</td></tr>');
                    }
                }
            });
        });

        $('.btn-cancel-order-confirmed').click(function() {
            var orderId = $(this).data('order-id');
            var orderCode = $(this).data('order-code');
            var reason = $('#cancelReason_' + orderId).val();
            if (!reason || reason.trim() === '') {
                toastr.error('Vui lòng nhập lý do huỷ đơn!', 'Lỗi');
                return;
            }
            $.post('/admin/cancel-order', {orderId: orderId, reason: reason}, function(res) {
                if (res === 'success') {
                    cancelledOrderCount++; // Tăng số đơn hàng đã hủy
                    toastr.success('Đơn hàng ' + orderCode + ' đã bị hủy! (Tổng: ' + cancelledOrderCount + ' đơn đã hủy)', 'Thông báo');

                    // Tự động cập nhật trang sau 1 giây
                    setTimeout(function() {
                        checkForNewOrders();
                    }, 1000);
                } else {
                    toastr.error('Có lỗi xảy ra!', 'Lỗi');
                }
            });
        });

        // Hàm bắt đầu auto-refresh
        function startAutoRefresh() {
            autoRefreshInterval = setInterval(function() {
                checkForNewOrders();
            }, 5000); // Kiểm tra mỗi 5 giây
        }

        // Hàm dừng auto-refresh
        function stopAutoRefresh() {
            if (autoRefreshInterval) {
                clearInterval(autoRefreshInterval);
            }
        }

        // Hàm kiểm tra đơn hàng mới
        function checkForNewOrders() {
            $.ajax({
                url: '/admin/get-new-orders',
                method: 'GET',
                success: function(response) {
                    try {
                        var data = JSON.parse(response);
                        if (data.error) {
                            console.error('Error:', data.error);
                            return;
                        }

                        var currentOrderCount = data.count;

                        // Nếu có đơn hàng mới
                        if (currentOrderCount > lastOrderCount) {
                            // Hiển thị thông báo
                            if (lastOrderCount > 0) {
                                toastr.success('Có đơn hàng mới!', 'Thông báo');
                            }

                            // Cập nhật bảng
                            updateOrderTable(data.orders);
                            lastOrderCount = currentOrderCount;
                        } else if (currentOrderCount < lastOrderCount) {
                            // Nếu có đơn hàng bị xóa (do duyệt/hủy)
                            updateOrderTable(data.orders);
                            lastOrderCount = currentOrderCount;
                        }
                    } catch (e) {
                        console.error('Error parsing response:', e);
                    }
                },
                error: function(xhr, status, error) {
                    console.error('AJAX Error:', error);
                }
            });
        }

        // Hàm cập nhật bảng đơn hàng
        function updateOrderTable(orders) {
            // Xóa tất cả dữ liệu hiện tại
            dataTable.clear().draw();

            if (orders.length === 0) {
                dataTable.row.add([
                    '<td colspan="6" class="dataTables_empty text-center">Không có dữ liệu trong bảng</td>'
                ]).draw();
                return;
            }

            // Thêm dữ liệu mới
            orders.forEach(function(order) {
                var createdAt = new Date(order.createdAt);
                var formattedDate = createdAt.getDate().toString().padStart(2, '0') + '/' +
                                  (createdAt.getMonth() + 1).toString().padStart(2, '0') + '/' +
                                  createdAt.getFullYear() + ' ' +
                                  createdAt.getHours().toString().padStart(2, '0') + ':' +
                                  createdAt.getMinutes().toString().padStart(2, '0');

                var actionButtons = '<button type="button" data-bs-toggle="modal" data-bs-target="#payment_' + order.id + '" class="btn btn-success me-1" title="Xem chi tiết">' +
                                  '<i class="material-icons-outlined">visibility</i></button>' +
                                  '<button type="button" class="btn btn-primary me-1 btn-approve-order" data-order-id="' + order.id + '" data-bs-toggle="modal" data-bs-target="#approve_order_' + order.id + '" title="Duyệt đơn">' +
                                  '<i class="material-icons-outlined">check</i></button>' +
                                  '<button type="button" class="btn btn-danger btn-cancel-order" data-order-id="' + order.id + '" data-bs-toggle="modal" data-bs-target="#cancel_order_' + order.id + '" title="Hủy đơn">' +
                                  '<i class="material-icons-outlined">close</i></button>';

                var row = [
                    order.code,
                    formattedDate,
                    order.fullname,
                    order.phone,
                    order.address,
                    '<div class="text-center" width="15%">' + actionButtons + '</div>'
                ];

                dataTable.row.add(row).draw();
            });

            // Tạo modals cho các đơn hàng mới
            createModals(orders);

            // Re-bind events
            bindEvents();
        }

        // Hàm tạo modals
        function createModals(orders) {
            // Xóa modals cũ
            $('.modal[id^="payment_"], .modal[id^="approve_order_"], .modal[id^="cancel_order_"]').remove();

            orders.forEach(function(order) {
                // Tạo modal chi tiết
                var detailModal = createDetailModal(order);
                $('body').append(detailModal);

                // Tạo modal xác nhận duyệt
                var approveModal = createApproveModal(order);
                $('body').append(approveModal);

                // Tạo modal hủy đơn
                var cancelModal = createCancelModal(order);
                $('body').append(cancelModal);
            });
        }

        // Hàm tạo modal chi tiết
        function createDetailModal(order) {
            var itemsHtml = '';
            order.items.forEach(function(item, index) {
                var imageHtml = item.image ? '<img src="/template/products/' + item.image + '" alt="' + item.productName + '" style="width: 60px; height: 60px; object-fit: cover;" />' : '';
                itemsHtml += '<tr>' +
                    '<td>' + (index + 1) + '</td>' +
                    '<td>' + item.productName + '</td>' +
                    '<td>' + imageHtml + '</td>' +
                    '<td>' + formatNumber(item.unitPrice) + ' VNĐ</td>' +
                    '<td>' + item.quantity + '</td>' +
                    '<td>' + formatNumber(item.price) + ' VNĐ</td>' +
                    '</tr>';
            });

            var createdAt = new Date(order.createdAt);
            var formattedDate = createdAt.getDate().toString().padStart(2, '0') + '/' +
                              (createdAt.getMonth() + 1).toString().padStart(2, '0') + '/' +
                              createdAt.getFullYear() + ' ' +
                              createdAt.getHours().toString().padStart(2, '0') + ':' +
                              createdAt.getMinutes().toString().padStart(2, '0');

            return '<div class="modal fade text-start" id="payment_' + order.id + '" tabindex="-1" aria-hidden="true">' +
                   '<div class="modal-dialog modal-dialog-scrollable">' +
                   '<div class="modal-content">' +
                   '<div class="modal-header">' +
                   '<h5 class="modal-title">Đơn hàng <b>' + order.code + '</b></h5>' +
                   '<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>' +
                   '</div>' +
                   '<div class="modal-body">' +
                   '<div class="mb-3"><label class="form-label"><b>Mã đơn hàng:</b> ' + order.code + '</label></div>' +
                   '<div class="mb-3"><label class="form-label"><b>Tạo lúc:</b> ' + formattedDate + '</label></div>' +
                   '<div class="mb-3"><label class="form-label"><b>Tên người mua đồ:</b> ' + order.fullname + '</label></div>' +
                   '<div class="mb-3"><label class="form-label"><b>Số điện thoại:</b> ' + order.phone + '</label></div>' +
                   '<div class="mb-3"><label class="form-label"><b>Địa chỉ giao hàng:</b> ' + order.address + '</label></div>' +
                   '<div class="mb-3"><label class="form-label"><b>Ghi chú:</b> ' + (order.note || '') + '</label></div>' +
                   '<div class="mb-3"><label class="form-label"><b>Danh sách món đã đặt:</b></label>' +
                   '<table class="table table-bordered">' +
                   '<thead><tr><th>STT</th><th>Tên món</th><th>Ảnh</th><th>Đơn giá</th><th>Số lượng</th><th>Thành tiền</th></tr></thead>' +
                   '<tbody>' + itemsHtml + '</tbody>' +
                   '</table></div>' +
                   '<div class="mb-3"><label class="form-label text-end" style="display:block; width:100%;"><b>Tổng tiền:</b> <span class="text-end">' + formatNumber(order.total) + ' VNĐ</span></label></div>' +
                   '<div class="modal-footer">' +
                   '<button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>' +
                   '</div></div></div></div>';
        }

        // Hàm tạo modal xác nhận duyệt
        function createApproveModal(order) {
            return '<div class="modal fade" id="approve_order_' + order.id + '" tabindex="-1" aria-hidden="true">' +
                   '<div class="modal-dialog"><div class="modal-content">' +
                   '<div class="modal-header"><h5 class="modal-title">Xác nhận duyệt đơn</h5>' +
                   '<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button></div>' +
                   '<div class="modal-body"><h5>Bạn có chắc chắn muốn duyệt đơn <b>' + order.code + '</b> không?</h5>' +
                   '<div class="modal-footer d-flex justify-content-center">' +
                   '<button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Không</button>' +
                   '<button type="button" class="btn btn-primary btn-approve-order-confirmed" data-order-id="' + order.id + '" data-bs-dismiss="modal">Đồng ý</button>' +
                   '</div></div></div></div>';
        }

        // Hàm tạo modal hủy đơn
        function createCancelModal(order) {
            return '<div class="modal fade" id="cancel_order_' + order.id + '" tabindex="-1" aria-hidden="true">' +
                   '<div class="modal-dialog"><div class="modal-content">' +
                   '<div class="modal-header"><h5 class="modal-title">Huỷ đơn hàng <b>' + order.code + '</b></h5>' +
                   '<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button></div>' +
                   '<div class="modal-body"><div class="mb-3">' +
                   '<label for="cancelReason_' + order.id + '" class="form-label text-start" style="display:block;">Lý do huỷ đơn</label>' +
                   '<textarea class="form-control" id="cancelReason_' + order.id + '" rows="3" placeholder="Nhập lý do huỷ đơn..."></textarea></div></div>' +
                   '<div class="modal-footer d-flex justify-content-center">' +
                   '<button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>' +
                   '<button type="button" class="btn btn-danger btn-cancel-order-confirmed" data-order-id="' + order.id + '" data-order-code="' + order.code + '" data-bs-dismiss="modal">Xác nhận huỷ</button>' +
                   '</div></div></div>';
        }

        // Hàm bind events
        function bindEvents() {
            // Re-bind approve order events
            $('.btn-approve-order-confirmed').off('click').on('click', function() {
                var orderId = $(this).data('order-id');
                $.post('/admin/approve-order', {orderId: orderId}, function(res) {
                    if (res === 'success') {
                        toastr.success('Xác nhận đơn hàng thành công!', 'Thông báo');
                        // Cập nhật lại bảng
                        checkForNewOrders();
                    }
                });
            });

            // Re-bind cancel order events
            $('.btn-cancel-order-confirmed').off('click').on('click', function() {
                var orderId = $(this).data('order-id');
                var orderCode = $(this).data('order-code');
                var reason = $('#cancelReason_' + orderId).val();
                if (!reason || reason.trim() === '') {
                    toastr.error('Vui lòng nhập lý do huỷ đơn!', 'Lỗi');
                    return;
                }
                $.post('/admin/cancel-order', {orderId: orderId, reason: reason}, function(res) {
                    if (res === 'success') {
                        toastr.success('Đơn hàng ' + orderCode + ' đã bị hủy!', 'Thông báo');
                        // Cập nhật lại bảng
                        checkForNewOrders();
                    } else {
                        toastr.error('Có lỗi xảy ra!', 'Lỗi');
                    }
                });
            });
        }

        // Hàm format số
        function formatNumber(num) {
            return num.toString().replace(/\B(?=(\d{3})+(?!\d))/g, ",");
        }

        // Khởi tạo số lượng đơn hàng ban đầu
        lastOrderCount = ${customer_orders.size()};

        // Dừng auto-refresh khi rời khỏi trang
        $(window).on('beforeunload', function() {
            stopAutoRefresh();
        });
    });
</script>