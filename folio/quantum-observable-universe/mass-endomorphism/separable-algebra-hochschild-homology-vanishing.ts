import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:separable-algebra-hochschild-homology-vanishing",
  title: "Hochschild homology of a separable algebra vanishes in positive degree",
  lean: { ref: "qou:MathlibExt.HochschildSeparableHomology.hh_succ_subsingleton",
    validation: "not_checked",
  },
  uses: ["def:hochschild-homology"],
  cites: ["weibel1994"],
  proofs: ["prf:separable-algebra-hochschild-homology-vanishing"],
  tags: ["hochschild-homology", "separable-algebra", "contracting-homotopy", "commutative-ring"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "New block for a MathlibExt Lean module with no block (bean qou-9ckr, epic qou-qm2d). Module: lean/MathlibExt/HochschildSeparableHomology.lean, no sorry and no axiom. The vanishing is hh_succ_subsingleton (HH_{n+1}(A) is a subsingleton for every n), from the homotopy identity hochschildDiff_sepHom_add and hochschildCycles_succ_le_boundaries; the separability family is IsSeparabilityFamily (lean/MathlibExt/HochschildSeparableVanishing.lean). The examples are end_exists_separabilityFamily (End_R(R^m), any finite m) and pi_isSeparabilityFamily (finite products). HH is the homology of the Hochschild complex (HochschildChainComplexAndHKR.HH), not Tor; the two agree when A is R-projective." },
  ],
});
