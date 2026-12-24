import QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy.KzBraidRepSigmaIsHeckeQuad
import QOU.Transcendental.HeckeTemperleyLieb.KZTwoStrandHecke
import QOU.Transcendental.MassTheory.KZHolonomy.Continuity
import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence
import QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy.HalfMonodromy
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Analysis.Normed.Ring.Units
import QOU.Core.KZLocalMonodromyAlgebra

/-!
# `LocalMonodromy`, step 29 of 29: `heckeOfKZ_σ`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 heckeOfKZ_σ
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

theorem heckeOfKZ_σ (j : Fin (m + 1)) :
    heckeOfKZ ρ κ c (QOU.SchurWeyl.Hecke.σ ℂ _ _ (m + 1) j) =
      Complex.exp (θk κ * c) • ((kzBraidRep ρ κ c (σ j) : Aˣ) : A) :=
  heckeOfBraidRep_σ _ (isHeckeQuad_all_of_zero _ fun _ => kzBraidRep_sigma_zero_isHeckeQuad ρ κ c) j

end Main



end KZHolonomy.LocalMonodromy
