import QOU.Transcendental.HeckeTemperleyLieb.KZTwoStrandHecke.HasDerivAtCexpMul

/-!
# `KZTwoStrandHecke`, step 2 of 9: `usol_isFundSol`

Split from `QOU.Transcendental.HeckeTemperleyLieb.KZTwoStrandHecke` so that each module carries
one archimedean step (per-theorem strangler, bean qou-tnz3). The overview is in the root file,
which holds step 9 and imports this chain. Names and namespaces are unchanged.

Archimedean step: T2 usol_isFundSol
-/

namespace QOU.Mass.KZTwoStrandHecke

open Set Complex _root_.KZHolonomy QOU.MathlibExt.Braid QOU.Mass.BraidHeckeFactor

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

variable (P : A) (θ c : ℂ)

/-- `U(t) = e^{tθ(1−c)} e₊ + e^{−tθ(1+c)} e₋`. -/
noncomputable def Usol (t : ℝ) : A :=
  Complex.exp (t * (θ * (1 - c))) • eP ℂ P + Complex.exp (t * (-(θ * (1 + c)))) • eM ℂ P

variable {P}

theorem usol_isFundSol (hP : P * P = 1) :
    IsFundSol (fun _ : ℝ => θ • (P - algebraMap ℂ A c)) (Usol P θ c) := by
  refine ⟨?_, fun t _ => ?_⟩
  · simp only [Usol, ofReal_zero, zero_mul, Complex.exp_zero, one_smul]
    exact eP_add_eM (two_ne_zero (α := ℂ)).isUnit
  · refine HasDerivAt.hasDerivWithinAt ?_
    have h := ((hasDerivAt_cexp_mul (θ * (1 - c)) t).smul_const (eP ℂ P)).add
      ((hasDerivAt_cexp_mul (-(θ * (1 + c))) t).smul_const (eM ℂ P))
    convert h using 1
    case e'_8 => first | rfl | (funext y; simp only [Usol, Pi.add_apply]; congr 2 <;> ring) | (funext y; simp [Usol]; ring_nf)
    simp only [Usol, mul_add, mul_smul_comm, resid_mul_eP hP, resid_mul_eM hP, smul_smul]
    congr 1 <;> rw [mul_comm]

end QOU.Mass.KZTwoStrandHecke
