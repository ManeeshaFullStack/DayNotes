<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<fmt:formatDate value="${entry.date}" pattern="dd-MM-yyyy" var="formattedDate"/>


<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Entry view Page</title>

    <link
      rel="stylesheet"
      href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
    />
  </head>

  <body class="bg-light">
    <section class="container py-5">
		<jsp:include page="/WEB-INF/jsp/common/header.jsp"/>
      <div>
        <fieldset class="p-4 shadow rounded bg-white">
          <legend class="w-auto px-3">
            <h1 class="text-center mb-3">View Entry Here</h1>
            <hr width="100%" />
          </legend>

          <div class="row justify-content-center align-items-center">
            <!-- LEFT IMAGE -->
            <div class="col-md-6 mb-4 text-center">
              <img
                class="img-fluid rounded shadow d-block mx-auto"
                src="/images/dairyLogin.jpg"
                alt="Register Image"
                style="max-width: 250px"
              />
            </div>

            <!-- RIGHT FORM -->
            <div class="col-md-6">
				
              <form  class="p-3">
				
                <div class="mb-3">
					
                  <label for="date" class="form-label"><b>Date: </b></label>
				  <input
				      
				      class="form-control"
				      value="${formattedDate}"
				      readonly
				  />
                </div>

                <div class="mb-3">
                  <label for="description" class="form-label" ><b>Description: </b></label>
				  <textarea
				      rows="5"
				      class="form-control"
				      readonly>${entry.description}</textarea>
                </div>
				<p class="mt-3">
				                  Click here to see the list
				                  <a href="/entriesList">Entries You Added</a>
				                </p>
				
              </form>
			  
			  
			  
            </div>
          </div>
		  
		  
		  
        </fieldset>
      </div>
    </section>
  </body>
</html>
