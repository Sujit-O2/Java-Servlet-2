document.addEventListener("DOMContentLoaded", function () {
    let slides = document.querySelectorAll(".patientReview");
    let cards = document.querySelectorAll(".card");
    let closeBtn = document.getElementById("closeBtn");
    let detailPopup = document.querySelector(".detail");
    let contentBox = document.querySelector(".content");
    let readMoreButtons = document.querySelectorAll(".read-more");
    let connectBtn = document.getElementById("connectBtn");
    let barIcon = document.getElementById("bar");
    let navList = document.querySelector("nav ul");

    let count = 0;
    let slideInterval;

    // ✅ Mobile Menu Toggle
    if (barIcon && navList) {
        barIcon.addEventListener("click", function () {
            navList.classList.toggle("active");
        });
    }

    // ✅ Ensure slides exist before executing carousel logic
    if (slides.length > 0) {
        slides.forEach((slide, index) => {
            slide.style.transform = `translateX(${index * 100}%)`;
        });

        function startSlideShow() {
            slideInterval = setInterval(() => {
                count = (count + 1) % slides.length;
                slides.forEach((curVal) => {
                    curVal.style.transform = `translateX(-${count * 100}%)`;
                    curVal.style.transition = "transform 0.5s ease-in-out";
                });
            }, 2000);
        }

        startSlideShow();

        slides.forEach((slide) => {
            slide.addEventListener("mouseenter", function () {
                clearInterval(slideInterval);
            });
            slide.addEventListener("mouseleave", function () {
                startSlideShow();
            });
        });
    }

    // ✅ Card Click Event to Show Detail Section
    if (cards.length > 0 && detailPopup && contentBox) {
        cards.forEach((card) => {
            card.addEventListener("click", function () {
                let imgElement = card.querySelector("img");
                let imgSrc = imgElement ? imgElement.src : "";

                detailPopup.style.display = "flex";
                contentBox.innerHTML = `
                    <img src="${imgSrc}" alt="Doctor">
                    <div class="contentText">
                        <h1>${card.querySelector("p") ? card.querySelector("p").innerText : "Unknown"}</h1>
                        <p>${card.querySelectorAll("p")[1] ? card.querySelectorAll("p")[1].innerText : "No details available."}</p>
                    </div>
                `;
            });
        });
    }

    // ✅ Close Button Event
    if (closeBtn) {
        closeBtn.addEventListener("click", function () {
            if (detailPopup) {
                detailPopup.style.display = "none";
            }
        });
    }

    // ✅ Read More Toggle
    if (readMoreButtons.length > 0) {
        readMoreButtons.forEach((button) => {
            button.addEventListener("click", function () {
                button.parentNode.classList.toggle("open");
                button.innerText = button.parentNode.classList.contains("open") ? "Read Less" : "Read More";
            });
        });
    }

    // ✅ Connect Button Click Event (Redirects to login.jsp)
    if (connectBtn) {
        connectBtn.addEventListener("click", function () {
            window.location.href = "login.jsp";
        });
    } else {
        console.warn("⚠ connectBtn not found. Ensure the button exists in the DOM.");
    }
});
