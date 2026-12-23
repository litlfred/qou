import QOU.Transcendental.BraidKnotOctonion.KZTwoStrandSpectral.KzBraidRepOfTwoSigma
import BraidKnotOctonion.BrauerTwoStrandSpectral
import BraidKnotOctonion.KZTwoPointResidue

/-!
# The two-strand KZ monodromy of type B, C, D

Let `P` represent `S₂` in a complete normed `ℂ`-algebra and let `K` form with `P(s)` a
two-strand Brauer pair (`P² = 1`, `K² = N K`, `P K = K P = ε K`, `ε² = 1`). The KZ system on two
points with residue `½(P − K)`, the split Casimir of `so(N)` (`ε = 1`) or `sp(N)` (`ε = −1`) on
`V ⊗ V`, sends the Artin generator to

  `θ_κ(σ) = q e_S − q⁻¹ e_A + ε q^{ε−N} e₀`,  `q = e^{πiκ}`,

the three eigenvalues of Jimbo's `Ř` (`KohnoBCD.RMatrix.so_rCheckT_cubic`, `sp_rCheckT_cubic`,
at `s² = q`). Here `q^{ε−N}` is `e^{πiκ(ε−N)}`.

Archimedean step: T2 kzBraidRepOf_two_brauer
-/

set_option autoImplicit false

namespace KZHolonomy.TwoStrandSpectral

open Set Complex _root_.KZHolonomy QOU.MathlibExt.Braid QOU.KohnoBCD.BrauerSpectral

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]

/-- **The two-strand KZ monodromy of type B, C, D.** -/
theorem kzBraidRepOf_two_brauer {P : Equiv.Perm (Fin 2) →* A} {K : A} {ε nN i2 iN : ℂ}
    (h : BrauerPair (P (Equiv.swap 0 1)) K ε nN i2 iN) (κ : ℂ) :
    (kzBraidRepOf (General.twoPt_fourT (i2 • (P (Equiv.swap 0 1) - K))) κ
        (General.twoPt_equivariant (comm_half_sub h)) (σ (0 : Fin 1)) : A) =
      Complex.exp (κ * (Real.pi * I)) • eS (P (Equiv.swap 0 1)) K ε i2 iN -
        Complex.exp (-(κ * (Real.pi * I))) • eA (P (Equiv.swap 0 1)) K ε i2 iN +
        (ε * Complex.exp (κ * (Real.pi * I) * (ε - nN))) • e0 K iN := by
  have h2 := h.two
  rw [kzBraidRepOf_two_σ _ κ _ (lamF ε nN i2) (pF ε) (fam_sum (P := P (Equiv.swap 0 1)))
    (fam_mul h) ((General.twoPt_01 _).trans (half_sub_eq h)) (P_mul_fam h)]
  simp only [Fin.sum_univ_three, fam, lamF, pF, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, one_mul, neg_mul, neg_smul,
    sub_eq_add_neg]
  have e1 : 2 * κ * (Real.pi * I) * i2 = κ * (Real.pi * I) := by
    linear_combination κ * (Real.pi * I) * h2
  have e2 : 2 * κ * (Real.pi * I) * -i2 = -(κ * (Real.pi * I)) := by
    linear_combination -(κ * (Real.pi * I)) * h2
  have e3 : 2 * κ * (Real.pi * I) * (i2 * (ε + -nN)) = κ * (Real.pi * I) * (ε + -nN) := by
    linear_combination κ * (Real.pi * I) * (ε + -nN) * h2
  rw [e1, e2, e3]

end KZHolonomy.TwoStrandSpectral
