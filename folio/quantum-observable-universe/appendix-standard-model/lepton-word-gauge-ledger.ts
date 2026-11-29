import { remark } from "../../schema/builders";

/**
 * Owner ruling 2026-11-29 (PR #10328): the tau is the T(2,6) link class, and
 * the gauge quantum numbers live on the module and the strand slots, not on
 * the lepton word. Prose only; no number moves. Evidence:
 * /mnt/project-files/lepton-ratio-2026-11-29/tau-options/report-E.md.
 */
export default remark({
  label: "rem:lepton-word-gauge-ledger",
  title: "What a charged-lepton word carries",
  interprets: "prop:neutral-lepton-fixes-charges",
  uses: [
    "prop:neutral-lepton-fixes-charges",
    "prop:chirality-sign-is-hypercharge-sign",
    "def:coulomb-charge",
    "def:mass-identity",
    "def:electron-knot",
  ],
  tags: ["appendix", "standard-model", "lepton", "generation", "linking-number"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-11-29",
      body:
        "Owner ruling 2026-11-29 (PR #10328, bean qou-dsmi): tau is the T(2,6) " +
        "Markov class; options A and D of report E adopted as prose. The " +
        "neutrino-flavour question (option F) stays open.",
    },
  ],
});
