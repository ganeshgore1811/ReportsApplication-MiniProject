<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Reports Application</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
    body {
        background-color: #f8f9fa;
    }
    .card {
        border-radius: 12px;
        box-shadow: 0 4px 8px rgba(0,0,0,0.1);
    }
    .table th {
        background-color: #0d6efd;
        color: white;
        text-align: center;
    }
    .table td {
        vertical-align: middle;
    }
    .btn-custom {
        border-radius: 20px;
        padding: 6px 18px;
    }
    .export-links a {
        margin-right: 12px;
        font-weight: 500;
        text-decoration: none;
    }
    .export-links a:hover {
        text-decoration: underline;
    }
</style>
</head>
<body>

<div class="container mt-4">
    <div class="card p-4">
        <h2 class="text-center text-primary mb-4">📊 Reports Application</h2>

        <!-- Search Form -->
        <form:form action="/searchData" modelAttribute="search" method="POST">
            <div class="row g-3">
                <div class="col-md-4">
                    <label class="form-label">Plan Name</label>
                    <form:select path="planName" class="form-select">
                        <form:option value="">-Select-</form:option>
                        <form:options items="${names}" />
                    </form:select>
                </div>

                <div class="col-md-4">
                    <label class="form-label">Plan Status</label>
                    <form:select path="planStatus" class="form-select">
                        <form:option value="">-Select-</form:option>
                        <form:options items="${status}" />
                    </form:select>
                </div>

                <div class="col-md-4">
                    <label class="form-label">Gender</label>
                    <form:select path="gender" class="form-select">
                        <form:option value="">-Select-</form:option>
                        <form:option value="Male">Male</form:option>
                        <form:option value="Fe-Male">Fe-Male</form:option>
                    </form:select>
                </div>

                <div class="col-md-6">
                    <label class="form-label">Start Date</label>
                    <form:input path="startDate" type="date" class="form-control" />
                </div>

                <div class="col-md-6">
                    <label class="form-label">End Date</label>
                    <form:input path="endDate" type="date" class="form-control" />
                </div>
            </div>

            <div class="d-flex justify-content-end mt-3">
                <a href="/" class="btn btn-secondary btn-custom me-2">🔄 Reset</a>
                <input type="submit" value="🔍 Search" class="btn btn-primary btn-custom" />
            </div>
        </form:form>
    </div>

    <!-- Results Table -->
    <div class="card mt-4 p-3">
        <h5 class="text-center text-secondary mb-3">Search Results</h5>
        <div class="table-responsive">
            <table class="table table-striped table-hover align-middle text-center">
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Holder Name</th>
                        <th>Gender</th>
                        <th>Plan Name</th>
                        <th>Plan Status</th>
                        <th>Start Date</th>
                        <th>End Date</th>
                        <th>Benefit Amt</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${plans}" var="plan" varStatus="index">
                        <tr>
                            <td>${index.count}</td>
                            <td>${plan.citizenName}</td>
                            <td>${plan.gender}</td>
                            <td>${plan.planName}</td>
                            <td>
                                <span class="badge ${plan.planStatus eq 'Active' ? 'bg-success' : 'bg-danger'}">
                                    ${plan.planStatus}
                                </span>
                            </td>
                            <td>${plan.planStartDate}</td>
                            <td>${plan.planEndDate}</td>
                            <td><b>₹ ${plan.benefitAmt}</b></td>
                        </tr>
                    </c:forEach>

                    <c:if test="${empty plans}">
                        <tr>
                            <td colspan="8" class="text-center text-danger fw-bold">🚫 No Records Found</td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>

    <!-- Export Links -->
    <div class="card mt-4 p-3 text-center export-links">
        <span class="fw-bold">⬇️ Export :</span>
        <a href="/excel" class="text-success">Excel</a>
        <a href="/pdf" class="text-danger">PDF</a>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
