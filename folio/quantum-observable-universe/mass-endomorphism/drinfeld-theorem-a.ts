import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:drinfeld-theorem-a",
  title: "Drinfeld's Theorem A along a tower of nilpotent parameters",
  lean: { ref: "qou:QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA.exists_compatible_isAssociator",
    validation: "not_checked",
  },
  cites: ["drinfeld1991", "drinfeld1990"],
  proofs: ["prf:drinfeld-theorem-a"],
  tags: ["drinfeld-associator", "quasi-hopf-algebra", "universal-enveloping-algebra", "twist", "h-adic", "classical"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a QOU.BraidsAndKnots Lean module with no block (bean qou-bun3, epic qou-qm2d). Module: lean/QOU/BraidsAndKnots/HAdicDrinfeld/TheoremA/Tower.lean, no sorry, admit, native_decide or axiom in its import tree. Part 1 is `TheoremA.exists_compatible_isAssociator` (the lean.ref); part 2 is `TheoremA.compatible_isAssociator_unique` in the same file. The single-level forms are `exists_isAssociator`, `isAssociator_unique` and `isAssociator_twist_ofLie` (TheoremA/TheoremA.lean). Modules covered: HAdicDrinfeld.TheoremA.{BaseChange, CobarHomotopy, EnvelopePowers, FaceWeights, LevelCalculus, PolynomialInverse, TheoremA, Tower, Twist, UniquenessStep, WeightInverse, WeightedEnvelope} and HAdicDrinfeld.{EnvelopeAlgebra, LieCasimir}. Existence uses the existence of a rational associator, `RationalAssociator.exists_formal_rational_associator` (lean/QOU/BraidsAndKnots/RationalAssociator/AllLevels.lean). Its block `prop:drinfeld-rational-associator` is on an open PR (#20129) and is not on main, so it is not in `uses`; add it there once that PR merges, and place this block after it." },
    { kind: "status", date: "2026-12-26", body: "Lean weaker than Drinfeld in one place: part 2 assumes that both families are congruent to 1 modulo the parameter (`h1`, `h1'`). Drinfeld does not need this hypothesis; over a field it follows from the counit condition, because the units of an enveloping algebra are scalars. The statement without it, `theoremA_tower`, is in another folio paper (`folio/leitner2005-formal-groups/lean/Leitner2005/HAdic/AssociatorNormalised.lean`), where each $L_n$ has an ordered basis and the Poincaré–Birkhoff–Witt theorem is used. Part 2 uses neither the compatibility of the tensors $t_n$ nor $\\rho_n(c_{n+1}) = c_n$." },
  ],
});
