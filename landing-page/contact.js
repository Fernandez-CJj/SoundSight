(() => {
  "use strict";

  const form = document.getElementById("contact-form");
  if (!form) return;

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

  let sending = false;
  form.addEventListener("submit", async (event) => {
    event.preventDefault();
    if (sending) return;

    for (const input of form.querySelectorAll("input:not([type=hidden]), textarea")) {
      input.value = input.value.trim();
    }
    if (!form.reportValidity()) return;
    if (!endpoint) {
      setStatus("The contact form is unavailable right now. You can copy our email address to contact us directly.", "error");
      return;
    }

    // Collect the values before disabling inputs; disabled fields are omitted from FormData.
    const payload = new FormData(form);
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
        setStatus("Your message could not be submitted. Check your name, email, and message, then try again. Your entries are still here.", "error");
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
      submit.disabled = false;
      submit.textContent = "Send message";
      form.setAttribute("aria-busy", "false");
    }
  });
})();
