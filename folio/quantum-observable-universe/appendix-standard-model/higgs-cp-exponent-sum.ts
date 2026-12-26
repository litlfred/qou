import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:higgs-cp-exponent-sum",
  title: "A braid of nonzero exponent sum is never conjugate to its mirror: the torus-link carriers fail the strict CP test, 4₁ does not",
  lean: { ref: "qou:QOU.StandardModel.HiggsCPReadings.not_isConj_mirror_of_expSum" },
  uses: ["def:antiparticle"],
  tags: ["higgs", "cp-image", "antiparticle", "exponent-sum"],
  proofs: ["prf:higgs-cp-exponent-sum"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster C part 2). Covers HiggsCPReadings (N12 follow-on, bean qou-4tee). Mathlib only, ring-first. That the exponent sum B_n → ℤ is a homomorphism is cited (Artin 1925; Kassel–Turaev §1.1), and that the closure permutation fixes the component count (Rolfsen ch. 1). Worded to the Higgs carrier ruling 2026-12-26. Sorry-free, no measured value." },
  ],
});
