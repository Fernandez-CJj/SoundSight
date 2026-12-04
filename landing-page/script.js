(() => {
  "use strict";

  const config = window.SOUNDSIGHT_CONFIG;
  const setText = (selector, value) => {
    document.querySelectorAll(selector).forEach((element) => {
      element.textContent = value;
    });
  };
  setText("[data-version]", config.version);
  setText("[data-android]", config.minimumAndroid);
  setText("[data-file-size]", `${Math.round(config.fileSizeBytes / 1000000)} MB`);

  // Only display contact details supplied by the project owner.
  try {
    const supportUrl = new URL(config.supportUrl);
    if (supportUrl.protocol === "https:") {
      document.querySelectorAll("[data-support-link]").forEach((link) => { link.href = supportUrl.href; });
    }
  } catch { /* Keep the project support link in the HTML. */ }
  const supportEmail = typeof config.supportEmail === "string" ? config.supportEmail.trim() : "";
  if (/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(supportEmail)) {
    const emailLink = document.querySelector("[data-support-email]");
    emailLink.href = `mailto:${encodeURIComponent(supportEmail)}`;
    emailLink.textContent = supportEmail;
    document.querySelector("[data-support-email-card]").hidden = false;
  }

  // This event describes an APK request, not a finished transfer or installation.
  // An optional server collector can aggregate requests by UTC day. The app must
  // report installations independently; this page cannot observe an Android install.
  const trackDownloadRequest = () => {
    const occurredAt = new Date().toISOString();
    const payload = {
      event: "download_requested",
      source: "landing_page",
      platform: "android",
      appVersion: config.version,
      occurredAt,
      day: occurredAt.slice(0, 10),
      timeZone: "UTC",
    };
    window.dispatchEvent(new CustomEvent("soundsight:download-requested", { detail: payload }));
    if (!config.downloadTrackingEndpoint) return;
    let endpoint;
    try {
      endpoint = new URL(config.downloadTrackingEndpoint, document.baseURI);
      if (endpoint.protocol !== "https:") return;
    } catch { return; }
    const body = JSON.stringify(payload);
    try {
      if (navigator.sendBeacon?.(endpoint.href, new Blob([body], { type: "application/json" }))) return;
    } catch { /* Fall back without delaying the download link. */ }
    fetch(endpoint.href, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body,
      keepalive: true,
      credentials: "omit",
      referrerPolicy: "no-referrer",
    }).catch(() => { /* A collector failure must not block the download. */ });
  };

  const dialog = document.getElementById("download-dialog");
  let returnFocusTarget;
  document.querySelectorAll("[data-open-download]").forEach((button) => {
    button.setAttribute("aria-haspopup", "dialog");
    button.setAttribute("aria-controls", dialog.id);
    button.addEventListener("click", () => {
      returnFocusTarget = button;
      dialog.showModal();
      dialog.scrollTop = 0;
    });
  });
  document.querySelectorAll("[data-close-download]").forEach((button) => {
    button.addEventListener("click", () => {
      if (button.getAttribute("href") === "#installation") {
        returnFocusTarget = document.getElementById("installation");
      }
      dialog.close();
    });
  });
  dialog.addEventListener("close", () => {
    returnFocusTarget?.focus({ preventScroll: true });
  });
  // Closing only when a full pointer gesture is outside avoids accidental closes
  // when someone drags selected text from inside the panel to the backdrop.
  let pointerStartedOutside = false;
  const isOutsideDialog = (event) => {
    const rect = dialog.getBoundingClientRect();
    return event.clientX < rect.left || event.clientX > rect.right ||
      event.clientY < rect.top || event.clientY > rect.bottom;
  };
  dialog.addEventListener("pointerdown", (event) => {
    pointerStartedOutside = event.target === dialog && isOutsideDialog(event);
  });
  dialog.addEventListener("click", (event) => {
    if (pointerStartedOutside && event.target === dialog && isOutsideDialog(event)) dialog.close();
    pointerStartedOutside = false;
  });

  // Empty URLs deliberately render an honest UI preview, never a broken download.
  // This can be connected later without changing any download button markup.
  let downloadUrl;
  try {
    const parsed = new URL(config.downloadUrl);
    if (parsed.protocol === "https:") downloadUrl = parsed.href;
  } catch { /* No release URL has been configured yet. */ }
  if (downloadUrl) {
    const link = document.getElementById("apk-download");
    link.href = downloadUrl;
    link.hidden = false;
    document.getElementById("download-unavailable").hidden = true;
    document.getElementById("download-status").textContent =
      "Save the app file on your Android phone, then follow the install steps. You install it without Google Play.";
    link.addEventListener("click", trackDownloadRequest);
    link.addEventListener("auxclick", (event) => {
      if (event.button === 1) trackDownloadRequest();
    });
  }

  // Indicate the section being read without interfering with native anchor links.
  const navLinks = [...document.querySelectorAll(".main-nav a")];
  const sections = navLinks.map((link) => document.querySelector(link.getAttribute("href")));
  if ("IntersectionObserver" in window) {
    const visibleSections = new Set();
    const observer = new IntersectionObserver((entries) => {
      entries.forEach((entry) => {
        if (entry.isIntersecting) visibleSections.add(entry.target.id);
        else visibleSections.delete(entry.target.id);
      });
      const active = sections.find((section) => visibleSections.has(section.id));
      navLinks.forEach((link) => {
        if (active && link.hash === `#${active.id}`) link.setAttribute("aria-current", "location");
        else link.removeAttribute("aria-current");
      });
    }, { rootMargin: "-20% 0px -45% 0px", threshold: 0 });
    sections.forEach((section) => observer.observe(section));
  }

  const motionPreference = window.matchMedia("(prefers-reduced-motion: reduce)");

  // Add animation only when content enters view. Nothing is hidden while waiting,
  // so the page stays readable without JavaScript or observer support.
  const readyToReveal = new WeakSet();
  let revealObserver;
  const revealSelector = [
    ".hero-phone-preview", ".section-heading", ".lesson-card",
    ".practice-card", ".testimonials-list", ".steps-grid > li",
    ".download-card", ".faq-section > div:first-child",
    ".faq-list > details", ".site-footer",
  ].join(", ");
  const finishReveal = (element) => {
    element.classList.remove("scroll-reveal");
    element.style.removeProperty("--reveal-delay");
  };
  const observeReveals = () => {
    revealObserver?.disconnect();
    if (motionPreference.matches || !("IntersectionObserver" in window)) return;

    revealObserver = new IntersectionObserver((entries) => {
      entries.forEach((entry) => {
        if (!entry.isIntersecting) {
          finishReveal(entry.target);
          readyToReveal.add(entry.target);
        }
      });
      const entering = entries.filter((entry) => entry.isIntersecting &&
        entry.intersectionRatio >= 0.12 && readyToReveal.has(entry.target));
      entering.sort((a, b) => a.boundingClientRect.top - b.boundingClientRect.top ||
        a.boundingClientRect.left - b.boundingClientRect.left);
      entering.forEach((entry, index) => {
        const element = entry.target;
        readyToReveal.delete(element);
        // Keyboard navigation should never leave a focused control faded out.
        if (motionPreference.matches || element.contains(document.activeElement)) return;
        element.style.setProperty("--reveal-delay", `${Math.min(index, 3) * 75}ms`);
        element.classList.add("scroll-reveal");
      });
    }, { threshold: [0, 0.12] });

    document.querySelectorAll(revealSelector).forEach((element) => {
      const rect = element.getBoundingClientRect();
      // Leave the initial viewport untouched, including restored scroll positions.
      if (rect.height > 0 && rect.top < window.innerHeight && rect.bottom > 0) {
        readyToReveal.delete(element);
      } else {
        readyToReveal.add(element);
      }
      // Keep watching so each full exit allows another animation on return.
      revealObserver.observe(element);
    });
  };
  document.addEventListener("animationend", (event) => {
    if (event.animationName === "content-reveal") finishReveal(event.target);
  });
  document.addEventListener("focusin", (event) => {
    const element = event.target.closest(".scroll-reveal");
    if (element) finishReveal(element);
  });
  motionPreference.addEventListener("change", () => {
    document.querySelectorAll(".scroll-reveal").forEach(finishReveal);
    observeReveals();
  });
  observeReveals();
})();
