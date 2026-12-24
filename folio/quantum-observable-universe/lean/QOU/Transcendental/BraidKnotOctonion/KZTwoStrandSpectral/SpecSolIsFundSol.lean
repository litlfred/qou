import QOU.Transcendental.HeckeTemperleyLieb.KZTwoStrandHecke.HasDerivAtCexpMul
import QOU.Transcendental.BraidKnotOctonion.KZTwoStrandSpectral.KzFormOfGenPathTwo

/-!
# Two-strand KZ monodromy for a spectral residue, step 2 of 4: the exponential

If `Ω = Σ_j λ_j e_j` for a finite family of orthogonal idempotents `e_j` with `Σ_j e_j = 1`,
then `U(t) = Σ_j e^{tθλ_j} e_j` is the fundamental solution of `U' = θΩ U`, `U(0) = 1`.
The type A case (`KZTwoStrandHecke.usol_isFundSol`) is the family `e₊, e₋`.

Archimedean step: T2 specSol_isFundSol
-/

set_option autoImplicit false

namespace KZHolonomy.TwoStrandSpectral

open Set Complex _root_.KZHolonomy

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- `U(t) = Σ_j e^{tθλ_j} e_j`. -/
noncomputable def specSol (lam : ι → ℂ) (e : ι → A) (θ : ℂ) (t : ℝ) : A :=
  ∑ j, Complex.exp (t * (θ * lam j)) • e j

variable {e : ι → A}

/-- **The spectral exponential solves the constant KZ equation.** -/
theorem specSol_isFundSol (lam : ι → ℂ) (θ : ℂ) (he1 : ∑ j, e j = 1)
    (hee : ∀ i j, e i * e j = if i = j then e j else 0) :
    IsFundSol (fun _ : ℝ => θ • ∑ j, lam j • e j) (specSol lam e θ) := by
  refine ⟨?_, fun t _ => HasDerivAt.hasDerivWithinAt ?_⟩
  · simp only [specSol, ofReal_zero, zero_mul, Complex.exp_zero, one_smul, he1]
  · have h := HasDerivAt.sum (u := Finset.univ) fun j _ =>
      (QOU.Mass.KZTwoStrandHecke.hasDerivAt_cexp_mul (θ * lam j) t).smul_const (e j)
    convert h using 1
    · funext s; simp only [specSol, Finset.sum_apply]
    · simp only [specSol, Finset.smul_sum, Finset.sum_mul, Finset.mul_sum, smul_mul_smul_comm,
        hee, smul_ite, smul_zero, Finset.sum_ite_eq', Finset.mem_univ, if_true, smul_smul]
