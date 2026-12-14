import Mathlib.Tactic

/-!
# A single universal binding scale has a minimax floor

**The question (bean `qou-of4i`).** If two nuclei require different scales `0 < r₁ < r₂`, then
cleared of `(r₁ + r₂) > 0` over any strictly linearly ordered commutative ring `R`, no single
scale `E` satisfies `(r₁ + r₂) |E − r_i| < (r₂ − r₁) r_i` for both `i = 1, 2`. The bound is
attained at the cleared harmonic mean `2 r₁ r₂`.
-/

namespace QOU.Nuclear.UniversalScaleMinimax

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- Cleared meeting identity at the harmonic mean:
`r₁ · ((r₁ + r₂) + (r₂ − r₁)) = r₂ · ((r₁ + r₂) − (r₂ − r₁))`. -/
theorem upper_eq_lower (r₁ r₂ : R) :
    r₁ * ((r₁ + r₂) + (r₂ - r₁)) = r₂ * ((r₁ + r₂) - (r₂ - r₁)) := by
  ring

/-- **No universal scale fits two nuclei with different required scales `0 < r₁ < r₂`
better than the minimax threshold `(r₂ − r₁)/(r₁ + r₂)` (cleared of `r₁ + r₂`).** -/
theorem no_scale_within_minimax (r₁ r₂ E : R) (h₁ : 0 < r₁) (h₁₂ : r₁ < r₂) :
    ¬ ((r₁ + r₂) * |E - r₁| < (r₂ - r₁) * r₁ ∧
        (r₁ + r₂) * |E - r₂| < (r₂ - r₁) * r₂) := by
  rintro ⟨ha, hb⟩
  have hs : (0 : R) < r₁ + r₂ := by linarith
  have hle1 : E - r₁ ≤ |E - r₁| := le_abs_self (E - r₁)
  have hle2 : r₂ - E ≤ |E - r₂| := by
    rw [abs_sub_comm]
    exact le_abs_self (r₂ - E)
  have hmul1 : (r₁ + r₂) * (E - r₁) ≤ (r₁ + r₂) * |E - r₁| :=
    mul_le_mul_of_nonneg_left hle1 hs.le
  have hmul2 : (r₁ + r₂) * (r₂ - E) ≤ (r₁ + r₂) * |E - r₂| :=
    mul_le_mul_of_nonneg_left hle2 hs.le
  have e1 : (r₁ + r₂) * (E - r₁) - (r₂ - r₁) * r₁ = (r₁ + r₂) * E - 2 * r₁ * r₂ := by ring
  have e2 : (r₁ + r₂) * (r₂ - E) - (r₂ - r₁) * r₂ = 2 * r₁ * r₂ - (r₁ + r₂) * E := by ring
  linarith

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- **The bound is sharp (cleared of `r₁ + r₂`):** `2 r₁ r₂ − r₁(r₁ + r₂) = (r₂ − r₁) r₁`. -/
theorem harmonic_mean_attains (r₁ r₂ : R) :
    2 * r₁ * r₂ - r₁ * (r₁ + r₂) = (r₂ - r₁) * r₁ := by
  ring

/-- **Lowering a shared scale to fix an over-bound nucleus worsens every under-bound one.** -/
theorem lowering_scale_widens_deficit (E E' L₂ B₂ : R) (hL : 0 < L₂)
    (hunder : E * L₂ < B₂) (hE : E' < E) :
    0 < B₂ - E * L₂ ∧ B₂ - E * L₂ < B₂ - E' * L₂ := by
  constructor
  · linarith
  · nlinarith

end QOU.Nuclear.UniversalScaleMinimax
