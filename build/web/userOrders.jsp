<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <title>Đơn hàng của tôi - HomeElectro</title>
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

            /* ── Layout ── */
            .profile-container{display:grid;grid-template-columns:260px 1fr;gap:20px;margin-bottom:40px}

            /* ── Sidebar ── */
            .sidebar{background:white;padding:20px;border-radius:8px;height:fit-content}
            .sidebar h3{margin-bottom:15px;border-bottom:2px solid #d0021b;padding-bottom:10px}
            .sidebar a{display:block;padding:12px 0;text-decoration:none;color:#333;border-bottom:1px solid #eee}
            .sidebar a:hover,.sidebar a.active{color:#d0021b;font-weight:700}

            /* ── Orders content ── */
            .orders-content{background:white;padding:30px;border-radius:8px}
            .orders-content h2{margin-bottom:20px;color:#d0021b;font-size:20px}

            /* ── Table ── */
            .orders-table{width:100%;border-collapse:collapse}
            .orders-table th{background:#d0021b;color:#fff;padding:12px 14px;text-align:left;font-size:13px;font-weight:600}
            .orders-table th:first-child{border-radius:6px 0 0 0}
            .orders-table th:last-child{border-radius:0 6px 0 0}
            .orders-table td{padding:12px 14px;border-bottom:1px solid #f0f0f0;font-size:13px;vertical-align:middle}
            .orders-table tr:hover td{background:#fff8f8}
            .orders-table tr:last-child td{border-bottom:none}

            /* ── Status badges ── */
            .badge{display:inline-block;padding:4px 10px;border-radius:20px;font-size:12px;font-weight:600}
            .badge-pending{background:#fff3cd;color:#856404}
            .badge-confirmed{background:#cff4fc;color:#055160}
            .badge-shipping{background:#d1e7dd;color:#0a3622}
            .badge-completed{background:#d1fae5;color:#065f46}
            .badge-cancelled{background:#f8d7da;color:#842029}

            /* ── Empty state ── */
            .empty-orders{text-align:center;padding:60px 20px;color:#aaa}
            .empty-orders .empty-icon{font-size:56px;margin-bottom:16px}
            .empty-orders p{font-size:15px;margin-bottom:20px}
            .btn-shop{display:inline-block;padding:12px 28px;background:#d0021b;color:#fff;border-radius:6px;font-weight:700;font-size:14px}
            .btn-shop:hover{background:#a80115}

            /* ── Detail button ── */
            .btn-detail{display:inline-block;padding:6px 14px;background:#d0021b;color:#fff;border-radius:5px;font-size:12px;font-weight:600}
            .btn-detail:hover{background:#a80115}

            @media(max-width:768px){
                .profile-container{grid-template-columns:1fr}
                .sidebar{display:none}
                .orders-table th,.orders-table td{padding:8px 10px;font-size:12px}
            }
        </style>
    </head>
    <body>

        <%@ include file="/header.jsp" %>

        <div class="page-header">
            <div class="cnt">
                <h1>📦 Đơn hàng của tôi</h1>
            </div>
        </div>

        <div class="cnt">
            <div class="profile-container">

                <!-- SIDEBAR -->
                <aside class="sidebar">
                    <h3>📋 Menu</h3>
                    <a href="${pageContext.request.contextPath}/profile">👤 Hồ sơ</a>
                    <a href="${pageContext.request.contextPath}/profile?tab=addresses">📍 Địa chỉ</a>
                    <a href="${pageContext.request.contextPath}/orders" class="active">📦 Đơn hàng</a>
                    <a href="${pageContext.request.contextPath}/wishlist">❤️ Yêu thích</a>
                    <a href="${pageContext.request.contextPath}/logout">🚪 Đăng xuất</a>
                </aside>

                <!-- ORDERS CONTENT -->
                <section class="orders-content">
                    <h2>Lịch sử đơn hàng</h2>

                    <c:choose>
                        <c:when test="${empty orders}">
                            <div class="empty-orders">
                                <div class="empty-icon">📭</div>
                                <p>Bạn chưa có đơn hàng nào.</p>
                                <a href="${pageContext.request.contextPath}/products" class="btn-shop">🛍️ Mua sắm ngay</a>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <table class="orders-table">
                                <thead>
                                    <tr>
                                        <th>#</th>
                                        <th>Ngày đặt</th>
                                        <th>Người nhận</th>
                                        <th>SĐT</th>
                                        <th>Tổng tiền</th>
                                        <th>Thanh toán</th>
                                        <th>Trạng thái</th>
                                        <th>Chi tiết</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="o" items="${orders}">
                                        <tr>
                                            <td><strong>#${o.id}</strong></td>
                                            <td>${o.orderDate}</td>
                                            <td>${o.receiverName}</td>
                                            <td>${o.phoneReceiver}</td>
                                            <td>
                                                <strong>
                                                    <fmt:formatNumber value="${o.totalAmount}" type="number" groupingUsed="true"/>đ
                                                </strong>
                                            </td>
                                            <td>${o.paymentMethod}</td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${o.status == 'Pending'}">
                                                        <span class="badge badge-pending">⏳ Chờ xác nhận</span>
                                                    </c:when>
                                                    <c:when test="${o.status == 'Confirmed'}">
                                                        <span class="badge badge-confirmed">✅ Đã xác nhận</span>
                                                    </c:when>
                                                    <c:when test="${o.status == 'Shipping'}">
                                                        <span class="badge badge-shipping">🚚 Đang giao</span>
                                                    </c:when>
                                                    <c:when test="${o.status == 'Completed'}">
                                                        <span class="badge badge-completed">🎉 Hoàn thành</span>
                                                    </c:when>
                                                    <c:when test="${o.status == 'Cancelled'}">
                                                        <span class="badge badge-cancelled">❌ Đã hủy</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="badge badge-pending">${o.status}</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td>
                                                <a class="btn-detail"
                                                   href="${pageContext.request.contextPath}/orderDetail?id=${o.id}">
                                                    Xem
                                                </a>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </c:otherwise>
                    </c:choose>
                </section>

            </div>
        </div>

        <%@ include file="/footer.jsp" %>

    </body>
</html>
