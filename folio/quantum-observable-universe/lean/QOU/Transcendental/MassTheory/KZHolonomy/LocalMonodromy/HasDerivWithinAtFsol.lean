import QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy.CseriesHcNeg
import QOU.Transcendental.HeckeTemperleyLieb.KZTwoStrandHecke
import QOU.Transcendental.MassTheory.KZHolonomy.Continuity
import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence
import QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy.HalfMonodromy
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Analysis.Normed.Ring.Units
import QOU.Core.KZLocalMonodromyAlgebra

/-!
# `LocalMonodromy`, step 19 of 29: `hasDerivWithinAt_Fsol`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivWithinAt_Fsol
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

lemma hasDerivWithinAt_Fsol (hNR : NonResonant (Mc ρ κ c 0)) (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 1) :
    HasDerivWithinAt (Fsol ρ κ c hNR)
      (kzForm ρ κ c (genPath (0 : Fin (m + 1)) t) (genPath' (0 : Fin (m + 1)) t) *
        Fsol ρ κ c hNR t) (Icc 0 1) t := by
  have hbH := boundedOn_Hc ρ κ c hNR
  have hbM := boundedOn_Mc ρ κ c 2 (by norm_num)
  have he2 : ‖eArc t‖ < 2 := by rw [norm_eArc]; norm_num
  have he3 : ‖eArc t‖ < 3 := by rw [norm_eArc]; norm_num
  have hH := (hasDerivAt_cseries hbH he2).scomp t (hasDerivAt_eArc t)
  have hU := (usol_isFundSol (θk κ) c (Pm_sq ρ)).2 t ht
  have hprod := hH.hasDerivWithinAt.mul hU
  unfold Fsol
  convert hprod using 1
  all_goals try (funext xx; rfl)
  have hg := gauge_cseries hbM hbH (formalSol_isFormalGauge (Mc ρ κ c) hNR) he2
  rw [← smul_deriv_cseries] at hg
  have hD : eArc' t • ∑' n : ℕ, ((n : ℂ) * eArc t ^ (n - 1)) • Hc ρ κ c hNR n =
      ((Real.pi : ℂ) * I) • (cseries (Mc ρ κ c) (eArc t) * cseries (Hc ρ κ c hNR) (eArc t) -
        cseries (Hc ρ κ c hNR) (eArc t) * Mc ρ κ c 0) := by
    rw [eArc'_eq, mul_smul, eq_sub_of_add_eq hg]
  have hR : θk κ • (Pm ρ - algebraMap ℂ A c) = ((Real.pi : ℂ) * I) • Mc ρ κ c 0 := by
    simp only [θk, Mc, McGen, ← resid01_eq, smul_smul]; congr 1; ring
  rw [kzForm_genPath_zero, ← cseries_Mc ρ κ c _ he3, Function.comp_apply, hD, hR]
  simp only [sub_mul, smul_mul_assoc, mul_smul_comm, mul_assoc]
  module

end Analytic

end KZHolonomy.LocalMonodromy
