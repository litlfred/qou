import { remark } from "../../schema/builders";

export default remark({
  label: "rem:atom-knot-mass-derivation-measured-comparison",
  interprets: "conj:atom-knot-mass-derivation",
  title: "Measured comparison: recorded binding predictions against AME for ten atoms",
  uses: ["conj:atom-knot-mass-derivation"],
  cites: ["ame2020"],
  computation: {
    engine: "mpmath",
    script: "computations/d_from_scratch.py",
    witness: [
      "computations/d-from-scratch.witness.json",
      "computations/unified-low-isotope-predictor.witness.json",
    ],
    status: "not_run",
  },
  tags: ["mass-derivation", "binding-energy", "measured-comparison"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Takes the ten per-atom certificates (B_pred, B_AME, err_ppb from computations/mass-table-ppb.witness.json) of the former Lean of conj:atom-knot-mass-derivation, which is now symbolic (owner ruling 2026-12-11, verbatim option \"Symbolic + remark (Recommended)\"). Measured values are labelled inputs; no Lean." },
  ],
});
