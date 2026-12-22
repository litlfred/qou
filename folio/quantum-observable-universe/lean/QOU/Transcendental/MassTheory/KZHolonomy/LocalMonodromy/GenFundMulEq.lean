import QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy.HasDerivWithinAtFsol
import QOU.Transcendental.HeckeTemperleyLieb.KZTwoStrandHecke
import QOU.Transcendental.MassTheory.KZHolonomy.Continuity
import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence
import QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy.HalfMonodromy
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Analysis.Normed.Ring.Units
import QOU.Core.KZLocalMonodromyAlgebra

/-!
# `LocalMonodromy`, step 20 of 29: `genFund_mul_eq`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 genFund_mul_eq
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

lemma genFund_mul_eq (hNR : NonResonant (Mc ρ κ c 0)) :
    EqOn (fun t => genFund ρ κ c (0 : Fin (m + 1)) t * cseries (Hc ρ κ c hNR) 1)
      (Fsol ρ κ c hNR) (Icc 0 1) := by
  have hspec := genFund_spec ρ κ c (0 : Fin (m + 1))
  refine linear_eqOn_of_hasDerivWithinAt (continuousOn_genCoeff ρ κ c 0)
    (fun t ht => ?_) (hasDerivWithinAt_Fsol ρ κ c hNR) ?_
  · simpa only [mul_assoc] using (hspec.2 t ht).mul_const (cseries (Hc ρ κ c hNR) 1)
  · simp only [Fsol, hspec.1, one_mul, eArc_zero, (usol_isFundSol (θk κ) c (Pm_sq ρ)).1,
      mul_one]

end Analytic

end KZHolonomy.LocalMonodromy
