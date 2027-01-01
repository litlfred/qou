import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:jackson-q-calculus-geometric-grid",
  title: "Jackson $q$-calculus on a geometric grid: fundamental theorem, $q$-Leibniz rule and the failure of the naive chain rule",
  lean: { ref: "qou:QOU.MathlibInfra.ThomaeJacksonCalculus.jackson_calculus_geometric_grid",
    validation: "not_checked",
  },
  uses: ["def:q-step"],
  cites: ["gasper-rahman-2004"],
  proofs: ["prf:jackson-q-calculus-geometric-grid"],
  tags: ["q-calculus", "jackson-derivative", "jackson-integral", "q-difference", "leibniz-rule"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-pgbd: lean.ref is now `jackson_calculus_geometric_grid` (`lean/QCalculus/JacksonGridStatements.lean`), which states all five parts, the relation of part 4 to the derivative and the numbers of the last paragraph; before, it named one equation of part 1." },
    { kind: "status", date: "2026-12-26", body: "New block for a QCalculus Lean module with no block (bean qou-3cqv, epic qou-qm2d). Module: lean/QCalculus/ThomaeJacksonCalculus.lean (namespace QOU.MathlibInfra.ThomaeJacksonCalculus) together with lean/QCalculus/QDifferenceOperator.lean (namespace QOU.MathlibExt.QDifferenceOperator), no sorry and no axiom. Part 1 is qIntegral_fwd_qDeriv_fwd (lean.ref), qIntegral_bwd_qDeriv_bwd and qIntegral_bwd_qDeriv_bwd_succ; part 2 is qIntegral_bwd_eq_inv_mul_fwd; part 3 is qDeriv_fwd_mul, qDeriv_fwd_mul_symm and qDeriv_bwd_mul (the Lean states them for every x, with Ring.inverse of a non-unit equal to 0; the block states them where the denominators are units); part 4 is qDiff_mul, qDiff_pow and qDiff_comp_monomial (with qDiff_add and qDiff_const_mul); part 5 is qDiff_comp_no_naive_chain. The QDifferenceOperator docstring calls the inner function of that counterexample non-monomial; it is y^2, a monomial, and the block states the counterexample as the Lean proves it." },
  ],
});
