import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:triad-coupling-spectral-sign-law",
  title: "The triad coupling of the q-Laplacian: an exact law and its signs",
  lean: { ref: "qou:QOU.FluidDynamics.GammaSignLaw.triad_coupling_sign_law" },
  proofs: ["prf:triad-coupling-spectral-sign-law"],
  uses: ["prop:little-q-legendre-norm-recurrence"],
  cites: ["koornwinder1990"],
  tags: ["triad", "little-q-legendre", "linearisation-coefficient", "quantum-su2"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.FluidDynamics.GammaSignLaw.triad_coupling_sign_law. Axioms propext, Classical.choice, Quot.sound at most. Issue #21134." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-r6wy). Lean, sorry-free: `q_ns_triad_eigen_signs` (`lap_mul_ev`, `haarState_gamma_jacobi`, `haarState_gamma_jacobi_eq_zero_of_lt`, `haarState_gamma_jacobi_eq_zero_of_gt`, `haarState_pair_jacobi_self`, `haarState_pair_jacobi_self_ne_zero`), `q_ns_spin_chain` (`comm_rel`, `fieldPlus_chainF`, `fieldMinus_chainE`), `q_ns_lagrange_square` (`phi_aeval_chain`, `diag_sq_nonneg`), `q_ns_triple_product_positivity.haar_triple_nonneg`, `q_ns_gamma_sign_law` (`gamma_le_zero_of_le`, `gamma_nonneg_of_ge`, `gamma_pos_top`, `gamma_roles_sum_nonpos`), `q_ns_eigenvalue_cut` (`gainer_shallow_donors_shallow`, `deep_never_feeds_shallow`). Lean uses `jacobiPoly`, whose leading coefficient is a product of positive differences of eigenvalues for q > 0, so signs agree with the monic polynomials." },
  ],
});
