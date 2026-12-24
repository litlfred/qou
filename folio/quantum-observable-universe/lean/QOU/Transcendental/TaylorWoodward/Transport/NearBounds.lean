/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.Transport.CsBound

set_option autoImplicit false

/-!
# Transport: `near_bounds`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

variable {K : Set EdgeSpace}

/-- all estimates near a compact set, with one constant -/
theorem near_bounds (hK : IsCompact K) (hKU : K ⊆ edgeDom) {Φ : EdgeSpace → ℝ}
    (hΦ : ∀ y ∈ edgeDom, HasDerivAt (fun s => Φ (shift y s)) (edgeAngle y) 0) :
    ∃ κ < 1, ∃ C ≥ 0, ∃ δ > 0, ∀ᶠ y in 𝓝ˢ K, ∀ h : ℝ, 0 < h → h < δ →
      |edgeCos y| ≤ κ ∧ |osc Φ h y| ≤ C ∧
      (∀ s, |s| = 2 * h → |edgeCos (shift y s) - edgeCos y| ≤ C * h) ∧
      (∀ U₁ U₀ U₂ : ℝ, Rec h y U₁ U₀ U₂ →
        |√(gg (shift y (2 * h))) * U₁ + √(gg (shift y (-(2 * h)))) * U₂ - 2 * edgeCos y * (√(gg y) * U₀)| ≤
          C * h ^ 2 * (|√(gg (shift y (2 * h))) * U₁| + |√(gg (shift y (-(2 * h)))) * U₂| + |√(gg y) * U₀|)) ∧
      |osc Φ h (shift y (2 * h)) + osc Φ h (shift y (-(2 * h))) - 2 * edgeCos y * osc Φ h y| ≤ C * h ^ 2 := by
  obtain ⟨κ, hκ, b₁⟩ := cs_bound hK hKU
  obtain ⟨C₂, hC₂, δ₂, hδ₂, b₂⟩ := outer_bound hK hKU
  obtain ⟨C₃, hC₃, δ₃, hδ₃, b₃⟩ := middle_bound hK hKU
  obtain ⟨C₄, hC₄, δ₄, hδ₄, b₄⟩ := osc_bound hK hKU hΦ
  obtain ⟨C₅, hC₅, δ₅, hδ₅, b₅⟩ := first_order hK isOpen_dom hKU fun y hy => contDiffAt_cs (n := 3) hy
  obtain ⟨M₆, hM₆, b₆⟩ := bounded_near hK hKU (f := dx edgeCos) fun y hy =>
    (((contDiffAt_cs (n := 3) hy).fderiv_right (m := 2) (by norm_num)).clm_apply contDiffAt_const).continuousAt
  obtain ⟨M₇, hM₇, b₇⟩ := bounded_near hK hKU fun y hy => (contDiffAt_amp (n := 0) hy).continuousAt
  obtain ⟨δ₈, hδ₈, b₈⟩ := eventually_shift_mem hK isOpen_dom hKU
  refine ⟨κ, hκ, C₂ + C₃ + C₄ + (2 * M₆ + 4 * C₅) + M₇, by positivity,
    min 1 (min (min δ₂ δ₃) (min δ₄ (min (δ₅ / 2) (δ₈ / 2)))), by positivity, ?_⟩
  filter_upwards [b₁, b₂, b₃, b₄, b₅, b₆, b₇, b₈] with y e1 e2 e3 e4 e5 e6 e7 e8 h h0 hδ
  simp only [lt_min_iff] at hδ
  obtain ⟨d1, ⟨d2, d3⟩, d4, d5, d8⟩ := hδ
  have ah : |h| = h := abs_of_pos h0
  have sq : h ^ 2 ≤ h := by nlinarith
  refine ⟨e1, ?_, fun s hs => ?_, fun U₁ U₀ U₂ r => ?_, ?_⟩
  · unfold osc
    rw [abs_mul]
    refine (mul_le_mul e7 (Real.abs_cos_le_one _) (abs_nonneg _) hM₇).trans ?_
    linarith
  · have q := e5 s (by rw [hs]; linarith)
    rw [show edgeCos (shift y s) - edgeCos y = (edgeCos (shift y s) - edgeCos y - s * dx edgeCos y) + s * dx edgeCos y by ring]
    refine (abs_add_le _ _).trans ?_
    rw [abs_mul, hs]
    rw [show s ^ 2 = 4 * h ^ 2 by rw [← sq_abs, hs]; ring] at q
    have q3 : 2 * h * |dx edgeCos y| ≤ 2 * h * M₆ := by gcongr
    have q4 : C₅ * (4 * h ^ 2) ≤ 4 * C₅ * h := by nlinarith
    have q5 : (2 * M₆ + 4 * C₅) * h ≤ (C₂ + C₃ + C₄ + (2 * M₆ + 4 * C₅) + M₇) * h :=
      mul_le_mul_of_nonneg_right (by linarith) h0.le
    linarith
  · have mem : ∀ s, |s| ≤ 2 * h → shift y s ∈ edgeDom := fun s hs => e8 s (by linarith)
    have hyd : y ∈ edgeDom := by simpa using mem 0 (by simp [h0.le])
    have o1 := e2 h (by rwa [ah])
    have o2 := e2 (-h) (by rwa [abs_neg, ah])
    have o3 := e3 h (by rwa [ah])
    rw [neg_sq, mul_neg] at o2
    have c2 : C₂ * h ^ 2 ≤ (C₂ + C₃ + C₄ + (2 * M₆ + 4 * C₅) + M₇) * h ^ 2 :=
      mul_le_mul_of_nonneg_right (by linarith) (sq_nonneg h)
    have c3 : C₃ * h ^ 2 ≤ (C₂ + C₃ + C₄ + (2 * M₆ + 4 * C₅) + M₇) * h ^ 2 :=
      mul_le_mul_of_nonneg_right (by linarith) (sq_nonneg h)
    have m2 : |2 * h| = 2 * h := abs_of_pos (by linarith)
    exact normalised hyd (mem h (by rw [ah]; linarith)) (mem (-h) (by rw [abs_neg, ah]; linarith))
      (mem (2 * h) m2.le) (mem (-(2 * h)) (by rw [abs_neg, m2])) r (o1.trans c2) (o2.trans c2) (o3.trans c3)
  · refine (e4 h h0 d4).trans (mul_le_mul_of_nonneg_right (by linarith) (sq_nonneg h))

end EdgeSpace

end

end QOU.TaylorWoodward
