import QOU.Core.LaplaceProductObstruction
import Mathlib.LinearAlgebra.Charpoly.Basic
import Mathlib.LinearAlgebra.Contraction
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.Trace

/-!
# No product makes the Laplace transform on endomorphisms multiplicative

`laplace_obstruction_every_item` states every item of `prop:categorical-laplace-obstruction`: the
general statement for an algebra `E` with a nondegenerate linear functional, and the case
`E = End(A)` with `A` free of finite rank and the functional the trace. There the monic polynomial
is the characteristic polynomial (Cayley–Hamilton), and the trace pairing is nondegenerate because
`tr (a ∘ (φ(·) v)) = φ(a v)`.
-/

set_option autoImplicit false

namespace QOU.Core.LaplaceProductObstruction

open Finset

variable {R : Type*} [CommRing R]

/-- The Jackson integer `1 + q + ⋯ + q^{n-1}`. -/
def jackson (q : R) (n : ℕ) : R := ∑ i ∈ range n, q ^ i

section Endomorphisms

variable {V : Type*} [AddCommGroup V] [Module R V] [Module.Free R V] [Module.Finite R V]

/-- **The trace pairing on `End(V)` is nondegenerate**, `V` free of finite rank. -/
theorem trace_nondegenerate (a : Module.End R V)
    (h : ∀ f : Module.End R V, LinearMap.trace R V (a * f) = 0) : a = 0 := by
  refine LinearMap.ext fun v => ?_
  rw [LinearMap.zero_apply, ← Module.forall_dual_apply_eq_zero_iff R (a v)]
  intro φ
  have h1 := h (dualTensorHom R V V (φ ⊗ₜ[R] v))
  have h2 : a * dualTensorHom R V V (φ ⊗ₜ[R] v) = dualTensorHom R V V (φ ⊗ₜ[R] a v) := by
    refine LinearMap.ext fun w => ?_
    simp [dualTensorHom_apply]
  rwa [h2, LinearMap.trace_eq_contract_apply, contractLeft_apply] at h1

/-- **Cayley–Hamilton**: an endomorphism satisfies a monic polynomial. -/
theorem exists_monic_relation [Nontrivial R] (X : Module.End R V) :
    ∃ (N : ℕ) (c : ℕ → R), X ^ N = ∑ i ∈ range N, c i • X ^ i := by
  refine ⟨X.charpoly.natDegree, fun i => -X.charpoly.coeff i, ?_⟩
  have h := LinearMap.aeval_self_charpoly X
  rw [X.charpoly_monic.as_sum, map_add, map_pow, Polynomial.aeval_X, map_sum] at h
  rw [eq_neg_of_add_eq_zero_left h, ← sum_neg_distrib]
  refine sum_congr rfl fun i _ => ?_
  rw [map_mul, Polynomial.aeval_C, map_pow, Polynomial.aeval_X, neg_smul, Algebra.smul_def]

end Endomorphisms

/-- **`prop:categorical-laplace-obstruction`, every item.** `R` has no zero divisors and
`e n = 1/[n]_q!`, so that `L[f](s) = tr(exp_q(-sX) f) = Σ (-1)ⁿ eₙ tr(Xⁿ f) sⁿ`. If `X` satisfies a
monic polynomial, the pairing `tr(a f)` is nondegenerate and some map `⋆` makes `L` multiplicative,
then `X = 0`. All of this applies to `E = End(V)`, `V` free of finite rank, with `tr` the trace. -/
theorem laplace_obstruction_every_item [IsDomain R] (q : Rˣ) (e : ℕ → R)
    (he : ∀ n, e n * ∏ k ∈ range n, jackson (q : R) (k + 1) = 1) :
    (∀ {E : Type*} [Ring E] [Algebra R E] (tr : E →ₗ[R] R) (X : E),
      (∀ a : E, (∀ f, tr (a * f) = 0) → a = 0) →
      (∃ (N : ℕ) (c : ℕ → R), X ^ N = ∑ i ∈ range N, c i • X ^ i) →
      (∃ star : E → E → E, ∀ f g,
        laplace e tr X (star f g) = laplace e tr X f * laplace e tr X g) → X = 0) ∧
    ∀ {V : Type*} [AddCommGroup V] [Module R V] [Module.Free R V] [Module.Finite R V]
      (X : Module.End R V),
      (∀ a : Module.End R V, (∀ f, LinearMap.trace R V (a * f) = 0) → a = 0) ∧
      (∃ (N : ℕ) (c : ℕ → R), X ^ N = ∑ i ∈ range N, c i • X ^ i) ∧
      ((∃ star : Module.End R V → Module.End R V → Module.End R V, ∀ f g,
        laplace e (LinearMap.trace R V) X (star f g)
          = laplace e (LinearMap.trace R V) X f * laplace e (LinearMap.trace R V) X g) → X = 0) := by
  have h0 : e 0 = 1 := by simpa using he 0
  have hne : ∀ n, e n ≠ 0 := fun n => left_ne_zero_of_mul (by rw [he n]; exact one_ne_zero)
  refine ⟨fun {E} _ _ tr X nd ⟨N, c, hX⟩ ⟨star, hs⟩ => ?_, fun {V} _ _ _ _ X => ?_⟩
  · exact generator_eq_zero e ⟨map_add tr, fun r a => by rw [map_smul, smul_eq_mul]⟩ X h0 hne N c hX
      star hs nd
  · refine ⟨trace_nondegenerate, exists_monic_relation X, fun ⟨star, hs⟩ => ?_⟩
    obtain ⟨N, c, hX⟩ := exists_monic_relation X
    exact generator_eq_zero e ⟨map_add _, fun r a => by rw [map_smul, smul_eq_mul]⟩ X h0 hne N c hX
      star hs trace_nondegenerate

end QOU.Core.LaplaceProductObstruction
