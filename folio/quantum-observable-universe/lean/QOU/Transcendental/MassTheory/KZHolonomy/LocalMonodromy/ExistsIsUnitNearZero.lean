import QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy.MonodromyRelation
import QOU.Transcendental.HeckeTemperleyLieb.KZTwoStrandHecke
import QOU.Transcendental.MassTheory.KZHolonomy.Continuity
import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence
import QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy.HalfMonodromy
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Analysis.Normed.Ring.Units
import QOU.Core.KZLocalMonodromyAlgebra

/-!
# `LocalMonodromy`, step 22 of 29: `exists_isUnit_near_zero`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 exists_isUnit_near_zero
-/

set_option autoImplicit false

namespace KZHolonomy.LocalMonodromy

open _root_.QOU.Mass
open Set Complex Finset _root_.KZHolonomy QOU.MathlibExt.Braid QOU.Mass.BraidHeckeFactor
  QOU.Mass.KZTwoStrandHecke QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex
variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]
variable {m : ℕ} (ρ : Equiv.Perm (Fin (m + 2)) →* A) (κ c : ℂ)
section Analytic
variable [CompleteSpace A]

lemma exists_isUnit_near_zero (hNR : NonResonant (Mc ρ κ c 0)) :
    ∃ ε : ℝ, 0 < ε ∧ ε < 1 ∧ IsUnit (cseries (Hc ρ κ c hNR) (ε : ℂ)) := by
  have hc := (hasDerivAt_cseries (boundedOn_Hc ρ κ c hNR) (z := 0) (by simp)).continuousAt
  obtain ⟨δ, hδ, h⟩ := Metric.continuousAt_iff.1 hc 1 one_pos
  refine ⟨min (δ / 2) (1 / 2), by positivity, by
    have := min_le_right (δ / 2) (1 / 2); linarith, ?_⟩
  have hx := h (x := ((min (δ / 2) (1 / 2) : ℝ) : ℂ)) (by
    rw [dist_zero_right, Complex.norm_real, Real.norm_of_nonneg (by positivity)]
    have := min_le_left (δ / 2) (1 / 2); linarith)
  rw [QOU.KZ.KZHalfMonodromy.cseries_zero, Hc, formalSol_zero, dist_eq_norm, ← norm_neg,
    neg_sub] at hx
  set x := cseries (Hc ρ κ c hNR) ((min (δ / 2) (1 / 2) : ℝ) : ℂ)
  have := (Units.oneSub (1 - x) hx).isUnit
  erw [Units.val_oneSub, sub_sub_cancel] at this; exact this

end Analytic

end KZHolonomy.LocalMonodromy
