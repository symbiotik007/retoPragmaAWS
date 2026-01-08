// Adapt Node's experimental web localStorage shape to the browser API
// so code that calls `localStorage.getItem` doesn't crash during SSR in dev.
try {
  if (typeof globalThis !== "undefined" && globalThis.localStorage) {
    const ls = globalThis.localStorage;
    if (typeof ls.getItem !== "function") {
      if (typeof ls.get === "function") ls.getItem = ls.get.bind(ls);
      if (typeof ls.set === "function") ls.setItem = ls.set.bind(ls);
      if (typeof ls.remove === "function") ls.removeItem = ls.remove.bind(ls);
      if (typeof ls.delete === "function" && typeof ls.removeItem !== "function") {
        ls.removeItem = ls.delete.bind(ls);
      }
    }
  }
} catch (e) {
  // ignore
}
