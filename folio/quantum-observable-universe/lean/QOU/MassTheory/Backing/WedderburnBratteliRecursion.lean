import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import HeckeTemperleyLieb.OcneanuWeightBranching
import HeckeTemperleyLieb.QIntegerCanonical
import HeckeTemperleyLieb.OcneanuWeightWenzl
import QOU.MassTheory.TwoRowBratteliWeights
import BraidKnotOctonion.JonesMarkovTraceAllStrands

/-!
# Backing for `prop:wedderburn-bratteli-recursion`

At the Markov parameter `z = q³/(q²+1)` (convention D), with `w_λ = ocneanuWeight q z λ` the
per-cell product formula of Ocneanu–Jones–Wenzl for the Markov-trace weights:

1. every Young diagram with three or more rows has weight `0`;
2. on the two-row shape `(a, b)`, `a ≥ b`, the weight is `y_(a,b) = [a − b + 1]_q / [2]_q^{a+b}`;
3. restriction: `y_(a,b) = y_(a+1,b) + y_(a,b+1)` (on the diagonal the second shape gets `[0]_q = 0`);
4. single edge: `[2]_q [d]_q y_(a+1,b) = [d+1]_q y_(a,b)` and `[2]_q [d]_q y_(a,b+1) = [d−1]_q y_(a,b)`,
   `d = a − b + 1`.

`wedderburn_bratteli_recursion_full` bundles all four for the product formula. Nothing is cited:
`markov_weights_bratteli` starts from the Markov trace itself, the only one at this `z`, whose
weight on the block of `λ` is `s_λ(q, q⁻¹) / [2]_q^n` (`JonesMarkovTrace.jones_markov_trace`), and
`schurTwo_weight_eq_ocneanuWeight` says that this is the product formula.

Base: any commutative ring `K`, with genericity of `q` as unit hypotheses: `q`, `q² + 1`,
`q² − 1` and every `1 − q^{2i}` (`i > 0`) are units (over a field: `q ≠ 0`, `q² + 1 ≠ 0`,
`q² ≠ 1`, `q²` not a root of unity). Division is `Ring.inverse`, which is `⁻¹` over a field:
`z = q³ · (q² + 1)⁻¹`, `[2]_q = q + q⁻¹` and `y_(a,b) = [a − b + 1]_q · ([2]_q^{a+b})⁻¹`
(`QOU.Mass.TwoRowBratteliWeights.y`). The two-row closed form is
`QOU.Mass.TwoRowBratteliWeights.twoRow_weight_eq_y`.
-/

namespace QOU.MassTheory.Backing.WedderburnBratteliRecursion

open QOU.SchurWeyl QOU.QBeta.WenzlWeight QOU.QInteger QOU.Mass.TwoRowBratteliWeights Finset

variable {K : Type*} [CommRing K]

/-- `q^{k+1} = q · q^k` for integer `k`, with negative powers through `Ring.inverse` (`q` a unit). -/
theorem ringZpow_add_one {q : K} (hq : IsUnit q) (k : ℤ) :
    ringZpow q (k + 1) = q * ringZpow q k := by
  have e : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  rcases k with n | n
  · simp only [Int.ofNat_eq_coe]
    rw [show (n : ℤ) + 1 = ((n + 1 : ℕ) : ℤ) by push_cast; ring, ringZpow_natCast,
      ringZpow_natCast, pow_succ']
  · rcases n with _ | m
    · rw [show (Int.negSucc 0 : ℤ) + 1 = 0 by rfl, ringZpow_zero]
      unfold ringZpow
      rw [if_neg (by omega), show (-Int.negSucc 0).toNat = 1 by rfl, pow_one, e]
    · unfold ringZpow
      rw [if_neg (by omega), if_neg (by omega),
        show (-(Int.negSucc (m + 1) + 1)).toNat = m + 1 by omega,
        show (-Int.negSucc (m + 1)).toNat = m + 2 by omega, pow_succ' _ (m + 1), ← mul_assoc, e,
        one_mul]

/-- `[d+1]_q + [d−1]_q = [2]_q · [d]_q` over a commutative ring (`q` a unit). -/
theorem qIntBalZ_add_sub {q : K} (hq : IsUnit q) (d : ℤ) :
    qIntBalZ q (d + 1) + qIntBalZ q (d - 1) = (q + Ring.inverse q) * qIntBalZ q d := by
  have e : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  have h1 := ringZpow_add_one hq d
  have h2 := ringZpow_add_one hq (d - 1)
  have h3 := ringZpow_add_one hq (-d)
  have h4 := ringZpow_add_one hq (-d - 1)
  rw [sub_add_cancel] at h2
  rw [show -d - 1 + 1 = -d by ring] at h4
  unfold qIntBalZ
  rw [show -(d + 1) = -d - 1 by ring, show -(d - 1) = -d + 1 by ring, h1, h3]
  set I := Ring.inverse (q - Ring.inverse q)
  linear_combination (-(I * Ring.inverse q)) * h2 + (I * Ring.inverse q) * h4
    + (I * (ringZpow q (-d - 1) - ringZpow q (d - 1))) * e

/-- At `z = q³ (q² + 1)⁻¹`, a Young diagram with a third row has weight `0`: the cell `(2, 0)`
has content `−2`, and its numerator factor `(q⁴ − q⁴)(q² + 1)⁻¹` vanishes. -/
theorem three_rows_eq_zero (q : K) (hq21 : IsUnit (q ^ 2 + 1)) (mu : YoungDiagram)
    (h : 0 < mu.rowLen 2) : ocneanuWeight q (q ^ 3 * Ring.inverse (q ^ 2 + 1)) mu = 0 := by
  have hmem : (2, 0) ∈ mu.cells := by
    rw [YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_rowLen]
    exact h
  rw [ocneanuWeight, Finset.prod_eq_zero hmem, zero_mul]
  have h20 := ocneanuNumFactor_conventionD_ring q hq21 2 0
  simp only at h20 ⊢
  rw [h20]
  ring

/-- `[2]_q = q + q⁻¹ = (q² + 1) q⁻¹` is a unit. -/
theorem isUnit_two {q : K} (hq : IsUnit q) (hq21 : IsUnit (q ^ 2 + 1)) :
    IsUnit (q + Ring.inverse q) := by
  have e : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  have : q + Ring.inverse q = (q ^ 2 + 1) * Ring.inverse q := by linear_combination (-q) * e
  rw [this]; exact hq21.mul hq.ringInverse

/-- `y_(a,b) = [a − b + 1]_q · t^{a+b}` with `t = [2]_q⁻¹`. -/
theorem y_eq {q : K} (a b : ℕ) :
    y q a b = qIntBalZ q ((a : ℤ) - b + 1) * Ring.inverse (q + Ring.inverse q) ^ (a + b) := by
  rw [y, inverse_pow]

/-- **Restriction rule** `y_(a,b) = y_(a+1,b) + y_(a,b+1)`. -/
theorem restriction {q : K} (hq : IsUnit q) (hq21 : IsUnit (q ^ 2 + 1)) (a b : ℕ) :
    y q a b = y q (a + 1) b + y q a (b + 1) := by
  simp only [y_eq]
  have hk := qIntBalZ_add_sub hq ((a : ℤ) - b + 1)
  have e1 : ((↑(a + 1) : ℤ) - b + 1) = (a : ℤ) - b + 1 + 1 := by push_cast; ring
  have e2 : ((a : ℤ) - ↑(b + 1) + 1) = (a : ℤ) - b + 1 - 1 := by push_cast; ring
  have ht := Ring.mul_inverse_cancel _ (isUnit_two hq hq21)
  rw [e1, e2, show a + 1 + b = a + b + 1 by ring, show a + (b + 1) = a + b + 1 by ring, pow_succ]
  linear_combination
    (-(Ring.inverse (q + Ring.inverse q) ^ (a + b) * Ring.inverse (q + Ring.inverse q))) * hk
    - (qIntBalZ q ((a : ℤ) - b + 1) * Ring.inverse (q + Ring.inverse q) ^ (a + b)) * ht

/-- On the diagonal the formula gives `(a, a+1)` the weight `[0]_q = 0`. -/
theorem diag_succ (q : K) (a : ℕ) : y q a (a + 1) = 0 := by
  rw [y, show ((a : ℤ) - ↑(a + 1) + 1) = 0 by push_cast; ring, qIntBalZ_zero, zero_mul]

/-- Single edge, first row. -/
theorem edge_row {q : K} (hq : IsUnit q) (hq21 : IsUnit (q ^ 2 + 1)) (a b : ℕ) :
    (q + Ring.inverse q) * qIntBalZ q ((a : ℤ) - b + 1) * y q (a + 1) b =
      qIntBalZ q ((a : ℤ) - b + 1 + 1) * y q a b := by
  simp only [y_eq]
  have ht := Ring.mul_inverse_cancel _ (isUnit_two hq hq21)
  rw [show ((↑(a + 1) : ℤ) - b + 1) = (a : ℤ) - b + 1 + 1 by push_cast; ring,
    show a + 1 + b = a + b + 1 by ring, pow_succ]
  linear_combination (qIntBalZ q ((a : ℤ) - b + 1) * qIntBalZ q ((a : ℤ) - b + 1 + 1)
    * Ring.inverse (q + Ring.inverse q) ^ (a + b)) * ht

/-- Single edge, second row. -/
theorem edge_col {q : K} (hq : IsUnit q) (hq21 : IsUnit (q ^ 2 + 1)) (a b : ℕ) :
    (q + Ring.inverse q) * qIntBalZ q ((a : ℤ) - b + 1) * y q a (b + 1) =
      qIntBalZ q ((a : ℤ) - b + 1 - 1) * y q a b := by
  simp only [y_eq]
  have ht := Ring.mul_inverse_cancel _ (isUnit_two hq hq21)
  rw [show ((a : ℤ) - ↑(b + 1) + 1) = (a : ℤ) - b + 1 - 1 by push_cast; ring,
    show a + (b + 1) = a + b + 1 by ring, pow_succ]
  linear_combination (qIntBalZ q ((a : ℤ) - b + 1) * qIntBalZ q ((a : ℤ) - b + 1 - 1)
    * Ring.inverse (q + Ring.inverse q) ^ (a + b)) * ht

/-- **`prop:wedderburn-bratteli-recursion`, all four parts.** At `z = q³/(q²+1)` and generic `q`,
over a commutative ring: three-row weights vanish; the two-row weight is
`[a−b+1]_q/[2]_q^{a+b}`; the restriction rule; and the two single-edge rules. -/
-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/wedderburn-bratteli-recursion.md
theorem wedderburn_bratteli_recursion_full {q : K} (hq : IsUnit q) (hq21 : IsUnit (q ^ 2 + 1))
    (h1 : IsUnit (q ^ 2 - 1)) (hgen : ∀ i : ℕ, 0 < i → IsUnit (1 - (q ^ 2 : K) ^ i)) :
    (∀ mu : YoungDiagram, 0 < mu.rowLen 2 →
        ocneanuWeight q (q ^ 3 * Ring.inverse (q ^ 2 + 1)) mu = 0) ∧
    (∀ (a b : ℕ) (h : b ≤ a), ocneanuWeight q (q ^ 3 * Ring.inverse (q ^ 2 + 1)) (twoRow a b h) =
      qIntBalZ q ((a : ℤ) - b + 1) * Ring.inverse ((q + Ring.inverse q) ^ (a + b))) ∧
    (∀ a b : ℕ, y q a b = y q (a + 1) b + y q a (b + 1)) ∧
    (∀ a : ℕ, y q a (a + 1) = 0) ∧
    (∀ a b : ℕ, (q + Ring.inverse q) * qIntBalZ q ((a : ℤ) - b + 1) * y q (a + 1) b =
        qIntBalZ q ((a : ℤ) - b + 1 + 1) * y q a b ∧
      (q + Ring.inverse q) * qIntBalZ q ((a : ℤ) - b + 1) * y q a (b + 1) =
        qIntBalZ q ((a : ℤ) - b + 1 - 1) * y q a b) :=
  ⟨fun mu h => three_rows_eq_zero q hq21 mu h,
   fun _ _ h => twoRow_weight_eq_y q hq hq21 h1 hgen h,
   restriction hq hq21, diag_succ q,
   fun a b => ⟨edge_row hq hq21 a b, edge_col hq hq21 a b⟩⟩

open GenericParameter MarkovWeights WenzlRingTransfer in
/-- The weight `s_λ(q, q⁻¹) / [2]_q^n` of the Markov trace is the product formula at
`z = q³/(q²+1)`. -/
theorem schurTwo_weight_eq_ocneanuWeight {q qi : K} (hqi : q * qi = 1) (hq2 : GenericUnits q)
    (ν : YoungDiagram) :
    schurTwo q qi ν * Ring.inverse ((q + qi) ^ ν.cells.card)
      = ocneanuWeight q (q ^ 3 * Ring.inverse (q ^ 2 + 1)) ν := by
  have hq : IsUnit q := IsUnit.of_mul_eq_one (a := q) qi hqi
  have hq21 := isUnit_sq_add_one hq2
  rw [ocneanuWeight_conventionD_eq_schurPrincipal_ring q hq hq21 ν,
    schurPrincipal_two_eq q qi hqi hq2 ν]
  have e : (q ^ 2 + 1) ^ ν.cells.card = q ^ ν.cells.card * (q + qi) ^ ν.cells.card := by
    rw [← mul_pow]; congr 1; linear_combination (-1 : K) * hqi
  have hB := hq21.pow ν.cells.card
  have b := Ring.mul_inverse_cancel _ hB
  rw [e] at hB b ⊢
  have a := Ring.mul_inverse_cancel _ (isUnit_of_mul_isUnit_right hB)
  linear_combination (-(schurTwo q qi ν * Ring.inverse ((q + qi) ^ ν.cells.card))) * b
    + (schurTwo q qi ν * q ^ ν.cells.card
      * Ring.inverse (q ^ ν.cells.card * (q + qi) ^ ν.cells.card)) * a

open GenericParameter MarkovWeights WenzlRingTransfer in
/-- **`prop:wedderburn-bratteli-recursion` for the Markov trace.** At `z = q³/(q²+1)` there is one
Markov trace on the Hecke tower. Its weight on the block of a shape with three or more rows is `0`,
on that of `(a, b)` it is `y_(a,b) = [a−b+1]_q/[2]_q^{a+b}`, and these satisfy the restriction rule
and the two single-edge rules. -/
theorem markov_weights_bratteli [Nontrivial K] {q qi : K} (hqi : q * qi = 1)
    (hq2 : GenericUnits q) :
    ∃ (T : HeckeCoset.MarkovTraceFamily K q qi (q ^ 3 * Ring.inverse (q ^ 2 + 1)))
      (w : YoungDiagram → K),
      (∀ (S : HeckeCoset.MarkovTraceFamily K q qi (q ^ 3 * Ring.inverse (q ^ 2 + 1)))
        (n : ℕ) (x : Hecke K q qi n), S.tr n x = T.tr n x) ∧
      (∀ (n : ℕ) (x : Hecke K q qi n), T.tr n x = ∑ ν : {ν : YoungDiagram // ν.cells.card = n + 1},
        w ν.1 * (SeminormalRep.seminormalRepOf q qi hqi hq2 n ν.2 x).trace) ∧
      (∀ ν : YoungDiagram, 0 < ν.rowLen 2 → w ν = 0) ∧
      (∀ (a b : ℕ) (h : b ≤ a), w (twoRow a b h) =
        qIntBalZ q ((a : ℤ) - b + 1) * Ring.inverse ((q + qi) ^ (a + b))) ∧
      (∀ a b : ℕ, y q a b = y q (a + 1) b + y q a (b + 1)) ∧
      (∀ a : ℕ, y q a (a + 1) = 0) ∧
      (∀ a b : ℕ, (q + qi) * qIntBalZ q ((a : ℤ) - b + 1) * y q (a + 1) b =
          qIntBalZ q ((a : ℤ) - b + 1 + 1) * y q a b ∧
        (q + qi) * qIntBalZ q ((a : ℤ) - b + 1) * y q a (b + 1) =
          qIntBalZ q ((a : ℤ) - b + 1 - 1) * y q a b) := by
  have hq : IsUnit q := IsUnit.of_mul_eq_one (a := q) qi hqi
  have hinv : Ring.inverse q = qi := inverse_eq_of_mul_eq_one hqi
  have hgen : ∀ i : ℕ, 0 < i → IsUnit (1 - (q ^ 2 : K) ^ i) := fun i hi =>
    isUnit_one_sub_sq_pow hq2 hi
  have h1 : IsUnit (q ^ 2 - 1) := by
    have := (hgen 1 one_pos).neg
    rwa [pow_one, neg_sub] at this
  obtain ⟨h3, h2, hr, hd, he⟩ := wedderburn_bratteli_recursion_full hq (isUnit_sq_add_one hq2) h1 hgen
  obtain ⟨T, hu, ht, -⟩ := JonesMarkovTrace.jones_markov_trace q qi hqi hq2
  rw [hinv] at h2 he
  refine ⟨T, ocneanuWeight q (q ^ 3 * Ring.inverse (q ^ 2 + 1)), hu, fun n x => ?_, h3, h2, hr, hd, he⟩
  rw [ht]
  refine Finset.sum_congr rfl fun ν _ => ?_
  rw [← schurTwo_weight_eq_ocneanuWeight hqi hq2, ν.2]

end QOU.MassTheory.Backing.WedderburnBratteliRecursion
