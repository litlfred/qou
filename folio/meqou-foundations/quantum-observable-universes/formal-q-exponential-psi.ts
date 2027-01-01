import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:formal-q-exponential-psi",
  title: "The Fock–Goncharov $q$-exponential $\\Psi_q$: difference equation, inverse, product and logarithmic derivative",
  lean: { ref: "qou:QCalculus.QExponential.formal_q_exponential_psi",
    validation: "not_checked",
  },
  cites: ["fock-goncharov2009", "goncharov-kenyon2013"],
  proofs: ["prf:formal-q-exponential-psi"],
  tags: ["q-exponential", "quantum-dilogarithm", "q-difference", "formal-power-series", "q-pochhammer"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-tnpg. lean.ref now names one theorem that states every item; no sorry, standard axioms only." },
    { kind: "status", date: "2026-12-26", body: "New block for a QCalculus Lean module with no block (bean qou-3cqv, epic qou-qm2d). Module: lean/QCalculus/QExponential.lean, no sorry and no axiom. Part 1 is rescale_psi with eq_const_mul_psi (lean.ref) and eq_of_rescale for the non-zero-divisor form; part 2 is psi_mul_psiInv; part 3 is prod_mul_psi, dvd_prod_sub_psiInv and coeff_prod_eq (with generic_X); part 4 is psi_inv and prod_mul_coeff_psi; part 5 is theta_psi and eq_psi_of_logDeriv. The module also proves qDilogInv_eq_psi (the series qDilogInv of QuantumDilogarithmInfinite is Psi_q), not stated here. The module docstring records a sign discrepancy with the printed log Psi_q of Fock-Goncharov; it is a comment, not a Lean theorem, and is not stated in this block." },
  ],
});
