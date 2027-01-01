import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:framed-braid-levi-grading-invariant",
  renamedFrom: ["conj:sm-hypercharge-invariant"],
  title: "Writhe-independent balanced Levi-grading invariant on the state-action groupoid",
  lean: {
    ref: "qou:QOU.StandardModel.HyperchargeInvariant",
    validation: "not_checked",
  },
  uses: [
    "def:gauge-action-groupoid",
    "def:writhe-character",
    "def:per-strand-framing-datum",
  ],
  cites: ["bilson-thompson2005", "finkelstein2008", "baez-huerta2010", "todorov2018"],
  computation: {
    engine: "python+mpmath",
    script:
      "computations/standard_model/sm_weinberg_gim_neutral_current_probe.py",
    witness:
      "computations/standard_model/sm_weinberg_gim_neutral_current_probe.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  tags: ["levi-grading", "writhe-character", "framing", "open-problem"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body:
        "Pulled up to Volume 0 under bean qou-axp1 (Tranche A5-prep) from Annex C conj:sm-hypercharge-invariant (tracked by bean qou-q377; audit P0 notes unconstrained I_3 makes the minimal class satisfiable whenever two groupoid orbits share a writhe).",
    },
  ],
});
