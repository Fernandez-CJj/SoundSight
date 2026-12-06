(() => {
  "use strict";

  const list = document.getElementById("testimonials-list");
  const previous = document.querySelector("[data-testimonial-previous]");
  const next = document.querySelector("[data-testimonial-next]");
  const controls = document.querySelector("[data-testimonial-controls]");
  const footer = document.querySelector("[data-testimonial-footer]");
  const pagination = document.getElementById("testimonial-pagination");
  const status = document.querySelector("[data-testimonial-state]");
  const message = document.querySelector("[data-testimonial-message]");
  const retry = document.querySelector("[data-testimonial-retry]");
  if (!list || !previous || !next || !controls || !footer || !status || !message || !retry) return;

  const skillLabels = { beginner: "Beginner", intermediate: "Intermediate", advanced: "Advanced" };
  const dateFormat = new Intl.DateTimeFormat(document.documentElement.lang || "en", { dateStyle: "medium" });
  let cards = [];
  let currentPage = 0;
  let columns = 1;
  let resizeFrame;
  let unsubscribe;
  let loadAttempt = 0;
  let loadTimer;
  const expandedReviews = new Set();

  const element = (tag, className, text) => {
    const node = document.createElement(tag);
    if (className) node.className = className;
    if (text !== undefined) node.textContent = text;
    return node;
  };

  const pageCount = () => Math.max(1, Math.ceil(cards.length / columns));
  const renderPage = () => {
    columns = Math.max(1, Number.parseInt(getComputedStyle(list).getPropertyValue("--review-columns"), 10) || 1);
    currentPage = Math.max(0, Math.min(currentPage, pageCount() - 1));
    const start = currentPage * columns;
    const end = Math.min(start + columns, cards.length);
    const focusedCard = cards.find((card) => card.contains(document.activeElement));
    cards.forEach((card, index) => { card.hidden = index < start || index >= end; });
    list.hidden = cards.length === 0;
    controls.hidden = cards.length <= columns;
    footer.hidden = cards.length === 0;
    previous.disabled = currentPage === 0;
    next.disabled = currentPage === pageCount() - 1;
    if (pagination) {
      const text = cards.length ? `Reviews ${start + 1} to ${end} of ${cards.length}` : "";
      if (pagination.textContent !== text) pagination.textContent = text;
    }
    if (focusedCard?.hidden) list.focus({ preventScroll: true });
  };

  const setStatus = (text, canRetry = false, busy = false) => {
    status.hidden = !text;
    message.textContent = text;
    retry.hidden = !canRetry;
    list.setAttribute("aria-busy", String(busy));
  };

  const updateCollapsedHeight = () => {
    if (!cards.length || !list.getBoundingClientRect().width) return;
    const measurement = list.cloneNode(true);
    measurement.removeAttribute("id");
    measurement.removeAttribute("aria-describedby");
    measurement.classList.remove("scroll-reveal");
    measurement.setAttribute("aria-hidden", "true");
    measurement.inert = true;
    measurement.style.removeProperty("--testimonial-collapsed-height");
    Object.assign(measurement.style, {
      position: "fixed", top: "0", left: "0",
      width: `${list.getBoundingClientRect().width}px`,
      visibility: "hidden", pointerEvents: "none",
    });
    measurement.querySelectorAll("[id]").forEach((node) => node.removeAttribute("id"));
    measurement.querySelectorAll(".testimonial-card").forEach((card) => { card.hidden = false; });
    measurement.querySelectorAll(".testimonial-continuation").forEach((node) => { node.hidden = true; });
    measurement.querySelectorAll(".testimonial-ellipsis").forEach((node) => { node.hidden = false; });
    measurement.querySelectorAll(".testimonial-toggle").forEach((button) => {
      button.setAttribute("aria-expanded", "false");
      button.removeAttribute("aria-controls");
    });
    list.after(measurement);
    try {
      const height = Math.ceil(Math.max(...[...measurement.children].map((card) => card.getBoundingClientRect().height)));
      list.style.setProperty("--testimonial-collapsed-height", `${height}px`);
    } finally {
      measurement.remove();
    }
  };

  const makeCard = (id, data) => {
    const date = data.updatedAt?.toDate?.();
    if (!Number.isInteger(data.rating) || data.rating < 1 || data.rating > 5 ||
        !(date instanceof Date) || !Number.isFinite(date.getTime())) return null;
    const name = typeof data.displayName === "string" && data.displayName.trim()
      ? data.displayName.trim() : "SoundSight user";
    const comment = typeof data.comment === "string" ? data.comment.replace(/\s+/g, " ").trim() : "";
    const card = element("li", "testimonial-card");
    card.dataset.reviewId = id;

    const ratingPanel = element("div", "testimonial-rating-panel");
    const ratingLabel = element("span", "testimonial-rating-label", "Overall experience");
    const ratingValue = element("div", "testimonial-rating-value");
    const stars = element("span", "testimonial-rating", "★".repeat(data.rating) + "☆".repeat(5 - data.rating));
    stars.setAttribute("aria-hidden", "true");
    const score = element("strong", "testimonial-rating-score", `${data.rating} / 5`);
    ratingValue.setAttribute("aria-label", `Overall experience: ${data.rating} out of 5 stars`);
    ratingValue.setAttribute("role", "img");
    ratingValue.append(stars, score);
    ratingPanel.append(ratingLabel, ratingValue);
    card.append(ratingPanel);

    if (comment) {
      const quote = element("blockquote", "testimonial-quote");
      const paragraph = element("p", "testimonial-preview");
      const characters = Array.from(comment);
      if (characters.length > 180) {
        let cut = 180;
        const lastSpace = characters.slice(0, cut).lastIndexOf(" ");
        if (lastSpace >= 120) cut = lastSpace;
        paragraph.append(document.createTextNode(characters.slice(0, cut).join("")));
        const ellipsis = element("span", "testimonial-ellipsis", "…");
        ellipsis.setAttribute("aria-hidden", "true");
        const continuation = element("span", "testimonial-continuation", characters.slice(cut).join(""));
        continuation.id = `review-text-${id}`;
        paragraph.append(ellipsis, continuation);
        const toggle = element("button", "testimonial-toggle");
        toggle.type = "button";
        toggle.setAttribute("aria-controls", continuation.id);
        toggle.append(element("span", "review-read-more", "See more"),
          element("span", "review-read-less", "See less"), element("span", "sr-only", ` from ${name}`));
        const setExpanded = (expanded) => {
          continuation.hidden = !expanded;
          ellipsis.hidden = expanded;
          toggle.setAttribute("aria-expanded", String(expanded));
          if (expanded) expandedReviews.add(id);
          else expandedReviews.delete(id);
        };
        setExpanded(expandedReviews.has(id));
        toggle.addEventListener("click", () => setExpanded(toggle.getAttribute("aria-expanded") !== "true"));
        quote.append(paragraph, toggle);
      } else {
        paragraph.textContent = comment;
        quote.append(paragraph);
      }
      card.append(quote);
    } else {
      card.append(element("p", "testimonial-no-comment", "No written comment."));
    }

    const person = element("div", "testimonial-person");
    const avatar = element("span", "testimonial-avatar");
    avatar.setAttribute("aria-hidden", "true");
    const fallback = element("img", "testimonial-avatar-default");
    fallback.src = "assets/default-profile.svg";
    fallback.alt = "";
    avatar.append(fallback);
    if (typeof data.profileImageUrl === "string" && data.profileImageUrl) {
      try {
        const url = new URL(data.profileImageUrl);
        if (url.protocol === "https:") {
          const image = element("img");
          image.alt = "";
          image.loading = "lazy";
          image.decoding = "async";
          image.referrerPolicy = "no-referrer";
          image.addEventListener("load", () => { fallback.hidden = true; });
          image.addEventListener("error", () => { fallback.hidden = false; image.remove(); });
          image.src = url.href;
          avatar.append(image);
        }
      } catch { /* Keep the default profile icon when the saved photo URL cannot be used. */ }
    }
    const identity = element("div", "testimonial-identity");
    identity.append(element("strong", "testimonial-name", name),
      element("span", "testimonial-role", "SoundSight user"));
    person.append(avatar, identity);
    card.prepend(person);

    const metadata = element("div", "testimonial-meta");
    // Name/photo are kept current by the app; skill level is the original snapshot.
    if (Object.hasOwn(skillLabels, data.skillLevel)) {
      metadata.append(element("span", "testimonial-role", skillLabels[data.skillLevel]));
    }
    const dateElement = element("time", "testimonial-date", `Reviewed ${dateFormat.format(date)}`);
    dateElement.dateTime = date.toISOString();
    metadata.append(dateElement);
    card.append(metadata);
    return card;
  };

  const showReviews = (documents) => {
    const hadFocus = list.contains(document.activeElement);
    const ids = new Set(documents.map((document) => document.id));
    for (const id of expandedReviews) if (!ids.has(id)) expandedReviews.delete(id);
    cards = documents.map((document) => makeCard(document.id, document.data())).filter(Boolean);
    list.replaceChildren(...cards);
    renderPage();
    updateCollapsedHeight();
    setStatus(cards.length ? "" : "No reviews yet. Reviews published in SoundSight will appear here.");
    if (hadFocus) {
      if (cards.length) list.focus({ preventScroll: true });
      else document.getElementById("testimonials-title").focus({ preventScroll: true });
    }
  };

  const showLoadError = () => {
    cards = [];
    list.replaceChildren();
    renderPage();
    setStatus("Reviews could not be loaded. Please check your connection and try again.", true);
  };

  const loadReviews = async () => {
    const attempt = ++loadAttempt;
    unsubscribe?.();
    unsubscribe = undefined;
    clearTimeout(loadTimer);
    setStatus("Loading reviews…", false, true);
    loadTimer = setTimeout(() => { if (attempt === loadAttempt) showLoadError(); }, 15000);
    try {
      const config = window.SOUNDSIGHT_CONFIG?.firebase;
      if (!config?.projectId || !config?.apiKey || !config?.appId) throw new Error("Missing Firebase web configuration.");
      const [{ initializeApp, getApps }, { getFirestore, collection, query, orderBy, limit, onSnapshot }] = await Promise.all([
        import("https://www.gstatic.com/firebasejs/13.4.0/firebase-app.js"),
        import("https://www.gstatic.com/firebasejs/13.4.0/firebase-firestore.js"),
      ]);
      if (attempt !== loadAttempt) return;
      const app = getApps().find((item) => item.name === "landing-testimonials") || initializeApp(config, "landing-testimonials");
      // Review submissions and edits appear first; profile syncs preserve updatedAt.
      const latest = query(collection(getFirestore(app), "appFeedback"), orderBy("updatedAt", "desc"), limit(10));
      unsubscribe = onSnapshot(latest, { includeMetadataChanges: true }, (snapshot) => {
        if (attempt !== loadAttempt || (snapshot.metadata.fromCache && snapshot.empty)) return;
        clearTimeout(loadTimer);
        showReviews(snapshot.docs);
      }, (error) => {
        if (attempt !== loadAttempt) return;
        clearTimeout(loadTimer);
        console.warn("Public reviews could not be loaded:", error.code || error.message);
        showLoadError();
      });
    } catch (error) {
      if (attempt !== loadAttempt) return;
      clearTimeout(loadTimer);
      console.warn("Public reviews could not be initialized:", error.message);
      showLoadError();
    }
  };

  const changePage = (direction) => { currentPage += direction; renderPage(); };
  previous.addEventListener("click", () => changePage(-1));
  next.addEventListener("click", () => changePage(1));
  retry.addEventListener("click", loadReviews);
  list.addEventListener("keydown", (event) => {
    if (event.target !== list || event.altKey || event.ctrlKey || event.metaKey || event.shiftKey) return;
    if (event.key === "ArrowLeft" || event.key === "ArrowRight") {
      event.preventDefault();
      changePage(event.key === "ArrowRight" ? 1 : -1);
    } else if (event.key === "Home" || event.key === "End") {
      event.preventDefault();
      currentPage = event.key === "Home" ? 0 : pageCount() - 1;
      renderPage();
    }
  });
  let swipeStart;
  list.addEventListener("pointerdown", (event) => {
    swipeStart = event.pointerType === "touch" && !event.target.closest("button, a")
      ? { x: event.clientX, y: event.clientY } : null;
  }, { passive: true });
  list.addEventListener("pointerup", (event) => {
    if (!swipeStart || event.pointerType !== "touch") return;
    const dx = event.clientX - swipeStart.x;
    const dy = event.clientY - swipeStart.y;
    swipeStart = null;
    if (Math.abs(dx) > 45 && Math.abs(dx) > Math.abs(dy) * 1.5) changePage(dx < 0 ? 1 : -1);
  }, { passive: true });
  list.addEventListener("pointercancel", () => { swipeStart = null; }, { passive: true });

  const updateLayout = () => {
    const firstVisible = currentPage * columns;
    columns = Math.max(1, Number.parseInt(getComputedStyle(list).getPropertyValue("--review-columns"), 10) || 1);
    currentPage = Math.floor(firstVisible / columns);
    renderPage();
    updateCollapsedHeight();
  };
  const scheduleLayout = () => {
    cancelAnimationFrame(resizeFrame);
    resizeFrame = requestAnimationFrame(updateLayout);
  };
  window.addEventListener("resize", scheduleLayout);
  document.fonts?.ready.then(scheduleLayout);
  void loadReviews();
})();
