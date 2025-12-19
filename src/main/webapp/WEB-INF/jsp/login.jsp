<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>login Page</title>

    <link
      rel="stylesheet"
      href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
    />
  </head>

  <body class="bg-light">
    <section class="container py-5">
      <div>
        <fieldset class="p-4 shadow rounded bg-white">
          <legend class="w-auto px-3">
            <h1 class="text-center mb-3">Login Here</h1>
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
				
              <form action="/authenticate" method="post" class="p-3">
				
                <div class="mb-3">
                  <label for="userName: " class="form-label"><b>User Name</b></label>
                  <input
                    type="text"
                    id="userName"
                    name="userName"
                    class="form-control"
                    placeholder="Enter your name"
                    required
                  />
                </div>

                <div class="mb-3">
                  <label for="password" class="form-label" ><b>Password: </b></label>
                  <input
                    type="password"
                    id="password"
                    name="password"
                    class="form-control"
                    placeholder="Enter your password"
                    required
                  />
                </div>

                <button type="submit" class="btn btn-primary w-100 py-2">
                 Login
                </button>

                <p class="mt-3">
                  Don't have an account?
                  <a href="/register">Register here</a>
                </p>
				
              </form>
			  
			  
			  
            </div>
          </div>
		  
		  
		  
        </fieldset>
      </div>
    </section>
  </body>
</html>
