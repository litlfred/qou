import BraidKnotOctonion.BrauerSkein
import QOU.Transcendental.BraidKnotOctonion.LocalMonodromyOf.U2EqSpecSol

/-!
# The local monodromy of a Brauer residue is the standard braid generator

For a Brauer pair `P, K` and the residue `½(P - K)`, the local monodromy `P exp(2πiκ Ω₀₁)` is
`q e_S - q⁻¹ e_A + r e₀` with `q = e^{πiκ}` and `r = ε e^{πiκ(ε - N)}`.

Archimedean step: T2 `mul_exp_eq_braidGen`
-/

set_option autoImplicit false

namespace QOU.KohnoBCD

open Complex KZHolonomy KZHolonomy.LocalMonodromyOf KZHolonomy.TwoStrandSpectral BrauerSpectral
open QOU.Mass.KZTwoStrandHecke

/-- The tangle generator defined by the skein relation from `t`. -/
def tangle {k R : Type*} [DivisionRing k] [Ring R] [Module k R] (z r : k) (t : R) : R :=
  (z * r)⁻¹ • (1 + z • t - t * t)

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]

/-- **The local monodromy of the residue `½(P - K)`.** -/
theorem mul_exp_eq_braidGen {P K : A} {ε nN i2 iN : ℂ} (h : BrauerPair P K ε nN i2 iN) (κ : ℂ) :
    P * NormedSpace.exp ℂ (θk κ • (i2 • (P - K))) =
      braidGen P K ε i2 iN (Complex.exp (κ * (Real.pi * I))) (Complex.exp (κ * (Real.pi * I)))⁻¹
        (ε * Complex.exp (κ * (Real.pi * I) * (ε - nN))) := by
  have h2 := h.two
  have e := U2_eq_specSol (m := 0) (fun _ _ => i2 • (P - K)) κ (lamF ε nN i2) fam_sum (fam_mul h)
    (half_sub_eq h)
  rw [show U2 (m := 0) (fun _ _ => i2 • (P - K)) κ 1 = NormedSpace.exp ℂ (θk κ • (i2 • (P - K))) by
    simp [U2]] at e
  rw [e, specSol, Finset.mul_sum]
  simp only [mul_smul_comm, P_mul_fam h, smul_smul]
  simp only [braidGen, Fin.sum_univ_three, fam, lamF, pF,
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
    Matrix.tail_cons, ofReal_one, one_mul, mul_one, θk, ← Complex.exp_neg]
  have e1 : 2 * κ * (Real.pi * I) * i2 = κ * (Real.pi * I) := by
    linear_combination κ * (Real.pi * I) * h2
  have e2 : 2 * κ * (Real.pi * I) * -i2 = -(κ * (Real.pi * I)) := by
    linear_combination -(κ * (Real.pi * I)) * h2
  have e3 : 2 * κ * (Real.pi * I) * (i2 * (ε - nN)) = κ * (Real.pi * I) * (ε - nN) := by
    linear_combination κ * (Real.pi * I) * (ε - nN) * h2
  rw [e1, e2, e3, mul_neg_one, neg_smul, ← sub_eq_add_neg, mul_comm _ ε]

end QOU.KohnoBCD
