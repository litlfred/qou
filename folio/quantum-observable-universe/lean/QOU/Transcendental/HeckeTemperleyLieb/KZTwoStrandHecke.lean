import QOU.Transcendental.HeckeTemperleyLieb.KZTwoStrandHecke.KzBraidRepTwoSigma
/-!
# The two-strand KZ holonomy satisfies the Hecke quadratic, exactly

Let `A` be a complete normed `ℂ`-algebra, `ρ : S₂ →* A` and `κ, c ∈ ℂ`. This file computes the
image of the Artin generator under the KZ holonomy representation
`KZHolonomy.kzBraidRep ρ κ c : BraidGroup 1 →* Aˣ` (two strands) **in closed form**,
from the definition of that representation as a transport, and proves that it satisfies the
Hecke quadratic.

* `kzForm_genPath_two` — along the half-turn `γ₀` the KZ coefficient is the constant
  `θ • (P − c)`, with `P = ρ(s₀)` and `θ = 2πiκ`. (Both ordered pairs contribute
  `(u₀−u₁)/(z₀−z₁) = e'/e = iπ`.)
* `genFund_two_one` — the transport is `T = e^{θ(1−c)} e₊ + e^{−θ(1+c)} e₋`, where
  `e± = (1 ± P)/2` are the eigenprojections of the involution `P`. This is the unique
  fundamental solution (`IsFundSol.eqOn`) of `U' = θ(P − c)U`.
* `kzBraidRep_two_σ` — hence `θ(σ₀) = P T = e^{θ(1−c)} e₊ − e^{−θ(1+c)} e₋`.
* `kzTwoStrand_isHeckeQuad` — with `q = e^{θ} = e^{2πiκ}` and the scalar `s = e^{θc}`,
  `β = s • θ(σ₀) = q e₊ − q⁻¹ e₋` satisfies `β² = (q − q⁻¹)β + 1`.
* `heckeOfKZTwoStrand` — so the two-strand KZ representation factors through `H₁(q)`
  (`QOU.Mass.BraidHeckeFactor.heckeOfBraidRepOfZero`).

**Scope.** Two strands only. For `n ≥ 3` strands the coefficient along the half-turn `γ_j`
is not constant — the pairs with one moving and one fixed point contribute — and the
quadratic relation for `θ(σ_j)` needs the local-monodromy (regular singularity) analysis at the
collision divisor `z_j = z_{j+1}`. That step is not done here; see
`QOU.Mass.KohnoComparison` for the precise statement of what remains open. By
`QOU.Mass.BraidHeckeFactor.isHeckeQuad_all_of_zero` it would suffice to do it for one
generator.

For the real pin, the coupling is purely imaginary, so `q = e^{2πiκ}` is a positive real;
no numerical value is used here.

Archimedean step: T2 kzTwoStrand_isHeckeQuad. Steps 1 to 8 are one per module in the
`KZTwoStrandHecke/` chain, ending at `KzBraidRepTwoSigma`.
-/

namespace QOU.Mass.KZTwoStrandHecke

open Set Complex _root_.KZHolonomy QOU.MathlibExt.Braid QOU.Mass.BraidHeckeFactor

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

variable (ρ : Equiv.Perm (Fin 2) →* A) (κ c : ℂ)
variable [CompleteSpace A]

/-! ## The Hecke quadratic

The explicit solution and the KZ computation (steps 1 to 8) are one per module in the
`KZTwoStrandHecke/` chain, which this file imports; `eP`, `eM` and the ring-level lemmas are in
`QOU.Core.KZTwoStrandHecke`. -/

/-- **The two-strand KZ generator satisfies the Hecke quadratic.** With `θ = 2πiκ`,
`q = e^{θ}` and `s = e^{θc}`, the rescaled generator `β = s • θ(σ₀)` satisfies
`β² = (q − q⁻¹)β + q q⁻¹`. -/
theorem kzTwoStrand_isHeckeQuad :
    IsHeckeQuad (Complex.exp (2 * κ * (Real.pi * I) * c))
      (Complex.exp (2 * κ * (Real.pi * I))) (Complex.exp (2 * κ * (Real.pi * I)))⁻¹
      ((kzBraidRep ρ κ c (σ (0 : Fin 1)) : Aˣ) : A) := by
  set θ := 2 * κ * (Real.pi * I)
  have hP := rho_adjSwap_sq ρ
  have hβ : Complex.exp (θ * c) • ((kzBraidRep ρ κ c (σ (0 : Fin 1)) : Aˣ) : A) =
      Complex.exp θ • eP ℂ (ρ (adjSwap (0 : Fin 1))) -
        (Complex.exp θ)⁻¹ • eM ℂ (ρ (adjSwap (0 : Fin 1))) := by
  (try (first | rfl | (funext _; simp only [Pi.add_apply, Pi.sub_apply, Pi.mul_apply, Pi.neg_apply, Pi.smul_apply, Function.comp_apply, id_eq, id]; ring_nf; done) | (funext _; simp; done) | (funext _; simp; ring_nf; done)))
    rw [kzBraidRep_two_σ, smul_sub, smul_smul, smul_smul, ← Complex.exp_add, ← Complex.exp_add,
      ← Complex.exp_neg]
    congr 3 <;> ring
  unfold IsHeckeQuad
  rw [hβ]
  exact split_hecke (two_ne_zero (α := ℂ)).isUnit hP _ _

/-- **The two-strand KZ representation factors through `H₁(q)`**, `q = e^{2πiκ}`:
`σ₀ ↦ e^{2πiκc} • θ(σ₀)`. -/
noncomputable def heckeOfKZTwoStrand :
    QOU.SchurWeyl.Hecke ℂ (Complex.exp (2 * κ * (Real.pi * I)))
      (Complex.exp (2 * κ * (Real.pi * I)))⁻¹ 1 →ₐ[ℂ] A :=
  heckeOfBraidRepOfZero (s := Complex.exp (2 * κ * (Real.pi * I) * c)) (kzBraidRep ρ κ c)
    (fun _ => kzTwoStrand_isHeckeQuad ρ κ c)
    (try (first | rfl | (funext _; simp only [Pi.add_apply, Pi.sub_apply, Pi.mul_apply, Pi.neg_apply, Pi.smul_apply, Function.comp_apply, id_eq, id]; ring_nf; done) | (funext _; simp; done) | (funext _; simp; ring_nf; done)))


end QOU.Mass.KZTwoStrandHecke
