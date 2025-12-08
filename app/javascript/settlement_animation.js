function initializeSettlementAnimation() {
  const settlementContainer = document.querySelector("#settlement-animation");
  if (!settlementContainer) return;

  const settlements = JSON.parse(settlementContainer.dataset.settlements || "[]");
  if (settlements.length === 0) return;

  function createSettlementAnimation() {
    settlementContainer.innerHTML = "";
    settlementContainer.style.display = "block";
    settlementContainer.classList.add("fade-in");

    settlements.forEach((settlement, index) => {
      setTimeout(() => {
        const transactionDiv = document.createElement("div");
        transactionDiv.className = "settlement-transaction";
        transactionDiv.style.opacity = "0";
        transactionDiv.style.transform = "translateY(-20px)";

        const fromName = settlement.from_name;
        const toName = settlement.to_name;
        const amount = parseFloat(settlement.amount).toFixed(2);

        const markerId = `arrowhead-${index}-${Date.now()}`;
        transactionDiv.innerHTML = `
          <div class="settlement-item">
            <div class="participant-box from-participant">
              <span class="participant-name">${fromName}</span>
            </div>
            <div class="arrow-container">
              <div class="animated-arrow">
                <svg width="60" height="20" viewBox="0 0 60 20">
                  <defs>
                    <marker id="${markerId}" markerWidth="10" markerHeight="10" refX="9" refY="3" orient="auto">
                      <polygon points="0 0, 10 3, 0 6" fill="#28a745" />
                    </marker>
                  </defs>
                  <line x1="0" y1="10" x2="50" y2="10" stroke="#28a745" stroke-width="2" marker-end="url(#${markerId})" />
                  <circle class="money-dot" cx="25" cy="10" r="3" fill="#28a745">
                    <animate attributeName="cx" values="5;45;5" dur="2s" repeatCount="indefinite" />
                  </circle>
                </svg>
              </div>
              <div class="amount-badge">$${amount}</div>
            </div>
            <div class="participant-box to-participant">
              <span class="participant-name">${toName}</span>
            </div>
          </div>
        `;

        settlementContainer.appendChild(transactionDiv);

        // Fade in animation
        setTimeout(() => {
          transactionDiv.style.transition = "all 0.6s ease-out";
          transactionDiv.style.opacity = "1";
          transactionDiv.style.transform = "translateY(0)";
        }, 50);
      }, index * 400);
    });
  }

  // Trigger animation when settlements are visible
  const observer = new IntersectionObserver((entries) => {
    entries.forEach(entry => {
      if (entry.isIntersecting) {
        createSettlementAnimation();
        observer.disconnect();
      }
    });
  }, { threshold: 0.1 });

  observer.observe(settlementContainer);
}

// Initialize on page load
document.addEventListener("DOMContentLoaded", initializeSettlementAnimation);

// Re-initialize on Turbo navigation
document.addEventListener("turbo:load", initializeSettlementAnimation);

// Listen for settlement updates
document.addEventListener("settlement-update", initializeSettlementAnimation);

