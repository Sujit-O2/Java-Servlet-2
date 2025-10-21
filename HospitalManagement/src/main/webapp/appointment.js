
document.addEventListener("DOMContentLoaded", function () {
    var popup = document.getElementById("popup");
    var container = document.getElementById("booking-container");
    var form = document.getElementById("appointment-form");
    var formInputs = document.querySelectorAll("#appointment-form input");
  
    // Function to pause animation
    function pauseAnimation() {
      container.classList.add("paused");
      popup.classList.add("paused");
    }
  
    // Function to resume animation
    function resumeAnimation() {
      container.classList.remove("paused");
      popup.classList.remove("paused");
    }
  
    // Event listener for mouse entering the container
    container.addEventListener("mouseenter", function () {
      pauseAnimation();
    });
  
    // Event listener for mouse leaving the container
    container.addEventListener("mouseleave", function () {
      resumeAnimation();
    });
  
    // Submit form event listener
    form.addEventListener("submit", function (event) {
      event.preventDefault();
      // Pause animation while form is being submitted
      pauseAnimation();
      // Simulate form submission (replace with actual implementation)
      setTimeout(function () {
        // Show success message
        var messageDiv = document.getElementById("message");
        messageDiv.innerHTML = "Appointment booked successfully!";
        messageDiv.style.color = "green";
        // Clear form fields
        form.reset();
        // Resume animation after form submission is complete
        resumeAnimation();
      }, 1000); // Simulate server response time
    });
    // Pause animation when any form input is focused
    formInputs.forEach(function (input) {
      input.addEventListener("focus", pauseAnimation);
      input.addEventListener("blur", resumeAnimation);
    });
  });
  
  document.addEventListener("DOMContentLoaded", function () {
      var form = document.getElementById("appointment-form");
      var messageDiv = document.getElementById("message-container");
      var detailsDiv = document.getElementById("appointment-details");

      form.addEventListener("submit", function (event) {
          event.preventDefault(); // Prevent default form submission

          var formData = new FormData(form);

          fetch("StoreAppointment", { // Calls StoreAppointment servlet
              method: "POST",
              body: formData
          })
          .then(response => response.json()) // Expecting JSON response
          .then(data => {
              if (data.status === "success") {
                  messageDiv.innerHTML = `<p style="color:green;">Appointment booked successfully! Your Appointment ID: ${data.appointmentId}</p>`;

                  // Display user details on the page
                  detailsDiv.innerHTML = `
                      <h3>Appointment Details</h3>
                      <p><strong>Name:</strong> ${data.name}</p>
                      <p><strong>Email:</strong> ${data.email}</p>
                      <p><strong>Reason:</strong> ${data.reason}</p>
                      <p><strong>Date:</strong> ${data.date}</p>
                      <p><strong>Time:</strong> ${data.time}</p>
                  `;

                  form.reset(); // Reset form after successful submission
              } else {
                  messageDiv.innerHTML = `<p style="color:red;">${data.message}</p>`;
              }
          })
          .catch(error => {
              console.error("Error:", error);
              messageDiv.innerHTML = "<p style='color:red;'>Error booking appointment!</p>";
          });
      });
  });
