import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:little-q-legendre-norm-recurrence",
  title: "Haar norms, recurrence and raising coupling of the little q-Legendre modes",
  lean: { ref: "qou:QOU.FluidDynamics.QLegendreRecurrence.little_q_legendre_norm_recurrence" },
  proofs: ["prf:little-q-legendre-norm-recurrence"],
  uses: ["prop:oq-su2-q-laplacian-eigenbasis", "prop:haar-energy-budget-q-laplacian"],
  cites: ["koornwinder1990", "gasper-rahman-2004"],
  tags: ["little-q-legendre", "haar-state", "three-term-recurrence", "quantum-su2"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.FluidDynamics.QLegendreRecurrence.little_q_legendre_norm_recurrence. Axioms propext, Classical.choice, Quot.sound at most. Issue #21134." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-r6wy). Restated over a commutative ring, with q = 1 included (bean qou-aq30). Lean, sorry-free: `q_ns_qlegendre_norm` (`step_factor`, `H_eq_prod`, `H_isUnit`, `haarState_jacobiPoly_sq_eq`, `coupling_raise_sq`, `H_pos`), `q_ns_qlegendre_recurrence` (`X_mul_mp_zero`, `X_mul_mp_succ`, `tb_mul`, `bco_mul`, `bco_eq`), `q_ns_triad_raising_coupling` (`coupling_eq_zero_of_lt`, `coupling_raise`). Lean states (c) for the unnormalised `jacobiPoly`; both sides scale by the same squares of leading coefficients, which gives the monic form." },
  ],
});
