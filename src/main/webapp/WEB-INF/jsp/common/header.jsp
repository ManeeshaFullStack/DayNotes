<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<div class="d-flex justify-content-between align-items-center mb-4">
  <h3 class="h4">Welcome <strong>${user.userName}</strong></h3>

  <a href="/logout">
    <button
      class="bg-danger text-white rounded px-3 py-1 logout-btn"
    >
      Sign Out
    </button>
  </a>
</div>

   

