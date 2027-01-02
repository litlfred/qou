import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:skein-crossing-asymmetry",
  title: "Crossing asymmetry and per-crossing Coulomb correction",
  tags: ["skein", "crossing", "coulomb", "asymmetry", "r-matrix"],
  lean: { ref: "qou:QOU.Braiding.skein_crossing_asymmetry_ratio",
    validation: "not_checked",
  },
  uses: ["meqou-foundations:def:writhe-character"],
  proofs: ["prf:skein-crossing-asymmetry"],
  authorNotes: [
    { kind: "note", date: "2026-12-22", body: "lean.ref moved to `skein_crossing_asymmetry_ratio` (`lean/QOU/Transcendental/BraidsAndKnots/SkeinCrossingAsymmetryRatio.lean`), which proves the whole statement: the correction and its positivity, the ratio as $\\tanh(\\ln q)$ for $q > 0$, the vanishing of both at $q = 1$, and the limit $1$ as $q \\to \\infty$. The status note of 2026-12-07 describes the earlier target." },
    { kind: "status", date: "2026-12-07", body: "Lean `skein_crossing_asymmetry` (sibling `skein-crossing-asymmetry-prop.lean`) is sorry-free and proves q^-1 < q, the correction identity and its positivity from q > 1; the ratio and the two limits are not formalised." },
  ],
});
