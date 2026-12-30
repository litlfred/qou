import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cyclotomic-expansion-criterion",
  title: "Which functions of the colour have a cyclotomic expansion",
  lean: { ref: "qou:QCalculus.CyclotomicInterpolation.exists_cyclotomic_expansion_iff",
    validation: "not_checked",
  },
  uses: ["meqou-geometry-and-mass:thm:coloured-jones-twist-knots"],
  cites: ["habiro2008", "habiro2004cyclotomic"],
  proofs: ["prf:cyclotomic-expansion-criterion"],
  tags: ["cyclotomic-expansion", "coloured-jones", "habiro", "cyclotomic-polynomial", "newton-interpolation", "laurent-polynomial"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a QCalculus Lean module with no block (bean qou-3cqv, epic qou-qm2d). Module: lean/QCalculus/CyclotomicInterpolation.lean, no sorry and no axiom; helper lean/QCalculus/CyclotomicTwoAdic.lean (same namespace), no sorry and no axiom. The ring is ℤ[T;T⁻¹] throughout; J : ℕ → ℤ[T;T⁻¹] and its value at 0 is never used. Condition (I) is Interpolates (via Data), condition (S) is Symmetric, u_N is uu and p_i(N) is pp. The equivalence is exists_cyclotomic_expansion_iff (the lean.ref): 'if' is exists_cyclotomic_expansion, 'only if' is interpolates_symmetric_of_expansion. The proof steps are interpolates_sub and symmetric_sub (stability), pp_dvd (the key step), dvd_err_sub and cyc_dvd_err (the defect), exists_dvd_err, interpolation (Newton with a common denominator), and in the helper cyclotomic_pow_dvd (2-adic separation) with prod_cyc_pow_dvd. The closing remark on twist knots is an immediate consequence of the 'only if' direction and Theorem thm:coloured-jones-twist-knots; it is not a separate Lean theorem." },
  ],
});
