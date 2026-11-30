document.addEventListener("click", function (e) {
  const scrollButton = e.target.closest("[data-scroll-to]");
  if (scrollButton) {
    const target = document.getElementById(scrollButton.dataset.scrollTo);
    if (target) {
      target.scrollIntoView({ behavior: "smooth", block: "start" });
    }
    return;
  }

  const card = e.target.closest("[data-card]");
  if (!card) return;

  // Preview / Code toggle
  const viewBtn = e.target.closest("[data-view]");
  if (viewBtn) {
    const view = viewBtn.dataset.view;
    card.querySelectorAll("[data-panel]").forEach(function (p) {
      p.hidden = p.dataset.panel !== view;
    });
    card.querySelectorAll("[data-view]").forEach(function (b) {
      b.setAttribute("aria-pressed", b === viewBtn);
    });
    return;
  }

  // Copy code
  const copyBtn = e.target.closest(".wcopy");
  if (copyBtn) {
    const text = card.querySelector("code").textContent;
    navigator.clipboard.writeText(text).then(function () {
      copyBtn.textContent = "Copied!";
      setTimeout(function () { copyBtn.textContent = "Copy code"; }, 1500);
    });
  }
});