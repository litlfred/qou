import QOU.Nuclear.CKMWebPortCapAndModeSum

/-!
Sibling Lean file for [`prop:ckm-web-port-cap-and-mode-sum`](ckm-web-port-cap-and-mode-sum.md).

The canonical declarations — `ckm_ket_vs_density_port_cap`,
`siteIncidentSum_eq_two_mul_unorderedBondSum`, `ckm_discharges_three_strand_port_cap`,
`ckm_elliptic_square_reduction`, `mps_s3_s4_k3_k4_invariance`,
`orbitalModeSum_finite_identity`, `polylogNegTwoSeries_identities`, and
`modeSumMultiplierM1_proton_bracket` — live in
[`QOU.Nuclear.CKMWebPortCapAndModeSum`](../lean/QOU/Nuclear/CKMWebPortCapAndModeSum.lean),
`lean.ref` is `qou:QOU.Nuclear.CKMWebPortCapAndModeSumBlock.ckm_web_port_cap_and_mode_sum_full` below.

-- Ref: [leitner2026] prop:ckm-web-port-cap-and-mode-sum — content block
-/

set_option autoImplicit false

namespace QOU.Nuclear.CKMWebPortCapAndModeSumBlock

open QOU.Nuclear.CKMWebPortCapAndModeSum

/-- **`prop:ckm-web-port-cap-and-mode-sum`, items 1–3 without the proton-`q₀` bracket.**
Item 1: port counts, neutrality, handshake and `K₄` saturation (`ckm_ket_vs_density_port_cap`),
the handshaking identity (`siteIncidentSum_eq_two_mul_unorderedBondSum`) and both `3A` caps
(`ckm_discharges_three_strand_port_cap`). Item 2: `[2]_q² − [3]_q = 1`, circle, tadpole, bigon,
meridian and square reductions, `|S₃|`, `|S₄|`, `1440`, and `S₃`/`S₄` invariance. Item 3: the
finite mode-sum identity, the two formal power-series identities, and
`ℳ₁(q) = (1 + q⁻¹)/(1 − q⁻¹)³`, `q⁻¹ ℳ₁(q) = Li₋₂(q⁻¹)`.

The rational enclosures `1760 < Li₋₂(q⁻¹) < 1761`, `1954 < ℳ₁(q) < 1955` on the proton-pin
interval `[1109978, 1109979]·10⁻⁶` are **not** included: that interval is the numerical `q₀`, which
does not enter a statement here. They remain in the library as `modeSumMultiplierM1_proton_bracket`.

-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/ckm-web-port-cap-and-mode-sum.md -/
theorem ckm_web_port_cap_and_mode_sum_full
    {R : Type*} [CommRing R] {q q_inv : R} (hq : q * q_inv = 1)
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] (A : ℕ)
    {Ku : Type*} [CommRing Ku] {u : Ku} (hu : IsUnit u) :
    -- item 1
    (baryonKetWeb.totalPorts = 3 ∧ baryonDensityWeb.totalPorts = 6 ∧
      baryonDensityWeb.totalPorts = 2 * baryonKetWeb.totalPorts ∧
      baryonKetWeb.isSl3ColourNeutral ∧ baryonDensityWeb.isSl3ColourNeutral ∧
      ketColourTubeCap A ≤ pairwiseHandshakeCap baryonKetWeb A ∧
      pairwiseHandshakeCap baryonDensityWeb A = 3 * A ∧
      2 * (4 - 1) = baryonDensityWeb.totalPorts ∧
      baryonDensityWeb.totalPorts < 2 * (5 - 1)) ∧
    (∀ W : Matrix (Fin A) (Fin A) R, (∀ i j, W i j = W j i) → (∀ i, W i i = 0) →
      siteIncidentSum W = 2 * unorderedBondSum W) ∧
    ((∀ (W : Matrix (Fin A) (Fin A) K),
      (∀ i j, W i j = W j i) → (∀ i, W i i = 0) →
      (∀ i, ∑ j : Fin A, W i j ≤ (baryonDensityWeb.totalPorts : K)) →
      unorderedBondSum W ≤ 3 * (A : K)) ∧
    (∀ (Adj W_eff : Matrix (Fin A) (Fin A) K),
      (∀ i j, Adj i j = Adj j i) → (∀ i, Adj i i = 0) → (∀ i j, 0 ≤ Adj i j) →
      (∀ i j, W_eff i j = W_eff j i) → (∀ i, W_eff i i = 0) →
      (∀ i j, 2 * W_eff i j ≤
        Adj i j * (cap3Strand (∑ k, Adj i k) + cap3Strand (∑ k, Adj j k))) →
      unorderedBondSum W_eff ≤ 3 * (A : K))) ∧
    -- item 2
    (qTwo q q_inv ^ 2 - qThree q q_inv = 1 ∧
      sl3QuantumTrace q q_inv (1 : Matrix (Fin 3) (Fin 3) R) = qThree q q_inv ∧
      (∀ i j : Fin 3, i ≠ j → sl3QuantumTrace q q_inv (offDiagChevalley i j) = 0) ∧
      ckmBigonGen q q_inv * ckmBigonGen q q_inv = qTwo q q_inv • ckmBigonGen q q_inv ∧
      cupCapMeridian q q_inv * cupCapMeridian q q_inv = qThree q q_inv • cupCapMeridian q q_inv ∧
      doubleCapContract q q_inv (1 : Matrix (Fin 3 × Fin 3) (Fin 3 × Fin 3) R) = qThree q q_inv ∧
      doubleCapContract q q_inv (cupCapMeridian q q_inv) = qThree q q_inv ^ 2 ∧
      doubleCapContract q q_inv (ckmSquareOp q q_inv) = qTwo q q_inv ^ 2 * qThree q q_inv) ∧
    (Fintype.card (Equiv.Perm (Fin 3)) = 6 ∧ Fintype.card (Equiv.Perm (Fin 4)) = 24 ∧
      oneDimK4BraidOrderingCount = 1440) ∧
    (∀ (w : R → R → R) (x3 : Fin 3 → R) (σ3 : Equiv.Perm (Fin 3)) (M3 : Matrix (Fin 3) (Fin 3) R)
        (x4 : Fin 4 → R) (σ4 : Equiv.Perm (Fin 4)) (M4 : Matrix (Fin 4) (Fin 4) R),
      sphericalCompleteWebEval w (x3 ∘ σ3) = sphericalCompleteWebEval w x3 ∧
        (1 + M3.submatrix σ3 σ3).det = (1 + M3).det ∧
        sphericalCompleteWebEval w (x4 ∘ σ4) = sphericalCompleteWebEval w x4 ∧
        (1 + M4.submatrix σ4 σ4).det = (1 + M4).det) ∧
    -- item 3
    (∀ (p : R) (N : ℕ), (1 - p) ^ 3 * orbitalModeSumTrunc p N =
      p * (1 + p) - p ^ (N + 1) *
        (((N : R) + 1) ^ 2 - (2 * (N : R) ^ 2 + 2 * (N : R) - 1) * p + (N : R) ^ 2 * p ^ 2)) ∧
    ((1 - PowerSeries.X : PowerSeries ℚ) ^ 3 * polylogNegTwoSeries =
        PowerSeries.X * (1 + PowerSeries.X) ∧
      polylogNegTwoSeries = PowerSeries.X * (1 + PowerSeries.X) * invOneSubCubedSeries) ∧
    (modeSumMultiplierM1 u = (1 + Ring.inverse u) * Ring.inverse ((1 - Ring.inverse u) ^ 3) ∧
      Ring.inverse u * modeSumMultiplierM1 u = polylogNegTwoClosed (Ring.inverse u)) :=
  ⟨ckm_ket_vs_density_port_cap A,
    fun W hS hD => siteIncidentSum_eq_two_mul_unorderedBondSum W hS hD,
    ckm_discharges_three_strand_port_cap,
    ⟨qTwo_sq_sub_qThree hq, ckmCircleTrace_eq_qThree q q_inv,
      fun _ _ hij => ckmTadpoleTrace_eq_zero q q_inv hij, ckmBigonGen_sq q q_inv,
      ckm_elliptic_square_reduction hq⟩,
    perm_cards_and_braid_ordering_count,
    fun w x3 σ3 M3 x4 σ4 M4 => mps_s3_s4_k3_k4_invariance w x3 σ3 M3 x4 σ4 M4,
    orbitalModeSum_finite_identity,
    polylogNegTwoSeries_identities,
    modeSumMultiplierM1_closed hu⟩

end QOU.Nuclear.CKMWebPortCapAndModeSumBlock
