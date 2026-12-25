/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.PLPolyPush
import QOU.Transcendental.BraidKnotOctonion.PLPolyPush.IsPLPushPolySet
import QOU.Transcendental.BraidKnotOctonion.PLDeltaMove.DeltaEquivAmbientIsotopic

set_option autoImplicit false

/-!
# The prism push: a PL isotopy across a polyhedral body (issue #8902, stage 2, part 10)

Archimedean step: T3 `gauge_prism`. The remaining 12 statement(s) of this file are one per module in the `PLPrismPush/` chain; import `QOU.Transcendental.BraidKnotOctonion.PLPrismPush.PushDataOfPolyBody` for all of them.

-/

namespace QOU.MathlibExt.PL

open Set

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The clamp of `ℝ` onto `[0, 1]`, as a real function, is PL. -/
lemma IsPL.clamp01 : IsPL ℝ (fun t : ℝ => ((clamp01 t : unitInterval) : ℝ)) := by
  have h := (IsPL.const ℝ (E := ℝ) (0 : ℝ)).max ((IsPL.const ℝ 1).min (IsPL.id ℝ))
  convert h using 1
  all_goals try (funext _; rfl)

variable {ι : Type} [Fintype ι] {φ : ι → E →ₗ[ℝ] ℝ} {r : ι → ℝ}

/-- The inequalities of the prism `[-1, 1] × polySet φ r`. -/
noncomputable def prismφ (φ : ι → E →ₗ[ℝ] ℝ) : Bool ⊕ ι → (ℝ × E) →ₗ[ℝ] ℝ
  | .inl true => LinearMap.fst ℝ ℝ E
  | .inl false => -LinearMap.fst ℝ ℝ E
  | .inr i => (φ i).comp (LinearMap.snd ℝ ℝ E)

/-- Right-hand sides of the prism. -/
def prismr (r : ι → ℝ) : Bool ⊕ ι → ℝ
  | .inl _ => 1
  | .inr i => r i

omit [Fintype ι] in
lemma prismr_pos (hr : ∀ i, 0 < r i) (j : Bool ⊕ ι) : 0 < prismr r j := by
  cases j with
  | inl b => exact one_pos
  | inr i => exact hr i

/-- **The gauge of the prism.** -/
theorem gauge_prism [FiniteDimensional ℝ E] (hr : ∀ i, 0 < r i) (τ : ℝ) (y : E) :
    gauge (polySet (prismφ φ) (prismr r)) (τ, y) = Max.max |τ| (gauge (polySet φ r) y) := by
  rw [gauge_polySet (prismr_pos hr), gauge_polySet hr]
  apply le_antisymm
  · refine (Finset.fold_max_le _).mpr ⟨le_max_of_le_left (abs_nonneg τ), fun j _ => ?_⟩
    rcases j with (_ | _) | i
    · simp only [prismφ, prismr, LinearMap.neg_apply, LinearMap.fst_apply, div_one]
      exact le_max_of_le_left (neg_le_abs τ)
    · simp only [prismφ, prismr, LinearMap.fst_apply, div_one]
      exact le_max_of_le_left (le_abs_self τ)
    · simp only [prismφ, prismr, LinearMap.comp_apply, LinearMap.snd_apply]
      exact le_max_of_le_right ((Finset.le_fold_max _).mpr (Or.inr ⟨i, Finset.mem_univ _, le_rfl⟩))
  · refine max_le ?_ ((Finset.fold_max_le _).mpr ⟨(Finset.le_fold_max _).mpr (Or.inl le_rfl),
      fun i _ => (Finset.le_fold_max _).mpr (Or.inr ⟨.inr i, Finset.mem_univ _, ?_⟩)⟩)
    · rcases le_total 0 τ with h | h
      · refine (Finset.le_fold_max _).mpr (Or.inr ⟨.inl true, Finset.mem_univ _, ?_⟩)
        simp [prismφ, prismr, abs_of_nonneg h]
      · refine (Finset.le_fold_max _).mpr (Or.inr ⟨.inl false, Finset.mem_univ _, ?_⟩)
        simp [prismφ, prismr, abs_of_nonpos h]
    · simp [prismφ, prismr]


end QOU.MathlibExt.PL
