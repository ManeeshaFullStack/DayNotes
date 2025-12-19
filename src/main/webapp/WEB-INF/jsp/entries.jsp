<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>


      <!DOCTYPE html>
      <html lang="en">
        <head>
          <meta charset="UTF-8" />
          <meta
            name="viewport"
            content="width=device-width, initial-scale=1.0"
          />
          <title>Entries list Page</title>

          <link
            rel="stylesheet"
            href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
          />

          <link rel = "stylesheet" href="/css/home.css">
        </head>

        <body class="bg-light">
          <section class="container py-5">
			<jsp:include page="/WEB-INF/jsp/common/header.jsp"/>
			<!-- Table Section -->
			<div class="table-container">
				<a href="/addEntry"> <button
				                  class="bg-primary text-white rounded px-3 py-1 logout-btn" >
				                  Add Entry
				               </button>
				 </a> 
				 <table class="table table-bordered">
			    <thead>
			      <tr>
			        <th>Date</th>
			        <th colspan="3">Entry Of The Day</th>
			      </tr>
			    </thead>

				<tbody>

				    <!-- If no entries -->
				    <c:if test="${empty entries}">
				        <tr>
				            <td colspan="4" class="text-center text-muted">
				                Don't have entries yet
				            </td>
				        </tr>
				    </c:if>

				    <!-- If entries exist -->
				    <c:if test="${not empty entries}">
				        <c:forEach var="entry" items="${entries}">
				            <tr>
								<td>
								    <fmt:formatDate value="${entry.date}" pattern="dd-MM-yyyy" />
								</td>


				                <td>
				                    <a href="/viewEntry?id=${entry.id}">
				                        <button class="bg-primary text-white rounded px-1 py-1 logout-btn">
				                            View entry
				                        </button>
				                    </a>
				                </td>

				                <td>
				                    <a href="/editEntry?id=${entry.id}">
				                        <button class="bg-success text-white rounded px-1 py-1 logout-btn">
				                            Update entry
				                        </button>
				                    </a>
				                </td>

				                <td>
				                    <a href="/deleteEntry?id=${entry.id}">
				                        <button class="bg-danger text-white rounded px-1 py-1 logout-btn">
				                            Delete entry
				                        </button>
				                    </a>
				                </td>
				            </tr>
				        </c:forEach>
				    </c:if>

				</tbody>

			  </table>
			</div>


          </section>
        </body>
      </html>
   

