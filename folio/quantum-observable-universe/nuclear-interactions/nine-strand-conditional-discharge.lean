import QOU.Nuclear.NineStrandConditionalDischarge

/-!
Sibling Lean file for [`prop:nine-strand-conditional-discharge`](nine-strand-conditional-discharge.md).

The canonical `[CommRing R]`, `[IsStrictOrderedRing S]`, and `ℚ` declarations —
`neutral_lepton_pair_kms_weight_eq_one`, `vacuum6_vs_hopf_closure_distinct`,
`bflp_torus_cut_partial_trace_commRing`, `partial_tau_boundary_weight_drop`,
`stinespring_resolves_r1_vs_hopf`, `no_commRing_metric_isometry_wl6MinMatrix`,
`gaussian_eisenstein_quadratic_disjoint_rat`, `weyl_balanced_gq_sinh_bar_even_commRing`,
`fifteen_strand_tritium_qbeta_reduction`, and `nine_strand_conditional_discharge_package` — live in
[`QOU.Nuclear.NineStrandConditionalDischarge`](../lean/QOU/Nuclear/NineStrandConditionalDischarge.lean),
`lean.ref` is `qou:QOU.Nuclear.NineStrandConditionalDischargeBlock.nine_strand_conditional_discharge_full` below.

-- Ref: [leitner2026] prop:nine-strand-conditional-discharge — content block
-/

set_option autoImplicit false

namespace QOU.Nuclear.NineStrandConditionalDischargeBlock

open Matrix
open QOU.Mass.GammaGammaWordSelection
open QOU.QBeta.GammaGammaLeptonPair
open QOU.Nuclear.NineStrandBetaAmplitude
open QOU.Nuclear.NineStrandConjectureReductions
open QOU.Nuclear.NineStrandConditionalDischarge

/-- **`prop:nine-strand-conditional-discharge`, items 1–7 in one statement.**

`nine_strand_conditional_discharge_package` (the previous `lean.ref`) covers items 1, 2, 4, 7 in
part and takes `E_Ω = 0` as an instance. This theorem covers every item and states the two
postulates of item 2 as the statement does: the pre-split sector *is* `Ω_init` (the balance is
taken with `E_Ω = E_rest(Ω_init)` for a closure-invariant, split-additive `E_rest`), and the energy
balance holds. `E_rest(Ω_init) = 0` is then derived (`stinespring_resolves_r1_vs_hopf`), not assumed.

Each conjunct is a library lemma of `QOU.Nuclear.NineStrandConditionalDischarge`:
item 1 `partial_tau_boundary_weight_drop`, `neutral_lepton_pair_kms_weight_eq_one`;
item 2 `vacuum6_vs_hopf_closure_distinct`, `bflp_torus_cut_partial_trace_commRing`,
`stinespring_seed_whitening_iff`, `densityBornNormalized_trace_eq`,
`stinespring_resolves_r1_vs_hopf`; item 3 `wl6MinMatrix_mul_inv`, `wl6MinInvMatrix_trace_commRing`,
`no_commRing_metric_isometry_wl6MinMatrix`, `no_ordered_metric_isometry_wl6MinMatrix`,
`bar_jimbo_metric_identity_commRing`, `wl6_hilbert_schmidt_gram_trace_commRing`,
`onesided_linear_fL_reverses_kms_order`; item 4 `gaussian_torus_and_octahedral_commensurability_commRing`,
`gaussian_eisenstein_quadratic_disjoint_rat`, `weyl_balanced_gq_sinh_bar_even_commRing`;
item 5 `c9_lambda_vs_e0_classical_limit_commRing`; item 6 `schwinger_slot_discrimination_commRing`,
`schwinger_slot_ordering`; item 7 `k3ReducedLaplacian_det_and_full_det_zero`,
`mirror_doublet_k3_strong_tellegen_eq`, `fifteen_strand_tritium_qbeta_reduction`.

Not included: the rational scale hierarchy of item 5 on `q ∈ [1.1099, 1.1100]`
(`c9_lambda_scale_hierarchy_rat`), because that interval is the numerical proton pin `q₀`.

-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/nine-strand-conditional-discharge.md -/
theorem nine_strand_conditional_discharge_full
    {α β R K Cl : Type*} [Fintype α] [DecidableEq α] [Fintype β] [DecidableEq β]
    [CommRing R] [Nontrivial R] [CommRing K]
    (L : UnitLog R K) (Λ mn mp me ΔF E_Coul_H3 E_Coul_He3 a V : K) (q u κ tc : Rˣ)
    -- item 1 data
    (f_lep : Matrix β β R →ₗ[R] R) (hf_tr : ∀ A B : Matrix β β R, f_lep (A * B) = f_lep (B * A))
    (b₀ : β) (hb₀ : f_lep (Matrix.single b₀ b₀ 1) = 1)
    (hΔ : ΔF = kmsEnergy L Λ ((kWeight q 1 3 * tc) * kWeight q 3 6 * κ) -
        kmsEnergy L Λ ((kWeight q 2 3 * tc) * kmsChargeWeight q ((1 : ℤ) + (-1 : ℤ)) * κ))
    -- item 2 data and the two postulates
    (K_A : Matrix α α R) (ρ₀ U_B : Matrix β β R) (hρ₀ : ρ₀.trace = 1) (hUB : U_Bᵀ * U_B = 1)
    (S0 : Matrix (α × β) α R) (WL P0 : Matrix β β R) (ρ : Matrix α α R) (invN : R)
    (hNorm : invN * (WLᵀ * WL * P0).trace = 1)
    (E : ClosureInvariantRestEnergy Cl K) (L_cl : Cl) (hL_rest : E.restEnergy L_cl = me)
    [hBal : NineStrandEnergyBalance mn mp me (E.restEnergy E.sixUnknots) ΔF]
    -- item 3 data
    (hq4 : 3 * ((q : R) ^ 4 - (((q⁻¹ : Rˣ) : R)) ^ 4) ≠ 0)
    {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S] (p : Sˣ) (hp : 1 < (p : S))
    -- item 4 data
    (d2_i : R) (m : ℕ)
    -- item 5 data
    (E0 E0_tower meR : R) (hE0 : (q : R) * ((q : R) - 1) * E0 = meR)
    (hEtow : ((q : R) - 1) * (2 * (q : R) - 1) * E0_tower = (q : R) * meR)
    -- item 6 data
    (meS ΔFS aS : S) (haS : 0 < aS) (hmeS : 0 < meS) (hΔS : meS < ΔFS)
    -- item 7 data
    (χnn χpp χnp g01 g02 g12 : R) (hcs : χpp = χnn) (F : Matrix (Fin 2) (Fin 2) R → R → K) :
    -- item 1
    (((rho21S1 q * rho21S2 q * rho21S1 q = rho21S2 q * rho21S1 q * rho21S2 q ∧
        rho21Delta3 q = !![(0 : R), -1; -1, 0] ∧ rho21Delta3 q * rho21Delta3 q = 1) ∧
      PartialTauBoundaryWeightDrop R β q f_lep) ∧
     ((∀ a b : ℤ, kmsChargeWeight q (a + b) = kmsChargeWeight q a * kmsChargeWeight q b) ∧
      kmsChargeWeight q ((1 : ℤ) + (-1 : ℤ)) = 1 ∧ kWeight q 3 6 = 1 ∧
      NineStrandSaddleFactorises L Λ q ΔF ∧ ΔF = 2 * Λ * L q)) ∧
    -- item 2
    ((numComponents (wordPerm 6 vacuumWord6) = 6 ∧
        numComponents (wordPerm 6 leptonWordV0SqV1) = 4 ∧
        twiceSetLinking 6 vacuumWord6 hopfCompA hopfCompB = 0 ∧
        twiceSetLinking 6 leptonWordV0SqV1 hopfCompA hopfCompB = 2) ∧
      ((U_B * ρ₀ * U_Bᵀ).trace = 1 ∧
        partialTraceBoundary (Matrix.kroneckerMap (· * ·) K_A ρ₀) = K_A ∧
        partialTraceBoundary (Matrix.kroneckerMap (· * ·) K_A (U_B * ρ₀ * U_Bᵀ)) = K_A ∧
        ∃ W : Matrix (Fin 2) (Fin 2) R, Wᵀ * W = 1 ∧ W ≠ 1) ∧
      ((liftLepton (α := α) WL * S0)ᵀ * (liftLepton (α := α) WL * S0) = 1 ↔
        S0ᵀ * liftLepton (α := α) (WLᵀ * WL) * S0 = 1) ∧
      (invN • (WL * P0 * WLᵀ)).trace = 1 ∧
      ((E.restEnergy E.sixUnknots = 0 ∧ (me ≠ 0 → E.sixUnknots ≠ L_cl)) ∧
        mn - mp = me + ΔF ∧ qValue mn mp me = 2 * Λ * L q)) ∧
    -- item 3
    (wl6MinMatrix q * wl6MinInvMatrix q = 1 ∧
      ((wl6MinMatrix q).trace =
          3 * (((q⁻¹ : Rˣ) : R)) ^ 4 - 4 * ((q : R) - (((q⁻¹ : Rˣ) : R))) ^ 2 ∧
        (wl6MinInvMatrix q).trace = 3 * (q : R) ^ 4 - 4 * ((q : R) - (((q⁻¹ : Rˣ) : R))) ^ 2 ∧
        (wl6MinInvMatrix q).trace - (wl6MinMatrix q).trace =
          3 * ((q : R) ^ 4 - (((q⁻¹ : Rˣ) : R)) ^ 4)) ∧
      (∀ G : (Matrix WL6Idx WL6Idx R)ˣ,
        (wl6MinMatrix q)ᵀ * (G : Matrix WL6Idx WL6Idx R) * wl6MinMatrix q ≠ G) ∧
      (∀ G : (Matrix WL6Idx WL6Idx S)ˣ,
        (wl6MinMatrix p)ᵀ * (G : Matrix WL6Idx WL6Idx S) * wl6MinMatrix p ≠ G) ∧
      (let h : R := (q : R) - (((q⁻¹ : Rˣ) : R));
        (jimboBlock (-h))ᵀ * barJimboMetric h * jimboBlock h = barJimboMetric h ∧
        (barJimboMetric (-h))ᵀ = barJimboMetric h ∧
        (barJimboMetric h).det = ((q : R) + (((q⁻¹ : Rˣ) : R))) ^ 2) ∧
      ((wl6MinMatrix q)ᵀ * wl6MinMatrix q).trace =
        (((q⁻¹ : Rˣ) : R)) ^ 8 *
          (3 * (q : R) ^ 14 - 2 * (q : R) ^ 12 + 2 * (q : R) ^ 10 + 12 * (q : R) ^ 8 -
            7 * (q : R) ^ 6 + 10 * (q : R) ^ 4 - 6 * (q : R) ^ 2 + 3) ∧
      ((p : S) ^ 2 * (wl6MinMatrix p).trace < 3 ∧ (3 : S) < 15 ∧
        (15 : S) < ((p : S) + (((p⁻¹ : Sˣ) : S))) ^ 5 ∧
        ((p : S) + (((p⁻¹ : Sˣ) : S))) ^ 5 < ((p : S) + (((p⁻¹ : Sˣ) : S))) ^ 6)) ∧
    -- item 4
    (((gaussianSquareTorusBasis R).det = 1 ∧ 2 * (4 * d2_i) = 8 * d2_i ∧
        gaussianPairMul ((0 : R), (1 : R)) ((0 : R), (1 : R)) = (-1, 0) ∧
        gaussianPairMul ((1 : R), (-1 : R)) ((1 : R), (1 : R)) = (2, 0)) ∧
      ((∀ r : ℚ, (eisensteinFieldDiscriminant : ℚ) ≠ (gaussianFieldDiscriminant : ℚ) * r ^ 2) ∧
        (∀ x y : ℚ, gaussianPairMul (x, y) (x, y) ≠ (-3, 0)) ∧
        (∀ x y : ℚ, ¬ ((x ^ 2 - y ^ 2) + x + 1 = 0 ∧ (2 * x * y) + y = 0))) ∧
      (weylSinhHalf u⁻¹ = -weylSinhHalf u ∧ weylModeDen u⁻¹ m = -weylModeDen u m ∧
        weylSinhHalf u⁻¹ * weylModeDen u m = weylSinhHalf u * weylModeDen u⁻¹ m ∧
        ((p : S) - 1) * (1 - (p : S)) ≠ (((p⁻¹ : Sˣ) : S) - 1) * (1 - (((p⁻¹ : Sˣ) : S))))) ∧
    -- item 5
    (2 * (V * me) * L 1 = 0 ∧
      (q : R) * ((q : R) - 1) * (1 - (1 - (((q⁻¹ : Rˣ) : R))) ^ 2) =
        (((q⁻¹ : Rˣ) : R)) * ((q : R) - 1) * (2 * (q : R) - 1) ∧
      (q : R) * (2 * E0 * ((q : R) - 1)) = 2 * meR ∧
      (2 * (q : R) - 1) * (2 * E0_tower * ((q : R) - 1)) = 2 * (q : R) * meR) ∧
    -- item 6
    ((ΔF * (1 + a) - ΔF = a * ΔF ∧ ΔF * (1 + a) - (ΔF + a * me) = a * (ΔF - me) ∧
        (mn - (mp + me * (1 + a))) - ΔF = -(a * me)) ∧
      (ΔFS - aS * meS < ΔFS ∧ ΔFS < ΔFS + aS * meS ∧ ΔFS + aS * meS < ΔFS * (1 + aS))) ∧
    -- item 7
    ((k3ReducedLaplacian g01 g02 g12).det = g01 * g02 + g01 * g12 + g02 * g12 ∧
      (k3FullLaplacian g01 g02 g12).det = 0) ∧
    (helium3K3Laplacian χpp χnp = tritiumK3Laplacian χnn χnp ∧
      (tritiumK3Laplacian χnn χnp).det = χnp * (2 * χnn + χnp) ∧
      (helium3K3Laplacian χpp χnp).det = (tritiumK3Laplacian χnn χnp).det ∧
      F (helium3K3Laplacian χpp χnp) (χpp * χnp * χnp) -
        F (tritiumK3Laplacian χnn χnp) (χnn * χnp * χnp) = 0) ∧
    qValueTritium mn mp me
        (F (tritiumK3Laplacian χnn χnp) (χnn * χnp * χnp) - E_Coul_H3)
        (F (helium3K3Laplacian χpp χnp) (χpp * χnp * χnp) - E_Coul_He3) =
      2 * Λ * L q - (E_Coul_He3 - E_Coul_H3) := by
  -- item 1
  have h1a := partial_tau_boundary_weight_drop q f_lep hf_tr b₀ hb₀
  have h1b := neutral_lepton_pair_kms_weight_eq_one L Λ ΔF q κ tc hΔ
  obtain ⟨_, hpair, hk36, _, _⟩ := h1b
  -- item 2
  have hΔ1 : ΔF = kmsEnergy L Λ ((kWeight q 1 3 * tc) * (1 : Rˣ) * κ) -
      kmsEnergy L Λ ((kWeight q 2 3 * tc) * (1 : Rˣ) * κ) := by
    rw [hk36, hpair] at hΔ; exact hΔ
  obtain ⟨hR1, hHopf, _, _, hQ⟩ :=
    stinespring_resolves_r1_vs_hopf E L_cl L Λ mn mp me ΔF q κ tc hL_rest hΔ1
  haveI : NineStrandEnergyBalance mn mp me (0 : K) ΔF :=
    ⟨by have hb := hBal.balance; rwa [hR1.1] at hb⟩
  obtain ⟨htr, hpt0, hptL, _, _, hW⟩ :=
    bflp_torus_cut_partial_trace_commRing (K := K) K_A ρ₀ U_B hρ₀ hUB mn mp me ΔF
  obtain ⟨_, _, hv6, hh4, hlk0, hlk2, _⟩ := vacuum6_vs_hopf_closure_distinct
  -- item 3
  have hHS := wl6_hilbert_schmidt_gram_trace_commRing q
  obtain ⟨o1, o2, _, o4, o5⟩ := onesided_linear_fL_reverses_kms_order p hp
  -- item 5
  obtain ⟨c1, _, c3, c4, c5⟩ := c9_lambda_vs_e0_classical_limit_commRing L V me q E0 E0_tower meR hE0 hEtow
  have h7a := k3ReducedLaplacian_det_and_full_det_zero g01 g02 g12
  exact ⟨⟨h1a, neutral_lepton_pair_kms_weight_eq_one L Λ ΔF q κ tc hΔ⟩,
    ⟨⟨hv6, hh4, hlk0, hlk2⟩, ⟨htr, hpt0, hptL, hW⟩, stinespring_seed_whitening_iff WL S0,
      (densityBornNormalized_trace_eq ρ WL P0 invN hNorm).1, ⟨hR1, hHopf.carried, hQ⟩⟩,
    ⟨wl6MinMatrix_mul_inv q, wl6MinInvMatrix_trace_commRing q,
      no_commRing_metric_isometry_wl6MinMatrix q hq4, no_ordered_metric_isometry_wl6MinMatrix p hp,
      bar_jimbo_metric_identity_commRing q, hHS.1, ⟨o1, o2, o4, o5⟩⟩,
    ⟨gaussian_torus_and_octahedral_commensurability_commRing d2_i,
      gaussian_eisenstein_quadratic_disjoint_rat,
      weyl_balanced_gq_sinh_bar_even_commRing u m p hp⟩,
    ⟨c1, c3, c4, c5⟩,
    ⟨schwinger_slot_discrimination_commRing mn mp me ΔF a hHopf.carried,
      schwinger_slot_ordering meS ΔFS aS haS hmeS hΔS⟩,
    h7a, mirror_doublet_k3_strong_tellegen_eq χnn χpp χnp hcs F,
    (fifteen_strand_tritium_qbeta_reduction L mn mp me Λ E_Coul_H3 E_Coul_He3 q χnn χpp χnp hcs F
      hQ).2⟩

end QOU.Nuclear.NineStrandConditionalDischargeBlock
