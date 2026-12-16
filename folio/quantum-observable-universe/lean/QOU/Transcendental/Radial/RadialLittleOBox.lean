import QOU.Transcendental.Radial.RadialBoundBox

/-!
# The radial FCC sum is `πR⁴/6 + o(R²)` on any box

`radial_little_o` with the box `(−2K, 2K]³`, `R ≤ K ≤ R + 3`, uniformly in `K`.

Archimedean step: T3 radial_little_o_box
-/

open Real Finset

namespace QOU.Radial

set_option maxHeartbeats 16000000 in
/-- **The radial FCC sum is `πR⁴/6 + o(R²)`, uniformly over boxes `R ≤ K ≤ R + 3`.** -/
theorem radial_little_o_box (ε : ℝ) (hε : 0 < ε) : ∃ R₀ : ℝ, ∀ R ≥ R₀, ∀ K : ℕ, R ≤ K → (K : ℝ) ≤ R + 3 →
    |∑ x ∈ Ioc (2 * -(K : ℤ)) (2 * K), ∑ y ∈ Ioc (2 * -(K : ℤ)) (2 * K),
        ∑ z ∈ Ioc (2 * -(K : ℤ)) (2 * K), (if (x + y + z) % 2 = 0 then
          max (R - Real.sqrt ((x : ℝ) ^ 2 + (y : ℝ) ^ 2 + (z : ℝ) ^ 2)) 0 else 0) -
      π * R ^ 4 / 6| ≤ ε * R ^ 2 := by
  set e := min ε 1 with he
  have he0 : 0 < e := lt_min hε one_pos
  have he1 : e ≤ 1 := min_le_right _ _
  have heε : e ≤ ε := min_le_left _ _
  set η := e / 520
  set δ := e / 72
  set H := ⌈260 / e⌉₊
  have hη : 0 < η := by positivity
  have hη1 : η ≤ 1 := by simp only [η]; linarith
  have hδ : 0 < δ := by positivity
  have hδ1 : δ ≤ 1 := by simp only [δ]; linarith
  have hH : 260 / e ≤ (H : ℝ) + 1 := (Nat.le_ceil _).trans (by linarith)
  have hcoef : 18 * δ + 130 * η + 65 / ((H : ℝ) + 1) ≤ 3 * e / 4 := by
    have : 65 / ((H : ℝ) + 1) ≤ e / 4 := by
      rw [div_le_iff₀ (by positivity)]
      have := mul_le_mul_of_nonneg_left hH he0.le
      rw [mul_div_cancel₀ _ he0.ne'] at this
      linarith
    simp only [η, δ]; linarith
  set c3 := 3880 * ((H : ℝ) + 1) / η ^ 3
  set c1 := 348 * (1 + 1 / δ) + 275
  have hc3 : 0 ≤ c3 := by positivity
  have hc1 : 0 ≤ c1 := by positivity
  set B := 4 * (c3 + c1 + 16) / e
  refine ⟨max 1 (B ^ 2), fun R hR K hK1 hK2 => ?_⟩
  have hR1 : 1 ≤ R := (le_max_left _ _).trans hR
  have hRB : B ^ 2 ≤ R := (le_max_right _ _).trans hR
  refine (radial_bound_box R η δ H K hR1 hK1 hK2 hη hη1 hδ hδ1).trans ?_
  set u := Real.sqrt R with hu
  have hu2 : u ^ 2 = R := Real.sq_sqrt (by linarith)
  have hu1 : 1 ≤ u := Real.one_le_sqrt.2 hR1
  have hB0 : 0 ≤ B := by positivity
  have huB : B ≤ u := by
    rw [hu, ← Real.sqrt_sq hB0]; exact Real.sqrt_le_sqrt hRB
  have hlow : c3 * u ^ 3 + c1 * R + 16 ≤ e / 4 * R ^ 2 := by
    rw [← hu2]
    have h1 : c3 * u ^ 3 + c1 * u ^ 2 + 16 ≤ (c3 + c1 + 16) * u ^ 3 := by
      have : u ^ 2 ≤ u ^ 3 := by nlinarith
      have : 1 ≤ u ^ 3 := by nlinarith
      nlinarith
    have h2 : (c3 + c1 + 16) * u ^ 3 ≤ e / 4 * (u ^ 2) ^ 2 := by
      have : c3 + c1 + 16 ≤ e / 4 * u := by
        have := mul_le_mul_of_nonneg_left huB (by positivity : 0 ≤ e / 4)
        have e2 : e / 4 * B = c3 + c1 + 16 := by simp only [B]; field_simp
        linarith
      calc (c3 + c1 + 16) * u ^ 3 ≤ e / 4 * u * u ^ 3 :=
            mul_le_mul_of_nonneg_right this (by positivity)
        _ = _ := by ring
    linarith
  have hR2 : 0 ≤ R ^ 2 := sq_nonneg R
  have := mul_le_mul_of_nonneg_right hcoef hR2
  have := mul_le_mul_of_nonneg_right heε hR2
  linarith

end QOU.Radial
