import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-groebner-shirshov-basis",
  title: "The Gröbner--Shirshov basis of the Hecke algebra over any commutative ring",
  lean: {
    ref: "qou:QOU.GrobnerShirshov.HeckeCommRing.hecke_groebner_shirshov_basis",
    validation: "not_checked",
  },
  uses: ["prop:gs-composition-diamond", "def:hecke-normal-form", "prop:shell-closure-normal-form"],
  cites: ["bokut2001", "kangleeleeoh2002"],
  proofs: ["prf:hecke-groebner-shirshov-basis"],
  tags: ["groebner-shirshov", "hecke-algebra", "normal-form", "basis"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-crqg. lean.ref now names one theorem that states every item, in lean/QOU/GrobnerShirshov/HeckeBasisStatements.lean; no sorry, standard axioms only." },
    { kind: "status", date: "2026-12-24", body: "Issue #18672. Lean: QOU/GrobnerShirshov/HeckeCommRing.lean, over any commutative ring K and any s, t. Part 1: completed_isGrobnerShirshovBasis, completed_normalFormBasis, completed_normalForm_unique. Part 2: defining_isGrobnerShirshovBasis_iff, defining_normalFormBasis_iff, defining_not_linearIndependent (K nonzero). The Lean letters 0..m-1 are the generators 1..n-1 with n = m + 1. The model is Model (the Hecke algebra over Split = K[x]/(x² − s x − t)), with model_independent. The older theorem heckeCompleted_isGrobnerShirshovBasis (HeckeCompletion.lean) treats the real numbers and σ² = (q − 1/q)σ + 1 by examining the compositions. Axioms: propext, Classical.choice, Quot.sound." },
  ],
});
