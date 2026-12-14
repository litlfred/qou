import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind conditional composite nuclear beta-decay half-lives and
 * superallowed 0+ -> 0+ Ft predictions on Lambda_FCC.
 * Axiomatised as a content-bearing Lean class with zero global instances.
 */
export default conjecture({
  label: "conj:fcc-gamow-teller-halflife-selection",
  title:
    "Behrens--Bühring composite nuclear beta half-life law on $\\Lambda_{\\mathrm{FCC}}$ sector matrix elements",
  lean: {
    ref: "qou:QOU.Nuclear.FccGamowTellerSelection.FccGamowTellerSelectionClass",
  },
  tracking: ["qou-10v9"],
  cites: ["behrens-buhring1982", "hardy-towner2020"],
  tags: ["beta-decay", "half-life", "gamow-teller", "superallowed"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body: "Tracked by milestone qou-10v9 / qou-2tzh: formalises the cleared-denominator Behrens-Buhring composite beta half-life relation coupled to ewClearedFixedPointCubicUnit in QOU/Nuclear/FccGamowTellerSelection.lean (FccGamowTellerSelectionClass, 0 instances, constructive rational witness trivialModelFccGamowTellerSelection).",
    },
  ],
});
