document.addEventListener("DOMContentLoaded", function () {
    var popup = document.getElementById("popup");
    var container = document.getElementById("booking-container");
    var form = document.getElementById("appointment-form");
    var formInputs = document.querySelectorAll("#appointment-form input");
    var messageDiv = document.getElementById("message-container");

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
        
        var formData = new FormData(form);

        // Send form data to the server
        fetch("storeAppointment", {
            method: "POST",
            body: formData
        })
        .then(response => response.json())  // Expecting JSON response
        .then(data => {
            if (data.status === "success") {
                // Success message
                messageDiv.innerHTML = `<p style="color:green;">Appointment booked successfully! Your Appointment ID: ${data.appointmentId}</p>`;
                form.reset(); // Reset the form after successful submission
            } else {
                // Error message
                messageDiv.innerHTML = `<p style="color:red;">${data.message}</p>`;
            }
        })
        .catch(error => {
            console.error("Error:", error);
            messageDiv.innerHTML = "<p style='color:red;'>Error booking appointment!</p>";
        })
        .finally(() => {
            // Resume animation after form submission is complete
            resumeAnimation();
        });
    });
});
