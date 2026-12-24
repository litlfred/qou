/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.OscillationBound.TransportEq

set_option autoImplicit false

/-!
# OscillationBound: `osc_bound`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

variable {K : Set EdgeSpace}

/-- **The oscillating function solves the recurrence up to `O(h²)`**, uniformly near a compact set. -/
theorem osc_bound (hK : IsCompact K) (hKU : K ⊆ edgeDom) {Φ : EdgeSpace → ℝ}
    (hΦ : ∀ y ∈ edgeDom, HasDerivAt (fun s => Φ (shift y s)) (edgeAngle y) 0) :
    ∃ C ≥ 0, ∃ δ > 0, ∀ᶠ y in 𝓝ˢ K, ∀ h : ℝ, 0 < h → h < δ →
      |osc Φ h (shift y (2 * h)) + osc Φ h (shift y (-(2 * h))) - 2 * edgeCos y * osc Φ h y| ≤ C * h ^ 2 := by
  obtain ⟨C₁, hC₁, δ₁, hδ₁, h₁⟩ := first_order hK isOpen_dom hKU fun y hy => contDiffAt_amp (n := 3) hy
  obtain ⟨C₂, hC₂, δ₂, hδ₂, h₂⟩ := second_order_primitive hK isOpen_dom hKU
    (fun y hy => contDiffAt_th (n := 3) hy) hΦ
  have cdx : ∀ {f : EdgeSpace → ℝ}, (∀ y ∈ edgeDom, ContDiffAt ℝ 3 f y) → ∀ y ∈ edgeDom, ContinuousAt (dx f) y :=
    fun {f} hf y hy =>
      (((hf y hy).fderiv_right (m := 2) (by norm_num)).clm_apply contDiffAt_const).continuousAt
  obtain ⟨M₀, hM₀, b₀⟩ := bounded_near hK hKU fun y hy => (contDiffAt_amp (n := 0) hy).continuousAt
  obtain ⟨M₁, hM₁, b₁⟩ := bounded_near hK hKU (cdx fun y hy => contDiffAt_amp (n := 3) hy)
  obtain ⟨M₂, hM₂, b₂⟩ := bounded_near hK hKU (cdx fun y hy => contDiffAt_th (n := 3) hy)
  set M := M₀ + M₁ + M₂ with hM
  set C := C₁ + C₂ with hC
  have C0 : 0 ≤ C := add_nonneg hC₁ hC₂
  have M0 : 0 ≤ M := by positivity
  refine ⟨4 * (2 * C + 4 * M * C + 2 * M ^ 3 + M ^ 2), by positivity, min (1 / 2) (min (δ₁ / 2) (δ₂ / 2)),
    by positivity, ?_⟩
  have nd : ∀ᶠ y in 𝓝ˢ K, y ∈ edgeDom := isOpen_dom.mem_nhdsSet.2 hKU
  filter_upwards [h₁, h₂, b₀, b₁, b₂, nd] with y e₁ e₂ c₀ c₁ c₂ hy h h0 hlt
  have l1 : 2 * h ≤ 1 := by linarith [hlt.trans_le (min_le_left _ _)]
  have l2 : 2 * h < δ₁ := by linarith [hlt.trans_le ((min_le_right _ _).trans (min_le_left _ _))]
  have l3 : 2 * h < δ₂ := by linarith [hlt.trans_le ((min_le_right _ _).trans (min_le_right _ _))]
  have p2 : 0 < 2 * h := by linarith
  have ab : |2 * h| = 2 * h := abs_of_pos p2
  have abn : |-(2 * h)| = 2 * h := by rw [abs_neg, ab]
  have a1 := e₁ (2 * h) (by rwa [ab])
  have a2 := e₁ (-(2 * h)) (by rwa [abn])
  have a3 := e₂ (2 * h) (by rwa [ab])
  have a4 := e₂ (-(2 * h)) (by rwa [abn])
  rw [ab] at a3
  rw [abn] at a4
  have k1 : C₁ * (2 * h) ^ 2 ≤ C * (2 * h) ^ 2 := by gcongr; linarith
  have k2 : C₂ * (2 * h) ^ 2 ≤ C * (2 * h) ^ 2 := by gcongr; linarith
  have w := ThreeTerm.wkb_residual (h := 2 * h) (A₀ := waveAmp y) (A₁ := dx waveAmp y) (Ap := waveAmp (shift y (2 * h)))
    (Am := waveAmp (shift y (-(2 * h)))) (θ := edgeAngle y) (θ₁ := dx edgeAngle y) (ψ := Φ y / (2 * h) + Real.pi / 4)
    (ψp := Φ (shift y (2 * h)) / (2 * h) + Real.pi / 4) (ψm := Φ (shift y (-(2 * h))) / (2 * h) + Real.pi / 4)
    (K := C) (M := M) p2.le C0 ?_ ?_ ?_ ?_ (transport_eq hy) (by linarith) (by linarith) (by linarith) l1
  · rw [cos_th hy] at w
    unfold osc
    linarith
  · rw [show waveAmp (shift y (2 * h)) - (waveAmp y + 2 * h * dx waveAmp y) = waveAmp (shift y (2 * h)) - waveAmp y - 2 * h * dx waveAmp y by ring]
    exact a1.trans k1
  · rw [show waveAmp (shift y (-(2 * h))) - (waveAmp y - 2 * h * dx waveAmp y) =
      waveAmp (shift y (-(2 * h))) - waveAmp y - -(2 * h) * dx waveAmp y by ring]
    refine a2.trans ?_
    rw [neg_sq]; exact k1
  · rw [show Φ (shift y (2 * h)) / (2 * h) + Real.pi / 4 - (Φ y / (2 * h) + Real.pi / 4 + edgeAngle y + 2 * h * dx edgeAngle y / 2) =
      (Φ (shift y (2 * h)) - Φ y - 2 * h * edgeAngle y - (2 * h) ^ 2 * dx edgeAngle y / 2) / (2 * h) by field_simp; ring,
      abs_div, ab, div_le_iff₀ p2]
    calc _ ≤ C₂ * (2 * h) ^ 3 := a3
      _ = C₂ * (2 * h) ^ 2 * (2 * h) := by ring
      _ ≤ _ := by gcongr
  · rw [show Φ (shift y (-(2 * h))) / (2 * h) + Real.pi / 4 - (Φ y / (2 * h) + Real.pi / 4 - edgeAngle y + 2 * h * dx edgeAngle y / 2) =
      (Φ (shift y (-(2 * h))) - Φ y - -(2 * h) * edgeAngle y - (-(2 * h)) ^ 2 * dx edgeAngle y / 2) / (2 * h) by field_simp; ring,
      abs_div, ab, div_le_iff₀ p2]
    calc _ ≤ C₂ * (2 * h) ^ 3 := a4
      _ = C₂ * (2 * h) ^ 2 * (2 * h) := by ring
      _ ≤ _ := by gcongr

end EdgeSpace

end

end QOU.TaylorWoodward
