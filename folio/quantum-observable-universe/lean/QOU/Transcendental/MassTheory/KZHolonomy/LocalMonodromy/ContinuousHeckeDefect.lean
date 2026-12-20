import QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy.KzBraidRepSigmaZeroIsHeckeQuadOfNonResonant
import QOU.Transcendental.HeckeTemperleyLieb.KZTwoStrandHecke
import QOU.Transcendental.MassTheory.KZHolonomy.Continuity
import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence
import QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy.HalfMonodromy
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Analysis.Normed.Ring.Units
import QOU.Core.KZLocalMonodromyAlgebra

/-!
# `LocalMonodromy`, step 26 of 29: `continuous_heckeDefect`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 continuous_heckeDefect
-/

set_option autoImplicit false

namespace KZHolonomy.LocalMonodromy

open _root_.QOU.Mass
open Set Complex Finset _root_.KZHolonomy QOU.MathlibExt.Braid QOU.Mass.BraidHeckeFactor
  QOU.Mass.KZTwoStrandHecke QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex
variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]
variable {m : ℕ} (ρ : Equiv.Perm (Fin (m + 2)) →* A) (κ c : ℂ)
section Main
variable [CompleteSpace A]

lemma continuous_heckeDefect : Continuous (heckeDefect ρ c) := by
  have hg := continuous_kzBraidRep_σ ρ c (0 : Fin (m + 1))
  have hs : Continuous fun κ : ℂ => Complex.exp (θk κ * c) := by unfold θk; fun_prop
  have hq : Continuous fun κ : ℂ => Complex.exp (θk κ) := by unfold θk; fun_prop
  have hqi : Continuous fun κ : ℂ => (Complex.exp (θk κ))⁻¹ :=
    hq.inv₀ fun _ => Complex.exp_ne_zero _
  have hb := hs.smul hg
  unfold heckeDefect
  exact (hb.mul hb).sub (((hq.sub hqi).smul hb).add ((hq.mul hqi).smul continuous_const))

end Main

end KZHolonomy.LocalMonodromy
