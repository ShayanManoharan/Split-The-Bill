document.addEventListener("DOMContentLoaded", () => {
  const amountField = document.querySelector("#expense_amount");
  const checkboxes = document.querySelectorAll(".share-checkbox");
  const output = document.querySelector("#calculatedShare");

  function updateShare() {
    const amount = parseFloat(amountField?.value) || 0;
    const selected = [...checkboxes].filter(c => c.checked).length;
    const share = selected > 0 ? (amount / selected).toFixed(2) : "0.00";
    if (output) {
      output.textContent = `$${share} per person`;
    }
  }

  amountField?.addEventListener("input", updateShare);
  checkboxes.forEach(c => c.addEventListener("change", updateShare));
  updateShare(); // Initial calculation
});

