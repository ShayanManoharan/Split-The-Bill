document.addEventListener("DOMContentLoaded", () => {
  // Check if we just added a participant (via flash notice)
  const notice = document.querySelector(".alert-success");
  if (notice && notice.textContent.includes("Participant added")) {
    // Animate the new participant in the list
    const participantList = document.querySelector(".participant-list");
    if (participantList) {
      const lastItem = participantList.querySelector(".participant-item:last-child");
      if (lastItem) {
        lastItem.style.opacity = "0";
        lastItem.style.transform = "translateX(-20px)";
        
        setTimeout(() => {
          lastItem.style.transition = "all 0.5s ease-out";
          lastItem.style.opacity = "1";
          lastItem.style.transform = "translateX(0)";
          
          // Add a highlight effect
          lastItem.style.background = "linear-gradient(90deg, #d4edda 0%, #ffffff 100%)";
          setTimeout(() => {
            lastItem.style.background = "";
          }, 2000);
        }, 100);
      }
    }
    
    // Trigger settlement animation refresh if settlements exist
    setTimeout(() => {
      const settlementContainer = document.querySelector("#settlement-animation");
      if (settlementContainer && settlementContainer.dataset.settlements) {
        // Re-trigger animation
        const event = new Event('settlement-update');
        document.dispatchEvent(event);
      }
    }, 500);
  }
});

// Listen for Turbo page loads
document.addEventListener("turbo:load", () => {
  // Re-initialize settlement animation on Turbo navigation
  const settlementContainer = document.querySelector("#settlement-animation");
  if (settlementContainer && settlementContainer.dataset.settlements) {
    const settlements = JSON.parse(settlementContainer.dataset.settlements || "[]");
    if (settlements.length > 0) {
      // Small delay to ensure DOM is ready
      setTimeout(() => {
        const event = new Event('settlement-update');
        document.dispatchEvent(event);
      }, 300);
    }
  }
});

