import QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy.IsHeckeQuadPUsol
import QOU.Transcendental.HeckeTemperleyLieb.KZTwoStrandHecke
import QOU.Transcendental.MassTheory.KZHolonomy.Continuity
import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence
import QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy.HalfMonodromy
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Analysis.Normed.Ring.Units
import QOU.Core.KZLocalMonodromyAlgebra

/-!
# `LocalMonodromy`, step 25 of 29: `kzBraidRep_sigma_zero_isHeckeQuad_of_nonResonant`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kzBraidRep_sigma_zero_isHeckeQuad_of_nonResonant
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

/-- **The Hecke quadratic for the first generator, `n` strands** (non-resonant coupling). -/
theorem kzBraidRep_sigma_zero_isHeckeQuad_of_nonResonant (hNR : NonResonant (Mc ρ κ c 0)) :
    IsHeckeQuad (Complex.exp (θk κ * c)) (Complex.exp (θk κ)) (Complex.exp (θk κ))⁻¹
      ((kzBraidRep ρ κ c (σ (0 : Fin (m + 1))) : Aˣ) : A) := by
  obtain ⟨u, hu⟩ := isUnit_Hc_one ρ κ c hNR
  have hrel := monodromy_relation ρ κ c hNR
  rw [← hu] at hrel
  have hg : ((kzBraidRep ρ κ c (σ (0 : Fin (m + 1))) : Aˣ) : A) =
      (u : A) * (Pm ρ * Usol (Pm ρ) (θk κ) c 1) * ((u⁻¹ : Aˣ) : A) := by
    rw [← hrel, mul_assoc, Units.mul_inv, mul_one]
  rw [hg]
  exact isHeckeQuad_conj u (isHeckeQuad_P_usol c (Pm_sq ρ) (θk κ))

end Analytic



/-! ## All couplings, all generators -/


section Main


variable [CompleteSpace A]


/-- The Hecke defect `β² − (q − q⁻¹)β − q q⁻¹` of `β = s • θ(σ₀)`, as a function of `κ`. -/
noncomputable def heckeDefect (κ : ℂ) : A :=
  (Complex.exp (θk κ * c) • ((kzBraidRep ρ κ c (σ (0 : Fin (m + 1))) : Aˣ) : A)) *
      (Complex.exp (θk κ * c) • ((kzBraidRep ρ κ c (σ (0 : Fin (m + 1))) : Aˣ) : A)) -
    ((Complex.exp (θk κ) - (Complex.exp (θk κ))⁻¹) •
        (Complex.exp (θk κ * c) • ((kzBraidRep ρ κ c (σ (0 : Fin (m + 1))) : Aˣ) : A)) +
      (Complex.exp (θk κ) * (Complex.exp (θk κ))⁻¹) • (1 : A))

end Main

end KZHolonomy.LocalMonodromy
