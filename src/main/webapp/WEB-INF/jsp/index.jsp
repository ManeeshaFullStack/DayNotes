<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>DayNotes - Your Personal Digital Diary</title>
    <!-- Bootstrap CSS -->
    <link
      href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
      rel="stylesheet"
    />
	
	<link rel = "stylesheet" href="/css/index.css">
	
   
  </head>
  <body>
    <!-- Hero Section -->
    <section class="hero">
      <div class="container">
        <h1>DayNotes</h1>
        <p>
          Your personal digital diary to save, update, and manage your daily
          thoughts and memories effortlessly.
        </p>
        <a href="/login" class="btn btn-primary me-3">Login</a>
        <a href="/register" class="btn btn-secondary">Register</a>
      </div>
    </section>

    <!-- Features Section -->
    <section class="features">
      <div class="container">
        <h2 class="text-center mb-5">Why Choose DayNotes?</h2>
        <div class="row g-4">
          <div class="col-md-4">
            <div class="card feature-card text-center h-100">
              <div class="card-body">
                <h5 class="card-title">Daily Diary</h5>
                <p class="card-text">
                  Write down your thoughts, experiences, and memories every day
                  in a secure and organized digital diary.
                </p>
              </div>
            </div>
          </div>
          <div class="col-md-4">
            <div class="card feature-card text-center h-100">
              <div class="card-body">
                <h5 class="card-title">Manage Easily</h5>
                <p class="card-text">
                  Save, update, and delete entries effortlessly. Keep track of
                  everything you do without using paper.
                </p>
              </div>
            </div>
          </div>
          <div class="col-md-4">
            <div class="card feature-card text-center h-100">
              <div class="card-body">
                <h5 class="card-title">View Your Memories</h5>
                <p class="card-text">
                  Browse through your daily notes anytime. Relive your past
                  moments and stay organized in one place.
                </p>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- Call to Action Section -->
    <section class="cta-section">
      <div class="container">
        <h3>Start Your Digital Diary Journey Today!</h3>
        <p>
          Sign up now to experience a smarter way to keep track of your daily
          life.
        </p>
        <a href="/login" class="btn btn-primary me-3">Login</a>
        <a href="/register" class="btn btn-secondary">Register</a>
      </div>
    </section>

    <!-- Footer -->
    <footer>
      <div class="container">
        <p>&copy; 2025 DayNotes. All rights reserved.</p>
        <p>
          <a href="/login">Login</a> |
          <a href="/register">Register</a>
        </p>
      </div>
    </footer>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
  </body>
</html>

