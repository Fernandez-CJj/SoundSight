(() => {
  "use strict";

  const form = document.getElementById("contact-form");
  if (!form) return;

  const contactDetails = document.getElementById("contact");
  const openLinkedContact = () => {
    if (location.hash === "#contact") contactDetails.open = true;
  };
  document.querySelectorAll('a[href="#contact"]').forEach((link) => {
    link.addEventListener("click", () => { contactDetails.open = true; });
  });
  window.addEventListener("hashchange", openLinkedContact);
  openLinkedContact();

  const config = window.SOUNDSIGHT_CONFIG || {};
  const status = document.getElementById("contact-form-status");
  const fields = form.querySelector("fieldset");
  const submit = form.querySelector('button[type="submit"]');
  const copyButton = document.querySelector("[data-copy-support-email]");
  const copyStatus = document.querySelector("[data-copy-status]");
  const address = document.querySelector("[data-support-email-address]");
  const configuredEmail = typeof config.supportEmail === "string" ? config.supportEmail.trim() : "";
  const supportEmail = /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(configuredEmail)
    ? configuredEmail : address.textContent.trim();
  address.textContent = supportEmail;

  const captchaContainer = document.getElementById("contact-captcha-widget");
  const captchaGroup = captchaContainer.closest(".contact-captcha");
  const captchaStatus = document.getElementById("contact-captcha-status");
  const captchaRetry = document.querySelector("[data-retry-captcha]");
  let sending = false;
  let captchaWidgetId = null;
  let captchaSize = null;
  let captchaLoading = false;
  let captchaScript;
  let captchaLoadTimeout;

  const updateSubmit = () => { submit.disabled = sending; };
  const setCaptchaStatus = (message, error = false) => {
    captchaStatus.textContent = message;
    captchaStatus.hidden = !message;
    captchaStatus.dataset.state = error ? "error" : "info";
    captchaGroup.setAttribute("aria-invalid", String(error));
  };
  const captchaFailed = () => {
    clearTimeout(captchaLoadTimeout);
    captchaLoading = false;
    captchaRetry.hidden = false;
    setCaptchaStatus("Verification could not load. Check your connection and retry, or contact us using the email address below.", true);
    updateSubmit();
  };
  const resetCaptcha = () => {
    captchaRetry.hidden = true;
    updateSubmit();
    setCaptchaStatus("Complete verification before sending your message.");
    if (captchaWidgetId !== null && window.grecaptcha?.reset) {
      try { window.grecaptcha.reset(captchaWidgetId); }
      catch { captchaFailed(); }
    }
    fitCaptcha();
  };
  const renderCaptcha = () => {
    if (captchaWidgetId !== null || !contactDetails.open) return;
    const availableWidth = captchaContainer.getBoundingClientRect().width;
    if (availableWidth <= 0) return;
    try {
      // Give Google's fixed-size iframe its own non-shrinking, centered host.
      const host = document.createElement("div");
      host.className = "contact-captcha-instance";
      captchaContainer.replaceChildren(host);
      captchaSize = availableWidth < 306 ? "compact" : "normal";
      captchaWidgetId = window.grecaptcha.render(host, {
        sitekey: config.recaptchaSiteKey,
        theme: "light",
        size: captchaSize,
        callback: () => {
          if (!host.isConnected) return;
          captchaRetry.hidden = true;
          setCaptchaStatus("");
          updateSubmit();
        },
        "expired-callback": () => {
          if (!host.isConnected) return;
          setCaptchaStatus("Verification expired. Please verify again before sending.", true);
          updateSubmit();
        },
        "error-callback": () => { if (host.isConnected) captchaFailed(); },
      });
      captchaRetry.hidden = true;
      if (captchaGroup.getAttribute("aria-invalid") !== "true") {
        setCaptchaStatus("Complete verification before sending your message.");
      }
    } catch { captchaFailed(); }
  };
  const fitCaptcha = () => {
    if (sending || !contactDetails.open || captchaWidgetId === null || captchaSize !== "normal" ||
        captchaContainer.getBoundingClientRect().width >= 306) return;
    try { window.grecaptcha.reset(captchaWidgetId); }
    catch { captchaFailed(); return; }
    captchaWidgetId = null;
    renderCaptcha();
  };
  if ("ResizeObserver" in window) {
    new ResizeObserver(fitCaptcha).observe(captchaContainer);
  } else {
    window.addEventListener("resize", fitCaptcha);
  }
  const ensureCaptcha = () => {
    if (captchaWidgetId !== null || captchaLoading || !contactDetails.open) return;
    if (typeof config.recaptchaSiteKey !== "string" || !config.recaptchaSiteKey.trim()) {
      captchaFailed();
      return;
    }
    if (window.grecaptcha?.render) {
      renderCaptcha();
      return;
    }
    captchaLoading = true;
    captchaRetry.hidden = true;
    setCaptchaStatus("Loading verification…");
    captchaScript?.remove();
    captchaScript = document.createElement("script");
    captchaScript.src = "https://www.google.com/recaptcha/api.js?onload=onSoundSightCaptchaLoaded&render=explicit";
    captchaScript.async = true;
    captchaScript.onerror = captchaFailed;
    captchaLoadTimeout = setTimeout(captchaFailed, 15000);
    document.head.append(captchaScript);
  };
  // Define the callback before requesting Google's API to avoid an async loading race.
  window.onSoundSightCaptchaLoaded = () => {
    clearTimeout(captchaLoadTimeout);
    captchaLoading = false;
    renderCaptcha();
  };
  captchaRetry.addEventListener("click", () => {
    if (captchaWidgetId !== null) resetCaptcha();
    else ensureCaptcha();
  });
  contactDetails.addEventListener("toggle", () => {
    if (contactDetails.open) {
      ensureCaptcha();
      fitCaptcha();
    }
  });
  if (contactDetails.open) ensureCaptcha();
  updateSubmit();

  let endpoint;
  try {
    const url = new URL(config.contactEndpoint || form.action);
    if (url.protocol === "https:" && url.hostname === "formspree.io" && /^\/f\/[a-z0-9]+$/i.test(url.pathname)) {
      endpoint = url.href;
      form.action = endpoint;
    }
  } catch { /* A configuration error is shown when the visitor tries to submit. */ }

  const setStatus = (message, state) => {
    status.textContent = message;
    status.dataset.state = state;
    status.hidden = false;
  };

  copyButton.addEventListener("click", async () => {
    try {
      await navigator.clipboard.writeText(supportEmail);
      copyStatus.textContent = "Email address copied.";
    } catch {
      copyStatus.textContent = "Could not copy automatically. Select the email address above to copy it.";
    }
    copyStatus.hidden = false;
  });

  form.addEventListener("submit", async (event) => {
    event.preventDefault();
    if (sending) return;

    for (const input of fields.querySelectorAll("input, textarea")) {
      input.value = input.value.trim();
    }
    if (!form.reportValidity()) return;
    const token = captchaWidgetId !== null ? window.grecaptcha?.getResponse(captchaWidgetId) : "";
    if (!token) {
      updateSubmit();
      ensureCaptcha();
      setCaptchaStatus("Please complete the verification before sending your message.", true);
      captchaGroup.focus({ preventScroll: true });
      captchaGroup.scrollIntoView({
        block: "center",
        behavior: window.matchMedia("(prefers-reduced-motion: reduce)").matches ? "auto" : "smooth",
      });
      return;
    }
    if (!endpoint) {
      setStatus("The contact form is unavailable right now. You can copy our email address to contact us directly.", "error");
      return;
    }

    // Collect the values before disabling inputs; disabled fields are omitted from FormData.
    const payload = new FormData(form);
    // Formspree verifies this token using the secret configured in its CAPTCHA settings.
    payload.set("g-recaptcha-response", token);
    sending = true;
    fields.disabled = true;
    submit.disabled = true;
    submit.textContent = "Sending…";
    form.setAttribute("aria-busy", "true");
    setStatus("Sending your message…", "sending");
    const controller = new AbortController();
    const timeout = setTimeout(() => controller.abort(), 20000);

    try {
      const response = await fetch(endpoint, {
        method: "POST",
        body: payload,
        headers: { Accept: "application/json" },
        credentials: "omit",
        signal: controller.signal,
      });
      const result = await response.json().catch(() => null);
      if (response.ok && result?.ok === true) {
        form.reset();
        setStatus("Your message has been submitted. Thank you for contacting SoundSight.", "success");
      } else if (response.status === 429) {
        setStatus("Too many messages right now. Please wait before trying again, or copy our email address to contact us directly. Your message is still here.", "error");
      } else if (response.status === 400 || response.status === 422) {
        const captchaError = Array.isArray(result?.errors) && result.errors.some((error) => /captcha|verification/i.test(error.message || error.code || ""));
        setStatus(captchaError
          ? "Verification was not accepted. Please verify again and retry. Your entries are still here."
          : "Your message could not be submitted. Check your name, email, and message, then verify again. Your entries are still here.", "error");
      } else {
        setStatus("Your message could not be submitted right now. Your entries are still here. Please try again later or contact us by email.", "error");
      }
    } catch {
      // A timeout may happen after the service accepted a message. Never retry automatically.
      setStatus("We could not confirm your message was sent. Your entries are still here. Check your connection and wait before trying again, or contact us by email.", "error");
    } finally {
      clearTimeout(timeout);
      sending = false;
      fields.disabled = false;
      submit.textContent = "Send message";
      form.setAttribute("aria-busy", "false");
      resetCaptcha();
    }
  });
})();
