import { remark } from "../../schema/builders";

/**
 * Hypothesis behind conditional composite nuclear beta-decay half-lives and
 * superallowed 0+ -> 0+ Ft predictions on Lambda_FCC.
 * Axiomatised as a content-bearing Lean class with zero global instances.
 */
export default remark({
  label: "rem:fcc-gamow-teller-halflife-selection",
  renamedFrom: ["conj:fcc-gamow-teller-halflife-selection"],
  title: "Reading: composite beta half-lives follow the Behrens--Bühring rate law with the $\\Lambda_{\\mathrm{FCC}}$ Gamow--Teller strength",
  lean: {
    ref: "qou:QOU.Nuclear.FccGamowTellerSelection.FccGamowTellerSelectionClass",
  },
  tracking: ["qou-10v9"],
  cites: ["behrens-buhring1982", "hardy-towner2020"],
  tags: ["beta-decay", "half-life", "gamow-teller", "superallowed"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 18:23:13Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM3zGKXcaDhR2xb3mQuP3bnB), option \"Yes, the eight, one PR each\", applying the one-rule ruling of 2027-01-01. Was conj:fcc-gamow-teller-halflife-selection. That composite nuclear beta transitions obey the standard rate law on the model couplings, with the discrete strength B_eff read from the Lambda_FCC sectors, is a reading like the neutron-lifetime bridge: the model defines no decay rate of its own, so it cannot prove or refute it. The Lean class FccGamowTellerSelectionClass is kept as its formal shape, and the rows that rest on it stay conditional on it. Old text in fsh-guts/retired-blocks/one-rule-2027-01-01-dtg4/ (78fc2101b8). Bean qou-bb46. No number changes." },
    {
      kind: "status",
      date: "2026-12-08",
      body: "Tracked by milestone qou-10v9 / qou-2tzh: formalises the cleared-denominator Behrens-Buhring composite beta half-life relation coupled to ewClearedFixedPointCubicUnit in QOU/Nuclear/FccGamowTellerSelection.lean (FccGamowTellerSelectionClass, 0 instances, constructive rational witness trivialModelFccGamowTellerSelection).",
    },
  ],
});
