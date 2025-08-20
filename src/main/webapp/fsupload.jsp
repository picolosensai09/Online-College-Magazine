<!DOCTYPE html>
<html lang="en">
  <head>
    <title>College Magazine</title>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    
    <link href="https://fonts.googleapis.com/css?family=Nunito+Sans:200,300,400,600,700,800,900&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <link rel="stylesheet" href="css/style.css">
    
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script>
      $(document).ready(function() {
          $("form").submit(function(event) {
              if ($("input[name='name']").val().trim() === "" || $("textarea[name='description']").val().trim() === "" || $("input[name='mfile']").val().trim() === "") {
                  alert("Please fill in all fields before uploading!");
                  return false; // Stop form submission
              }
              alert("Form is being submitted!"); // Debugging
          });
      });
    </script>
  </head>
  <body>
    
	  <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
	    <div class="container">
	      <a class="navbar-brand" href="facstuhome.jsp"><%=session.getAttribute("hrole")%></a>
	      <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#ftco-nav" aria-controls="ftco-nav" aria-expanded="false" aria-label="Toggle navigation">
	        <span class="navbar-toggler-icon"></span>
	      </button>
	      <div class="collapse navbar-collapse" id="ftco-nav">
	        <ul class="navbar-nav ml-auto">
	          <li class="nav-item"><a href="facstuhome.jsp" class="nav-link">Home</a></li>
	          <li class="nav-item active"><a href="fsupload.jsp" class="nav-link">Upload Posts</a></li>
	          <li class="nav-item"><a href="fsviewpost.jsp" class="nav-link">View Posts</a></li>
	          <li class="nav-item"><a href="index.jsp" class="nav-link">Logout</a></li>
	        </ul>
	      </div>
	    </div>
	  </nav>

    <section class="container mt-5">
        <div class="row">
          <div class="col-md-6">
            <h2 class="h3">Upload Magazine</h2>
            <form action="fsupload1.jsp" method="post" enctype="multipart/form-data" class="bg-light p-4">
              <div class="form-group">
                <input type="text" name="name" class="form-control" placeholder="Magazine Name">
              </div>
              <div class="form-group">
                <textarea name="description" class="form-control" placeholder="Description"></textarea>
              </div>
              <div class="form-group">
                <input type="file" name="mfile" class="form-control">
              </div>
              <div class="form-group">
                <input type="submit" value="Upload" class="btn btn-primary">
              </div>
            </form>
          </div>

          <div class="col-md-6">
            <img src="images/upmag.png" alt="Upload Magazine" class="img-fluid">
          </div>
        </div>
    </section>

    <footer class="text-center mt-5 bg-dark text-white py-3">
        <p>Copyright &copy; <script>document.write(new Date().getFullYear());</script> All rights reserved. Online College Magazine</p>
    </footer>

    <script src="js/bootstrap.bundle.min.js"></script>

  </body>
</html>
