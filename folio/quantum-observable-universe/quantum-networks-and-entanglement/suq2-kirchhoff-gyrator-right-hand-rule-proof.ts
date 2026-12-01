import { proof } from "../../schema/builders";

export default proof({
  label: "prf:suq2-kirchhoff-gyrator-right-hand-rule",
  of: "prop:suq2-kirchhoff-gyrator-right-hand-rule",
  title: "Proof of the $\\mathrm{SU}_q(2)$ circuit and electrodynamic proposition",
  uses: [
    "prop:suq2-kirchhoff-gyrator-right-hand-rule",
    "def:quantum-observable-universe",
    "thm:su2-emergence",
    "prop:spin-labels",
    "def:electrical-network",
    "prop:kron-groebner-elimination",
  ],
  lean: {
    ref: "qou:QOU.Core.Suq2NetworkElectrodynamics.suq2_network_electrodynamics_package",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-01",
      body: "Lean, sorry-free, by item in `QOU/Core/Suq2NetworkElectrodynamics.lean`. Item 1: `kcl_at_internal_of_intertwiner`, `global_flux_zero`, `boundary_kcl_of_intertwiner`, `tellegen_power_balance`, `tellegen_orthogonality`, `clebsch_gordan_triangle_iff`, `suq2_intertwiner_implies_kirchhoff`; Item 2: `spin_half_tensor_triplet_rank`, `sl2EquivVec3`, `sl2Bracket_trace_zero`, `trace_mul_sl2Bracket_self_left`, `trace_mul_sl2Bracket_self_right`, `sl2Bracket_jacobi`, `sl2Bracket_sq_eq_trace_det`, `hat3_commutator_eq_cross3`, `cross3_lagrange_identity`, `rCheckFund_mul_inv`, `rCheckFund_hecke`, `rCheckFund_clasp_diff`, `hopf_ampere_quantum_trace`, `heckeDiff_mirror_neg`, `right_hand_clasp_pos`, `suq2_spatial_cross_product_and_chirality`; Item 3: `capMat_two_smul_decomp`, `capMat_sym_gyrator_decomp`, `gyrator_constitutive`, `gyrator_power_zero`, `gyrator_capacitive_load_is_inductor`, `symmetric_capacitive_load_is_negative`, `emergent_inductance_pos`, `lc_gyrator_eigenfreq_pos`, `suq2_cap_gyrator_and_emergent_inductance`; Item 4: `cycleRank_K2`, `cycleRank_K3`, `cycleRank_K4`, `cycleRank_complete`, `twoQ_gt_two_of_pos_ne_one`, `tlLoopWeight_bernoulli_lower`, `tlLoopWeight_K4_strict_superadditive`, `skein_cycle_weight_super_additive`.",
    },
  ],
});
