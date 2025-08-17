<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ include file="includes/header.jsp" %>

<!-- Thông báo hủy đơn thành công -->
<c:if test="${param.cancelSuccess == 'true'}">
  <div class="alert alert-success alert-dismissible fade show" role="alert" style="position: fixed; top: 20px; right: 20px; z-index: 9999; min-width: 300px;">
    <i class="fa fa-check-circle"></i>
    <strong>Thành công!</strong> Đơn hàng đã được hủy thành công.
    <button type="button" class="close" data-dismiss="alert" aria-label="Close">
      <span aria-hidden="true">&times;</span>
    </button>
  </div>
  <script>
    // Tự động ẩn thông báo sau 4 giây
    setTimeout(function() {
      $('.alert-success').fadeOut(500);
    }, 4000);
  </script>
</c:if>

<!-- Thông báo lỗi khi hủy đơn -->
<c:if test="${param.cancelSuccess == 'false'}">
  <div class="alert alert-warning alert-dismissible fade show" role="alert" style="position: fixed; top: 20px; right: 20px; z-index: 9999; min-width: 300px;">
    <i class="fa fa-exclamation-triangle"></i>
    <strong>Lỗi!</strong> Không thể hủy đơn hàng. Vui lòng thử lại.
    <button type="button" class="close" data-dismiss="alert" aria-label="Close">
      <span aria-hidden="true">&times;</span>
    </button>
  </div>
  <script>
    // Tự động ẩn thông báo sau 4 giây
    setTimeout(function() {
      $('.alert-warning').fadeOut(500);
    }, 4000);
  </script>
</c:if>

<!-- Thông báo khi không có quyền -->
<c:if test="${param.unauthorized == 'true'}">
  <div class="alert alert-danger alert-dismissible fade show" role="alert" style="position: fixed; top: 20px; right: 20px; z-index: 9999; min-width: 300px;">
    <i class="fa fa-ban"></i>
    <strong>Không có quyền!</strong> Bạn cần đăng nhập để thực hiện thao tác này.
    <button type="button" class="close" data-dismiss="alert" aria-label="Close">
      <span aria-hidden="true">&times;</span>
    </button>
  </div>
  <script>
    // Tự động ẩn thông báo sau 4 giây
    setTimeout(function() {
      $('.alert-danger').fadeOut(500);
    }, 4000);
  </script>
</c:if>

<!-- Thông báo khi đơn hàng đã được hủy trước đó -->
<c:if test="${param.alreadyCancelled == 'true'}">
  <div class="alert alert-info alert-dismissible fade show" role="alert" style="position: fixed; top: 20px; right: 20px; z-index: 9999; min-width: 300px;">
    <i class="fa fa-info-circle"></i>
    <strong>Thông báo!</strong> Đơn hàng đã được hủy trước đó.
    <button type="button" class="close" data-dismiss="alert" aria-label="Close">
      <span aria-hidden="true">&times;</span>
    </button>
  </div>
  <script>
    // Tự động ẩn thông báo sau 4 giây
    setTimeout(function() {
      $('.alert-info').fadeOut(500);
    }, 4000);
  </script>
</c:if>

<!-- Thông báo khi không tìm thấy đơn hàng -->
<c:if test="${param.notFound == 'true'}">
  <div class="alert alert-warning alert-dismissible fade show" role="alert" style="position: fixed; top: 20px; right: 20px; z-index: 9999; min-width: 300px;">
    <i class="fa fa-search"></i>
    <strong>Không tìm thấy!</strong> Đơn hàng không tồn tại hoặc đã bị xóa.
    <button type="button" class="close" data-dismiss="alert" aria-label="Close">
      <span aria-hidden="true">&times;</span>
    </button>
  </div>
  <script>
    // Tự động ẩn thông báo sau 4 giây
    setTimeout(function() {
      $('.alert-warning').fadeOut(500);
    }, 4000);
  </script>
</c:if>

<style>
/* CSS cho thông báo */
.alert {
    box-shadow: 0 4px 12px rgba(0,0,0,0.15);
    border: none;
    border-radius: 8px;
    font-weight: 500;
    font-size: 14px;
}

.alert-success {
    background: linear-gradient(135deg, #28a745, #20c997);
    color: white;
    border-left: 4px solid #1e7e34;
}

.alert-warning {
    background: linear-gradient(135deg, #ffc107, #fd7e14);
    color: white;
    border-left: 4px solid #e0a800;
}

.alert-danger {
    background: linear-gradient(135deg, #dc3545, #c82333);
    color: white;
    border-left: 4px solid #bd2130;
}

.alert-info {
    background: linear-gradient(135deg, #17a2b8, #138496);
    color: white;
    border-left: 4px solid #117a8b;
}

.alert .close {
    color: white;
    opacity: 0.8;
}

.alert .close:hover {
    opacity: 1;
}
</style>

<section class="ftco-menu mb-5 pb-5">
  <div class="container-fluid" style="max-width: 100%; padding: 0 20px;">
    <div class="row justify-content-center mb-5">
      <div class="col-md-7 heading-section text-center ftco-animate">
        <span class="subheading" style="margin-top: 20px">Đơn hàng của bạn</span>
      </div>
    </div>
    <div class="row d-md-flex">
      <div class="col-12 ftco-animate p-md-5">
        <div class="row">
          <div class="col-12 nav-link-wrap mb-5">
            <div class="nav ftco-animate nav-pills justify-content-center" id="v-pills-tab" role="tablist" aria-orientation="vertical">
              <a class="nav-link active" id="v-pills-1-tab" data-toggle="pill" href="#v-pills-1" role="tab" aria-controls="v-pills-1" aria-selected="true">Đơn chờ xác nhận</a>
              <a class="nav-link" id="v-pills-2-tab" data-toggle="pill" href="#v-pills-2" role="tab" aria-controls="v-pills-2" aria-selected="false">Đơn đã xác nhận</a>
              <a class="nav-link" id="v-pills-3-tab" data-toggle="pill" href="#v-pills-3" role="tab" aria-controls="v-pills-3" aria-selected="false">Đơn bị huỷ</a>
            </div>
          </div>
          <div class="col-12 d-flex align-items-center">
            <div class="tab-content ftco-animate" id="v-pills-tabContent" style="width: 100%;">

              <!-- Tab Đơn chờ xác nhận -->
              <div class="tab-pane fade show active" id="v-pills-1" role="tabpanel" aria-labelledby="v-pills-1-tab">
                <div class="ftco-animate" id="order-container-pending" style="width: 100%;">
                  <div class="row" style="justify-content: center">
                    <div class="col-4">
                      <ul class="list-group" style="background: transparent; border: none; width: 100%; margin: 0;">
                        <c:forEach var="order" items="${ordersPending}">
                          <li class="list-group-item d-flex justify-content-between align-items-center" style="background: transparent; border: 1px solid rgba(255,255,255,0.2); margin-bottom: 10px; border-radius: 8px; padding: 15px;">
                            <div class="d-flex align-items-center">
                              <span class="badge bg-warning text-dark" style="margin-right: 15px">Mã đơn: <c:out value="${order.code}"/></span>
                              <div>
                                <c:if test="${not empty order.createdAt}">
                                  <small class="text-muted">
                                    <strong>Tạo lúc:</strong>
                                    <fmt:formatDate value="${order.createdAt}" pattern="dd/MM/yyyy HH:mm"/>
                                  </small>
                                </c:if>
                                <c:if test="${empty order.createdAt}">
                                  <small class="text-muted">
                                    <strong>Tạo lúc:</strong> Chưa có thông tin
                                  </small>
                                </c:if>
                              </div>
                            </div>
                            <div class="d-flex align-items-center">
                              <button type="button" class="btn btn-primary btn-outline-primary btn-sm me-2" data-toggle="modal" data-target="#order_detail_${order.id}">
                                Xem chi tiết
                              </button>
                              <c:if test="${order.status == 0}">
                                <button type="button" class="btn btn-danger btn-sm" data-toggle="modal" data-target="#cancel_order_${order.id}">
                                  Xóa đơn
                                </button>
                              </c:if>
                            </div>
                          </li>
                        </c:forEach>
                        <c:if test="${empty ordersPending}">
                          <li class="list-group-item text-center">Không có đơn chờ xác nhận.</li>
                        </c:if>
                      </ul>
                    </div>
                  </div>
                </div>
              </div>

              <!-- Tab Đơn đã xác nhận -->
              <div class="tab-pane fade" id="v-pills-2" role="tabpanel" aria-labelledby="v-pills-2-tab">
                <div class="ftco-animate" id="order-container-confirmed" style="width: 100%;">
                  <div class="row" style="justify-content: center">
                    <div class="col-4">
                      <ul class="list-group" style="background: transparent; border: none; width: 100%; margin: 0;">
                        <c:forEach var="order" items="${ordersConfirmed}">
                          <li class="list-group-item d-flex justify-content-between align-items-center" style="background: transparent; border: 1px solid rgba(255,255,255,0.2); margin-bottom: 10px; border-radius: 8px; padding: 15px;">
                            <div class="d-flex align-items-center">
                              <span class="badge bg-warning text-dark" style="margin-right: 15px">Mã đơn: <c:out value="${order.code}"/></span>
                              <div>
                                <c:if test="${not empty order.createdAt}">
                                  <small class="text-muted">
                                    <strong>Tạo lúc:</strong>
                                    <fmt:formatDate value="${order.createdAt}" pattern="dd/MM/yyyy HH:mm"/>
                                  </small>
                                </c:if>
                                <c:if test="${empty order.createdAt}">
                                  <small class="text-muted">
                                    <strong>Tạo lúc:</strong> Chưa có thông tin
                                  </small>
                                </c:if>
                              </div>
                            </div>
                            <div class="d-flex align-items-center">
                              <button type="button" class="btn btn-primary btn-outline-primary btn-sm" data-toggle="modal" data-target="#order_detail_${order.id}">
                                Xem chi tiết
                              </button>
                            </div>
                          </li>
                        </c:forEach>
                        <c:if test="${empty ordersConfirmed}">
                          <li class="list-group-item text-center">Không có đơn đã xác nhận.</li>
                        </c:if>
                      </ul>
                    </div>
                  </div>
                </div>
              </div>

              <!-- Tab Đơn bị huỷ -->
              <div class="tab-pane fade" id="v-pills-3" role="tabpanel" aria-labelledby="v-pills-3-tab">
                <div class="ftco-animate" id="order-container-cancelled" style="width: 100%;">
                  <div class="row" style="justify-content: center">
                    <div class="col-4">
                      <ul class="list-group" style="background: transparent; border: none; width: 100%; margin: 0;">
                        <c:forEach var="order" items="${ordersCancelled}">
                          <li class="list-group-item d-flex justify-content-between align-items-center" style="background: transparent; border: 1px solid rgba(255,255,255,0.2); margin-bottom: 10px; border-radius: 8px; padding: 15px;">
                            <div class="d-flex align-items-center">
                              <span class="badge bg-warning text-dark" style="margin-right: 15px">Mã đơn: <c:out value="${order.code}"/></span>
                              <div>
                                <c:if test="${not empty order.createdAt}">
                                  <small class="text-muted">
                                    <strong>Tạo lúc:</strong>
                                    <fmt:formatDate value="${order.createdAt}" pattern="dd/MM/yyyy HH:mm"/>
                                  </small>
                                </c:if>
                                <c:if test="${empty order.createdAt}">
                                  <small class="text-muted">
                                    <strong>Tạo lúc:</strong> Chưa có thông tin
                                  </small>
                                </c:if>
                                <c:if test="${not empty order.reason}">
                                  <br><small class="text-danger">Lý do hủy: <c:out value="${order.reason}"/></small>
                                </c:if>
                              </div>
                            </div>
                            <div class="d-flex align-items-center">
                              <button type="button" class="btn btn-primary btn-outline-primary btn-sm" data-toggle="modal" data-target="#order_detail_${order.id}">
                                Xem chi tiết
                              </button>
                            </div>
                          </li>
                        </c:forEach>
                        <c:if test="${empty ordersCancelled}">
                          <li class="list-group-item text-center">Không có đơn bị huỷ.</li>
                        </c:if>
                      </ul>
                    </div>
                  </div>
                </div>
              </div>

            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</section>

<!-- Modal xác nhận hủy đơn hàng -->
<c:forEach var="order" items="${ordersPending}">
  <c:if test="${order.status == 0}">
    <div class="modal fade" id="cancel_order_${order.id}" tabindex="-1" role="dialog" aria-labelledby="cancelOrderModalLabel" aria-hidden="true">
      <div class="modal-dialog modal-dialog-centered" role="document">
        <div class="modal-content">
          <div class="modal-header bg-danger text-white">
            <h5 class="modal-title" id="cancelOrderModalLabel">
              <i class="fa fa-exclamation-triangle"></i> Xác nhận hủy đơn hàng
            </h5>
            <button type="button" class="close text-white" data-dismiss="modal" aria-label="Close">
              <span aria-hidden="true">&times;</span>
            </button>
          </div>
          <div class="modal-body">
            <div class="text-center mb-3">
              <i class="fa fa-question-circle text-warning" style="font-size: 3rem;"></i>
            </div>
            <p class="text-center">Bạn có chắc chắn muốn hủy đơn hàng này không?</p>
            <div class="alert alert-info">
              <strong>Mã đơn:</strong> <span class="badge badge-primary">${order.code}</span><br>
              <c:if test="${not empty order.createdAt}">
                <strong>Tạo lúc:</strong> <fmt:formatDate value="${order.createdAt}" pattern="dd/MM/yyyy HH:mm"/>
              </c:if>
            </div>
          </div>
          <div class="modal-footer justify-content-center">
            <button type="button" class="btn btn-secondary" data-dismiss="modal">
              <i class="fa fa-times"></i> Đóng
            </button>
            <form action="/order/cancel" method="post" class="d-inline cancel-order-form" data-order-id="${order.id}">
              <input type="hidden" name="orderId" value="${order.id}" />
              <button type="submit" class="btn btn-danger">
                <i class="fa fa-trash"></i> Xác nhận hủy
              </button>
            </form>
          </div>
        </div>
      </div>
    </div>
  </c:if>
</c:forEach>

<!-- Modal chi tiết đơn hàng động, sẽ render bằng JS -->
<div class="modal fade" id="orderDetailModal" tabindex="-1" role="dialog" aria-labelledby="orderDetailModalLabel" aria-hidden="true">
  <div class="modal-dialog modal-lg modal-dialog-centered" role="document">
    <div class="modal-content" id="order-detail-modal-content">
      <!-- Nội dung sẽ được render động bằng JS -->
    </div>
  </div>
</div>

<%@ include file="includes/footer.jsp" %>

<script>
    var autoRefreshInterval;
    var lastPendingCount = ${ordersPending.size()};
    var lastConfirmedCount = ${ordersConfirmed.size()};
    var lastCancelledCount = ${ordersCancelled.size()};
    var lastConfirmedOrders = [];
    var lastCancelledOrders = [];

    $(document).ready(function() {
        // Khởi tạo auto-refresh
        startAutoRefresh();

        // Dừng auto-refresh khi rời khỏi trang
        $(window).on('beforeunload', function() {
            stopAutoRefresh();
        });
    });

    // Hàm bắt đầu auto-refresh
    function startAutoRefresh() {
        autoRefreshInterval = setInterval(function() {
            checkForOrderUpdates();
        }, 3000); // Kiểm tra mỗi 3 giây
    }

    // Hàm dừng auto-refresh
    function stopAutoRefresh() {
        if (autoRefreshInterval) {
            clearInterval(autoRefreshInterval);
        }
    }

    // Hàm kiểm tra cập nhật đơn hàng
    function checkForOrderUpdates() {
        $.ajax({
            url: '/mycart/get-orders',
            method: 'GET',
            dataType: 'json',
            contentType: 'application/json; charset=utf-8',
            success: function(data) {
                try {
                    if (data.error) {
                        console.error('Error:', data.error);
                        return;
                    }

                    var currentPendingCount = data.pendingCount;
                    var currentConfirmedCount = data.confirmedCount;
                    var currentCancelledCount = data.cancelledCount;

                    // Kiểm tra thay đổi số lượng đơn hàng
                    var hasChanges = false;
                    var notificationShown = false; // Để tránh hiển thị nhiều thông báo

                    // Kiểm tra đơn hàng mới được xác nhận
                    if (currentConfirmedCount > lastConfirmedCount) {
                        hasChanges = true;
                        // Tìm đơn hàng mới được xác nhận
                        var newConfirmedOrder = data.confirmed.find(function(order) {
                            return !lastConfirmedOrders.some(function(lastOrder) {
                                return lastOrder.id === order.id;
                            });
                        });

                        if (newConfirmedOrder) {
                            showNotification('Đơn hàng ' + newConfirmedOrder.code + ' đã được xác nhận!', 'success');
                            notificationShown = true;
                        }
                    }

                    // Kiểm tra đơn hàng mới bị hủy
                    if (currentCancelledCount > lastCancelledCount) {
                        hasChanges = true;
                        // Tìm đơn hàng mới bị hủy
                        var newCancelledOrder = data.cancelled.find(function(order) {
                            return !lastCancelledOrders.some(function(lastOrder) {
                                return lastOrder.id === order.id;
                            });
                        });

                        if (newCancelledOrder) {
                            showNotification('Đơn hàng ' + newCancelledOrder.code + ' đã bị hủy!', 'warning');
                            notificationShown = true;
                        }
                    }

                    // Chỉ hiển thị thông báo chung nếu chưa có thông báo cụ thể
                    if (currentPendingCount !== lastPendingCount && !notificationShown) {
                        hasChanges = true;
                        if (currentPendingCount < lastPendingCount) {
                            // Có đơn hàng được xác nhận hoặc hủy
                            showNotification('Đơn hàng của bạn đã được cập nhật!', 'success');
                        }
                    }

                    // Nếu có thay đổi, cập nhật giao diện
                    if (hasChanges) {
                        updateOrderDisplay(data);
                        lastPendingCount = currentPendingCount;
                        lastConfirmedCount = currentConfirmedCount;
                        lastCancelledCount = currentCancelledCount;
                        lastConfirmedOrders = data.confirmed;
                        lastCancelledOrders = data.cancelled;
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

    // Hàm cập nhật hiển thị đơn hàng
    function updateOrderDisplay(data) {
        // Cập nhật tab đơn chờ xác nhận
        updateOrderTab('order-container-pending', data.pending, 'pending');

        // Cập nhật tab đơn đã xác nhận
        updateOrderTab('order-container-confirmed', data.confirmed, 'confirmed');

        // Cập nhật tab đơn bị hủy
        updateOrderTab('order-container-cancelled', data.cancelled, 'cancelled');
    }

    // Hàm cập nhật từng tab
    function updateOrderTab(containerId, orders, type) {
        var container = $('#' + containerId);
        var listGroup = container.find('.list-group');

        // Xóa nội dung cũ
        listGroup.empty();

        if (orders.length === 0) {
            var emptyMessage = '';
            if (type === 'pending') {
                emptyMessage = 'Không có đơn chờ xác nhận.';
            } else if (type === 'confirmed') {
                emptyMessage = 'Không có đơn đã xác nhận.';
            } else if (type === 'cancelled') {
                emptyMessage = 'Không có đơn bị huỷ.';
            }
            listGroup.append('<li class="list-group-item text-center">' + emptyMessage + '</li>');
            return;
        }

        // Thêm đơn hàng mới
        orders.forEach(function(order) {
            var createdAt = new Date(order.createdAt);
            var formattedDate = createdAt.getDate().toString().padStart(2, '0') + '/' +
                              (createdAt.getMonth() + 1).toString().padStart(2, '0') + '/' +
                              createdAt.getFullYear() + ' ' +
                              createdAt.getHours().toString().padStart(2, '0') + ':' +
                              createdAt.getMinutes().toString().padStart(2, '0');

            var orderHtml = '<li class="list-group-item d-flex justify-content-between align-items-center" style="background: transparent; border: 1px solid rgba(255,255,255,0.2); margin-bottom: 10px; border-radius: 8px; padding: 15px;">' +
                           '<div class="d-flex align-items-center">' +
                           '<span class="badge bg-warning text-dark" style="margin-right: 15px">Mã đơn: ' + order.code + '</span>' +
                           '<div>' +
                           '<small class="text-muted">' +
                           '<strong>Tạo lúc:</strong> ' + formattedDate +
                           '</small>';

            // Thêm lý do hủy cho đơn bị hủy
            if (type === 'cancelled' && order.reason) {
                orderHtml += '<br><small class="text-danger">Lý do hủy: ' + order.reason + '</small>';
            }

            orderHtml += '</div></div>' +
                        '<div class="d-flex align-items-center">' +
                        '<button type="button" class="btn btn-primary btn-outline-primary btn-sm me-2" data-toggle="modal" data-target="#order_detail_' + order.id + '">' +
                        'Xem chi tiết</button>';

            // Thêm nút xóa đơn cho đơn chờ xác nhận
            if (type === 'pending' && order.status === 0) {
                orderHtml += '<button type="button" class="btn btn-danger btn-sm" data-toggle="modal" data-target="#cancel_order_' + order.id + '">' +
                            'Xóa đơn</button>';
            }

            orderHtml += '</div></li>';

            listGroup.append(orderHtml);
        });
    }

    // Xử lý form hủy đơn bằng AJAX
    $(document).on('submit', '.cancel-order-form', function(e) {
        e.preventDefault();

        var form = $(this);
        var orderId = form.data('order-id');
        var modal = form.closest('.modal');

        // Hiển thị loading
        form.find('button[type="submit"]').html('<i class="fa fa-spinner fa-spin"></i> Đang xử lý...').prop('disabled', true);

        $.ajax({
            url: '/order/cancel-ajax',
            type: 'POST',
            data: {
                orderId: orderId
            },
            success: function(response) {
                if (response === 'success') {
                    // Đóng modal
                    modal.modal('hide');

                    // Hiển thị thông báo thành công
                    showNotification('Đơn hàng đã được hủy thành công!', 'success');

                    // Gọi lại hàm cập nhật đơn hàng ngay lập tức
                    checkForOrderUpdates();

                    // Reset button
                    form.find('button[type="submit"]').html('<i class="fa fa-trash"></i> Xác nhận hủy').prop('disabled', false);
                    return;
                } else if (response === 'not_found') {
                    showNotification('Không tìm thấy đơn hàng!', 'warning');
                    form.find('button[type="submit"]').html('<i class="fa fa-trash"></i> Xác nhận hủy').prop('disabled', false);
                } else if (response === 'already_cancelled') {
                    showNotification('Đơn hàng đã được hủy trước đó!', 'warning');
                    form.find('button[type="submit"]').html('<i class="fa fa-trash"></i> Xác nhận hủy').prop('disabled', false);
                } else if (response === 'unauthorized') {
                    showNotification('Bạn cần đăng nhập để thực hiện thao tác này!', 'warning');
                    form.find('button[type="submit"]').html('<i class="fa fa-trash"></i> Xác nhận hủy').prop('disabled', false);
                } else {
                    // Hiển thị thông báo lỗi
                    showNotification('Có lỗi xảy ra khi hủy đơn hàng!', 'warning');
                    // Reset button
                    form.find('button[type="submit"]').html('<i class="fa fa-trash"></i> Xác nhận hủy').prop('disabled', false);
                }
            },
            error: function(xhr, status, error) {
                // Hiển thị thông báo lỗi
                showNotification('Có lỗi xảy ra khi hủy đơn hàng!', 'warning');

                // Reset button
                form.find('button[type="submit"]').html('<i class="fa fa-trash"></i> Xác nhận hủy').prop('disabled', false);
            }
        });
    });

    // Hàm hiển thị thông báo
    function showNotification(message, type) {
        // Ẩn và xóa toàn bộ thông báo cũ trước khi hiển thị mới
        $('.toast-notification').remove();
        // Tạo toast notification giống với thông báo thêm vào giỏ hàng
        var toastHtml = '<div class="toast-notification" style="position: fixed; top: 20px; right: 20px; z-index: 9999; background: ' +
                       (type === 'success' ? '#28a745' : '#ffc107') + '; color: white; padding: 15px 20px; border-radius: 8px; box-shadow: 0 4px 12px rgba(0,0,0,0.15); font-weight: 500; font-size: 14px; border-left: 4px solid ' +
                       (type === 'success' ? '#1e7e34' : '#e0a800') + ';">' +
                       '<i class="fa ' + (type === 'success' ? 'fa-check-circle' : 'fa-exclamation-triangle') + '" style="margin-right: 8px;"></i>' +
                       message + '</div>';

        $('body').append(toastHtml);

        // Hiệu ứng fade in
        $('.toast-notification').hide().fadeIn(300);

        // Tự động ẩn sau 4 giây
        setTimeout(function() {
            $('.toast-notification').fadeOut(500, function() {
                $(this).remove();
            });
        }, 4000);
    }

    $(document).on('click', '.btn-outline-primary[data-toggle="modal"]', function(e) {
        var btn = $(this);
        var dataTarget = btn.attr('data-target');
        var orderIdMatch = dataTarget && dataTarget.match(/order_detail_(\d+)/);
        if (!orderIdMatch) return;
        var orderId = orderIdMatch[1];
        // Gọi AJAX lấy chi tiết đơn hàng
        $.ajax({
            url: '/mycart/order-detail',
            method: 'GET',
            data: { orderId: orderId },
            dataType: 'json',
            success: function(order) {
                if (order.error) {
                    $('#order-detail-modal-content').html('<div class="modal-header bg-danger text-white"><h5 class="modal-title">Lỗi</h5></div><div class="modal-body">' + order.error + '</div>');
                    $('#orderDetailModal').modal('show');
                    return;
                }
                // Render nội dung modal
                var statusBadge = '';
                var statusText = '';
                var reasonHtml = '';
                if (order.status === 0) {
                    statusBadge = '<span class="badge badge-warning">Chờ xác nhận</span>';
                    statusText = 'Chờ xác nhận';
                } else if (order.status === 1) {
                    statusBadge = '<span class="badge badge-success">Đã xác nhận</span>';
                    statusText = 'Đã xác nhận';
                } else if (order.status === 2) {
                    statusBadge = '<span class="badge badge-danger">Đã hủy</span>';
                    statusText = 'Đã hủy';
                    if (order.reason) {
                        reasonHtml = '<div class="mb-2"><strong>Lý do hủy:</strong> <span class="text-danger">' + order.reason + '</span></div>';
                    }
                }
                var createdAt = order.createdAt ? new Date(order.createdAt) : null;
                var createdAtStr = createdAt ? (createdAt.getDate().toString().padStart(2, '0') + '/' + (createdAt.getMonth() + 1).toString().padStart(2, '0') + '/' + createdAt.getFullYear() + ' ' + createdAt.getHours().toString().padStart(2, '0') + ':' + createdAt.getMinutes().toString().padStart(2, '0')) : '';
                var itemsHtml = '';
                if (order.items && order.items.length > 0) {
                    order.items.forEach(function(item, idx) {
                        itemsHtml += '<tr>' +
                            '<td class="text-center">' + (idx + 1) + '</td>' +
                            '<td>' + (item.image ? '<img src="/template/products/' + item.image + '" alt="' + item.productName + '" class="img-thumbnail" style="width: 40px; height: 40px; object-fit: cover;" />' : '') + '</td>' +
                            '<td><strong>' + item.productName + '</strong></td>' +
                            '<td class="text-right">' + item.unitPrice.toLocaleString() + '</td>' +
                            '<td class="text-center"><span class="badge badge-info">' + item.quantity + '</span></td>' +
                            '<td class="text-right text-primary">' + item.price.toLocaleString() + '</td>' +
                        '</tr>';
                    });
                } else {
                    itemsHtml = '<tr><td colspan="6" class="text-center">Không có sản phẩm.</td></tr>';
                }
                var modalHtml =
                    '<div class="modal-header ' + (order.status === 2 ? 'bg-danger' : (order.status === 1 ? 'bg-success' : 'bg-primary')) + ' text-white">' +
                    '  <h5 class="modal-title"><i class="fa fa-shopping-cart"></i> Đơn hàng <b>' + order.code + '</b></h5>' +
                    '  <button type="button" class="close text-white" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>' +
                    '</div>' +
                    '<div class="modal-body">' +
                    '  <div class="row mb-3"><div class="col-12"><div class="alert ' + (order.status === 2 ? 'alert-danger' : (order.status === 1 ? 'alert-success' : 'alert-primary')) + ' text-center"><h6 class="mb-0"><i class="fa fa-barcode"></i> Mã đơn hàng: <strong>' + order.code + '</strong></h6></div></div></div>' +
                    '  <div class="row mb-4">' +
                    '    <div class="col-md-6"><div class="card border-0 bg-light"><div class="card-body">' +
                    '      <h6 class="card-title text-primary"><i class="fa fa-user"></i> Thông tin khách hàng</h6>' +
                    '      <div class="mb-2"><strong>Tên:</strong> ' + order.fullname + '</div>' +
                    '      <div class="mb-2"><strong>Số điện thoại:</strong> ' + order.phone + '</div>' +
                    '      <div class="mb-2"><strong>Địa chỉ:</strong> ' + order.address + '</div>' +
                    (order.note ? '<div class="mb-2"><strong>Ghi chú:</strong> ' + order.note + '</div>' : '') +
                    '    </div></div></div>' +
                    '    <div class="col-md-6"><div class="card border-0 bg-light"><div class="card-body">' +
                    '      <h6 class="card-title text-primary"><i class="fa fa-info-circle"></i> Thông tin đơn hàng</h6>' +
                    (createdAtStr ? '<div class="mb-2"><strong>Tạo lúc:</strong> ' + createdAtStr + '</div>' : '') +
                    '      <div class="mb-2"><strong>Trạng thái:</strong> ' + statusBadge + '</div>' +
                    reasonHtml +
                    '    </div></div></div>' +
                    '  </div>' +
                    '  <div class="card border-0"><div class="card-header bg-light"><h6 class="mb-0 text-primary"><i class="fa fa-list"></i> Danh sách món đã đặt</h6></div>' +
                    '    <div class="card-body p-0"><div class="table-responsive"><table class="table table-hover mb-0" style="font-size: 14px;"><thead class="bg-light"><tr><th class="text-center" style="width: 40px;">STT</th><th style="width: 60px;">Ảnh</th><th>Tên món</th><th class="text-right" style="width: 100px;">Đơn giá</th><th class="text-center" style="width: 80px;">SL</th><th class="text-right" style="width: 120px;">Thành tiền</th></tr></thead><tbody>' +
                    itemsHtml +
                    '</tbody></table></div></div>' +
                    '    <div class="card-footer bg-white text-right"><span class="badge ' + (order.status === 2 ? 'badge-danger' : 'badge-success') + '" style="font-size: 18px; padding: 10px 24px;">Tổng tiền: ' + order.total.toLocaleString() + ' VNĐ</span></div>' +
                    '  </div>' +
                    '</div>' +
                    '<div class="modal-footer justify-content-center"><button type="button" class="btn btn-secondary" data-dismiss="modal">Đóng</button></div>';
                $('#order-detail-modal-content').html(modalHtml);
                $('#orderDetailModal').modal('show');
            },
            error: function() {
                $('#order-detail-modal-content').html('<div class="modal-header bg-danger text-white"><h5 class="modal-title">Lỗi</h5></div><div class="modal-body">Không thể tải chi tiết đơn hàng.</div>');
                $('#orderDetailModal').modal('show');
            }
        });
    });
</script>