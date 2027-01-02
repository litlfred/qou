import QOU.Transcendental.QCalculus.ModularLawObstruction.BarAndStar
import QOU.Transcendental.QCalculus.ModularLawObstruction.ExistsNome
import QOU.Transcendental.QCalculus.ModularLawObstruction.LaurentLaw
import QOU.Transcendental.QCalculus.ModularLawObstruction.NomeS
import QOU.Transcendental.QCalculus.ModularLawObstruction.Theta

/-!
# Which functions of `q` can obey a modular law

Write `q = exp(2πiτ)` with `Im τ > 0`, and `q̃ = exp(-2πi/τ)`.

* `nome_S_not_function_of_nome`: `q̃` is not a function of `q`, because `τ` and `τ + 1` have the
  same `q`, and it is never `q⁻¹`.  The bar involution and the Hermitian star are functions of `q`
  (`nome_bar_and_star`).
* `law_forces_zero_or_constant`: if `G(q̃) = c(τ) • H(q)` with `|c(τ)| = |τ|^k`, and `G` is
  meromorphic at `q = 1`, then `H = 0`, or `k = 0` and `H` has constant norm.
* `laurent_law`: for Laurent polynomials the law holds only for constants.
* `weight_of_law`: a nonzero function of `q`, with no regularity assumed, which satisfies
  `f(-1/τ) = (-iτ)^k f(τ)` has `k ∈ 4ℤ`.  So weight one half, the law of the Jacobi theta
  function, is impossible for a function of `q` (`theta_law_and_not_function`).

The algebra is in `MathlibExt.ModularLaw`; each module of this folder has one limit argument.

Archimedean step: T3 modular_transform_of_hecke_parameter

-- Ref: [garoufalidis-kashaev2017] the figure-eight state integral, a pairing that uses both nomes
-/

namespace QOU.Transcendental.QCalculus.ModularLaw

open Complex

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]

/-- **The modular transform and the Hecke parameter.**  Write `q = nome τ`, `q̃ = nome (-1/τ)`.
1. `q̃` is not a function of `q`, and it is never `q⁻¹`.
2. A law `P(q̃) = c(τ) Q(q)` between Laurent polynomials with `|c(τ)| = |τ|^k` forces both to
   vanish, or `k = 0` and both to be constants of the same absolute value.
3. If `G` is meromorphic at `q = 1`, with values in a normed space, and `G(q̃) = c(τ) • H(q)`,
   then `H` vanishes, or `k = 0` and `H` has constant norm.
4. A nonzero function of `q` with `f(-1/τ) = (-iτ)^k f(τ)` has `k ∈ 4ℤ`.
5. The theta function obeys the law of weight one half and is not a function of `q`. -/
theorem modular_transform_of_hecke_parameter :
    ((¬ ∃ f : ℂ → ℂ, ∀ τ : ℂ, 0 < τ.im → nome (-1 / τ) = f (nome τ)) ∧
      ∀ τ : ℂ, 0 < τ.im → nome (-1 / τ) ≠ (nome τ)⁻¹) ∧
    (∀ (P Q : LaurentPolynomial ℂ) (c : ℂ → ℂ) (k : ℝ),
      (∀ τ : ℂ, 0 < τ.im → ‖c τ‖ = ‖τ‖ ^ k) →
      (∀ τ : ℂ, 0 < τ.im → LaurentPolynomial.eval₂ (RingHom.id ℂ) (nomeUnit (-1 / τ)) P =
        c τ * LaurentPolynomial.eval₂ (RingHom.id ℂ) (nomeUnit τ) Q) →
      (P = 0 ∧ Q = 0) ∨ (k = 0 ∧ ∃ a b : ℂ,
        P = LaurentPolynomial.C a ∧ Q = LaurentPolynomial.C b ∧ ‖a‖ = ‖b‖)) ∧
    (∀ (G H : ℂ → E) (c : ℂ → ℂ) (k : ℝ), MeromorphicAt G 1 →
      (∀ τ : ℂ, 0 < τ.im → ‖c τ‖ = ‖τ‖ ^ k) →
      (∀ τ : ℂ, 0 < τ.im → G (nome (-1 / τ)) = c τ • H (nome τ)) →
      (∀ τ : ℂ, 0 < τ.im → H (nome τ) = 0) ∨
        (k = 0 ∧ ∃ r : ℝ, ∀ τ : ℂ, 0 < τ.im → ‖H (nome τ)‖ = r)) ∧
    (∀ (f : ℂ → ℂ) (k : ℂ),
      (∀ τ : ℂ, 0 < τ.im → f (nome (-1 / τ)) = (-I * τ) ^ k * f (nome τ)) →
      (∃ τ : ℂ, 0 < τ.im ∧ f (nome τ) ≠ 0) → ∃ n : ℤ, k = 4 * n) ∧
    ((∀ τ : ℂ, 0 < τ.im →
        jacobiTheta (-1 / τ) = (-I * τ) ^ (1 / 2 : ℂ) * jacobiTheta τ) ∧
      ¬ ∃ f : ℂ → ℂ, ∀ τ : ℂ, 0 < τ.im → jacobiTheta τ = f (nome τ)) :=
  ⟨nome_S_not_function_of_nome,
    fun _ _ _ _ hc law => laurent_law hc law,
    fun _ _ _ _ hG hc law => law_forces_zero_or_constant hG hc law,
    fun _ _ law hf => weight_of_law law hf,
    theta_law_and_not_function⟩

end QOU.Transcendental.QCalculus.ModularLaw
