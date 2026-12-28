import QOU.MassTheory.Backing.HeckeMarkovTransition
import Mathlib.Algebra.Polynomial.Basic
import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.GroupTheory.Perm.Basic

/-!
# Hecke generators and transition operators, every item

Content block `prop:hecke-markov-transition`. The file adds three facts to `hecke_markov_transition`.

* `kernel p s` is the transition kernel of the operator `K = p₊ + p₋ s` on a set `X` with a permutation `s`: stay with weight `p₊`, move
  from `x` to `s x` with weight `p₋`. Its entries are non-negative and its rows sum to `1`, over every ordered commutative ring in which
  `q² + 1` is a unit.
* The operators `K₁`, `K₂` of two different involutions with `s₁ s₂ s₁ = s₂ s₁ s₂` do not satisfy the braid relation if `q ≠ 0`.
* `h z² + z` and `z³` are different polynomials in `z`.
-/

set_option autoImplicit false

namespace QOU.MassTheory.Backing.HeckeMarkovTransition

open Equiv Polynomial QOU.MathlibExt.OcneanuTrace

section Kernel

variable {R X : Type*} [CommRing R] [DecidableEq X]

/-- The weight of the step from `x` to `y`: stay with weight `a`, move to `s x` with weight `b`. -/
def kernel (a b : R) (s : Perm X) (x y : X) : R := (if x = y then a else 0) + if s x = y then b else 0

/-- The operator `a + b s` on functions: `(K f) x = a f x + b f (s x)`. -/
def stepOp (a b : R) (s : Perm X) (f : X → R) (x : X) : R := a * f x + b * f (s x)

theorem stepOp_eq_sum [Fintype X] (a b : R) (s : Perm X) (f : X → R) (x : X) :
    stepOp a b s f x = ∑ y, kernel a b s x y * f y := by
  simp [stepOp, kernel, add_mul, Finset.sum_add_distrib, ite_mul]

theorem kernel_row_sum [Fintype X] (a b : R) (s : Perm X) (x : X) : ∑ y, kernel a b s x y = a + b := by
  simp [kernel, Finset.sum_add_distrib]

omit [DecidableEq X] in
/-- The two sides of the braid relation differ by `a² b (s₁ - s₂)`. -/
theorem stepOp_braid (a b : R) (s t : Perm X) (hs : s * s = 1) (ht : t * t = 1) (hst : s * t * s = t * s * t) (f : X → R) (x : X) :
    stepOp a b s (stepOp a b t (stepOp a b s f)) x - stepOp a b t (stepOp a b s (stepOp a b t f)) x
      = a ^ 2 * b * (f (s x) - f (t x)) := by
  have h1 : ∀ x, s (s x) = x := fun x => by rw [← Perm.mul_apply, hs, Perm.one_apply]
  have h2 : ∀ x, t (t x) = x := fun x => by rw [← Perm.mul_apply, ht, Perm.one_apply]
  have h3 : s (t (s x)) = t (s (t x)) := by
    have := congrArg (fun p : Perm X => p x) hst
    simpa [Perm.mul_apply] using this
  simp only [stepOp, h1, h2, h3]
  ring

end Kernel

/-- **`prop:hecke-markov-transition`, every item.** Let `R` be a commutative ring with units `q`, `q + q⁻¹` and `q² + 1`, and write
`p₊ = q²/(q² + 1)`, `p₋ = 1/(q² + 1)`, `h = q - q⁻¹`.
1. For `σ` with `σ² = h σ + 1`, the elements `e₊ = (σ + q⁻¹)/(q + q⁻¹)` and `e₋ = (q - σ)/(q + q⁻¹)` are orthogonal idempotents with
   sum `1`, and `σ = q e₊ - q⁻¹ e₋`.
2. `p₊ + p₋ = 1`. For a permutation `s` of a finite set, the operator `K = p₊ + p₋ s` has a kernel with row sums `1`. Over an ordered ring
   the entries are non-negative. For involutions `s`, `t` with `s t s = t s t` the difference `K_s K_t K_s - K_t K_s K_t` is
   `p₊² p₋ (s - t)`, and over an ordered domain the operators do not satisfy the braid relation if `s ≠ t`.
3. A Markov trace satisfies `tr(x σ_n) = z tr(x)` for `x` in the algebra of the first `n` strands.
4. A word in which no generator repeats has trace `z^ℓ`. The word `σ₁ σ₂ σ₁` has trace `h z² + z`, and `h X² + X ≠ X³` as
   polynomials. -/
theorem hecke_markov_transition_every_item {R : Type*} [CommRing R] [Nontrivial R] {A : Type*} [Ring A] [Algebra R A]
    (q qi c c₂ : R) (hq : q * qi = 1) (hc : c * (q + qi) = 1) (hc₂ : c₂ * (q ^ 2 + 1) = 1) :
    (∀ σ : A, σ * σ = (q - qi) • σ + 1 →
      let ep := c • (σ + algebraMap R A qi)
      let em := c • (algebraMap R A q - σ)
      ep + em = 1 ∧ ep * ep = ep ∧ em * em = em ∧ ep * em = 0 ∧ em * ep = 0 ∧ σ = q • ep - qi • em) ∧
    (q ^ 2 * c₂ + c₂ = 1 ∧
      (∀ {X : Type} [Fintype X] [DecidableEq X] (s : Perm X),
        (∀ f x, stepOp (q ^ 2 * c₂) c₂ s f x = ∑ y, kernel (q ^ 2 * c₂) c₂ s x y * f y) ∧
        (∀ x, ∑ y, kernel (q ^ 2 * c₂) c₂ s x y = 1) ∧
        (∀ [LinearOrder R] [IsStrictOrderedRing R] (x y : X), 0 ≤ kernel (q ^ 2 * c₂) c₂ s x y)) ∧
      ∀ {X : Type} [DecidableEq X] (s t : Perm X), s * s = 1 → t * t = 1 → s * t * s = t * s * t →
        (∀ (f : X → R) x, stepOp (q ^ 2 * c₂) c₂ s (stepOp (q ^ 2 * c₂) c₂ t (stepOp (q ^ 2 * c₂) c₂ s f)) x
            - stepOp (q ^ 2 * c₂) c₂ t (stepOp (q ^ 2 * c₂) c₂ s (stepOp (q ^ 2 * c₂) c₂ t f)) x
            = (q ^ 2 * c₂) ^ 2 * c₂ * (f (s x) - f (t x))) ∧
          (s ≠ t → ∃ (f : X → R) (x : X), stepOp (q ^ 2 * c₂) c₂ s (stepOp (q ^ 2 * c₂) c₂ t (stepOp (q ^ 2 * c₂) c₂ s f)) x
            ≠ stepOp (q ^ 2 * c₂) c₂ t (stepOp (q ^ 2 * c₂) c₂ s (stepOp (q ^ 2 * c₂) c₂ t f)) x)) ∧
    ∀ T : MarkovTrace R A, T.g 0 * T.g 0 = (q - qi) • T.g 0 + 1 →
      (∀ n : ℕ, ∀ a ∈ T.H n, T.tr (a * T.g n) = T.z * T.tr a) ∧
      (∀ l : List ℕ, l.Nodup → T.tr (l.map T.g).prod = T.z ^ l.length) ∧
      T.tr (T.g 0 * T.g 1 * T.g 0) = (q - qi) * T.z ^ 2 + T.z ∧
      (C (q - qi) * X ^ 2 + X : R[X]) ≠ X ^ 3 := by
  have hu : IsUnit ((q ^ 2 * c₂) ^ 2 * c₂) :=
    isUnit_of_mul_eq_one _ (qi ^ 4 * (q ^ 2 + 1) ^ 3) (by
      have h4 : q ^ 4 * qi ^ 4 = 1 := by rw [← mul_pow, hq, one_pow]
      have h3 : c₂ ^ 3 * (q ^ 2 + 1) ^ 3 = 1 := by rw [← mul_pow, hc₂, one_pow]
      linear_combination c₂ ^ 3 * (q ^ 2 + 1) ^ 3 * h4 + h3)
  refine ⟨fun σ hσ => ?_, ⟨by linear_combination hc₂, fun s => ⟨stepOp_eq_sum _ _ s, fun x => ?_, fun x y => ?_⟩, fun s t hs ht hst =>
    ⟨stepOp_braid _ _ s t hs ht hst, fun hne => ?_⟩⟩, fun T hT => ⟨markov_memoryless T, fun l hl => ?_, trace_s0s1s0 T _ hT, fun h => ?_⟩⟩
  · have h := spectral_idempotents σ q qi c hq hc hσ
    have e1 : lin σ (c * qi) c = c • (σ + algebraMap R A qi) := by
      simp only [lin, Algebra.algebraMap_eq_smul_one, smul_add, smul_smul]; abel
    have e2 : lin σ (c * q) (-c) = c • (algebraMap R A q - σ) := by
      simp only [lin, Algebra.algebraMap_eq_smul_one, smul_sub, smul_smul, neg_smul]; abel
    simpa only [e1, e2] using h
  · rw [kernel_row_sum]; linear_combination hc₂
  · have hp : 0 < q ^ 2 + 1 := by positivity
    have hc0 : 0 < c₂ := by
      by_contra hn
      have := mul_nonpos_of_nonpos_of_nonneg (not_lt.1 hn) hp.le
      rw [hc₂] at this; exact absurd this (not_le.2 one_pos)
    unfold kernel; positivity
  · obtain ⟨x, hx⟩ := not_forall.1 fun h => hne (Equiv.ext h)
    refine ⟨fun y => if y = s x then 1 else 0, x, fun h => ?_⟩
    have h1 := stepOp_braid (q ^ 2 * c₂) c₂ s t hs ht hst (fun y => if y = s x then 1 else 0) x
    rw [h, sub_self, if_pos rfl, if_neg (fun h' => hx h'.symm), sub_zero, mul_one] at h1
    exact hu.ne_zero h1.symm
  · obtain ⟨m, hm⟩ : ∃ m, ∀ i ∈ l, i < m := ⟨l.sum + 1, fun i hi => Nat.lt_succ_of_le (List.single_le_sum (fun _ _ => Nat.zero_le _) i hi)⟩
    exact trace_distinct_generators T m l hl hm
  · have := congrArg (fun p : R[X] => p.coeff 1) h
    simp only [coeff_add, coeff_C_mul, coeff_X_pow, coeff_X_one] at this; simp at this

end QOU.MassTheory.Backing.HeckeMarkovTransition
