import { chapter } from "../../schema/builders";

/**
 * Annex G: classical results used by reference (owner #10666 item 3, 2026-12-01).
 * Classical theorems that sit on a QOU derivation chain are stated in the body as propositions with Lean;
 * the ones listed here are background only, cited where they are used and not restated.
 */
export default chapter({
  tabLabel: "G",
  label: "app:classical-results",
  title: "Classical Results Used by Reference",
  sections: [
    {
      title: "Background theorems cited, not restated",
      label: "sec:classical-results-background",
      blocks: ["classical-results-background"],
    },
  ],
});
