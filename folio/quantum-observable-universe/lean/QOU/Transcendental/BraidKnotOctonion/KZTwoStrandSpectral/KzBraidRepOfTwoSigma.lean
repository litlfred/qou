import QOU.Transcendental.BraidKnotOctonion.KZTwoStrandSpectral.GenFundOfTwoOne

/-!
# Two-strand KZ monodromy for a spectral residue, step 4 of 4: the generator

For 4T residues on two points, equivariant for `P`, with `Ω₀₁ = Σ_j λ_j e_j` spectral and
`P(s₀) e_j = p_j e_j`, the holonomy representation sends the Artin generator to
`Σ_j p_j e^{2πiκλ_j} e_j`. In type A (`e₊, e₋`, `p = ±1`) this is
`KZTwoStrandHecke.kzBraidRep_two_σ`; for the orthogonal and symplectic residue `½(P − K)`
it gives the three eigenvalues `q, −q⁻¹, εq^{ε−N}` with `q = e^{πiκ}`.

Archimedean step: T2 kzBraidRepOf_two_σ
-/

set_option autoImplicit false

namespace KZHolonomy.TwoStrandSpectral

open Set Complex _root_.KZHolonomy QOU.MathlibExt.Braid

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
  {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- **The image of the Artin generator in closed form**, for a spectral residue. -/
theorem kzBraidRepOf_two_σ {P : Equiv.Perm (Fin 2) →* A} {Ω : Fin 2 → Fin 2 → A}
    (hΩ : General.FourT Ω) (κ : ℂ) (hP : General.Equivariant P Ω) (lam p : ι → ℂ) {e : ι → A}
    (he1 : ∑ j, e j = 1) (hee : ∀ i j, e i * e j = if i = j then e j else 0)
    (hspec : Ω 0 1 = ∑ j, lam j • e j) (hPe : ∀ j, P (adjSwap (0 : Fin 1)) * e j = p j • e j) :
    (kzBraidRepOf hΩ κ hP (σ (0 : Fin 1)) : A) =
      ∑ j, (p j * Complex.exp (2 * κ * (Real.pi * I) * lam j)) • e j := by
  rw [kzBraidRepOf_σ, genFundOf_two_one hΩ κ lam he1 hee hspec, specSol, Finset.mul_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [mul_smul_comm, hPe, smul_smul, ofReal_one, one_mul, mul_comm (Complex.exp _)]

end KZHolonomy.TwoStrandSpectral
