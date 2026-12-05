import QOU.Transcendental.MassTheory.Fig8WeightTwoPrimitive

/-!
# The period conjecture for weight-two extension motives, and its exact 4₁ instance

A Bloch class `ξ ∈ P(ℂ)` gives (Suslin–Borel, cited) an extension motive
`0 → ℚ(2) → E_ξ → ℚ(0) → 0`. Its periods generate the same algebraic closure as `π` and
the real period `reg(ξ)` (the Bloch–Wigner regulator). If `E_ξ` is **non-split**, its
motivic Galois group is `G_m ⋉ G_a`, of dimension two, and the Grothendieck period
conjecture predicts that `π` and `reg(ξ)` are algebraically independent over `ℚ`.

This file formalises that statement for an abstract weight-two extension and its 4₁
instance:

* `WeightTwoExtension`: a Bloch class with its real period `reg(ξ)`.
* `NonSplit`: `ξ` has infinite order. `nonSplit_of_period_ne_zero` (proved): a nonzero
  period forces infinite order, because the regulator is additive into the torsion-free
  group `ℝ`.
* `PeriodConjecture`: if `E` is non-split then `π` and its period are algebraically
  independent over `ℚ`. **A conjecture: no instance is provided.**
* `fig8Extension`: `ξ = 2[ζ₆]` with period `Vol(4₁)`; `fig8Extension_nonSplit` (proved).
* `Fig8PeriodConjecture`, the exact 4₁ condition: `π` and `Vol(4₁)` are algebraically
  independent over `ℚ`. `fig8Extension_periodConjecture_iff`: for 4₁ the general
  conjecture is exactly this.
* `fig8PeriodConjecture_iff`: it splits as `π` transcendental **and** `Vol(4₁)`
  transcendental over `ℚ[π]`.
* `PiTranscendental`: Lindemann (1882), cited as a named class because this Mathlib does
  not contain it. Under it, `fig8PeriodConjecture_iff_open_half`: the 4₁ instance is
  exactly the open statement `Fig8OpenHalf`, that `Vol(4₁)` is transcendental over `ℚ[π]`.
* `FigureEightVolumeTranscendental` follows from `Fig8PeriodConjecture`.

So of the predicted transcendence degree two, one unit (`π`) is a classical theorem and
the other (`Vol(4₁)` over `ℚ[π]`) is open. Nothing here proves it.

-- Ref: [lindemann1882] F. Lindemann, Über die Zahl π, Math. Ann. 20 (1882) 213–225.
-- Ref: [suslin1991] Suslin, K_3 of a field, and the Bloch group.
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

/-- **The 4₁ extension:** `ξ = 2[ζ₆]`, period `Vol(4₁) = 2·Cl₂(π/3)`. -/
noncomputable def fig8Extension : WeightTwoExtension where
  cls := fig8Class zeta6
  period := QOU.Knot.FigureEightVolume.VOL_4_1
  regulator_eq := by
    rw [zeta6, regulator_fig8Class]; rfl

/-- The 4₁ extension is non-split (proved). -/
theorem fig8Extension_nonSplit : fig8Extension.NonSplit :=
  fig8Class_not_isOfFinAddOrder

/-- **The exact 4₁ condition:** `π` and `Vol(4₁)` are algebraically independent over `ℚ`. -/
def Fig8PeriodConjecture : Prop :=
  AlgebraicIndependent ℚ (piWith QOU.Knot.FigureEightVolume.VOL_4_1)

/-- For 4₁ the general conjecture is exactly `Fig8PeriodConjecture`. -/
theorem fig8Extension_periodConjecture_iff :
    fig8Extension.PeriodConjecture ↔ Fig8PeriodConjecture :=
  ⟨fun h => h fig8Extension_nonSplit, fun h _ => h⟩

/-- The open half: `Vol(4₁)` is transcendental over `ℚ[π]`. -/
def Fig8OpenHalf : Prop :=
  Transcendental (adjoin ℚ (Set.range fun _ : Unit => Real.pi))
    QOU.Knot.FigureEightVolume.VOL_4_1

/-- **The split.** `Fig8PeriodConjecture ↔ (π transcendental) ∧ Fig8OpenHalf`. -/
theorem fig8PeriodConjecture_iff :
    Fig8PeriodConjecture ↔ Transcendental ℚ Real.pi ∧ Fig8OpenHalf := by
  unfold Fig8PeriodConjecture Fig8OpenHalf piWith
  rw [AlgebraicIndependent.option_iff, algebraicIndependent_unique_type_iff]

/-- **Lindemann (1882)**, cited: `π` is transcendental. A named class because this Mathlib
does not contain the theorem; it is a classical result, not a conjecture. -/
class PiTranscendental : Prop where
  transcendental : Transcendental ℚ Real.pi

/-- **Under Lindemann, the 4₁ instance is exactly the open half.** -/
theorem fig8PeriodConjecture_iff_open_half [h : PiTranscendental] :
    Fig8PeriodConjecture ↔ Fig8OpenHalf := by
  rw [fig8PeriodConjecture_iff]
  exact ⟨fun h' => h'.2, fun h' => ⟨h.transcendental, h'⟩⟩

/-- The 4₁ instance implies `Vol(4₁)` transcendental. -/
theorem figureEightVolumeTranscendental_of_periodConjecture (h : Fig8PeriodConjecture) :
    FigureEightVolumeTranscendental := by
  have := h.transcendental none
  simpa [piWith, FigureEightVolumeTranscendental] using this

end QOU.Archimedean.Fig8Motive
