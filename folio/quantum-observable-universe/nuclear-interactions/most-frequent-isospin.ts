import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:most-frequent-isospin",
  title: "The most frequent isospin in $(\\mathbb{C}^2)^{\\otimes n}$",
  lean: { ref: "qou:QOU.Nuclear.IsospinGroundBlock.twoRowMult_step_lt_iff" },
  proofs: ["prf:most-frequent-isospin"],
  uses: ["prop:level-3a-two-row-isobaric-parabola", "prop:full-twist-two-row-isospin"],
  tags: ["isospin", "multiplicity", "young-diagram"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, level-filling cluster). Lean, sorry-free: `IsospinGroundBlock.twoRowMult_step` (first formula) and `twoRowMult_step_lt_iff` (criterion in the form t(t+3) < 2c with b = c + 1; the square form is the same inequality with n = 2c + t + 2). `twoRowMult` is the closed value as a rational number; that it counts tableaux is the hook formula, not proved in this file. The class `TwistGroundState` and `occupied_eq_lowest` in the same file are conditional on a hypothesis with no instance and are not stated here." },
  ],
});
