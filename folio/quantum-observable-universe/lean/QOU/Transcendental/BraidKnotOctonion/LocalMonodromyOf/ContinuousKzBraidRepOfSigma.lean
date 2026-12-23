import QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRep
import QOU.Transcendental.MassTheory.KZHolonomy.Continuity.ContinuousFundSolParam

/-!
# The KZ holonomy of any residues is continuous in the coupling

`KZHolonomy.continuous_kzBraidRep_σ` for the permutation residues, restated for `kzBraidRepOf`:
the image of each Artin generator is continuous in `κ`.

Archimedean step: T2 continuous_kzBraidRepOf_σ
-/

set_option autoImplicit false

open Set

namespace KZHolonomy

open QOU.MathlibExt.Braid

variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]

/-- The image of a braid generator under `kzBraidRepOf` is continuous in the coupling. -/
theorem continuous_kzBraidRepOf_σ {P : Equiv.Perm (Fin (m + 1)) →* A}
    {Ω : Fin (m + 1) → Fin (m + 1) → A} (hΩ : General.FourT Ω) (hP : General.Equivariant P Ω)
    (j : Fin m) : Continuous (fun κ : ℂ => (kzBraidRepOf hΩ κ hP (σ j) : A)) := by
  simp only [kzBraidRepOf_σ]
  refine continuous_const.mul ?_
  set B : ℝ → A := fun t => General.kzOpOf Ω (dlogPair (genPath j t) (genPath' j t))
  have hB : ContinuousOn B (Icc 0 1) := by
    have := continuousOn_genCoeffOf hΩ 1 j
    simpa only [kzFormOf_apply, one_smul] using this
  refine continuous_fundSol_param hB (U := fun κ => genFundOf hΩ κ j) fun κ => ?_
  have h := genFundOf_spec hΩ κ j
  unfold IsTransport at h
  simpa only [kzFormOf_apply] using h

end KZHolonomy
