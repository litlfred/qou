/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.GroupWithZero.NonZeroDivisors
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Spectral Duality, Pre-Archimedean Cauchy–Clark Resolvent Tower, and Exact Cleared Critical Polynomials

Self-contained Stage-`T2` (`[CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]`,
`0` `sorry`, `0` custom axioms, `0` `[Field]` binders, `0` `field_simp`, `0` `ℝ`/`ℂ` imports,
`0` `Matrix`/`ModuleCat` imports, `0` `classical`) formalization of the five algebraic pillars
unifying `q`-resolvent duality, `q`-projective chart inversion, exact cleared critical/saddle
polynomials, and the pre-Archimedean pullbacks of both Cima–Matheson–Ross (2006) and
Cima–Ross–Wogen (2008) / Cima–Garcia–Ross–Wogen (2010) across the Archimedean functor boundary:

1. **§1. Cleared Rational Cauchy–Clark Resolvent, Cyclic-Quotient Non-Collision, and Formal
   Derivative Identity (`[CommRing R]`):**
   - For poles `a : Fin n → R` and weights `w : Fin n → R`, defines the monic pole product
     `poleProd a z = ∏ i, (z - a i)`, the `i`-th Lagrange cofactor
     `lagrangeHat a i z = ∏ j ≠ i, (z - a j)`, and the cleared Cauchy–Clark numerator
     `clearedCauchyNumerator a w z = ∑ i, w i * lagrangeHat a i z` (together with their
     `R[X]` polynomial lifts `poleProdPoly`, `lagrangeHatPoly`, `clearedCauchyPoly`).
   - Proves `(z - a i) * lagrangeHat a i z = poleProd a z`, the division-free cleared resolvent
     identity `poleProd a z * (∑ i, w i * inv_i i) = clearedCauchyNumerator a w z`, the cyclic
     evaluation formula `clearedCauchyNumerator a w (a i) = w i * ∏ j ≠ i, (a i - a j)`,
     pole non-collision `clearedCauchyNumerator a w (a i) ≠ 0` for regular differences of poles, and the
     unit-weight formal derivative identity `derivative (poleProdPoly a) = clearedCauchyPoly a 1`.

2. **§2. Exact Alternating-Sign Interval Root Selector Over `[IsStrictOrderedRing R]`:**
   - For strictly increasing poles `StrictMono a` and positive weights `0 < w i`, proves the
     exact endpoint sign law `0 < (-1)^(n - 1 - i) * clearedCauchyNumerator a w (a i)` and
     the division-free interval root-isolating certificate
     `clearedCauchyNumerator a w (a i₀) * clearedCauchyNumerator a w (a i₁) < 0` on every adjacent
     pole pair `(a_k, a_{k+1})`.

3. **§3. `q`-Projective Spectral Chart Reciprocal Duality (`z * w = q_i`):**
   - Under the quantum-projective chart transition `z * w = q_i` (`q * q_i = 1`), proves
     `w ^ n * poleProd a z = ∏ i, (q_i - a i * w)` and
     `w ^ (n - 1) * clearedCauchyNumerator a ω z = ∑ i, ω i * ∏ j ≠ i, (q_i - a j * w)`
     unconditionally for all `n : ℕ`.

4. **§4. Pre-Archimedean Pullback of Cima–Matheson–Ross Cayley–Clark Bijection and Projective
   Filtration Continuity (`R[z]/(z^{K+1})` over `[CommRing R]`):**
   - Formalizes the division-free triangular recurrence `clarkHerglotzJet α θ` solving the cleared
     Cayley–Clark moment equation `((1 - α θ) * Ψ_α)_m = (1 + α θ)_m` for all `m : ℕ` whenever
     `θ 0 = 0` (without inverting `2`), proves uniqueness and `2`-cleared inverse symbol recovery
     `α θ * (1 + Ψ_α) = Ψ_α - 1`, and proves `preArchimedean_clark_filtration_continuity`:
     agreement of transfer symbols on degrees `≤ K` forces identical Clark–Herglotz moment jets on
     degrees `≤ K`.

5. **§5. Pre-Archimedean Pullback of Cima–Ross–Wogen / Cima–Garcia–Ross–Wogen Compressed Toeplitz
   Duality (`Fin n → Fin n → R` over `[CommRing R]`, `0` `Matrix`):**
   - Proves reversal-transpose symmetry `toeplitzKernel c n (revIdx n i) (revIdx n j) = toeplitzKernel c n j i`,
     vanishing interior shift-displacement `K(i + 1, j + 1) - K(i, j) = 0`, and exact `2N - 1`
     first-row/first-column reconstruction over arbitrary `[CommRing R]`.

-- Ref: [cima-matheson-ross2006] J. A. Cima, A. L. Matheson, and W. T. Ross, The Cauchy Transform, AMS Math. Surveys Monogr. 125 (2006)
-- Ref: [cima-ross-wogen2008] J. A. Cima, W. T. Ross, and W. R. Wogen, Oper. Matrices 2 (2008) 357
-- Ref: [cima-garcia-ross-wogen2010] J. A. Cima, S. R. Garcia, W. T. Ross, and W. R. Wogen, Indiana Univ. Math. J. 59 (2010) 595
-/

namespace QOU.Core.SpectralDualityAndClarkResolvent

open scoped BigOperators
open Polynomial

/-! ## §1. Cleared Rational Cauchy–Clark Resolvent and Formal Derivative Identity -/

section ClearedCauchyResolvent

/-- Monic spectral pole product `P_n(z) = ∏_{i=0}^{n-1} (z - a_i)` over `[CommRing R]`. -/
def poleProd {R : Type*} [CommRing R] {n : ℕ} (a : Fin n → R) (z : R) : R :=
  ∏ i : Fin n, (z - a i)

/-- `i`-th Lagrange cofactor `P̂_{n,i}(z) = ∏_{j ≠ i} (z - a_j)` clearing the `i`-th pole. -/
def lagrangeHat {R : Type*} [CommRing R] {n : ℕ} (a : Fin n → R) (i : Fin n) (z : R) : R :=
  ∏ j ∈ Finset.univ.erase i, (z - a j)

/-- Cleared Cauchy–Clark resolvent numerator and exact polynomial critical/saddle equation
`S_n(z) = ∑_{i=0}^{n-1} w_i P̂_{n,i}(z)` over `[CommRing R]`. -/
def clearedCauchyNumerator {R : Type*} [CommRing R] {n : ℕ}
    (a w : Fin n → R) (z : R) : R :=
  ∑ i : Fin n, w i * lagrangeHat a i z

/-- Formal polynomial lift `P_n(X) = ∏_{i=0}^{n-1} (X - C(a_i)) ∈ R[X]`. -/
noncomputable def poleProdPoly {R : Type*} [CommRing R] {n : ℕ} (a : Fin n → R) : R[X] :=
  ∏ i : Fin n, (X - C (a i))

/-- Formal polynomial lift `P̂_{n,i}(X) = ∏_{j ≠ i} (X - C(a_j)) ∈ R[X]`. -/
noncomputable def lagrangeHatPoly {R : Type*} [CommRing R] {n : ℕ}
    (a : Fin n → R) (i : Fin n) : R[X] :=
  ∏ j ∈ Finset.univ.erase i, (X - C (a j))

/-- Formal polynomial lift `S_n(X) = ∑_{i=0}^{n-1} C(w_i) P̂_{n,i}(X) ∈ R[X]`. -/
noncomputable def clearedCauchyPoly {R : Type*} [CommRing R] {n : ℕ}
    (a w : Fin n → R) : R[X] :=
  ∑ i : Fin n, C (w i) * lagrangeHatPoly a i

/-- Division-free pole factorization `(z - a_i) P̂_{n,i}(z) = P_n(z)` over `[CommRing R]`. -/
theorem poleProd_eq_mul_lagrangeHat {R : Type*} [CommRing R] {n : ℕ}
    (a : Fin n → R) (i : Fin n) (z : R) :
    (z - a i) * lagrangeHat a i z = poleProd a z := by
  unfold lagrangeHat poleProd
  exact Finset.mul_prod_erase Finset.univ (fun j => z - a j) (Finset.mem_univ i)

/-- Cleared Cauchy–Clark resolvent equation: whenever `inv_i i` inverts `(z - a_i)` in `R`,
multiplying the discrete resolvent sum `∑_i w_i (z - a_i)⁻¹` by `P_n(z)` yields `S_n(z)`. -/
theorem cleared_resolvent_fraction_identity {R : Type*} [CommRing R] {n : ℕ}
    (a w inv_i : Fin n → R) (z : R)
    (h_inv : ∀ i : Fin n, (z - a i) * inv_i i = 1) :
    poleProd a z * (∑ i : Fin n, w i * inv_i i) = clearedCauchyNumerator a w z := by
  unfold clearedCauchyNumerator
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [← poleProd_eq_mul_lagrangeHat a i z]
  calc
    (z - a i) * lagrangeHat a i z * (w i * inv_i i)
        = ((z - a i) * inv_i i) * (w i * lagrangeHat a i z) := by ring
    _ = 1 * (w i * lagrangeHat a i z) := by rw [h_inv i]
    _ = w i * lagrangeHat a i z := one_mul _

/-- Each cofactor `P̂_{n,j}` vanishes identically at every distinct pole `a_i` (`j ≠ i`). -/
theorem lagrangeHat_eval_other_eq_zero {R : Type*} [CommRing R] {n : ℕ}
    (a : Fin n → R) {i j : Fin n} (h_ne : j ≠ i) :
    lagrangeHat a j (a i) = 0 := by
  unfold lagrangeHat
  have hi : i ∈ Finset.univ.erase j :=
    Finset.mem_erase.mpr ⟨Ne.symm h_ne, Finset.mem_univ i⟩
  exact Finset.prod_eq_zero hi (sub_self (a i))

/-- **Cyclic-Quotient Pole Evaluation Identity:**
At the `i`-th pole `z = a_i`, all `j ≠ i` cofactors vanish, leaving
`S_n(a_i) = w_i ∏_{j ≠ i} (a_i - a_j)` over arbitrary `[CommRing R]`. -/
theorem clearedCauchyNumerator_eval_pole {R : Type*} [CommRing R] {n : ℕ}
    (a w : Fin n → R) (i : Fin n) :
    clearedCauchyNumerator a w (a i) =
      w i * ∏ j ∈ Finset.univ.erase i, (a i - a j) := by
  unfold clearedCauchyNumerator
  rw [Finset.sum_eq_single i]
  · rfl
  · intro j _ h_ne
    rw [lagrangeHat_eval_other_eq_zero a h_ne, mul_zero]
  · intro h_not_mem
    exact False.elim (h_not_mem (Finset.mem_univ i))

/-- **Pole–Critical Non-Collision Theorem:**
Over any commutative ring, if no difference `a_i - a_j` (`j ≠ i`) is a zero divisor and `w_i ≠ 0`, then `S_n(a_i) ≠ 0`: no root of the cleared critical
polynomial `S_n` ever collides with a pole of `P_n`. -/
theorem clearedCauchyNumerator_eval_pole_ne_zero {R : Type*} [CommRing R]
    {n : ℕ} (a w : Fin n → R) (i : Fin n)
    (h_reg : ∀ j, j ≠ i → a i - a j ∈ nonZeroDivisors R) (hw : w i ≠ 0) :
    clearedCauchyNumerator a w (a i) ≠ 0 := by
  rw [clearedCauchyNumerator_eval_pole]
  have hprod : ∏ j ∈ Finset.univ.erase i, (a i - a j) ∈ nonZeroDivisors R :=
    prod_mem fun j hj => h_reg j (Finset.mem_erase.mp hj).1
  exact fun h => hw (mem_nonZeroDivisors_iff_right.1 hprod _ h)

/-- Polynomial evaluation compatibility for `poleProdPoly`, `lagrangeHatPoly`, and
`clearedCauchyPoly`. -/
theorem eval_clearedCauchyPoly_and_poleProdPoly {R : Type*} [CommRing R] {n : ℕ}
    (a w : Fin n → R) (z : R) :
    (poleProdPoly a).eval z = poleProd a z ∧
    (clearedCauchyPoly a w).eval z = clearedCauchyNumerator a w z := by
  have h_hat : ∀ i : Fin n, (lagrangeHatPoly a i).eval z = lagrangeHat a i z := by
    intro i
    unfold lagrangeHatPoly lagrangeHat
    rw [Polynomial.eval_prod]
    refine Finset.prod_congr rfl fun j _ => ?_
    simp
  refine ⟨?_, ?_⟩
  · unfold poleProdPoly poleProd
    rw [Polynomial.eval_prod]
    refine Finset.prod_congr rfl fun i _ => ?_
    simp
  · unfold clearedCauchyPoly clearedCauchyNumerator
    rw [Polynomial.eval_finset_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Polynomial.eval_mul, Polynomial.eval_C, h_hat i]

/-- Constructive `Finset` Leibniz rule for a product of linear factors `∏_{i ∈ s} (X - C(a_i))`
proved via `Finset.cons_induction` (`0` `classical`). -/
lemma derivative_prod_linear_finset {R : Type*} [CommRing R] {n : ℕ}
    (a : Fin n → R) (s : Finset (Fin n)) :
    Polynomial.derivative (∏ i ∈ s, (X - C (a i))) =
      ∑ i ∈ s, ∏ j ∈ s.erase i, (X - C (a j)) := by
  refine Finset.cons_induction ?_ ?_ s
  · simp
  · intro k t hk ih
    rw [Finset.prod_cons, Polynomial.derivative_mul]
    have h_lin : Polynomial.derivative (X - C (a k)) = 1 := by simp
    rw [h_lin, one_mul, ih, Finset.sum_cons, Finset.mul_sum]
    have h_head : (Finset.cons k t hk).erase k = t := by
      simp [Finset.cons_eq_insert, hk]
    rw [h_head]
    refine congrArg ((∏ j ∈ t, (X - C (a j))) + ·) ?_
    refine Finset.sum_congr rfl fun i hi => ?_
    have h_ik : i ≠ k := fun h_eq => hk (h_eq ▸ hi)
    have h_erase : (Finset.cons k t hk).erase i = insert k (t.erase i) := by
      simp [Finset.cons_eq_insert, Finset.erase_insert_of_ne h_ik.symm]
    have hk_not : k ∉ t.erase i := fun h_mem => hk (Finset.mem_of_mem_erase h_mem)
    rw [h_erase, Finset.prod_insert hk_not]

/-- **Unit-Weight Formal Derivative Identity:**
When all weights equal `1`, the cleared Cauchy–Clark polynomial `S_n(X)` coincides over
arbitrary `[CommRing R]` with the formal derivative `P_n'(X)` of `poleProdPoly a`. -/
theorem derivative_poleProdPoly_eq_sum_lagrangeHatPoly {R : Type*} [CommRing R] {n : ℕ}
    (a : Fin n → R) :
    Polynomial.derivative (poleProdPoly a) = ∑ i : Fin n, lagrangeHatPoly a i ∧
    Polynomial.derivative (poleProdPoly a) = clearedCauchyPoly a (fun _ => 1) := by
  have h1 : Polynomial.derivative (poleProdPoly a) = ∑ i : Fin n, lagrangeHatPoly a i := by
    unfold poleProdPoly lagrangeHatPoly
    exact derivative_prod_linear_finset a Finset.univ
  refine ⟨h1, ?_⟩
  rw [h1]
  unfold clearedCauchyPoly
  refine Finset.sum_congr rfl fun i _ => ?_
  simp

end ClearedCauchyResolvent

/-! ## §2. Exact Alternating-Sign Interval Root Selector Over `[IsStrictOrderedRing R]` -/

section AlternatingSignRootSelector

/-- Upper index subset `{j : Fin n | i < j}` counting negative pole factors `(a_i - a_j) < 0`. -/
def upperPoleSet {n : ℕ} (i : Fin n) : Finset (Fin n) :=
  Finset.univ.filter fun j : Fin n => i < j

/-- Lower index subset `{j : Fin n | j < i}` counting positive pole factors `(a_i - a_j) > 0`. -/
def lowerPoleSet {n : ℕ} (i : Fin n) : Finset (Fin n) :=
  Finset.univ.filter fun j : Fin n => j < i

lemma card_upperPoleSet {n : ℕ} (i : Fin n) :
    (upperPoleSet i).card = n - 1 - (i : ℕ) := by
  have h_aux : ∀ (d : ℕ) (k : ℕ) (hk : k < n), d = n - 1 - k →
      (upperPoleSet ⟨k, hk⟩).card = d := by
    intro d
    induction d with
    | zero =>
        intro k hk hd
        apply Finset.card_eq_zero.mpr
        rw [Finset.eq_empty_iff_forall_notMem]
        intro j hj
        rw [upperPoleSet, Finset.mem_filter] at hj
        have h_lt : k < (j : ℕ) := hj.2
        have h_jn : (j : ℕ) < n := j.isLt
        omega
    | succ d ih =>
        intro k hk hd
        have hk1 : k + 1 < n := by omega
        let i1 : Fin n := ⟨k + 1, hk1⟩
        have h_eq : upperPoleSet ⟨k, hk⟩ = insert i1 (upperPoleSet i1) := by
          ext j
          simp only [upperPoleSet, Finset.mem_filter, Finset.mem_univ, true_and,
            Finset.mem_insert, Fin.ext_iff, Fin.lt_def, i1]
          omega
        have h_not_mem : i1 ∉ upperPoleSet i1 := by
          simp [upperPoleSet]
        rw [h_eq, Finset.card_insert_of_notMem h_not_mem]
        have hd1 : d = n - 1 - (k + 1) := by omega
        rw [ih (k + 1) hk1 hd1]
  exact h_aux (n - 1 - (i : ℕ)) (i : ℕ) i.isLt rfl

/-- **Exact Endpoint Sign Alternation Law:**
For strictly increasing poles `a_0 < a_1 < ⋯ < a_{n-1}` and positive weights `0 < w_i` in a
strict ordered commutative ring, `(-1)^(n - 1 - i) * S_n(a_i) > 0` for every `i : Fin n`. -/
theorem endpoint_sign_alternation {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {n : ℕ} (a w : Fin n → R)
    (h_mono : StrictMono a) (h_pos : ∀ i : Fin n, 0 < w i) (i : Fin n) :
    0 < (-1 : R) ^ (n - 1 - (i : ℕ)) * clearedCauchyNumerator a w (a i) := by
  rw [clearedCauchyNumerator_eval_pole]
  have h_disj : Disjoint (lowerPoleSet i) (upperPoleSet i) := by
    rw [Finset.disjoint_left]
    intro j hj_lo hj_hi
    rw [lowerPoleSet, Finset.mem_filter] at hj_lo
    rw [upperPoleSet, Finset.mem_filter] at hj_hi
    exact lt_asymm hj_lo.2 hj_hi.2
  have h_union : lowerPoleSet i ∪ upperPoleSet i = Finset.univ.erase i := by
    ext j
    simp only [Finset.mem_union, lowerPoleSet, upperPoleSet, Finset.mem_filter,
      Finset.mem_univ, true_and, Finset.mem_erase, ne_iff_lt_or_gt, and_true]
  rw [← h_union, Finset.prod_union h_disj]
  have h_lo_pos : 0 < ∏ j ∈ lowerPoleSet i, (a i - a j) := by
    refine Finset.prod_pos fun j hj => ?_
    rw [lowerPoleSet, Finset.mem_filter] at hj
    exact sub_pos.mpr (h_mono hj.2)
  have h_hi_flip :
      ∏ j ∈ upperPoleSet i, (a i - a j) =
        (-1 : R) ^ (upperPoleSet i).card * ∏ j ∈ upperPoleSet i, (a j - a i) := by
    have h_congr :
        ∏ j ∈ upperPoleSet i, (a i - a j) =
          ∏ j ∈ upperPoleSet i, ((-1 : R) * (a j - a i)) := by
      refine Finset.prod_congr rfl fun j _ => ?_
      ring
    rw [h_congr, Finset.prod_mul_distrib, Finset.prod_const]
  have h_hi_pos : 0 < ∏ j ∈ upperPoleSet i, (a j - a i) := by
    refine Finset.prod_pos fun j hj => ?_
    rw [upperPoleSet, Finset.mem_filter] at hj
    exact sub_pos.mpr (h_mono hj.2)
  rw [h_hi_flip, card_upperPoleSet i]
  have h_sq_one : ((-1 : R) ^ (n - 1 - (i : ℕ))) * ((-1 : R) ^ (n - 1 - (i : ℕ))) = 1 := by
    rw [← mul_pow]
    norm_num
  have h_rearrange :
      (-1 : R) ^ (n - 1 - (i : ℕ)) *
          (w i * ((∏ j ∈ lowerPoleSet i, (a i - a j)) *
            ((-1 : R) ^ (n - 1 - (i : ℕ)) * ∏ j ∈ upperPoleSet i, (a j - a i)))) =
        (((-1 : R) ^ (n - 1 - (i : ℕ))) * ((-1 : R) ^ (n - 1 - (i : ℕ)))) *
          (w i * (∏ j ∈ lowerPoleSet i, (a i - a j)) * ∏ j ∈ upperPoleSet i, (a j - a i)) := by
    ring
  rw [h_rearrange, h_sq_one, one_mul]
  exact mul_pos (mul_pos (h_pos i) h_lo_pos) h_hi_pos

/-- **Division-Free Adjacent-Interval Critical/Saddle Root Selector:**
For strictly increasing poles `a_0 < a_1 < ⋯ < a_{n-1}` and positive weights `0 < w_i`,
every adjacent pole pair `(a_k, a_{k+1})` (`k + 1 < n`) carries a strict opposite-sign
certificate `S_n(a_k) * S_n(a_{k+1}) < 0` over `[IsStrictOrderedRing R]`. -/
theorem adjacent_poles_strict_opposite_sign {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {n : ℕ} (a w : Fin n → R)
    (h_mono : StrictMono a) (h_pos : ∀ i : Fin n, 0 < w i)
    (k : ℕ) (hk1 : k + 1 < n) :
    let i0 : Fin n := ⟨k, Nat.lt_of_succ_lt hk1⟩
    let i1 : Fin n := ⟨k + 1, hk1⟩
    clearedCauchyNumerator a w (a i0) * clearedCauchyNumerator a w (a i1) < 0 := by
  intro i0 i1
  have h0 := endpoint_sign_alternation a w h_mono h_pos i0
  have h1 := endpoint_sign_alternation a w h_mono h_pos i1
  have h_prod_pos :
      0 < ((-1 : R) ^ (n - 1 - (i0 : ℕ)) * clearedCauchyNumerator a w (a i0)) *
          ((-1 : R) ^ (n - 1 - (i1 : ℕ)) * clearedCauchyNumerator a w (a i1)) :=
    mul_pos h0 h1
  have h_exp : n - 1 - (i0 : ℕ) = (n - 1 - (i1 : ℕ)) + 1 := by
    dsimp [i0, i1]
    omega
  rw [h_exp, pow_succ] at h_prod_pos
  have h_sq_one : ((-1 : R) ^ (n - 1 - (i1 : ℕ))) * ((-1 : R) ^ (n - 1 - (i1 : ℕ))) = 1 := by
    rw [← mul_pow]
    norm_num
  have h_neg :
      ((-1 : R) ^ (n - 1 - (i1 : ℕ)) * (-1 : R) * clearedCauchyNumerator a w (a i0)) *
          ((-1 : R) ^ (n - 1 - (i1 : ℕ)) * clearedCauchyNumerator a w (a i1)) =
        -(((-1 : R) ^ (n - 1 - (i1 : ℕ)) * (-1 : R) ^ (n - 1 - (i1 : ℕ))) *
          (clearedCauchyNumerator a w (a i0) * clearedCauchyNumerator a w (a i1))) := by
    ring
  rw [h_neg, h_sq_one, one_mul] at h_prod_pos
  linarith

end AlternatingSignRootSelector

/-! ## §3. `q`-Projective Spectral Chart Reciprocal Duality (`z * w = q⁻¹`) -/

section SpectralChartReciprocalDuality

/-- **Division-Free `q`-Projective Chart Reciprocal Pole Identity:**
Whenever affine chart coordinates `(z, w)` on `ℙ_q¹` satisfy `z * w = q_i`, scaling `P_n(z)` by
`w^n` converts `∏_i (z - a_i)` into the reciprocal polynomial `∏_i (q_i - a_i w)` over `[CommRing R]`. -/
theorem spectral_chart_reciprocal_poleProd {R : Type*} [CommRing R] {n : ℕ}
    (a : Fin n → R) {z w q_i : R} (h_zw : z * w = q_i) :
    w ^ n * poleProd a z = ∏ i : Fin n, (q_i - a i * w) := by
  unfold poleProd
  have hw_pow : w ^ n = ∏ _i : Fin n, w := by
    simp [Finset.prod_const, Finset.card_univ]
  rw [hw_pow, ← Finset.prod_mul_distrib]
  refine Finset.prod_congr rfl fun i _ => ?_
  calc
    w * (z - a i) = z * w - a i * w := by ring
    _ = q_i - a i * w := by rw [h_zw]

/-- **Division-Free `q`-Projective Chart Reciprocal Cauchy–Clark Numerator Duality:**
Under `z * w = q_i`, scaling `S_n(z)` by `w^(n - 1)` transforms the cleared Cauchy–Clark
numerator into the reciprocal cofactor sum `∑_i ω_i ∏_{j ≠ i} (q_i - a_j w)` for all `n : ℕ`. -/
theorem spectral_chart_reciprocal_clearedCauchy {R : Type*} [CommRing R] {n : ℕ}
    (a ω : Fin n → R) {z w q_i : R} (h_zw : z * w = q_i) :
    w ^ (n - 1) * clearedCauchyNumerator a ω z =
      ∑ i : Fin n, ω i * ∏ j ∈ Finset.univ.erase i, (q_i - a j * w) := by
  unfold clearedCauchyNumerator lagrangeHat
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  have h_card : (Finset.univ.erase i).card = n - 1 := by
    simp [Finset.card_erase_of_mem]
  have hw_pow : w ^ (n - 1) = ∏ _j ∈ Finset.univ.erase i, w := by
    rw [← h_card, Finset.prod_const]
  calc
    w ^ (n - 1) * (ω i * ∏ j ∈ Finset.univ.erase i, (z - a j))
        = ω i * (w ^ (n - 1) * ∏ j ∈ Finset.univ.erase i, (z - a j)) := by ring
    _ = ω i * ((∏ _j ∈ Finset.univ.erase i, w) * ∏ j ∈ Finset.univ.erase i, (z - a j)) := by
          rw [hw_pow]
    _ = ω i * ∏ j ∈ Finset.univ.erase i, (w * (z - a j)) := by
          rw [Finset.prod_mul_distrib]
    _ = ω i * ∏ j ∈ Finset.univ.erase i, (q_i - a j * w) := by
          refine congrArg (ω i * ·) (Finset.prod_congr rfl fun j _ => ?_)
          calc
            w * (z - a j) = z * w - a j * w := by ring
            _ = q_i - a j * w := by rw [h_zw]

end SpectralChartReciprocalDuality

/-! ## §4. Pre-Archimedean Pullback of Cima–Matheson–Ross Cayley–Clark Bijection & Filtration Continuity -/

section PreArchimedeanClarkJetTower

/-- Cauchy convolution product `(f * g)_m = ∑_{k=0}^m f_k g_{m-k}` on formal moment towers
`ℕ → R`, representing multiplication in every jet quotient `R[z]/(z^{K+1})`. -/
def jetCauchyMul {R : Type*} [CommRing R] (f g : ℕ → R) (m : ℕ) : R :=
  ∑ k ∈ Finset.range (m + 1), f k * g (m - k)

/--Denominator jet `(1 - α θ(z))` of the cleared Cayley–Clark transform. -/
def cayleyMinusJet {R : Type*} [CommRing R] (alpha : R) (theta : ℕ → R) : ℕ → R
  | 0 => 1 - alpha * theta 0
  | k + 1 => -(alpha * theta (k + 1))

/-- Numerator jet `(1 + α θ(z))` of the cleared Cayley–Clark transform. -/
def cayleyPlusJet {R : Type*} [CommRing R] (alpha : R) (theta : ℕ → R) : ℕ → R
  | 0 => 1 + alpha * theta 0
  | k + 1 => alpha * theta (k + 1)

/-- Division-free triangular recurrence constructing the pre-Archimedean Clark–Herglotz moment
tower `Ψ_α[θ]` over arbitrary `[CommRing R]` (without inverting `2`!) for any symbol with `θ_0 = 0`. -/
def clarkHerglotzJet {R : Type*} [CommRing R] (alpha : R) (theta : ℕ → R) : ℕ → R
  | 0 => 1
  | m + 1 =>
      alpha * theta (m + 1) +
        alpha * ∑ j ∈ (Finset.range (m + 1)).attach,
          theta (j.1 + 1) * clarkHerglotzJet alpha theta (m - j.1)
termination_by n => n
decreasing_by
  all_goals (simp_wf; try omega)

lemma clarkHerglotzJet_zero {R : Type*} [CommRing R] (alpha : R) (theta : ℕ → R) :
    clarkHerglotzJet alpha theta 0 = 1 := by
  rw [clarkHerglotzJet]

lemma clarkHerglotzJet_succ {R : Type*} [CommRing R] (alpha : R) (theta : ℕ → R) (m : ℕ) :
    clarkHerglotzJet alpha theta (m + 1) =
      alpha * theta (m + 1) +
        alpha * ∑ j ∈ Finset.range (m + 1),
          theta (j + 1) * clarkHerglotzJet alpha theta (m - j) := by
  conv_lhs => rw [clarkHerglotzJet]
  rw [Finset.sum_attach (Finset.range (m + 1))
    (fun k => theta (k + 1) * clarkHerglotzJet alpha theta (m - k))]

/-- **Pre-Archimedean Cleared Cayley–Clark Moment Theorem:**
Whenever `θ 0 = 0`, `Ψ_α = clarkHerglotzJet α θ` solves the cleared Cayley–Clark jet equation
`((1 - α θ) * Ψ_α)_m = (1 + α θ)_m` for all `m : ℕ` over arbitrary `[CommRing R]`. -/
theorem clarkJet_satisfies_cleared_cayley {R : Type*} [CommRing R]
    (alpha : R) (theta : ℕ → R) (h0 : theta 0 = 0) (m : ℕ) :
    jetCauchyMul (cayleyMinusJet alpha theta) (clarkHerglotzJet alpha theta) m =
      cayleyPlusJet alpha theta m := by
  cases m with
  | zero =>
      simp [jetCauchyMul, cayleyMinusJet, cayleyPlusJet, clarkHerglotzJet_zero, h0]
  | succ m =>
      unfold jetCauchyMul
      rw [Finset.sum_range_succ']
      simp only [Nat.sub_zero, cayleyMinusJet, cayleyPlusJet, h0, mul_zero, sub_zero, one_mul,
        Nat.succ_sub_succ_eq_sub]
      rw [clarkHerglotzJet_succ, Finset.mul_sum]
      have h_neg :
          (∑ k ∈ Finset.range (m + 1),
            -(alpha * theta (k + 1)) * clarkHerglotzJet alpha theta (m - k)) =
          -(∑ k ∈ Finset.range (m + 1),
            alpha * (theta (k + 1) * clarkHerglotzJet alpha theta (m - k))) := by
        rw [← Finset.sum_neg_distrib]
        refine Finset.sum_congr rfl fun k _ => ?_
        ring
      rw [h_neg]
      ring

/-- **Uniqueness & `2`-Cleared Inverse Recovery of the Pre-Archimedean Cayley–Clark Bijection:**
1. Any jet sequence `ψ` solving `((1 - α θ) * ψ)_m = (1 + α θ)_m` for all `m ≤ K` (with `θ 0 = 0`)
   coincides uniquely with `clarkHerglotzJet α θ` on `0 … K`.
2. Conversely, any jet pair `(θ, ψ)` solving `((1 - α θ) * ψ)_m = (1 + α θ)_m` satisfies the
   `2`-cleared inverse identity `((α θ) * (1 + ψ))_m = ψ_m - δ_{m,0}` recovering `2 α θ` uniquely
   whenever `ψ 0 = 1`. -/
theorem clarkJet_uniqueness_and_inverse_recovery {R : Type*} [CommRing R]
    (alpha : R) (theta psi : ℕ → R) (K : ℕ) :
    ((theta 0 = 0 →
      (∀ m ≤ K, jetCauchyMul (cayleyMinusJet alpha theta) psi m = cayleyPlusJet alpha theta m) →
      ∀ m ≤ K, psi m = clarkHerglotzJet alpha theta m)) ∧
    ((∀ m ≤ K, jetCauchyMul (cayleyMinusJet alpha theta) psi m = cayleyPlusJet alpha theta m) →
      ∀ m ≤ K,
        jetCauchyMul (fun k => alpha * theta k)
          (fun k => (if k = 0 then (1 : R) else 0) + psi k) m =
          psi m - (if m = 0 then (1 : R) else 0)) := by
  refine ⟨?_, ?_⟩
  · intro h0 h_sol m hm
    induction m using Nat.strong_induction_on with
    | h n ih =>
        cases n with
        | zero =>
            have h_z := h_sol 0 hm
            simp [jetCauchyMul, cayleyMinusJet, cayleyPlusJet, h0] at h_z
            rw [clarkHerglotzJet_zero, h_z]
        | succ n =>
            have h_sn := h_sol (n + 1) hm
            unfold jetCauchyMul at h_sn
            rw [Finset.sum_range_succ'] at h_sn
            simp only [Nat.sub_zero, cayleyMinusJet, cayleyPlusJet, h0, mul_zero, sub_zero,
              one_mul, Nat.succ_sub_succ_eq_sub] at h_sn
            have h_sum_eq :
                (∑ k ∈ Finset.range (n + 1), -(alpha * theta (k + 1)) * psi (n - k)) =
                -(alpha * ∑ k ∈ Finset.range (n + 1),
                  theta (k + 1) * clarkHerglotzJet alpha theta (n - k)) := by
              rw [Finset.mul_sum, ← Finset.sum_neg_distrib]
              refine Finset.sum_congr rfl fun k _ => ?_
              have h_sub_lt : n - k < n + 1 := Nat.sub_lt_succ n k
              have h_sub_le : n - k ≤ K := by omega
              rw [ih (n - k) h_sub_lt h_sub_le]
              ring
            rw [h_sum_eq] at h_sn
            rw [clarkHerglotzJet_succ]
            linear_combination h_sn
  · intro h_sol m hm
    have h_m := h_sol m hm
    cases m with
    | zero =>
        simp [jetCauchyMul, cayleyMinusJet, cayleyPlusJet] at h_m ⊢
        linear_combination -h_m
    | succ m =>
        unfold jetCauchyMul at h_m ⊢
        rw [Finset.sum_range_succ'] at h_m
        rw [Finset.sum_range_succ']
        rw [Finset.sum_range_succ]
        rw [Finset.sum_range_succ] at h_m
        simp only [Nat.sub_zero, Nat.sub_self, Nat.succ_ne_zero, ↓reduceIte, zero_add, sub_zero,
          cayleyMinusJet, cayleyPlusJet, Nat.succ_sub_succ_eq_sub] at h_m ⊢
        have h_mid :
            (∑ x ∈ Finset.range m,
              alpha * theta (x + 1) *
                ((if m - x = 0 then (1 : R) else 0) + psi (m - x))) =
            ∑ x ∈ Finset.range m, alpha * theta (x + 1) * psi (m - x) := by
          refine Finset.sum_congr rfl fun x hx => ?_
          have hx_lt : x < m := Finset.mem_range.mp hx
          have h_ne : m - x ≠ 0 := Nat.sub_ne_zero_of_lt hx_lt
          simp [h_ne]
        have h_mid_neg :
            (∑ x ∈ Finset.range m, -(alpha * theta (x + 1)) * psi (m - x)) =
            -(∑ x ∈ Finset.range m, alpha * theta (x + 1) * psi (m - x)) := by
          rw [← Finset.sum_neg_distrib]
          refine Finset.sum_congr rfl fun x _ => ?_
          ring
        rw [h_mid]
        rw [h_mid_neg] at h_m
        linear_combination -h_m

/-- **Stage-`T2` Pullback of Cima–Matheson–Ross Weak-`*` Continuity (`(z)^{K+1}`-Adic Stabilization):**
If two stage symbols `θ₁, θ₂ : ℕ → R` agree on jet degrees `0 … K`, then their Clark–Herglotz
moment towers `Ψ_α[θ₁], Ψ_α[θ₂]` agree identically on jet degrees `0 … K` over any `[CommRing R]`. -/
theorem preArchimedean_clark_filtration_continuity {R : Type*} [CommRing R]
    (alpha : R) (theta₁ theta₂ : ℕ → R) (K : ℕ)
    (h_agree : ∀ j ≤ K, theta₁ j = theta₂ j) :
    ∀ m ≤ K, clarkHerglotzJet alpha theta₁ m = clarkHerglotzJet alpha theta₂ m := by
  intro m hm
  induction m using Nat.strong_induction_on with
  | h n ih =>
      cases n with
      | zero =>
          simp [clarkHerglotzJet_zero]
      | succ n =>
          rw [clarkHerglotzJet_succ, clarkHerglotzJet_succ, h_agree (n + 1) hm]
          refine congrArg (alpha * theta₂ (n + 1) + ·) (congrArg (alpha * ·) ?_)
          refine Finset.sum_congr rfl fun j hj => ?_
          have hj_lt : j < n + 1 := Finset.mem_range.mp hj
          have hj1_le : j + 1 ≤ K := le_trans hj_lt hm
          have h_sub_lt : n - j < n + 1 := Nat.sub_lt_succ n j
          have h_sub_le : n - j ≤ K := by omega
          rw [h_agree (j + 1) hj1_le, ih (n - j) h_sub_lt h_sub_le]

end PreArchimedeanClarkJetTower

/-! ## §5. Pre-Archimedean Pullback of Cima–Ross–Wogen / Cima–Garcia–Ross–Wogen Compressed Toeplitz Duality

*Structural separation (`M5.1` Horner–Hankel `B_P` vs `2n - 1` Toeplitz persymmetry):*
Order-reversing index involution `revIdx` (`i ↦ n - 1 - i`, monomial reversal `J_n : z^k ↦ z^{n-1-k}`)
yields exact reversal-transpose persymmetry `T(revIdx i, revIdx j) = T(j, i)` (`J_n Tᵀ J_n = T`) on
`(2n - 1)`-parameter compressed Toeplitz kernels `T_{i,j} = c(i - j)`. On a general `n`-parameter
monic cyclic quotient `Q = R[z]/(P(z))` (`P(z) = z^n + ∑_{k<n} p_k z^k`), monomial reversal does
*not* intertwine the companion shift (`J_n S_Pᵀ J_n ≠ S_P` outside `P(z) = z^n + p_0`, e.g. at
`n = 3` for `P(z) = z^3 + c z^2 + c z + 1` with `c ≠ 0`); instead, multiplication operators
`M_f(g) = f g` on `Q` are transpose self-adjoint over arbitrary `[CommRing R]` with respect to the
unimodular Horner–Hankel Frobenius bilinear form `B_P(g, h) = coeff_{n-1}(g h mod P)`, which pairs
the monomial basis `b_i = z^i` dually against the Horner basis
`w_{n-1-j} = ∑_{m=0}^j p_{n-j+m} z^m mod P`. -/

section PreArchimedeanCompressedToeplitz

/-- `n × n` compressed Toeplitz kernel `T_{i,j} = c(i - j)` represented as `Fin n → Fin n → R`
over arbitrary `[CommRing R]` (`0` `Matrix`, pure Stage `T2`). -/
def toeplitzKernel {R : Type*} (c : ℤ → R) (n : ℕ) (i j : Fin n) : R :=
  c ((i : ℤ) - (j : ℤ))

/-- Order-reversing involution `C : i ↦ n - 1 - i` on `Fin n` (`0` `ℂ` conjugation needed over `R`). -/
def revIdx (n : ℕ) (i : Fin n) : Fin n :=
  ⟨n - 1 - (i : ℕ),
    Nat.lt_of_le_of_lt (Nat.sub_le _ _)
      (Nat.sub_lt (lt_of_le_of_lt (Nat.zero_le _) i.isLt) Nat.one_pos)⟩

/-- `revIdx` is an exact involution on `Fin n`. -/
theorem revIdx_involutive (n : ℕ) (i : Fin n) :
    revIdx n (revIdx n i) = i := by
  ext
  dsimp [revIdx]
  exact Nat.sub_sub_self (Nat.le_sub_one_of_lt i.isLt)

/-- **Stage-`T2` Reversal-Transpose `C`-Symmetry (`(C T C)_{i,j} = T_{j,i}`):**
Every compressed Toeplitz kernel satisfies `T(revIdx i, revIdx j) = T(j, i)` over arbitrary
`[CommRing R]` without complex conjugation or `[Field]`. -/
theorem toeplitz_reversal_eq_transpose {R : Type*} (c : ℤ → R) (n : ℕ) (i j : Fin n) :
    toeplitzKernel c n (revIdx n i) (revIdx n j) = toeplitzKernel c n j i := by
  unfold toeplitzKernel revIdx
  have hi : (i : ℕ) ≤ n - 1 := Nat.le_sub_one_of_lt i.isLt
  have hj : (j : ℕ) ≤ n - 1 := Nat.le_sub_one_of_lt j.isLt
  have h_diff :
      (((n - 1 - (i : ℕ) : ℕ) : ℤ) - ((n - 1 - (j : ℕ) : ℕ) : ℤ)) =
        (j : ℤ) - (i : ℤ) := by
    rw [Nat.cast_sub hi, Nat.cast_sub hj]
    ring
  rw [h_diff]

/-- **Stage-`T2` Vanishing Interior Shift-Displacement (Rank-`2` Boundary Law):**
For every symbol `c : ℤ → R`, the interior shift-displacement
`T(i + 1, j + 1) - T(i, j)` vanishes identically on `Fin n × Fin n` inside `Fin (n + 1)`. -/
theorem toeplitz_interior_shift_displacement_zero {R : Type*} [CommRing R]
    (c : ℤ → R) (n : ℕ) (i j : Fin n) :
    toeplitzKernel c (n + 1) i.succ j.succ -
      toeplitzKernel c (n + 1) i.castSucc j.castSucc = 0 := by
  unfold toeplitzKernel
  simp only [Fin.val_succ, Fin.coe_castSucc, Nat.cast_add, Nat.cast_one]
  have h_eq : ((i : ℤ) + 1) - ((j : ℤ) + 1) = (i : ℤ) - (j : ℤ) := by ring
  rw [h_eq, sub_self]

/-- **Stage-`T2` `2N - 1` Boundary Reconstruction Theorem (Pullback of Cima–Ross–Wogen 2008):**
Any two `(n + 1) × (n + 1)` kernels `K₁, K₂ : Fin (n + 1) → Fin (n + 1) → R` with vanishing
interior shift-displacement (`K_r(i + 1, j + 1) - K_r(i, j) = 0`) that agree on the `2(n + 1) - 1`
boundary entries of row `0` and column `0` are identical everywhere over `[CommRing R]`. -/
theorem toeplitz_uniquely_determined_by_first_row_and_col {R : Type*} [CommRing R]
    {n : ℕ} (K₁ K₂ : Fin (n + 1) → Fin (n + 1) → R)
    (h_disp₁ : ∀ i j : Fin n, K₁ i.succ j.succ - K₁ i.castSucc j.castSucc = 0)
    (h_disp₂ : ∀ i j : Fin n, K₂ i.succ j.succ - K₂ i.castSucc j.castSucc = 0)
    (h_row0 : ∀ j : Fin (n + 1), K₁ 0 j = K₂ 0 j)
    (h_col0 : ∀ i : Fin (n + 1), K₁ i 0 = K₂ i 0) :
    ∀ i j : Fin (n + 1), K₁ i j = K₂ i j := by
  have h_ind : ∀ (k : ℕ) (hk : k < n + 1) (j : Fin (n + 1)),
      K₁ ⟨k, hk⟩ j = K₂ ⟨k, hk⟩ j := by
    intro k
    induction k with
    | zero =>
        intro hk j
        have h0 : (⟨0, hk⟩ : Fin (n + 1)) = 0 := rfl
        rw [h0]
        exact h_row0 j
    | succ m ih =>
        intro hk j
        refine Fin.cases ?_ ?_ j
        · exact h_col0 ⟨m + 1, hk⟩
        · intro j'
          let i' : Fin n := ⟨m, Nat.lt_of_succ_lt_succ hk⟩
          have hi_succ : (⟨m + 1, hk⟩ : Fin (n + 1)) = i'.succ := rfl
          rw [hi_succ]
          have h1 : K₁ i'.succ j'.succ = K₁ i'.castSucc j'.castSucc :=
            sub_eq_zero.mp (h_disp₁ i' j')
          have h2 : K₂ i'.succ j'.succ = K₂ i'.castSucc j'.castSucc :=
            sub_eq_zero.mp (h_disp₂ i' j')
          rw [h1, h2]
          exact ih i'.castSucc.isLt j'.castSucc
  intro i j
  exact h_ind (i : ℕ) i.isLt j

end PreArchimedeanCompressedToeplitz

/-! ## §6. Non-Tautological Pre-Archimedean Cauchy–Clark Moment Pairing & Multi-Atom Resolvent -/

section FormalCauchyMomentPairing

/-- Depth-`M` pre-Archimedean Cauchy–Clark evaluation `𝒞_{≤ M}[μ](w) = ∑_{m=0}^M μ_m w^m` pairing an
arbitrary moment functional `μ : ℕ → R` against the reciprocal chart coordinate `w` over `[CommRing R]`. -/
def formalCauchyJet {R : Type*} [CommRing R] (μ : ℕ → R) (M : ℕ) (w : R) : R :=
  ∑ m ∈ Finset.range (M + 1), μ m * w ^ m

/-- Point-evaluation moment sequence `μ_{δ_a}(m) = a^m` of an atomic spectral weight at `a ∈ R`. -/
def atomicMoments {R : Type*} [CommRing R] (a : R) (m : ℕ) : R :=
  a ^ m

/-- Multi-atom moment functional `μ(m) = ∑_{i=0}^{n-1} wt_i a_i^m` of a discrete spectral sum. -/
def multiAtomMoments {R : Type*} [CommRing R] {n : ℕ} (a wt : Fin n → R) (m : ℕ) : R :=
  ∑ i : Fin n, wt i * (a i) ^ m

/-- **Non-Tautological Pre-Archimedean Cauchy–Clark Point-Residue Theorem:**
Evaluating `formalCauchyJet` on the atomic moment functional `atomicMoments a` constructively
produces the `(w)^{M+1}`-adic inverse of `(1 - a w)` over arbitrary `[CommRing R]` with zero
assumed inverses: `(1 - a w) * 𝒞_{≤ M}[δ_a](w) = 1 - (a w)^{M+1}`. -/
theorem formalCauchyJet_atomic_cleared_resolvent {R : Type*} [CommRing R]
    (a w : R) (M : ℕ) :
    (1 - a * w) * formalCauchyJet (atomicMoments a) M w = 1 - (a * w) ^ (M + 1) := by
  induction M with
  | zero =>
      simp [formalCauchyJet, atomicMoments]
  | succ m ih =>
      unfold formalCauchyJet
      rw [Finset.sum_range_succ]
      change (1 - a * w) * (formalCauchyJet (atomicMoments a) m w + a ^ (m + 1) * w ^ (m + 1)) =
        1 - (a * w) ^ (m + 1 + 1)
      rw [mul_add, ih, ← mul_pow, pow_succ (a * w) (m + 1)]
      ring

/-- **Bring-Spiral Point-Residue Specialization (`a = q^n, w = ħ_q`):**
Modulo `(ħ_q)^{M+1}`, evaluating `formalCauchyJet` on the `n`-th spiral atom `atomicMoments (q^n)`
at `w = ħ_q` solves `(1 - ħ_q q^n) F_{n, ≤ M} ≡ 1 (mod ħ_q^{M+1})` without assuming invertibility. -/
theorem formalCauchyJet_spiral_atom_specialization {R : Type*} [CommRing R]
    (q hbar_q : R) (n M : ℕ) :
    (1 - hbar_q * q ^ n) * formalCauchyJet (atomicMoments (q ^ n)) M hbar_q =
      1 - (hbar_q * q ^ n) ^ (M + 1) := by
  have h := formalCauchyJet_atomic_cleared_resolvent (q ^ n) hbar_q M
  have h_comm : q ^ n * hbar_q = hbar_q * q ^ n := mul_comm _ _
  rw [h_comm] at h
  exact h

/-- Additive linearity of `formalCauchyJet` across finite multi-atom spectral combinations. -/
theorem formalCauchyJet_linear {R : Type*} [CommRing R] {n : ℕ}
    (a wt : Fin n → R) (M : ℕ) (w : R) :
    formalCauchyJet (multiAtomMoments a wt) M w =
      ∑ i : Fin n, wt i * formalCauchyJet (atomicMoments (a i)) M w := by
  unfold formalCauchyJet multiAtomMoments atomicMoments
  calc
    (∑ m ∈ Finset.range (M + 1), (∑ i : Fin n, wt i * a i ^ m) * w ^ m)
        = ∑ m ∈ Finset.range (M + 1), ∑ i : Fin n, wt i * (a i ^ m * w ^ m) := by
            refine Finset.sum_congr rfl fun m _ => ?_
            rw [Finset.sum_mul]
            refine Finset.sum_congr rfl fun i _ => ?_
            ring
    _ = ∑ i : Fin n, ∑ m ∈ Finset.range (M + 1), wt i * (a i ^ m * w ^ m) :=
          Finset.sum_comm
    _ = ∑ i : Fin n, wt i * ∑ m ∈ Finset.range (M + 1), a i ^ m * w ^ m := by
          refine Finset.sum_congr rfl fun i _ => ?_
          rw [Finset.mul_sum]

/-- **Multi-Atom Cleared Cauchy–Clark Jet Bridge:**
Multiplying `formalCauchyJet (multiAtomMoments a wt) M w` by the reciprocal pole product
`∏_i (1 - a_i w)` yields the reciprocal cleared Cauchy–Clark numerator `∑_i wt_i ∏_{j ≠ i} (1 - a_j w)`
minus the explicit `(w)^{M+1}`-adic remainder `∑_i wt_i (a_i w)^{M+1} ∏_{j ≠ i} (1 - a_j w)`. -/
theorem multiAtom_cleared_cauchy_jet_bridge {R : Type*} [CommRing R] {n : ℕ}
    (a wt : Fin n → R) (M : ℕ) (w : R) :
    (∏ i : Fin n, (1 - a i * w)) * formalCauchyJet (multiAtomMoments a wt) M w =
      ∑ i : Fin n, wt i * (1 - (a i * w) ^ (M + 1)) *
        ∏ j ∈ Finset.univ.erase i, (1 - a j * w) := by
  rw [formalCauchyJet_linear, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  have h_fac :
      (∏ j : Fin n, (1 - a j * w)) =
        (1 - a i * w) * ∏ j ∈ Finset.univ.erase i, (1 - a j * w) := by
    exact (Finset.mul_prod_erase Finset.univ (fun j => 1 - a j * w) (Finset.mem_univ i)).symm
  rw [h_fac]
  calc
    ((1 - a i * w) * ∏ j ∈ Finset.univ.erase i, (1 - a j * w)) *
        (wt i * formalCauchyJet (atomicMoments (a i)) M w)
        = wt i * ((1 - a i * w) * formalCauchyJet (atomicMoments (a i)) M w) *
            ∏ j ∈ Finset.univ.erase i, (1 - a j * w) := by ring
    _ = wt i * (1 - (a i * w) ^ (M + 1)) *
            ∏ j ∈ Finset.univ.erase i, (1 - a j * w) := by
          rw [formalCauchyJet_atomic_cleared_resolvent]

end FormalCauchyMomentPairing

/-! ## §7. `q`-Laplacian Spectral Tower `[k + 1]_q²` Monotonicity & Interlaced Critical Root Selector -/

section QLaplacianSpectralTowerSaddles

/-- Division-free balanced `q`-integer `[m]_q = ∑_{j=0}^{m-1} q^{m-1-j} q_i^j` over `[CommRing R]`. -/
def qBalNat {R : Type*} [CommRing R] (q q_i : R) : ℕ → R
  | 0 => 0
  | k + 1 => ∑ j ∈ Finset.range (k + 1), q ^ (k - j) * q_i ^ j

/-- Upper-step and lower-step affine recurrences `[m + 1]_q = q [m]_q + q_i^m = q^m + q_i [m]_q`
and exact division-free telescoping `(q - q_i) [m]_q = q^m - q_i^m` over arbitrary `[CommRing R]`. -/
theorem qBalNat_recurrences_and_telescoping {R : Type*} [CommRing R]
    (q q_i : R) (m : ℕ) :
    qBalNat q q_i (m + 1) = q * qBalNat q q_i m + q_i ^ m ∧
    qBalNat q q_i (m + 1) = q ^ m + q_i * qBalNat q q_i m ∧
    (q - q_i) * qBalNat q q_i m = q ^ m - q_i ^ m := by
  have h_left : qBalNat q q_i (m + 1) = q * qBalNat q q_i m + q_i ^ m := by
    cases m with
    | zero =>
        simp [qBalNat]
    | succ k =>
        simp only [qBalNat]
        rw [Finset.sum_range_succ, Nat.sub_self, pow_zero, one_mul, Finset.mul_sum]
        refine congrArg (· + q_i ^ (k + 1)) (Finset.sum_congr rfl fun j hj => ?_)
        have hj_lt : j < k + 1 := Finset.mem_range.mp hj
        have h_sub : k + 1 - j = (k - j) + 1 := by omega
        rw [h_sub, pow_succ]
        ring
  have h_right : qBalNat q q_i (m + 1) = q ^ m + q_i * qBalNat q q_i m := by
    cases m with
    | zero =>
        simp [qBalNat]
    | succ k =>
        simp only [qBalNat]
        rw [Finset.sum_range_succ', Nat.sub_zero, pow_zero, mul_one, add_comm, Finset.mul_sum]
        refine congrArg (q ^ (k + 1) + ·) (Finset.sum_congr rfl fun j _ => ?_)
        rw [Nat.succ_sub_succ_eq_sub, pow_succ]
        ring
  refine ⟨h_left, h_right, ?_⟩
  linear_combination h_right - h_left

/-- Finite-`N` `q`-Laplacian spectral pole vector `a_k = [k + 1]_q²` (`k ∈ Fin N`). -/
def qLaplacianPoles {R : Type*} [CommRing R] (q q_i : R) (N : ℕ) (k : Fin N) : R :=
  (qBalNat q q_i ((k : ℕ) + 1)) ^ 2

/-- Strict monotonicity `0 < [1]_q² < [2]_q² < ⋯ < [N]_q²` of the `q`-Laplacian spectral pole
tower over any strict ordered commutative ring whenever `1 < q` and `q * q_i = 1`. -/
theorem qLaplacianPoles_strictMono {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {q q_i : R} (h_q_gt : 1 < q) (h_inv : q * q_i = 1) (N : ℕ) :
    StrictMono (qLaplacianPoles q q_i N) := by
  have h_q_pos : 0 < q := lt_trans zero_lt_one h_q_gt
  have h_qi_pos : 0 < q_i := by
    apply lt_of_not_ge
    intro h_np
    have h_mul_np : q * q_i ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h_q_pos) h_np
    linarith
  have h_bal_pos : ∀ k : ℕ, 0 < qBalNat q q_i (k + 1) := by
    intro k
    induction k with
    | zero =>
        simp [qBalNat]
    | succ m ih =>
        rw [(qBalNat_recurrences_and_telescoping q q_i (m + 1)).1]
        exact add_pos (mul_pos h_q_pos ih) (pow_pos h_qi_pos (m + 1))
  have h_bal_step : ∀ k : ℕ, qBalNat q q_i (k + 1) < qBalNat q q_i (k + 2) := by
    intro k
    rw [(qBalNat_recurrences_and_telescoping q q_i (k + 1)).1]
    have h_pos_k := h_bal_pos k
    have h_q_mul_gt : qBalNat q q_i (k + 1) < q * qBalNat q q_i (k + 1) := by
      have h_diff_pos : 0 < (q - 1) * qBalNat q q_i (k + 1) :=
        mul_pos (sub_pos.mpr h_q_gt) h_pos_k
      linarith
    have h_pow_pos : 0 < q_i ^ (k + 1) := pow_pos h_qi_pos (k + 1)
    linarith
  have h_sq_mono : StrictMono (fun k : ℕ => (qBalNat q q_i (k + 1)) ^ 2) := by
    refine strictMono_nat_of_lt_succ fun k => ?_
    have h_lt := h_bal_step k
    have h_p1 := h_bal_pos k
    have h_p2 := h_bal_pos (k + 1)
    have h_fac :
        (qBalNat q q_i (k + 2)) ^ 2 - (qBalNat q q_i (k + 1)) ^ 2 =
          (qBalNat q q_i (k + 2) - qBalNat q q_i (k + 1)) *
            (qBalNat q q_i (k + 2) + qBalNat q q_i (k + 1)) := by ring
    have h_diff_pos : 0 < (qBalNat q q_i (k + 2)) ^ 2 - (qBalNat q q_i (k + 1)) ^ 2 := by
      rw [h_fac]
      exact mul_pos (sub_pos.mpr h_lt) (add_pos h_p2 h_p1)
    linarith
  intro i j hij
  exact h_sq_mono hij

/-- **`q`-Laplacian Interlaced Critical/Saddle Root Selector:**
For `1 < q`, `q * q_i = 1`, and strictly positive weights `0 < w_i`, the cleared Cauchy–Clark
critical polynomial `S_N` of the `q`-Laplacian pole tower `a_k = [k + 1]_q²` changes sign strictly
across every spectral gap `([k + 1]_q², [k + 2]_q²)`:
`S_N([k + 1]_q²) * S_N([k + 2]_q²) < 0`. -/
theorem qLaplacian_cleared_cauchy_interlacing_saddles {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {q q_i : R} (h_q_gt : 1 < q) (h_inv : q * q_i = 1)
    {N : ℕ} (w : Fin N → R) (h_pos : ∀ i : Fin N, 0 < w i)
    (k : ℕ) (hk1 : k + 1 < N) :
    let i0 : Fin N := ⟨k, Nat.lt_of_succ_lt hk1⟩
    let i1 : Fin N := ⟨k + 1, hk1⟩
    clearedCauchyNumerator (qLaplacianPoles q q_i N) w (qLaplacianPoles q q_i N i0) *
      clearedCauchyNumerator (qLaplacianPoles q q_i N) w (qLaplacianPoles q q_i N i1) < 0 :=
  adjacent_poles_strict_opposite_sign (qLaplacianPoles q q_i N) w
    (qLaplacianPoles_strictMono h_q_gt h_inv N) h_pos k hk1

end QLaplacianSpectralTowerSaddles

/-! ## §8. Consolidated Master Theorem Package (`thm:spectral-duality-and-cleared-clark-saddles`) -/

/-- Master Stage-`T2` theorem package for `thm:spectral-duality-and-cleared-clark-saddles`,
assembling in 1-to-1 clause correspondence:
1. division-free pole factorization `(z - a_i) P̂_{n,i}(z) = P_n(z)`, cyclic pole evaluation
   `S_n(a_i) = w_i ∏_{j ≠ i} (a_i - a_j)`, and unit-weight formal derivative identity
   `derivative (poleProdPoly a) = clearedCauchyPoly a 1`;
2. `q`-projective chart reciprocal duality (`z * w = q_i`) for `poleProd`,
   `clearedCauchyNumerator`, and the non-tautological pre-Archimedean Cauchy–Clark moment pairing
   `(1 - a_0 w) * 𝒞_{≤ M}[δ_{a_0}](w) = 1 - (a_0 w)^{M+1}` together with its multi-atom cleared
   Cauchy–Clark bridge;
3. pre-Archimedean cleared Cayley–Clark moment bijection `((1 - α θ) * Ψ_α)_m = (1 + α θ)_m`
   and `(z)^{K+1}`-adic filtration continuity pulling Cima–Matheson–Ross weak-`*` continuity
   back across `τ_Arch`; and
4. pre-Archimedean compressed Toeplitz reversal-transpose `C`-symmetry, vanishing interior
   shift-displacement, and `2N - 1` boundary reconstruction pulling Cima–Ross–Wogen (2008) /
   Cima–Garcia–Ross–Wogen (2010) back across `τ_Arch`, alongside `q`-integer telescoping
   `(q - q_i) [m]_q = q^m - q_i^m` for the `q`-Laplacian tower. -/
theorem spectral_duality_and_cleared_clark_saddles_package {R : Type*} [CommRing R]
    {n : ℕ} (a w : Fin n → R) (z w_chart q q_i a0 : R) (M m_q : ℕ)
    (alpha : R) (theta₁ theta₂ : ℕ → R) (K : ℕ)
    (c : ℤ → R) (K₁ K₂ : Fin (n + 1) → Fin (n + 1) → R) :
    ((∀ i : Fin n, (z - a i) * lagrangeHat a i z = poleProd a z ∧
        clearedCauchyNumerator a w (a i) = w i * ∏ j ∈ Finset.univ.erase i, (a i - a j)) ∧
      Polynomial.derivative (poleProdPoly a) = clearedCauchyPoly a (fun _ => 1)) ∧
    ((z * w_chart = q_i →
        w_chart ^ n * poleProd a z = ∏ i : Fin n, (q_i - a i * w_chart) ∧
        w_chart ^ (n - 1) * clearedCauchyNumerator a w z =
          ∑ i : Fin n, w i * ∏ j ∈ Finset.univ.erase i, (q_i - a j * w_chart)) ∧
      (1 - a0 * w_chart) * formalCauchyJet (atomicMoments a0) M w_chart =
        1 - (a0 * w_chart) ^ (M + 1) ∧
      (∏ i : Fin n, (1 - a i * w_chart)) * formalCauchyJet (multiAtomMoments a w) M w_chart =
        ∑ i : Fin n, w i * (1 - (a i * w_chart) ^ (M + 1)) *
          ∏ j ∈ Finset.univ.erase i, (1 - a j * w_chart)) ∧
    ((theta₁ 0 = 0 → ∀ m : ℕ,
        jetCauchyMul (cayleyMinusJet alpha theta₁) (clarkHerglotzJet alpha theta₁) m =
          cayleyPlusJet alpha theta₁ m) ∧
      ((∀ j ≤ K, theta₁ j = theta₂ j) →
        ∀ m ≤ K, clarkHerglotzJet alpha theta₁ m = clarkHerglotzJet alpha theta₂ m)) ∧
    ((∀ i j : Fin n,
        toeplitzKernel c n (revIdx n i) (revIdx n j) = toeplitzKernel c n j i ∧
        toeplitzKernel c (n + 1) i.succ j.succ -
          toeplitzKernel c (n + 1) i.castSucc j.castSucc = 0) ∧
      ((∀ i j : Fin n, K₁ i.succ j.succ - K₁ i.castSucc j.castSucc = 0) →
       (∀ i j : Fin n, K₂ i.succ j.succ - K₂ i.castSucc j.castSucc = 0) →
       (∀ j : Fin (n + 1), K₁ 0 j = K₂ 0 j) →
       (∀ i : Fin (n + 1), K₁ i 0 = K₂ i 0) →
       ∀ i j : Fin (n + 1), K₁ i j = K₂ i j) ∧
      (q - q_i) * qBalNat q q_i m_q = q ^ m_q - q_i ^ m_q) := by
  refine ⟨⟨?_, (derivative_poleProdPoly_eq_sum_lagrangeHatPoly a).2⟩,
    ⟨?_, formalCauchyJet_atomic_cleared_resolvent a0 w_chart M,
      multiAtom_cleared_cauchy_jet_bridge a w M w_chart⟩,
    ⟨?_, ?_⟩, ⟨?_, ?_, (qBalNat_recurrences_and_telescoping q q_i m_q).2.2⟩⟩
  · intro i
    exact ⟨poleProd_eq_mul_lagrangeHat a i z, clearedCauchyNumerator_eval_pole a w i⟩
  · intro h_zw
    exact ⟨spectral_chart_reciprocal_poleProd a h_zw,
      spectral_chart_reciprocal_clearedCauchy a w h_zw⟩
  · intro h0 m
    exact clarkJet_satisfies_cleared_cayley alpha theta₁ h0 m
  · intro h_agree
    exact preArchimedean_clark_filtration_continuity alpha theta₁ theta₂ K h_agree
  · intro i j
    exact ⟨toeplitz_reversal_eq_transpose c n i j,
      toeplitz_interior_shift_displacement_zero c n i j⟩
  · intro h1 h2 hr hc
    exact toeplitz_uniquely_determined_by_first_row_and_col K₁ K₂ h1 h2 hr hc

end QOU.Core.SpectralDualityAndClarkResolvent
