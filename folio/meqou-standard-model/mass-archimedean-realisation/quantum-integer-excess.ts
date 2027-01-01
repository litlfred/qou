import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-integer-excess",
  title: "A quantum integer exceeds its integer for $q > 1$, and the excess grows with $q$",
  lean: { ref: "qou:QOU.EightfoldWay.dimensional_anomaly_and_qfactor_patch_monotonicity" },
  proofs: ["prf:quantum-integer-excess"],
  uses: [],
  tags: ["quantum-integers"],
  authorNotes: [
    { kind: "note", date: "2026-12-28", body: "Item 1 is qIntPoly_second_diff_eq_pressure_mul in the same Lean module; item 2 is the first two conjuncts of the lean.ref." },
  ],
});
