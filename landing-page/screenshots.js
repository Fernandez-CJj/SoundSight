(() => {
  "use strict";

  const dialog = document.getElementById("screenshot-dialog");
  if (!dialog || typeof dialog.showModal !== "function") return;

  const content = document.getElementById("screenshot-dialog-content");
  const status = document.getElementById("screenshot-dialog-status");
  let returnFocusTarget;
  let activeFrame;
  let imageRatio = 1;

  const fitFrame = () => {
    if (!dialog.open || !activeFrame) return;
    const viewport = window.visualViewport;
    const maxWidth = Math.max(1, Math.min(1200, (viewport?.width || window.innerWidth) - 56));
    const maxHeight = Math.max(1, (viewport?.height || window.innerHeight) - 100);
    const style = getComputedStyle(activeFrame);
    const insetX = parseFloat(style.paddingLeft) + parseFloat(style.paddingRight) +
      parseFloat(style.borderLeftWidth) + parseFloat(style.borderRightWidth);
    const insetY = parseFloat(style.paddingTop) + parseFloat(style.paddingBottom) +
      parseFloat(style.borderTopWidth) + parseFloat(style.borderBottomWidth);
    activeFrame.style.width = `${Math.max(1, Math.min(maxWidth, (maxHeight - insetY) * imageRatio + insetX))}px`;
  };
  window.addEventListener("resize", fitFrame);
  window.visualViewport?.addEventListener("resize", fitFrame);

  document.querySelectorAll('img[src^="assets/screenshots/"]').forEach((image) => {
    const device = image.closest(".android-phone, .android-device");
    if (!device) return;

    // A native button over the device makes the entire preview keyboard-accessible.
    const button = document.createElement("button");
    button.type = "button";
    button.className = "screenshot-trigger";
    button.setAttribute("aria-label", `View full screenshot: ${image.alt}`);
    button.setAttribute("aria-haspopup", "dialog");
    button.setAttribute("aria-controls", dialog.id);
    button.title = "View full screenshot";
    const icon = document.createElementNS("http://www.w3.org/2000/svg", "svg");
    icon.classList.add("icon");
    icon.setAttribute("aria-hidden", "true");
    const use = document.createElementNS("http://www.w3.org/2000/svg", "use");
    use.setAttribute("href", "#i-expand");
    icon.append(use);
    button.append(icon);
    device.append(button);

    button.addEventListener("click", () => {
      if (dialog.open) return;
      returnFocusTarget = button;
      dialog.setAttribute("aria-label", `Full screenshot: ${image.alt}`);
      status.hidden = true;

      // Reuse the selected phone frame, including its bezel, camera, and side buttons.
      const frame = device.cloneNode(true);
      frame.removeAttribute("id");
      frame.querySelectorAll(".screenshot-trigger").forEach((trigger) => trigger.remove());
      frame.querySelectorAll("[id]").forEach((node) => node.removeAttribute("id"));
      frame.className = device.classList.contains("android-phone")
        ? "android-phone screenshot-enlarged-device"
        : `android-device ${device.classList.contains("android-landscape") ? "android-landscape" : "android-portrait"} screenshot-enlarged-device`;
      const enlargedImage = frame.querySelector("img");
      enlargedImage.loading = "eager";
      enlargedImage.removeAttribute("fetchpriority");
      const width = image.naturalWidth || Number(image.getAttribute("width"));
      const height = image.naturalHeight || Number(image.getAttribute("height"));
      imageRatio = width > 0 && height > 0 ? width / height : 1;
      enlargedImage.addEventListener("load", () => {
        if (activeFrame !== frame) return;
        imageRatio = enlargedImage.naturalWidth / enlargedImage.naturalHeight;
        fitFrame();
      });
      enlargedImage.addEventListener("error", () => {
        if (activeFrame !== frame) return;
        frame.hidden = true;
        status.textContent = "This screenshot could not be loaded. Close the viewer and try again.";
        status.hidden = false;
      });
      activeFrame = frame;
      content.replaceChildren(frame);
      dialog.showModal();
      fitFrame();
      dialog.scrollTop = 0;
    });
  });

  dialog.querySelector("[data-close-screenshot]").addEventListener("click", () => dialog.close());
  // Escape uses the dialog's native cancel behavior. Restore focus for every close path.
  dialog.addEventListener("close", () => {
    activeFrame = null;
    content.replaceChildren();
    status.hidden = true;
    if (returnFocusTarget?.isConnected) returnFocusTarget.focus({ preventScroll: true });
  });

  let pointerStartedOutside = false;
  const isOutside = (event) => {
    const rect = dialog.getBoundingClientRect();
    return event.clientX < rect.left || event.clientX > rect.right ||
      event.clientY < rect.top || event.clientY > rect.bottom;
  };
  dialog.addEventListener("pointerdown", (event) => {
    pointerStartedOutside = event.target === dialog && isOutside(event);
  });
  dialog.addEventListener("click", (event) => {
    if (pointerStartedOutside && event.target === dialog && isOutside(event)) dialog.close();
    pointerStartedOutside = false;
  });
})();
