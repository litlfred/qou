import { definition } from "../../schema/builders";

/**
 * Was conjecture C2. Owner card 2026-12-04 (16:40Z) "C1 definition, C2 selection": the Lean class
 * `NucleonElementsAreGammaGammaBase` is inhabited by the elements it names
 * (`BetaDecayConjectureAudit.nucleonElementsAreGammaGammaBase_of_def`), so it is a named selection.
 */
export default definition({
  label: "def:nucleon-elements-gamma-gamma-base",
  defines: ["nucleon-decay-elements"],
  title: "Selection: the nucleon elements of the β-decay functional are the two-photon base $V^3$",
  lean: { ref: "qou:QOU.Nuclear.BetaDecayConjectureAudit.nucleonElementsAreGammaGammaBase_of_def" },
  tags: ["beta-decay", "selection"],
});
