import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:skein-crossing-asymmetry",
  title: "Crossing asymmetry and per-crossing Coulomb correction",
  tags: ["skein", "crossing", "coulomb", "asymmetry", "r-matrix"],
  lean: { ref: "qou:QOU.BraidsAndKnots.skein_crossing_asymmetry",
    validation: "not_checked",
  },
  uses: ["def:coulomb-charge"],
  proofs: ["prf:skein-crossing-asymmetry"],
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Lean `skein_crossing_asymmetry` (sibling `skein-crossing-asymmetry-prop.lean`) is sorry-free and proves q^-1 < q, the correction identity and its positivity from q > 1; the ratio and the two limits are not formalised." },
  ],
});
