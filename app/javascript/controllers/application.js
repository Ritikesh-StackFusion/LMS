import { Application } from "@hotwired/stimulus"

const application = Application.start()

// Configure Stimulus development experience
application.debug = false
window.Stimulus   = application

export { application }



  document.addEventListener("turbo:load", function () {
    // Flash auto-hide
    const flash = document.getElementById("flash-message");
    if (flash) {
      setTimeout(() => {
        flash.style.transition = "opacity 0.5s";
        flash.style.opacity = 0;
        setTimeout(() => flash.remove(), 500);
      }, 1000);
    }
  });
