import HeckeTemperleyLieb.MarkovTraceUnique
import Mathlib.RingTheory.TensorProduct.Basic

/-!
# The mass of a braid cycle is the Markov trace of its Hecke mass element

`A` is a quotient `π : H_{n+1}(R, q) → A` of the Hecke algebra on which the Markov trace descends to a
form `φ`, for instance the quotient by the radical of the trace. `Δ : A → A ⊗ A` is a map of right
`A`-modules, and `Ψ = (φ ⊗ id) ∘ Δ` is the mass integrand. The mass of `ρ` in `A` is `φ (Ψ ρ)`.

* `integrand_apply`: `Ψ ρ = Ψ 1 * ρ`.
* `hecke_mass_trace`: with any `u` over `Ψ 1`, the mass of the image of `x` is `tr (u * x)`. A splitting
  of the element `u * x` splits the trace. If `Ψ = id`, the mass is `tr x`.
* `exists_comul`: a pair of families with `∑ φ (b i) • b' i = 1`, such as dual bases of a nondegenerate
  form, gives such a `Δ` with `Ψ = id`.

LaTeX label: `prop:hecke-mass-trace`

## References
- Ref: [jones1987] V. F. R. Jones, Ann. of Math. 126 (1987) 335–388, §5.
- Ref: [kock2004] J. Kock, Frobenius Algebras and 2D Topological Quantum Field Theories, 2004, §2.3.
-/

set_option autoImplicit false

namespace QOU.Braiding.HeckeMassTrace

open TensorProduct QOU.SchurWeyl QOU.SchurWeyl.HeckeCoset

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- The mass integrand `Ψ = (φ ⊗ id) ∘ Δ`. -/
def integrand (φ : A →ₗ[R] R) (Δ : A →ₗ[R] A ⊗[R] A) : A →ₗ[R] A :=
  (TensorProduct.lid R A).toLinearMap ∘ₗ φ.rTensor A ∘ₗ Δ

theorem lid_rTensor_mul (φ : A →ₗ[R] R) (t : A ⊗[R] A) (y : A) :
    TensorProduct.lid R A (φ.rTensor A (t * (1 ⊗ₜ y))) =
      TensorProduct.lid R A (φ.rTensor A t) * y := by
  induction t using TensorProduct.induction_on with
  | zero => simp
  | tmul a b => simp
  | add s t hs ht => rw [add_mul, map_add, map_add, hs, ht, map_add, map_add, add_mul]

/-- The mass integrand is left multiplication by its value at `1`. -/
theorem integrand_apply (φ : A →ₗ[R] R) (Δ : A →ₗ[R] A ⊗[R] A)
    (hΔ : ∀ x y, Δ (x * y) = Δ x * (1 ⊗ₜ y)) (x : A) :
    integrand φ Δ x = integrand φ Δ 1 * x := by
  have h := lid_rTensor_mul φ (Δ 1) x
  rw [← hΔ, one_mul] at h
  exact h

/-- **The mass is the Markov trace of the Hecke mass element**, as an identity in `R`. -/
-- Ref: [leitner2026] mass-theory/hecke-mass-trace.md
theorem hecke_mass_trace {q qi z : R} (M : MarkovTraceFamily R q qi z) (n : ℕ)
    (π : Hecke R q qi n →ₐ[R] A) (hπ : Function.Surjective π) (φ : A →ₗ[R] R)
    (hφ : ∀ x, φ (π x) = M.tr n x) (Δ : A →ₗ[R] A ⊗[R] A)
    (hΔ : ∀ x y, Δ (x * y) = Δ x * (1 ⊗ₜ y)) :
    (∃ u, π u = integrand φ Δ 1) ∧
    (∀ u, π u = integrand φ Δ 1 →
      (∀ x, φ (integrand φ Δ (π x)) = M.tr n (u * x)) ∧
      ∀ (x desc : Hecke R q qi n) (N : ℕ) (trans : Fin N → Hecke R q qi n),
        u * x = desc + ∑ i, trans i →
          φ (integrand φ Δ (π x)) = M.tr n desc + ∑ i, M.tr n (trans i)) ∧
    ((∀ a, integrand φ Δ a = a) → ∀ x, φ (integrand φ Δ (π x)) = M.tr n x) := by
  have key : ∀ u, π u = integrand φ Δ 1 → ∀ x, φ (integrand φ Δ (π x)) = M.tr n (u * x) :=
    fun u hu x => by rw [integrand_apply φ Δ hΔ, ← hu, ← map_mul, hφ]
  refine ⟨hπ _, fun u hu => ⟨key u hu, fun x desc N trans h => ?_⟩, fun h x => by rw [h, hφ]⟩
  rw [key u hu, h, map_add, map_sum]

/-- Families `b`, `b'` with `∑ φ (b i) • b' i = 1` give a comultiplication `x ↦ ∑ b i ⊗ b' i * x` of
right modules whose mass integrand is the identity. -/
theorem exists_comul {κ : Type*} [Fintype κ] (φ : A →ₗ[R] R) (b b' : κ → A)
    (h : ∑ i, φ (b i) • b' i = 1) :
    ∃ Δ : A →ₗ[R] A ⊗[R] A, (∀ x, Δ x = ∑ i, b i ⊗ₜ (b' i * x)) ∧
      (∀ x y, Δ (x * y) = Δ x * (1 ⊗ₜ y)) ∧ ∀ x, integrand φ Δ x = x := by
  refine ⟨∑ i, (TensorProduct.mk R A A (b i)) ∘ₗ LinearMap.mulLeft R (b' i), fun x => by simp,
    fun x y => by simp [Finset.sum_mul, mul_assoc], fun x => ?_⟩
  have e : integrand φ (∑ i, (TensorProduct.mk R A A (b i)) ∘ₗ LinearMap.mulLeft R (b' i)) x =
      ∑ i, φ (b i) • (b' i * x) := by simp [integrand]
  rw [e]
  simp only [← smul_mul_assoc, ← Finset.sum_mul, h, one_mul]

end QOU.Braiding.HeckeMassTrace
