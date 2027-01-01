import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:photon-cartan-split",
  title: "The photon on the $(2,1)$ block: the vertex $V = \\sigma_0\\sigma_1^{-1}$, a Cartan split, and the off-diagonal product $-[3]_q/[2]_q^2$",
  lean: { ref: "qou:QOU.MassTheory.PhotonCartanSplit.photon_cartan_split_flag_free", validation: "not_checked" },
  uses: ["def:photon"],
  tags: ["photon", "hecke-algebra", "standard-representation", "cartan-decomposition"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Owner card 2026-12-22, \"Restate it in the block\": item 3 is restated with no basis or flag. 𝔨 is the centraliser of σ₀ and 𝔭 the h-anticommutant, i.e. the Peirce decomposition for e = [2]⁻¹(σ₀ + q⁻¹), which closes bean qou-ug27. Lean: `QOU/MassTheory/PhotonCartanSplitPeirce.lean` (namespace `QOU.MassTheory.PhotonCartanSplitPeirce`: `comm_k_p`, `comm_p_p`, `mul_p_p`, `s_mul_e`, `e_mul_s`, `e_idem`, `decomp`, `kpart_mem`, `ppart_mem`, `k_inf_p`), over any commutative ring with q·q⁻¹ = 1 and [2]·[2]⁻¹ = 1, in any R-algebra. The block part (`J_s1`, `inK_s1_iff`, `inP_s1_iff`) and the bundled `photon_cartan_split_flag_free` are in `QOU/MassTheory/PhotonCartanSplit.lean`. No sorry." },
    { kind: "status", date: "2026-12-14", body: "Issue #14267: closing paragraph restates the flag-invariant quantities in the loop value δ = [2]_q (Lean `QOU.StandardModel.VacuumRingDescent.one_add_h_sq_eq`, `chebU_cassini`, `qint_eq`); the statement is unchanged." },
    { kind: "status", date: "2026-11-30", body: "Owner task 2026-11-30 (~19:10Z), relayed by the M_tower lead: \"Check these assertions and prove them and lean and put them in the paper to help explain things.\" Source: row P6 of `docs/external/2026-11-30-owner-paste-triage-steps-photon-charp.md` (branch claude/mtower-paste-triage-2026-11-30). Every item is proved in Lean: `QOU/MassTheory/PhotonCartanSplit.lean` (namespace `QOU.MassTheory.PhotonCartanSplit`): `s1_quad`, `s2_quad`, `s2_mul_inv`, `braid`, `V_eq`, `s2_trace`, `s2_det`, `V_trace`, `V_det`, `V_offdiag`, `tauP`, `kappa4`, `offdiag_eq_neg_tauP_eq_kappa4`, `qint_cassini`, `offdiag_product_traces`, `offdiag_product_diag_conj`, `comm_off_off`, `comm_diag_off`, `triple_off`, `s1_mem_k`, `p_parts`, `photon_p_part`, `transverse_traceless`, `one_dim_braid_eq`. Over a commutative ring with inverse witnesses q·q⁻¹ = 1 and [2]·[2]⁻¹ = 1 (the QouUniversalInput units q and q²+1 = q[2]); no sorry; axioms propext/Classical.choice/Quot.sound. Checked against the photon ruling (skills/local/qou-model-rulings.md: 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹; the paste is 1-indexed). The matrix for σ₁ is the corpus `QOU.Molecular.H2RuledElectron.stdTwo` up to diagonal rescaling of the second basis vector (by [3]_q/[2]_q, so when [3]_q is also a unit), which leaves the off-diagonal product unchanged." },
    { kind: "note", date: "2026-11-30", body: "Resolved 2026-12-22 (see the status note above). The 𝔨⊕𝔭 split was stated as depending on the Gelfand–Tsetlin flag; bean qou-ug27 asked for a flag-independent formulation." },
  ],
  proofs: ["prf:photon-cartan-split"],
});
