import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:suq2-kirchhoff-gyrator-right-hand-rule",
  lean: {
    ref: "qou:QOU.Core.Suq2NetworkElectrodynamics.suq2_network_electrodynamics_full",
  },
  title:
    "$\\mathrm{SU}_q(2)$ circuit and electrodynamic structure: Kirchhoff neutrality, spatial cross product, canonical right-hand rule, Tellegen gyrator inductance, and skein loop amplification",
  uses: [
    "def:quantum-observable-universe",
    "thm:su2-emergence",
    "prop:spin-labels",
    "prop:rank-two-fibre-jimbo-braiding",
    "def:electrical-network",
    "prop:kron-groebner-elimination",
  ],
  cites: [
    "weyl1923",
    "temperley-lieb1971",
    "maxwell1873treatise2",
  ],
  proofs: ["prf:suq2-kirchhoff-gyrator-right-hand-rule"],
  tags: [
    "su2",
    "quantum-group",
    "electrical-network",
    "kirchhoff",
    "gyrator",
    "inductance",
    "right-hand-rule",
    "temperley-lieb",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "The cited input (Jimbo's braiding and the adjoint complement, from \\cite{kassel1995}) is proved in prop:rank-two-fibre-jimbo-braiding. That the fibre is the two-dimensional U_q(sl2)-module stays a hypothesis of the setting. Bean qou-rk2f." },
    { kind: "note", date: "2026-12-14", body: "Relocated from the block prose by the jargon/voice drain (2026-12-14): the loop rule of \\cite{temperley-lieb1971} (proved on 2026-12-23, `temperley_lieb_loop_rule`) | This identification is taken from those sources; its Lean statement is pending;" },
    {
      kind: "status",
      date: "2026-12-01",
      body: "Epic qou-ijm3 / bean qou-h8wz; owner directive 2026-12-01 (\"lean prove all we can around network rerouting and collision ... what does suq2 do here? i guess we get right hand rule, other current/electricity type equations for free from QOU axioms\"). Lean, sorry-free over `[CommRing R]` and `[Field K] [LinearOrder K] [IsStrictOrderedRing K]` (`0` `ℝ`/`ℂ` imports, standard axioms propext/Classical.choice/Quot.sound only): `QOU/Core/Suq2NetworkElectrodynamics.lean` (`temperley_lieb_loop_rule`, `kcl_at_internal_of_intertwiner`, `global_flux_zero`, `boundary_kcl_of_intertwiner`, `tellegen_power_balance`, `tellegen_orthogonality`, `clebsch_gordan_triangle_iff`, `suq2_intertwiner_implies_kirchhoff`, `spin_half_tensor_triplet_rank`, `sl2EquivVec3`, `sl2Bracket_trace_zero`, `trace_mul_sl2Bracket_self_left`, `trace_mul_sl2Bracket_self_right`, `sl2Bracket_jacobi`, `sl2Bracket_sq_eq_trace_det`, `hat3_commutator_eq_cross3`, `cross3_lagrange_identity`, `rCheckFund_mul_inv`, `rCheckFund_hecke`, `rCheckFund_clasp_diff`, `hopf_ampere_quantum_trace`, `heckeDiff_mirror_neg`, `right_hand_clasp_pos`, `suq2_spatial_cross_product_and_chirality`, `capMat_two_smul_decomp`, `capMat_sym_gyrator_decomp`, `gyrator_constitutive`, `gyrator_power_zero`, `gyrator_capacitive_load_is_inductor`, `symmetric_capacitive_load_is_negative`, `emergent_inductance_pos`, `lc_gyrator_eigenfreq_pos`, `suq2_cap_gyrator_and_emergent_inductance`, `cycleRank_K2`, `cycleRank_K3`, `cycleRank_K4`, `cycleRank_complete`, `twoQ_gt_two_of_pos_ne_one`, `tlLoopWeight_bernoulli_lower`, `tlLoopWeight_K4_strict_superadditive`, `skein_cycle_weight_super_additive`, `suq2_network_electrodynamics_package`). 2026-12-07: `suq2_network_electrodynamics_full` (same file) states every clause of the four items in the asserted generality (algebra over `[CommRing R]`, signs over an ordered field with `q > 0`, the right-hand rule with `q > 1`) and is now the `lean.ref`; the package, which fixes `q > 1` and keeps one clause per item, stays as a summary. Standard axioms. Numerical check at `mp.dps = 80` (`physical_proton`): `computations/probes/suq2_network_electrodynamics_probe.py`.",
    },
  ],
});
