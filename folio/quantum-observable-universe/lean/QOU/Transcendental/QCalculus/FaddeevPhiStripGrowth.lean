import QOU.Transcendental.QCalculus.ModularDoubleShiftCocycle
import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Generic Strip-Growth Comparability Class (brick G4, `qou-dk7p` Batch S2d)

Pure norm-algebraic comparability class extracted from the `PhiBProd` coupling
(`0` `Complex.exp`, `0` `Real.pi`, `0` `QOU/Transcendental/` imports):

* `StripGrowthComparable Φ_ref Φ` — `Φ` is comparable in modulus to a reference
  function `Φ_ref`: `∃ C > 0, ∀ z, ‖Φ z‖ ≤ C‖Φ_ref z‖ ∧ ‖Φ_ref z‖ ≤ C‖Φ z‖`.
* `instStripGrowthComparableSelf` — every `Φ_ref` is comparable to itself (`C = 1`).
* `ratio_bounded_of_stripGrowthComparable` — two functions comparable to the same
  `Φ_ref` have bounded ratio `‖Φ₁ z / Φ₂ z‖ ≤ C₁ · C₂` off `Φ₂`'s zeros.

Specializing `Φ_ref` to `phiBProd b` (`FaddeevPhiStripGrowth` in
`QOU/Transcendental/QCalculus/PhiBProd.lean`) recovers the concrete substrate class
definitionally (`abbrev`).

-- Ref: [faddeev1995] Faddeev, Lett. Math. Phys. 34 (1995) 249.
-- Ref: [leitner2026] docs/workplans/2026-07-26-faddeev-growth-estimate-epic-scope.md
-/

namespace QOU.QBeta

/-- **Reference-relative strip-growth comparability class.**
`Φ` is comparable in modulus to `Φ_ref` everywhere on `ℂ`. -/
class StripGrowthComparable (Φ_ref : ℂ → ℂ) (Φ : ℂ → ℂ) : Prop where
  comparable : ∃ C : ℝ, 0 < C ∧
    ∀ z, ‖Φ z‖ ≤ C * ‖Φ_ref z‖ ∧ ‖Φ_ref z‖ ≤ C * ‖Φ z‖

/-- **Reflexive comparability instance (`C = 1`).** -/
instance instStripGrowthComparableSelf (Φ_ref : ℂ → ℂ) :
    StripGrowthComparable Φ_ref Φ_ref :=
  ⟨1, one_pos, fun z => ⟨by rw [one_mul], by rw [one_mul]⟩⟩

/-- **Bounded ratio of two functions comparable to a common reference `Φ_ref`.** -/
theorem ratio_bounded_of_stripGrowthComparable (Φ_ref Φ₁ Φ₂ : ℂ → ℂ)
    [h₁ : StripGrowthComparable Φ_ref Φ₁] [h₂ : StripGrowthComparable Φ_ref Φ₂] :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ z, Φ₂ z ≠ 0 → ‖Φ₁ z / Φ₂ z‖ ≤ C := by
  obtain ⟨C₁, hC₁, hcomp₁⟩ := h₁.comparable
  obtain ⟨C₂, hC₂, hcomp₂⟩ := h₂.comparable
  refine ⟨C₁ * C₂, by positivity, fun z hz => ?_⟩
  rw [norm_div]
  have hd : 0 < ‖Φ₂ z‖ := norm_pos_iff.mpr hz
  rw [div_le_iff₀ hd]
  calc ‖Φ₁ z‖ ≤ C₁ * ‖Φ_ref z‖ := (hcomp₁ z).1
    _ ≤ C₁ * (C₂ * ‖Φ₂ z‖) := mul_le_mul_of_nonneg_left (hcomp₂ z).2 hC₁.le
    _ = C₁ * C₂ * ‖Φ₂ z‖ := by ring

end QOU.QBeta
