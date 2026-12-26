/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesTransport.CosBound

set_option autoImplicit false

/-!
# The recurrence for isosceles tetrahedra, from a short edge on: `near_bounds`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.SlowOscillation

noncomputable section

namespace IsoSpace

variable {K : Set IsoSpace} {y : IsoSpace}

variable {Φ : IsoSpace → ℝ}

/-- all estimates near a compact set, with one constant -/
theorem near_bounds (hK : IsCompact K) (hKU : K ⊆ isoDom)
    (hΦ : ∀ y ∈ isoDom, HasDerivAt (fun s => Φ (shift y s)) (arcAngle ic y) 0) :
    ∃ κ < 1, ∃ C ≥ 0, ∃ δ > 0, ∀ᶠ y in 𝓝ˢ K, ∀ h : ℝ, 0 < h → h < δ →
      |ic y| ≤ κ ∧ |osc ic Φ h y| ≤ C ∧ |ic (shift y (2 * h)) - ic y| ≤ C * h ∧
      (∀ U₁ U₀ U₂ : ℝ, 0 < y.1 - 2 * h → IRec h y U₁ U₀ U₂ →
        |√(wt (shift y (2 * h))) * U₁ + √(wt (shift y (-(2 * h)))) * U₂ - 2 * ic y * (√(wt y) * U₀)| ≤
          C * (h ^ 2 + h ^ 2 / (y.1 * (y.1 - 2 * h))) *
            (|√(wt (shift y (2 * h))) * U₁| + |√(wt (shift y (-(2 * h)))) * U₂| + |√(wt y) * U₀|)) ∧
      |osc ic Φ h (shift y (2 * h)) + osc ic Φ h (shift y (-(2 * h))) - 2 * ic y * osc ic Φ h y| ≤ C * h ^ 2 := by
  obtain ⟨κ, hκ, b₁⟩ := cos_bound hK hKU
  obtain ⟨C₂, hC₂, δ₂, hδ₂, b₂⟩ := outer_bound hK isOpen_isoDom hKU (fun y hy => contDiffAt_iG (n := 2) hy)
    fun y hy => iG_pos hy
  obtain ⟨C₃, hC₃, δ₃, hδ₃, b₃⟩ := middle hK hKU
  obtain ⟨C₄, hC₄, δ₄, hδ₄, b₄⟩ := osc_bound hK isOpen_isoDom hKU (fun y hy => contDiffAt_ic (n := 3) hy)
    (fun y hy => ic_sq_lt hy) hΦ
  obtain ⟨C₅, hC₅, δ₅, hδ₅, b₅⟩ := first_order hK isOpen_isoDom hKU fun y hy => contDiffAt_ic (n := 3) hy
  obtain ⟨M₆, hM₆, b₆⟩ := bounded_near hK hKU (f := dx ic) fun y hy => continuousAt_dx (contDiffAt_ic (n := 3) hy)
  obtain ⟨M₇, hM₇, b₇⟩ := bounded_near hK hKU fun y hy =>
    (contDiffAt_amp (contDiffAt_ic (n := 0) hy) (ic_sq_lt hy)).continuousAt
  obtain ⟨δ₈, hδ₈, b₈⟩ := eventually_shift_mem hK isOpen_isoDom hKU
  refine ⟨κ, hκ, (200 + C₂) + C₃ + C₄ + (2 * M₆ + 4 * C₅) + M₇, by positivity,
    min (min 1 (1 / (C₂ + 1))) (min (min δ₂ δ₃) (min δ₄ (min (δ₅ / 2) (δ₈ / 2)))), by positivity, ?_⟩
  filter_upwards [b₁, b₂, b₃, b₄, b₅, b₆, b₇, b₈] with y e1 e2 e3 e4 e5 e6 e7 e8 h h0 hδ
  simp only [lt_min_iff] at hδ
  obtain ⟨⟨d1, d1'⟩, ⟨d2, d3⟩, d4, d5, d8⟩ := hδ
  have ah : |h| = h := abs_of_pos h0
  have a2 : |2 * h| = 2 * h := abs_of_pos (by linarith)
  have sq : h ^ 2 ≤ h := by nlinarith
  refine ⟨e1, ?_, ?_, fun U₁ U₀ U₂ hy2 r => ?_, ?_⟩
  · unfold osc
    rw [abs_mul]
    refine (mul_le_mul e7 (Real.abs_cos_le_one _) (abs_nonneg _) hM₇).trans ?_
    linarith
  · have q := e5 (2 * h) (by rw [a2]; linarith)
    rw [show ic (shift y (2 * h)) - ic y = (ic (shift y (2 * h)) - ic y - 2 * h * dx ic y) + 2 * h * dx ic y by ring]
    refine (abs_add_le _ _).trans ?_
    rw [abs_mul, a2]
    have q3 : 2 * h * |dx ic y| ≤ 2 * h * M₆ := by gcongr
    have q4 : C₅ * (2 * h) ^ 2 ≤ 4 * C₅ * h := by nlinarith
    have q5 : (2 * M₆ + 4 * C₅) * h ≤ (200 + C₂ + C₃ + C₄ + (2 * M₆ + 4 * C₅) + M₇) * h :=
      mul_le_mul_of_nonneg_right (by linarith) h0.le
    linarith
  · have mem : ∀ s, |s| ≤ 2 * h → shift y s ∈ isoDom := fun s hs => e8 s (by linarith)
    have hyd : y ∈ isoDom := by simpa using mem 0 (by simp [h0.le])
    have hy0 : 0 < y.1 := by linarith
    have o1 := e2 h (by rwa [ah])
    have o2 := e2 (-h) (by rwa [abs_neg, ah])
    have o3 := e3 h (by rwa [ah])
    have cc : C₂ * h ^ 2 ≤ 1 := by
      have : h * (C₂ + 1) ≤ 1 := by rw [← le_div_iff₀ (by positivity)]; exact d1'.le
      nlinarith [mul_nonneg hC₂ h0.le]
    have w1 := rho_bound hC₂ hy0 (by linarith) (by rw [ah]; exact d1.le) cc o1
    have w2 := rho_bound hC₂ hy0 (by linarith) (by rw [abs_neg, ah]; exact d1.le) (by rwa [neg_sq]) o2
    rw [neg_sq] at w2
    rw [show y.1 + 2 * -h = y.1 - 2 * h by ring] at w2
    have pr : 0 < y.1 * (y.1 - 2 * h) := mul_pos hy0 hy2
    have mono : h ^ 2 / (y.1 * (y.1 + 2 * h)) ≤ h ^ 2 / (y.1 * (y.1 - 2 * h)) := by
      gcongr; linarith
    have Q0 := div_nonneg (sq_nonneg h) pr.le
    have big : ∀ {z c : ℝ}, z ≤ c * (h ^ 2 + h ^ 2 / (y.1 * (y.1 - 2 * h))) →
        c ≤ 200 + C₂ + C₃ + C₄ + (2 * M₆ + 4 * C₅) + M₇ →
        z ≤ (200 + C₂ + C₃ + C₄ + (2 * M₆ + 4 * C₅) + M₇) * (h ^ 2 + h ^ 2 / (y.1 * (y.1 - 2 * h))) :=
      fun hz hc => hz.trans (mul_le_mul_of_nonneg_right hc (by positivity))
    have res := normalised (r := (200 + C₂ + C₃ + C₄ + (2 * M₆ + 4 * C₅) + M₇) *
        (h ^ 2 + h ^ 2 / (y.1 * (y.1 - 2 * h)))) hy0 (by linarith) (by linarith) (iG_pos hyd)
      (iG_pos (mem (2 * h) a2.le)) (iG_pos (mem (2 * -h) (by rw [mul_neg, abs_neg, a2]))) r
      (big (w1.trans (mul_le_mul_of_nonneg_left (by linarith) (by positivity))) (by linarith))
      (big w2 (by linarith)) (big (o3.trans (mul_le_mul_of_nonneg_left (by linarith) hC₃)) (by linarith))
    rwa [mul_neg] at res
  · exact (e4 h h0 d4).trans (mul_le_mul_of_nonneg_right (by linarith) (sq_nonneg h))

end IsoSpace

end

end QOU.TaylorWoodward
