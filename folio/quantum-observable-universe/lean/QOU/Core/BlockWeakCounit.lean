import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.LinearAlgebra.Pi
import Mathlib.Tactic

/-!
# Which block traces can be a weak bialgebra counit

Weak Hopf algebras (Böhm–Nill–Szlachányi, J. Algebra 221 (1999), arXiv:math/9805116) keep a
multiplicative, two-sided counital `Δ` but drop `Δ 1 = 1 ⊗ 1` and multiplicativity of `ε`.
Every fusion category is `Rep` of one (Hayashi; Ostrik, arXiv:math/0111139).  This file asks the
first question on the centre of a semisimple quotient such as `H_n/rad`: the **commutative block
algebra** `K^n` (one coordinate per block, pointwise product), with a **positive weighted trace**
`ε f = ∑ᵢ wᵢ f i` (weights such as Markov/quantum-dimension block weights).

`K^n ⊗ K^n` is written in coordinates as `Fin n × Fin n → K`.

**Theorem** (`weak_counit_forces_unit_weights`).  Over an ordered commutative ring, if `wᵢ > 0` and a linear
`Δ` is multiplicative and has `ε` as left and right counit, then **every weight is `1`** and
`Δ eᵢ = eᵢ ⊗ eᵢ`.  `Δ 1 = ∑ eᵢ ⊗ eᵢ` is not required to be `1 ⊗ 1`.

`unit_weights_weak_counit` shows the converse: weights `1` with `Δ eᵢ = eᵢ ⊗ eᵢ` (the discrete
groupoid on the blocks) do satisfy these axioms.

Reading.  On the block centre a positive trace is a weak counit only if it counts blocks with
weight `1`.  A trace weighted by quantum dimensions (weights `≠ 1`) is therefore not the counit
of any such weak bialgebra on the block centre; the weak Hopf algebra of a fusion category lives
on a larger algebra (Ostrik's `End` of a fibre functor), not on the block centre itself.

Over any linearly ordered commutative ring; no `sorry`; no empirical input.
-/

namespace QOU.Core.BlockWeakCounit

open Finset

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {n : ℕ}

/-- The block idempotent `eᵢ`. -/
def blockIdem (i : Fin n) : Fin n → K := Pi.single i 1

omit [LinearOrder K] [IsStrictOrderedRing K] in
lemma blockIdem_mul_self (i : Fin n) : blockIdem (K := K) i * blockIdem i = blockIdem i := by
  ext j; by_cases h : j = i <;> simp [blockIdem, Pi.single_apply, h]

/-- **Weak counit ⇒ unit weights.** -/
theorem weak_counit_forces_unit_weights (w : Fin n → K) (hw : ∀ i, 0 < w i)
    (Δ : (Fin n → K) →ₗ[K] (Fin n × Fin n → K))
    (hmul : ∀ f g, Δ (f * g) = Δ f * Δ g)
    (hl : ∀ f j, ∑ a, w a * Δ f (a, j) = f j)
    (hr : ∀ f j, ∑ b, w b * Δ f (j, b) = f j) (i : Fin n) :
    w i = 1 ∧ Δ (blockIdem i) = Pi.single (i, i) 1 := by
  set d := Δ (blockIdem i) with hd
  have idem : ∀ p, d p * d p = d p := fun p => by
    have := congrFun (hmul (blockIdem i) (blockIdem i)) p
    rw [blockIdem_mul_self] at this
    simpa [hd] using this.symm
  have h01 : ∀ p, d p = 0 ∨ d p = 1 := fun p => by
    have : d p * (d p - 1) = 0 := by linear_combination idem p
    rcases mul_eq_zero.1 this with h | h
    · exact Or.inl h
    · exact Or.inr (by linear_combination h)
  have hnn : ∀ p, 0 ≤ d p := fun p => by rcases h01 p with h | h <;> simp [h]
  -- columns `j ≠ i` vanish
  have col : ∀ a j, j ≠ i → d (a, j) = 0 := fun a j hj => by
    have hs := hl (blockIdem i) j
    simp only [blockIdem, Pi.single_apply, hj, if_false] at hs
    have := (Finset.sum_eq_zero_iff_of_nonneg (fun b _ => mul_nonneg (hw b).le (hnn (b, j)))).1
      (by simpa [hd, blockIdem] using hs) a (mem_univ a)
    rcases mul_eq_zero.1 this with h | h
    · exact absurd h (hw a).ne'
    · exact h
  -- rows `j ≠ i` vanish
  have row : ∀ j b, j ≠ i → d (j, b) = 0 := fun j b hj => by
    have hs := hr (blockIdem i) j
    simp only [blockIdem, Pi.single_apply, hj, if_false] at hs
    have := (Finset.sum_eq_zero_iff_of_nonneg (fun c _ => mul_nonneg (hw c).le (hnn (j, c)))).1
      (by simpa [hd, blockIdem] using hs) b (mem_univ b)
    rcases mul_eq_zero.1 this with h | h
    · exact absurd h (hw b).ne'
    · exact h
  have off : ∀ a, a ≠ i → d (a, i) = 0 := fun a ha => row a i ha
  have hii : w i * d (i, i) = 1 := by
    have hs := hl (blockIdem i) i
    rw [Finset.sum_eq_single i (fun a _ ha => by show w a * d (a, i) = 0; rw [off a ha, mul_zero])
      (fun h => absurd (mem_univ i) h)] at hs
    simpa [hd, blockIdem] using hs
  have d1 : d (i, i) = 1 := by
    rcases h01 (i, i) with h | h
    · rw [h, mul_zero] at hii; exact absurd hii zero_ne_one
    · exact h
  refine ⟨by simpa [d1] using hii, ?_⟩
  ext ⟨a, b⟩
  by_cases hb : b = i
  · by_cases ha : a = i
    · subst ha hb; simp [d1]
    · subst hb; simp [off a ha, ha]
  · simp [col a b hb, hb]

/-- **Normalised traces with two or more blocks are never weak counits.**  If the positive
weights sum to `1` (the Markov sum rule `∑ y_λ f^λ = 1` on the two-row blocks of `H_n/rad`)
and there are at least two blocks, no multiplicative `Δ` has the trace as two-sided counit. -/
theorem no_weak_counit_of_sum_one (w : Fin n → K) (hw : ∀ i, 0 < w i) (hsum : ∑ i, w i = 1)
    (hn : 2 ≤ n) (Δ : (Fin n → K) →ₗ[K] (Fin n × Fin n → K))
    (hmul : ∀ f g, Δ (f * g) = Δ f * Δ g)
    (hl : ∀ f j, ∑ a, w a * Δ f (a, j) = f j)
    (hr : ∀ f j, ∑ b, w b * Δ f (j, b) = f j) : False := by
  have h1 : ∀ i, w i = 1 := fun i => (weak_counit_forces_unit_weights w hw Δ hmul hl hr i).1
  simp only [h1, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul,
    mul_one] at hsum
  have : (2 : K) ≤ n := by exact_mod_cast hn
  linarith

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- **Converse**: unit weights and the discrete-groupoid `Δ` satisfy the weak counit axioms. -/
def groupoidΔ : (Fin n → K) →ₗ[K] (Fin n × Fin n → K) where
  toFun f p := if p.1 = p.2 then f p.1 else 0
  map_add' f g := by ext p; split_ifs <;> simp [*]
  map_smul' c f := by ext p; split_ifs <;> simp [*]

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem unit_weights_weak_counit :
    (∀ f g, groupoidΔ (K := K) (n := n) (f * g) = groupoidΔ f * groupoidΔ g) ∧
    (∀ f j, ∑ a, (1 : K) * groupoidΔ (n := n) f (a, j) = f j) ∧
    (∀ f j, ∑ b, (1 : K) * groupoidΔ (n := n) f (j, b) = f j) := by
  refine ⟨fun f g => ?_, fun f j => ?_, fun f j => ?_⟩
  · ext p; simp only [groupoidΔ, LinearMap.coe_mk, AddHom.coe_mk, Pi.mul_apply]
    split_ifs <;> simp
  · simp [groupoidΔ]
  · simp [groupoidΔ]

end QOU.Core.BlockWeakCounit
