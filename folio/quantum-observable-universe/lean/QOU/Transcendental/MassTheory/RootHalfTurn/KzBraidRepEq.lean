import QOU.MassTheory.BraidPullbackHecke
import QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy.HeckeOfKZSigma
import QOU.Transcendental.MassTheory.KZHolonomy.ConfConnected
import QOU.Transcendental.MassTheory.RootHalfTurn.BraidImage
import QOU.Transcendental.MassTheory.RootHalfTurn.RootPath
import QOU.Transcendental.MassTheory.RootHalfTurn.Representation

/-!
# `kzBraidRep_eq`

A step towards `QOU.Transcendental.MassTheory.RootHalfTurn.HeckeMonodromy`,
where the overview is.

Archimedean step: T1 kzBraidRep_eq
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open QOU.Mass.BraidPullback QOU.SchurWeyl QOU.MathlibExt.Braid
open QOU.HeckeTemperleyLieb.BraidedStrandAction (braidPerm)
open Complex _root_.KZHolonomy.LocalMonodromy
open QOU.Mass.ColourCubicRoots QOU.Brings.ColourCubicMorse _root_.KZHolonomy _root_.MathlibExt

/-- At `c = 0` the KZ representation of braids is the Hecke representation. -/
lemma kzBraidRep_eq {A : Type} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
    (ρ : Equiv.Perm (Fin 3) →* A) (κ : ℂ) (b : BraidGroup 2) :
    (kzBraidRep ρ κ 0 b : A) =
      heckeOfKZ (m := 1) ρ κ 0 (toHecke (mul_inv_cancel₀ (exp_ne_zero (θk κ))) 2 b) := by
  have h : kzBraidRep ρ κ 0 = (Units.map (heckeOfKZ (m := 1) ρ κ 0 :
      Hecke ℂ (exp (θk κ)) (exp (θk κ))⁻¹ 2 →* A)).comp
        (toHecke (mul_inv_cancel₀ (exp_ne_zero (θk κ))) 2) := by
    refine PresentedGroup.ext fun j => Units.ext ?_
    change (kzBraidRep ρ κ 0 (σ j) : A) = heckeOfKZ (m := 1) ρ κ 0
      (toHecke (mul_inv_cancel₀ (exp_ne_zero (θk κ))) 2 (σ j))
    rw [toHecke_σ, heckeOfKZ_σ, mul_zero, exp_zero, one_smul]
  exact congrArg Units.val (DFunLike.congr_fun h b)

end QOU.Mass.RootHalfTurn
