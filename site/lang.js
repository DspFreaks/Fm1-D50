/* Fm1-D50 (DspFreaks): the pages' language. English at first; Spanish with the buttons at the top, remembered in this browser.
   tools/dspfreaks/make_page.sh puts this in every page, after what the page needs:
   - the front page has its text twice (main[lang]): one shows;
   - the installer has its own table of texts: afInstallerLang(l) changes it (Japanese too, which fm1-base's page brings);
   - the backup page is English: AF_ES holds its texts, "{x}" standing for a changing part, which is translated in turn. */
(() => {
  const KEY = "fm1d50-lang", NAMES = { en: "English", es: "Español", ja: "日本語" };
  const langs = window.afInstallerLang ? ["en", "es", "ja"] : ["en", "es"];
  let lang = "en";
  try { const l = localStorage.getItem(KEY); if (langs.includes(l)) lang = l; } catch (_) { /* no storage: English */ }

  /* ---- the backup page ---- */
  const norm = (s) => s.replace(/\s+/g, " ").trim(), exact = new Map(), patterns = [];
  for (const [en, es] of Object.entries(window.AF_ES || {})) {
    if (!/\{\w+\}/.test(en)) { exact.set(en, es); continue; }
    const names = [], src = en.split(/(\{\w+\})/).map((p) => (/^\{\w+\}$/.test(p) ? (names.push(p), "(.+?)") : p.replace(/[.*+?^${}()|[\]\\]/g, "\\$&"))).join("");
    patterns.push({ re: new RegExp(`^${src}$`), names, es });
  }
  function find(s) {                                /* the Spanish of a text, or null */
    const k = norm(s);
    if (exact.has(k)) return exact.get(k);
    for (const { re, names, es } of patterns) {
      const m = re.exec(k);
      if (!m) continue;
      if (es === "{f}: {e}" && find(m[2]) == null) continue;      /* (any text with a colon: only if the rest is known) */
      return es.replace(/\{\w+\}/g, (n) => { const v = m[names.indexOf(n) + 1]; return find(v) ?? v; });
    }
    return null;
  }
  const missing = new Set(), seen = new Map();      /* seen: node -> { en, shown } */
  function put(node, get, set) {
    const now = get(), was = seen.get(node);
    const en = was && was.shown === now ? was.en : now;
    let shown = en;
    if (lang === "es" && /[A-Za-z]/.test(en)) { shown = find(en); if (shown == null) { missing.add(norm(en)); shown = en; } }
    if (shown !== now) set(shown);
    seen.set(node, { en, shown: get() });
  }
  const labels = new Map();                         /* element -> a key for its aria-label */
  function translate() {
    for (const e of document.querySelectorAll("main h1, main h2, main p, main li, main button")) {
      if (e.querySelector("button, input, p")) continue;
      put(e, () => e.innerHTML, (v) => { e.innerHTML = v; });
    }
    for (const e of document.querySelectorAll("main label.pick")) {
      const n = e.firstChild;
      if (n && n.nodeType === 3) put(n, () => n.data, (v) => { n.data = v; });
    }
    for (const e of document.querySelectorAll("main [aria-label]")) {
      if (!labels.has(e)) labels.set(e, {});
      put(labels.get(e), () => e.getAttribute("aria-label"), (v) => e.setAttribute("aria-label", v));
    }
    put(document, () => document.title, (v) => { document.title = v; });
  }
  const watch = window.AF_ES && new MutationObserver(() => refresh());
  function refresh() {                              /* (before the page is painted: no English in between) */
    watch.disconnect();
    translate();
    watch.observe(document.querySelector("main"), { subtree: true, childList: true, characterData: true, attributes: true, attributeFilter: ["aria-label"] });
  }

  /* ---- every page ---- */
  function apply() {
    document.documentElement.lang = lang;
    if (window.afInstallerLang) window.afInstallerLang(lang);
    if (window.AF_ES) refresh();
    for (const e of document.querySelectorAll("main[lang]")) e.hidden = e.lang !== lang;
    for (const e of document.querySelectorAll("[data-es]")) {
      if (e.dataset.en == null) e.dataset.en = e.textContent;
      e.textContent = lang === "es" ? e.dataset.es : e.dataset.en;
    }
    for (const b of box.children) b.setAttribute("aria-pressed", String(b.lang === lang));
  }
  const box = document.createElement("div");
  box.className = "af-lang"; box.setAttribute("role", "group"); box.setAttribute("aria-label", "Language / Idioma");
  for (const l of langs) {
    const b = document.createElement("button");
    b.type = "button"; b.lang = l; b.textContent = NAMES[l];
    b.addEventListener("click", () => { lang = l; try { localStorage.setItem(KEY, l); } catch (_) { /* not kept */ } apply(); });
    box.append(b);
  }
  document.body.prepend(box);
  apply();
  window.afLang = { missing, find };                /* for the tests */
})();
