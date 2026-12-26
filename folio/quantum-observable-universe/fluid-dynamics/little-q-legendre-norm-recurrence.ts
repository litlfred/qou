import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:little-q-legendre-norm-recurrence",
  title: "Haar norms, recurrence and raising coupling of the little q-Legendre modes",
  lean: { ref: "qou:QOU.FluidDynamics.QLegendreNorm.H_eq_prod" },
  proofs: ["prf:little-q-legendre-norm-recurrence"],
  uses: ["prop:oq-su2-q-laplacian-eigenbasis", "prop:haar-energy-budget-q-laplacian"],
  cites: ["koornwinder1990", "gasper-rahman-2004"],
  tags: ["little-q-legendre", "haar-state", "three-term-recurrence", "quantum-su2"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-r6wy). Lean, sorry-free: `q_ns_qlegendre_norm` (`H_eq_prod`, `haarState_jacobiPoly_sq_eq`, `coupling_raise_sq`, `H_pos_of_one_lt`, `H_pos_of_lt_one`), `q_ns_qlegendre_recurrence` (`X_mul_mp_zero`, `X_mul_mp_succ`, `tb_eq`, `bco_eq`), `q_ns_triad_raising_coupling` (`coupling_eq_zero_of_lt`, `coupling_raise`). Lean states (c) for the unnormalised `jacobiPoly`; both sides scale by the same squares of leading coefficients, which gives the monic form." },
  ],
});
