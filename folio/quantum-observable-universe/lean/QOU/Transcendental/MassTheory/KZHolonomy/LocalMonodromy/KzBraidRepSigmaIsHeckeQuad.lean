import QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy.KzBraidRepSigmaZeroIsHeckeQuad
import QOU.Transcendental.HeckeTemperleyLieb.KZTwoStrandHecke
import QOU.Transcendental.MassTheory.KZHolonomy.Continuity
import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence
import QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy.HalfMonodromy
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Analysis.Normed.Ring.Units
import QOU.Core.KZLocalMonodromyAlgebra

/-!
# `LocalMonodromy`, step 28 of 29: `kzBraidRep_sigma_isHeckeQuad`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kzBraidRep_sigma_isHeckeQuad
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

/-- **Every generator** satisfies the Hecke quadratic (the generators are conjugate). -/
theorem kzBraidRep_sigma_isHeckeQuad (j : Fin (m + 1)) :
    IsHeckeQuad (Complex.exp (θk κ * c)) (Complex.exp (θk κ)) (Complex.exp (θk κ))⁻¹
      ((kzBraidRep ρ κ c (σ j) : Aˣ) : A) :=
  isHeckeQuad_all_of_zero (kzBraidRep ρ κ c)
    (fun _ => kzBraidRep_sigma_zero_isHeckeQuad ρ κ c) j

/-- **The KZ holonomy representation factors through `H_{m+2}(q)`**, `q = e^{2πiκ}`:
`σ_j ↦ e^{2πiκc} • θ(σ_j)`. -/
noncomputable def heckeOfKZ :
    QOU.SchurWeyl.Hecke ℂ (Complex.exp (θk κ)) (Complex.exp (θk κ))⁻¹ (m + 1) →ₐ[ℂ] A :=
  heckeOfBraidRepOfZero (s := Complex.exp (θk κ * c)) (kzBraidRep ρ κ c)
    (fun _ => kzBraidRep_sigma_zero_isHeckeQuad ρ κ c)

end Main

end KZHolonomy.LocalMonodromy
