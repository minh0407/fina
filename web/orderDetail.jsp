<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <title>Chi tiết đơn hàng - HomeElectro</title>
        <style>
            /* ── Header ── */
            #site-header{background:#d0021b;position:sticky;top:0;z-index:999;box-shadow:0 2px 10px rgba(0,0,0,.25)}
            .hd-topbar{background:#a80115;padding:4px 0;font-size:12px;color:rgba(255,255,255,.9)}
            .hd-topbar-inner{display:flex;justify-content:space-between;align-items:center}
            .hd-main{padding:10px 0}
            .hd-main-inner{display:flex;align-items:center;gap:14px}
            .hd-logo{background:#fff;border-radius:8px;padding:6px 14px;font-weight:900;font-size:19px;color:#d0021b;letter-spacing:-.5px;flex-shrink:0;text-decoration:none}
            .hd-logo span{background:rgba(208,2,27,.12);border-radius:4px;padding:0 3px}
            .hd-search{flex:1;position:relative;min-width:0}
            .hd-search input{width:100%;padding:10px 48px 10px 16px;border-radius:8px;border:none;font-size:14px;font-family:inherit;outline:none}
            .hd-search button{position:absolute;right:0;top:0;bottom:0;width:44px;background:#111;border:none;border-radius:0 8px 8px 0;cursor:pointer;color:#fff;font-size:16px}
            .hd-icons{display:flex;gap:4px;flex-shrink:0}
            .hd-icon-btn{display:flex;flex-direction:column;align-items:center;gap:2px;color:#fff;padding:4px 10px;border-radius:6px;cursor:pointer;position:relative;white-space:nowrap;text-decoration:none}
            .hd-icon-btn:hover{background:rgba(255,255,255,.15)}
            .hd-icon-ico{font-size:20px;position:relative;line-height:1}
            .hd-icon-btn > span{font-size:11px;color:rgba(255,255,255,.9)}
            .hd-badge{position:absolute;top:-5px;right:-7px;background:#fff;color:#d0021b;font-size:10px;font-weight:800;border-radius:50%;width:16px;height:16px;display:flex;align-items:center;justify-content:center}
            .hd-account{position:relative}
            .hd-account-name{font-size:11px;color:rgba(255,255,255,.9);max-width:72px;overflow:hidden;text-overflow:ellipsis;white-space:nowrap}
            .hd-dropdown{display:none;position:absolute;top:calc(100% + 10px);right:0;background:#fff;border-radius:10px;box-shadow:0 8px 28px rgba(0,0,0,.18);min-width:190px;padding:6px 0;z-index:1000}
            .hd-account:hover .hd-dropdown{display:block}
            .hd-dropdown a{display:block;padding:10px 16px;font-size:13px;color:#333;text-decoration:none}
            .hd-dropdown a:hover{background:#f5f5f5;color:#d0021b}
            .hd-dropdown hr{border:none;border-top:1px solid #f0f0f0;margin:4px 0}
            .hd-catnav{background:rgba(0,0,0,.18);border-top:1px solid rgba(255,255,255,.1);overflow-x:auto;scrollbar-width:none}
            .hd-catnav::-webkit-scrollbar{display:none}
            .hd-catnav-inner{display:flex}
            .hd-catitem{padding:9px 15px;color:rgba(255,255,255,.9);font-size:13px;font-weight:500;white-space:nowrap;border-bottom:2px solid transparent;transition:all .15s;text-decoration:none;display:block}
            .hd-catitem:hover,.hd-catitem.on{color:#fff;border-bottom-color:#fff;background:rgba(255,255,255,.12)}

            /* ── Footer ── */
            #site-footer{background:#111;color:#fff;padding:40px 0 0;margin-top:20px}
            .footer-grid{display:grid;grid-template-columns:2fr 1fr 1fr 1fr;gap:36px;padding-bottom:32px}
            .footer-logo{background:#d0021b;border-radius:8px;padding:5px 14px;display:inline-block;font-weight:900;font-size:19px;color:#fff;margin-bottom:14px}
            .footer-about p{font-size:13px;color:#aaa;line-height:1.7;margin-bottom:14px}
            .footer-contact{display:flex;flex-direction:column;gap:6px;font-size:13px;color:#aaa}
            .footer-contact strong{color:#fff}
            .footer-col-title{font-size:14px;font-weight:700;color:#fff;margin-bottom:14px}
            .footer-grid > div a{display:block;font-size:13px;color:#aaa;margin-bottom:8px;text-decoration:none}
            .footer-grid > div a:hover{color:#fff}
            .footer-bottom{border-top:1px solid #2a2a2a;padding:16px 0;display:flex;justify-content:space-between;font-size:12px;color:#666;flex-wrap:wrap;gap:8px}

            /* ── Base ── */
            *{box-sizing:border-box;margin:0;padding:0}
            body{background:#f0f0f0;font-family:'Segoe UI',system-ui,sans-serif;color:#1a1a1a;font-size:14px}
            a{text-decoration:none;color:inherit}
            .cnt{max-width:1200px;margin:0 auto;padding:0 16px}

            /* ── Page header ── */
            .page-header{background:#d0021b;color:white;padding:20px 0;margin-bottom:30px}
            .page-header h1{font-size:28px}

            /* ── Order detail content ── */
            .order-detail-container{display:grid;grid-template-columns:1fr 1fr;gap:30px;margin-bottom:40px}
            .detail-section{background:white;padding:25px;border-radius:8px}
            .detail-section h3{font-size:16px;font-weight:700;color:#d0021b;margin-bottom:16px;padding-bottom:10px;border-bottom:2px solid #d0021b}

            /* ── Order info ── */
            .order-info-grid{display:grid;grid-template-columns:1fr 1fr;gap:16px}
            .info-item{display:flex;flex-direction:column}
            .info-label{font-size:12px;color:#888;font-weight:600;margin-bottom:4px}
            .info-value{font-size:14px;color:#333;font-weight:500}

            /* ── Status timeline ── */
            .status-timeline{display:flex;flex-direction:column;gap:12px}
            .timeline-item{display:flex;gap:12px;align-items:flex-start}
            .timeline-dot{width:12px;height:12px;background:#d0021b;border-radius:50%;margin-top:4px;flex-shrink:0}
            .timeline-item.inactive .timeline-dot{background:#ddd}
            .timeline-label{font-size:13px;color:#333}
            .timeline-item.inactive .timeline-label{color:#999}

            /* ── Products table ── */
            .products-table{width:100%;border-collapse:collapse;margin-top:16px}
            .products-table th{background:#f5f5f5;padding:12px;text-align:left;font-size:13px;font-weight:600;color:#333;border-bottom:2px solid #d0021b}
            .products-table td{padding:12px;border-bottom:1px solid #f0f0f0;font-size:13px}
            .products-table tr:hover td{background:#fff8f8}
            .products-table .product-name{font-weight:600;color:#333}
            .products-table .text-right{text-align:right}

            /* ── Summary ── */
            .order-summary{display:flex;flex-direction:column;gap:12px;margin-top:20px;padding-top:20px;border-top:1px solid #f0f0f0}
            .summary-row{display:flex;justify-content:space-between;align-items:center;font-size:14px}
            .summary-row.total{font-weight:700;font-size:16px;color:#d0021b;background:#fff8f8;padding:10px;border-radius:6px}
            .summary-label{color:#666}
            .summary-value{font-weight:600;color:#333}

            /* ── Status badges ── */
            .badge{display:inline-block;padding:6px 12px;border-radius:20px;font-size:12px;font-weight:600}
            .badge-pending{background:#fff3cd;color:#856404}
            .badge-confirmed{background:#cff4fc;color:#055160}
            .badge-shipping{background:#d1e7dd;color:#0a3622}
            .badge-completed{background:#d1fae5;color:#065f46}
            .badge-cancelled{background:#f8d7da;color:#842029}

            /* ── Buttons ── */
            .btn-back{display:inline-block;padding:12px 28px;background:#d0021b;color:#fff;border-radius:6px;font-weight:700;font-size:14px;margin-top:20px}
            .btn-back:hover{background:#a80115}

            @media(max-width:768px){
                .order-detail-container{grid-template-columns:1fr}
                .order-info-grid{grid-template-columns:1fr}
                .products-table th,.products-table td{padding:8px;font-size:12px}
            }
        </style>
    </head>
    <body>

        <%@ include file="/header.jsp" %>

        <div class="page-header">
            <div class="cnt">
                <h1>📦 Chi tiết đơn hàng #${order.id}</h1>
            </div>
        </div>

        <div class="cnt">
            <div class="order-detail-container">

                <!-- LEFT: Order Information -->
                <div class="detail-section">
                    <h3>📋 Thông tin đơn hàng</h3>

                    <div class="order-info-grid">
                        <div class="info-item">
                            <span class="info-label">Mã đơn hàng</span>
                            <span class="info-value">#${order.id}</span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Ngày đặt</span>
                            <span class="info-value"><fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy HH:mm"/></span>
                        </div>
                    </div>

                    <hr style="border:none;border-top:1px solid #f0f0f0;margin:20px 0;">

                    <h3>👤 Thông tin người nhận</h3>
                    <div class="order-info-grid">
                        <div class="info-item">
                            <span class="info-label">Họ tên</span>
                            <span class="info-value">${order.receiverName}</span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Số điện thoại</span>
                            <span class="info-value">${order.phoneReceiver}</span>
                        </div>
                    </div>
                    <div class="info-item" style="margin-top:12px;">
                        <span class="info-label">Địa chỉ giao hàng</span>
                        <span class="info-value">${order.shippingAddress}</span>
                    </div>

                    <hr style="border:none;border-top:1px solid #f0f0f0;margin:20px 0;">

                    <h3>💳 Thông tin thanh toán</h3>
                    <div class="order-info-grid">
                        <div class="info-item">
                            <span class="info-label">Phương thức</span>
                            <span class="info-value">${order.paymentMethod}</span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Trạng thái</span>
                            <span class="info-value">
                                <c:choose>
                                    <c:when test="${order.paymentStatus == 'Paid'}">
                                        <span class="badge badge-completed">✅ Đã thanh toán</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge badge-pending">⏳ Chưa thanh toán</span>
                                    </c:otherwise>
                                </c:choose>
                            </span>
                        </div>
                    </div>

                    <c:if test="${not empty order.note}">
                        <div class="info-item" style="margin-top:12px;">
                            <span class="info-label">Ghi chú</span>
                            <span class="info-value">${order.note}</span>
                        </div>
                    </c:if>
                </div>

                <!-- RIGHT: Status Timeline -->
                <div class="detail-section">
                    <h3>🚀 Trạng thái đơn hàng</h3>

                    <div class="status-timeline">
                        <div class="timeline-item ${order.status == 'Pending' || order.status == 'Confirmed' || order.status == 'Shipping' || order.status == 'Completed' ? '' : 'inactive'}">
                            <div class="timeline-dot"></div>
                            <div class="timeline-label">⏳ Chờ xác nhận</div>
                        </div>
                        <div class="timeline-item ${order.status == 'Confirmed' || order.status == 'Shipping' || order.status == 'Completed' ? '' : 'inactive'}">
                            <div class="timeline-dot"></div>
                            <div class="timeline-label">✅ Đã xác nhận</div>
                        </div>
                        <div class="timeline-item ${order.status == 'Shipping' || order.status == 'Completed' ? '' : 'inactive'}">
                            <div class="timeline-dot"></div>
                            <div class="timeline-label">🚚 Đang giao hàng</div>
                        </div>
                        <div class="timeline-item ${order.status == 'Completed' ? '' : 'inactive'}">
                            <div class="timeline-dot"></div>
                            <div class="timeline-label">🎉 Hoàn thành</div>
                        </div>
                        <c:if test="${order.status == 'Cancelled'}">
                            <div class="timeline-item">
                                <div class="timeline-dot" style="background:#f8d7da;"></div>
                                <div class="timeline-label" style="color:#842029;">❌ Đã hủy</div>
                            </div>
                        </c:if>
                    </div>

                    <div style="margin-top:20px;padding:16px;background:#f9f9f9;border-radius:8px;border-left:4px solid #d0021b;">
                        <div style="font-size:13px;color:#666;margin-bottom:6px;">Trạng thái hiện tại:</div>
                        <c:choose>
                            <c:when test="${order.status == 'Pending'}">
                                <span class="badge badge-pending" style="font-size:13px;">⏳ Chờ xác nhận</span>
                            </c:when>
                            <c:when test="${order.status == 'Confirmed'}">
                                <span class="badge badge-confirmed" style="font-size:13px;">✅ Đã xác nhận</span>
                            </c:when>
                            <c:when test="${order.status == 'Shipping'}">
                                <span class="badge badge-shipping" style="font-size:13px;">🚚 Đang giao</span>
                            </c:when>
                            <c:when test="${order.status == 'Completed'}">
                                <span class="badge badge-completed" style="font-size:13px;">🎉 Hoàn thành</span>
                            </c:when>
                            <c:when test="${order.status == 'Cancelled'}">
                                <span class="badge badge-cancelled" style="font-size:13px;">❌ Đã hủy</span>
                            </c:when>
                            <c:otherwise>
                                <span class="badge badge-pending" style="font-size:13px;">${order.status}</span>
                            </c:otherwise>
                        </c:choose>
                    </div>

                    <c:if test="${not empty order.updatedDate}">
                        <div style="margin-top:16px;font-size:12px;color:#888;">
                            Cập nhật lần cuối: <fmt:formatDate value="${order.updatedDate}" pattern="dd/MM/yyyy HH:mm"/>
                        </div>
                    </c:if>
                </div>

            </div>

            <!-- PRODUCTS SECTION -->
            <div class="detail-section" style="margin-bottom:40px;">
                <h3>📦 Sản phẩm trong đơn hàng</h3>

                <table class="products-table">
                    <thead>
                        <tr>
                            <th>Sản phẩm</th>
                            <th class="text-right">Đơn giá</th>
                            <th class="text-right">Số lượng</th>
                            <th class="text-right">Giảm giá</th>
                            <th class="text-right">Thành tiền</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="i" begin="0" end="${orderDetails.size() - 1}">
                            <c:set var="detail" value="${orderDetails[i]}"/>
                            <c:set var="product" value="${products[i]}"/>
                            <tr>
                                <td>
                                    <div class="product-name">${product.name}</div>
                                </td>
                                <td class="text-right">
                                    <fmt:formatNumber value="${detail.price}" type="number" groupingUsed="true"/>đ
                                </td>
                                <td class="text-right">${detail.quantity}</td>
                                <td class="text-right">
                                    <c:choose>
                                        <c:when test="${detail.discount > 0}">
                                            -<fmt:formatNumber value="${detail.discount}" type="number" groupingUsed="true"/>đ
                                        </c:when>
                                        <c:otherwise>
                                            0đ
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td class="text-right">
                                    <strong>
                                        <fmt:formatNumber value="${(detail.price * detail.quantity) - detail.discount}" type="number" groupingUsed="true"/>đ
                                    </strong>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>

                <!-- Summary -->
                <div class="order-summary">
                    <div class="summary-row">
                        <span class="summary-label">Tổng tiền hàng:</span>
                        <span class="summary-value">
                            <fmt:formatNumber value="${order.totalAmount + order.discountAmount}" type="number" groupingUsed="true"/>đ
                        </span>
                    </div>
                    <div class="summary-row">
                        <span class="summary-label">Giảm giá:</span>
                        <span class="summary-value">-<fmt:formatNumber value="${order.discountAmount}" type="number" groupingUsed="true"/>đ</span>
                    </div>
                    <div class="summary-row total">
                        <span class="summary-label">Tổng cộng:</span>
                        <span class="summary-value">
                            <fmt:formatNumber value="${order.totalAmount}" type="number" groupingUsed="true"/>đ
                        </span>
                    </div>
                </div>
            </div>

            <a href="${pageContext.request.contextPath}/orders" class="btn-back">← Quay lại danh sách đơn hàng</a>
        </div>

        <%@ include file="/footer.jsp" %>

    </body>
</html>