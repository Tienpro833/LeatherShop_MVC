<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="includes/header.jsp" %>

<div class="card">
    <h3>Trang kiểm tra giao diện chung (Buổi 2)</h3>
    <p style="margin-bottom: 14px;">
        Kiểm tra: thanh menu thay đổi theo trạng thái đăng nhập, dòng Welcome, các nút và 4 ảnh sản phẩm.
    </p>
    <div style="display: flex; flex-wrap: wrap; gap: 14px; margin-bottom: 16px;">
        <img src="images/giay-oxford.jpg" alt="Giày Oxford" style="width: 220px; height: 160px; object-fit: cover; border-radius: 6px;">
        <img src="images/tui-cong-so.jpg" alt="Túi công sở" style="width: 220px; height: 160px; object-fit: cover; border-radius: 6px;">
        <img src="images/vi-da-nam.jpg" alt="Ví da nam" style="width: 220px; height: 160px; object-fit: cover; border-radius: 6px;">
        <img src="images/that-lung.jpg" alt="Thắt lưng" style="width: 220px; height: 160px; object-fit: cover; border-radius: 6px;">
    </div>
    <div style="display: flex; flex-wrap: wrap; gap: 8px;">
        <a class="btn" href="#">btn</a>
        <a class="btn btn-outline" href="#">btn-outline</a>
        <a class="btn btn-success" href="#">btn-success</a>
        <a class="btn btn-danger" href="#">btn-danger</a>
        <a class="btn btn-warning" href="#">btn-warning</a>
    </div>
</div>

<table class="data-table">
    <thead><tr><th>Cột 1</th><th>Cột 2</th><th>Cột 3</th></tr></thead>
    <tbody>
        <tr><td>Dữ liệu A</td><td>Dữ liệu B</td><td>Dữ liệu C</td></tr>
        <tr><td>Dữ liệu D</td><td>Dữ liệu E</td><td>Dữ liệu F</td></tr>
    </tbody>
</table>

<%@ include file="includes/footer.jsp" %>
