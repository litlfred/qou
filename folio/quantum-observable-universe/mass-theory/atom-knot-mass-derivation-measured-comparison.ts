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
    { kind: "note", date: "2026-12-11", body: "Voice-leak fix 2026-12-11 (voice-leak ratchet; the paper keeps no history of its own construction, owner 2026-12-07): this sentence, about the Lean history, moved out of the .md verbatim: Until 2026-12-11 the Lean sibling carried these ten certificates, with the AME value as a field, and proved $B_{\\mathrm{pred}} \\ge 0$ for each by `norm_num`; it now states the formula over symbols only." },
  ],
});
