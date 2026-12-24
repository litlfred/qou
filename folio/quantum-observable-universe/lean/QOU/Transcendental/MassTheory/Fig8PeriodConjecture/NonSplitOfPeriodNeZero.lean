import QOU.Transcendental.MassTheory.Fig8WeightTwoPrimitive

/-!
# `Fig8PeriodConjecture`, step 1 of 6: `WeightTwoExtension.nonSplit_of_period_ne_zero`

Split from `QOU.Transcendental.MassTheory.Fig8PeriodConjecture` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Fig8PeriodConjecture.lean`.

Archimedean step: T1 WeightTwoExtension.nonSplit_of_period_ne_zero
-/

namespace QOU.Archimedean.Fig8Motive

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.NahmRegulator
open QOU.Archimedean.Fig8WeightTwoPrimitive Algebra

/-- The family `(π, p)` indexed by `Option Unit`: `none ↦ p`, `some () ↦ π`. -/
noncomputable def piWith (p : ℝ) : Option Unit → ℝ := fun o => o.elim p (fun _ => Real.pi)

/-- A weight-two extension motive, recorded by its Bloch class and real period. -/
structure WeightTwoExtension where
  cls : PreBloch ℂ
  period : ℝ
  regulator_eq : regulator cls = period

/-- The extension is non-split: its Bloch class has infinite order. -/
def WeightTwoExtension.NonSplit (E : WeightTwoExtension) : Prop := ¬ IsOfFinAddOrder E.cls

/-- **The period conjecture for a weight-two extension.** If it is non-split, `π` and its
period are algebraically independent over `ℚ`. A conjecture; no instance is provided. -/
def WeightTwoExtension.PeriodConjecture (E : WeightTwoExtension) : Prop :=
  E.NonSplit → AlgebraicIndependent ℚ (piWith E.period)

/-- A nonzero period forces a non-split extension. -/
theorem WeightTwoExtension.nonSplit_of_period_ne_zero (E : WeightTwoExtension)
    (h : E.period ≠ 0) : E.NonSplit := by
  intro hfin
  apply h
  have hn := addOrderOf_nsmul_eq_zero E.cls
  have hpos := IsOfFinAddOrder.addOrderOf_pos hfin
  have h1 := congrArg regulator hn
  rw [map_nsmul, E.regulator_eq, map_zero, nsmul_eq_mul] at h1
  have hne : ((addOrderOf E.cls : ℕ) : ℝ) ≠ 0 := by exact_mod_cast hpos.ne'
  exact (mul_eq_zero.mp h1).resolve_left hne

end QOU.Archimedean.Fig8Motive
