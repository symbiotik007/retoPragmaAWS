// Polyfill/adapter for Node's experimental localStorage implementation when
// it's present but doesn't expose the standard `getItem`/`setItem` API.
// This file is meant to be preloaded via NODE_OPTIONS -r so it runs before
// Next's dev overlay accesses localStorage.
;(function () {
  try {
    const ls = globalThis.localStorage;
    if (ls && typeof ls.getItem !== "function") {
      if (typeof ls.get === "function") {
        ls.getItem = ls.get.bind(ls);
      }
      if (typeof ls.set === "function") {
        ls.setItem = ls.set.bind(ls);
      }
      if (typeof ls.remove === "function") {
        ls.removeItem = ls.remove.bind(ls);
      }
    }
  } catch (e) {
    // ignore
  }
})();
