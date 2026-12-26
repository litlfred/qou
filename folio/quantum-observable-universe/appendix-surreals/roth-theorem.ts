import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:roth-theorem",
  title: "Roth's theorem",
  lean: {
    ref: "qou:MvPolynomial.finite_approximations_of_isAlgebraic",
    validation: "not_checked",
  },
  cites: ["roth1955"],
  proofs: ["prf:roth-theorem"],
  tags: ["roth", "diophantine-approximation", "algebraic-number", "algebraic-integer", "auxiliary-polynomial", "siegel-lemma"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body:
        "New block for a QOU.Core Lean module with no block (bean qou-whlc, epic qou-qm2d). " +
        "Module: lean/QOU/Core/RothArithmetic.lean (namespace MvPolynomial: card_idxBoxF_le_two_pow, " +
        "pow_le_pow_of_height, le_pow_of_le, height_divInt_le, height_nsmul_le, one_le_height), no sorry and no axiom, " +
        "the counting arithmetic of the Siegel-lemma step. The theorems are in " +
        "lean/QOU/Transcendental/MathlibExt/RothFinalAssembly.lean, whose import tree (50 local modules: the " +
        "MathlibExt Roth*, Separated*, Wronskian* chain and the QOU/Transcendental/MathlibExt Roth* chain) has no " +
        "sorry, admit, axiom or native_decide. lean.ref finite_approximations_of_isAlgebraic (section Algebraic); " +
        "the denominator form is not_approximable_of_isAlgebraic; the algebraic-integer height form (Step A) is " +
        "not_approximable_of_algebraic.",
    },
  ],
});
