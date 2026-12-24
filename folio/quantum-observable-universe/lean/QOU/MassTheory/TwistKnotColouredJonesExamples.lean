import QOU.MassTheory.TwistKnotColouredJones
import QCalculus.HabiroColoredJones
import BraidKnotOctonion.AJFiveTwoAnnihilation
import BraidKnotOctonion.AJSixOneAnnihilation

/-!
# The towers of `3₁`, `4₁`, `5₂` and `6₁` are coloured Jones polynomials

The files on the recursions of the trefoil, `4₁`, `5₂` and `6₁` work with explicit sums. Here each sum is
the coloured Jones polynomial of the diagram `twistKnot p`, by Masbaum's Theorem 5.1
(`eval_cj_twistKnot`), at every unit `a` of every commutative ring. Below `q = a²` and `N = m + 1`, and
`[N]` is the value at the unknot.

* `eval_cj_unknot`: `p = 0`, the value `[N]`;
* `eval_cj_figureEight`: `p = -1`, coefficients `(-1)ⁱ q^{-i(i+1)/2}`. This sum is the tower
  `coloredJones41` by `coloredJones41_eq_coloredJonesAt`;
* `eval_cj_sixOne`: `p = -2`, the tower `coloredJones61`;
* `eval_cj_trefoil`: `p = 1` at `a⁻¹`, coefficients `q^{-i(i+2)}`. This sum is the tower
  `coloredJonesTrefoil` of the closure of `σ₁³` by `coloredJonesTrefoil_eq_coloredJonesAt'`;
* `eval_cj_fiveTwo`: `p = 2`, the sum of `coloredJones52` by `coloredJones52_eq_sum`.

-- Ref: [masbaum2003] Masbaum, Algebr. Geom. Topol. 3 (2003) 537–556, Theorem 5.1
-/

set_option autoImplicit false

namespace QOU.Mass.QuantumSl2.TwistKnot

open Finset LaurentPolynomial
open QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.StateSumHolonomic
open QCalculus.MasbaumHabiro (br)
open QCalculus.HabiroSeries (coloredJonesAt)

variable {R : Type*} [CommRing R]

theorem choose_succ_two (i : ℕ) : 2 * (i + 1).choose 2 = i * (i + 1) := by
  induction i with
  | zero => rfl
  | succ i ih => rw [QCalculus.MasbaumTwist.choose_two_succ, mul_add, ih]; ring

/-- One factor: `{N+j}{N-j} = -a^{-2j} (1 - q^{N+j}) (1 - q^{j-N})`, `q = a²`, for `j ≤ N`. -/
theorem br_mul_br (a : Rˣ) (d j : ℕ) :
    br a (d + j + j) * br a d
      = -(((a⁻¹ : Rˣ) : R) ^ 2) ^ j * ((1 - ((a : R) ^ 2) ^ (d + j + j)) * (1 - (((a⁻¹ : Rˣ) : R) ^ 2) ^ d)) := by
  have h : ∀ n : ℕ, (a : R) ^ n * ((a⁻¹ : Rˣ) : R) ^ n = 1 := fun n => by rw [← mul_pow, Units.mul_inv, one_pow]
  have h1 := h d
  have h2 := h j
  simp only [br, ← pow_mul, two_mul, pow_add]
  generalize (a : R) ^ d = x at *
  generalize ((a⁻¹ : Rˣ) : R) ^ d = x' at *
  generalize (a : R) ^ j = y at *
  generalize ((a⁻¹ : Rˣ) : R) ^ j = y' at *
  linear_combination (-y' ^ 2 + y ^ 2 * (x * x')) * h1 + (y ^ 2 * (x * x') ^ 2 - x ^ 2 * y ^ 2) * (y * y' + 1) * h2

/-- `{N+1}{N-1}⋯{N+i}{N-i} = (-1)ⁱ q^{-i(i+1)/2} ∏ (1 - q^{N+j}) (1 - q^{j-N})`, for `i < N`. -/
theorem colour_eq (a : Rˣ) (N : ℕ) : ∀ i < N,
    colour a N i = (-1) ^ i * (((a⁻¹ : Rˣ) : R) ^ 2) ^ (i + 1).choose 2
      * ((∏ k ∈ range i, (1 - ((a : R) ^ 2) ^ (N + 1 + k)))
        * ∏ k ∈ range i, (1 - (((a⁻¹ : Rˣ) : R) ^ 2) ^ (N - 1 - k)))
  | 0, _ => by simp [colour]
  | i + 1, hi => by
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt hi
    have h := br_mul_br a (d + 1) (i + 1)
    rw [colour, prod_range_succ, ← colour, colour_eq a _ i (by omega), prod_range_succ _ i, prod_range_succ _ i,
      QCalculus.MasbaumTwist.choose_two_succ (i + 1), pow_add _ ((i + 1).choose 2), pow_succ (-1 : R) i,
      show i + 1 + d + 1 + (i + 1) = d + 1 + (i + 1) + (i + 1) by ring,
      show i + 1 + d + 1 - (i + 1) = d + 1 by omega, show i + 1 + d + 1 + 1 + i = d + 1 + (i + 1) + (i + 1) by ring,
      show i + 1 + d + 1 - 1 - i = d + 1 by omega, h]
    ring

/-- Masbaum's formula as a cyclotomic sum. -/
theorem eval_cj_eq_coloredJonesAt (a : Rˣ) (p : ℤ) (m : ℕ) :
    eval₂ (Int.castRingHom R) a (cj (twistKnot p) m)
      = qintOf (a : R) ((a⁻¹ : Rˣ) : R) (m + 1)
        * coloredJonesAt ((a : R) ^ 2) (((a⁻¹ : Rˣ) : R) ^ 2)
          (fun i => twistCoeff a p i * ((-1) ^ i * (((a⁻¹ : Rˣ) : R) ^ 2) ^ (i + 1).choose 2)) (m + 1) := by
  rw [eval_cj_twistKnot, coloredJonesAt]
  congr 1
  refine sum_congr rfl fun i hi => ?_
  rw [colour_eq a _ i (mem_range.1 hi)]
  ring

/-- **`p = 0`**: the value of the unknot. -/
theorem eval_cj_unknot (a : Rˣ) (m : ℕ) :
    eval₂ (Int.castRingHom R) a (cj (twistKnot 0) m) = qintOf (a : R) ((a⁻¹ : Rˣ) : R) (m + 1) := by
  rw [eval_cj_twistKnot, sum_eq_single 0 (fun i _ hi => ?_) (fun h => absurd (mem_range.2 (Nat.succ_pos m)) h)]
  · change _ * ((if (0 : ℕ) = 0 then (1 : R) else 0) * _) = _
    simp [colour]
  · change (if i = 0 then (1 : R) else 0) * _ = 0
    rw [if_neg hi, zero_mul]

/-- **The figure-eight knot**, `p = -1`. -/
theorem eval_cj_figureEight (a : Rˣ) (m : ℕ) :
    eval₂ (Int.castRingHom R) a (cj (twistKnot (-1)) m)
      = qintOf (a : R) ((a⁻¹ : Rˣ) : R) (m + 1)
        * coloredJonesAt ((a : R) ^ 2) (((a⁻¹ : Rˣ) : R) ^ 2)
          (fun i => (-1) ^ i * (((a⁻¹ : Rˣ) : R) ^ 2) ^ (i * (i + 1) / 2)) (m + 1) := by
  rw [eval_cj_eq_coloredJonesAt]
  congr 2
  funext i
  rw [← choose_succ_two, Nat.mul_div_cancel_left _ two_pos]
  change QCalculus.MasbaumTwist.chain (((a⁻¹ : Rˣ) : R) ^ 2) 0 i * _ = _
  rw [QCalculus.MasbaumTwist.chain, one_mul]

theorem prod_shift {q qi : R} (hq : q * qi = 1) {N i : ℕ} (hi : i ≤ N) :
    ∏ k ∈ range i, (1 - qi ^ N * q ^ (k + 1)) = ∏ k ∈ range i, (1 - qi ^ (N - 1 - k)) := by
  refine prod_congr rfl fun k hk => ?_
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt (lt_of_lt_of_le (mem_range.1 hk) hi)
  have h : q ^ (k + 1) * qi ^ (k + 1) = 1 := by rw [← mul_pow, hq, one_pow]
  rw [show k + d + 1 - 1 - k = d by omega, show k + d + 1 = d + (k + 1) by ring, pow_add]
  linear_combination (-qi ^ d) * h

theorem prod_shift' (q : R) (N i : ℕ) :
    ∏ k ∈ range i, (1 - q ^ N * q ^ (k + 1)) = ∏ k ∈ range i, (1 - q ^ (N + 1 + k)) :=
  prod_congr rfl fun k _ => by rw [← pow_add]; congr 2; ring

/-- **The knot `6₁`**, `p = -2`. -/
theorem eval_cj_sixOne (a : Rˣ) (m : ℕ) :
    eval₂ (Int.castRingHom R) a (cj (twistKnot (-2)) m)
      = qintOf (a : R) ((a⁻¹ : Rˣ) : R) (m + 1)
        * QOU.BraidKnot.AJSixOne.coloredJones61 ((a : R) ^ 2) (((a⁻¹ : Rˣ) : R) ^ 2) (m + 1) := by
  rw [eval_cj_eq_coloredJonesAt, coloredJonesAt, QOU.BraidKnot.AJSixOne.coloredJones61]
  congr 1
  have hq : (a : R) ^ 2 * ((a⁻¹ : Rˣ) : R) ^ 2 = 1 := by rw [← mul_pow, Units.mul_inv, one_pow]
  refine sum_congr rfl fun i hi => ?_
  have hi' := mem_range.1 hi
  have h1 : twistCoeff a (-2) i = QOU.BraidKnot.AJFiveTwo.masbaumU (((a⁻¹ : Rˣ) : R) ^ 2) i := by
    change QCalculus.MasbaumTwist.chain _ 1 i = _
    simp only [QCalculus.MasbaumTwist.chain, QOU.BraidKnot.AJFiveTwo.masbaumU, QOU.BraidKnot.AJFiveTwo.twistS,
      mul_one, one_mul, pow_two]
  rw [h1, QOU.BraidKnot.AJSixOne.sixOneH, QOU.BraidKnot.AJSixOne.colourR, prod_mul_distrib,
    prod_shift hq (Nat.le_of_lt_succ (Nat.lt_succ_of_lt hi')), prod_shift' (((a : R) ^ 2)) (m + 1) i]
  ring

/-- **The left-handed trefoil**, `p = 1`, at `a⁻¹`. -/
theorem eval_cj_trefoil (a : Rˣ) (m : ℕ) :
    eval₂ (Int.castRingHom R) a⁻¹ (cj (twistKnot 1) m)
      = qintOf (a : R) ((a⁻¹ : Rˣ) : R) (m + 1)
        * coloredJonesAt ((a : R) ^ 2) (((a⁻¹ : Rˣ) : R) ^ 2)
          (fun i => (((a⁻¹ : Rˣ) : R) ^ 2) ^ (i * (i + 2))) (m + 1) := by
  have hc : ∀ i, colour a⁻¹ (m + 1) i = colour a (m + 1) i := fun i => by
    refine prod_congr rfl fun j _ => ?_
    simp only [br, inv_inv]; ring
  rw [eval_cj_twistKnot, coloredJonesAt, inv_inv, qintOf_comm]
  congr 1
  refine sum_congr rfl fun i hi => ?_
  rw [hc, colour_eq a _ i (mem_range.1 hi)]
  change (-1) ^ i * ((a⁻¹ : Rˣ) : R) ^ (i * (i + 3)) * QCalculus.MasbaumTwist.chain (((a⁻¹ : Rˣ) : R) ^ 2) 0 i * _ = _
  rw [QCalculus.MasbaumTwist.chain]
  have hs : ((-1 : R)) ^ i * (-1) ^ i = 1 := by rw [← mul_pow]; simp
  have he : ((a⁻¹ : Rˣ) : R) ^ (i * (i + 3)) * (((a⁻¹ : Rˣ) : R) ^ 2) ^ (i + 1).choose 2
      = (((a⁻¹ : Rˣ) : R) ^ 2) ^ (i * (i + 2)) := by
    rw [← pow_mul, ← pow_mul, ← pow_add, choose_succ_two]; congr 1; ring
  rw [← he]
  linear_combination (((a⁻¹ : Rˣ) : R) ^ (i * (i + 3)) * (((a⁻¹ : Rˣ) : R) ^ 2) ^ (i + 1).choose 2
    * ((∏ k ∈ range i, (1 - ((a : R) ^ 2) ^ (m + 1 + 1 + k)))
        * ∏ k ∈ range i, (1 - (((a⁻¹ : Rˣ) : R) ^ 2) ^ (m + 1 - 1 - k)))) * hs

/-- **The knot `5₂`**, `p = 2`. -/
theorem eval_cj_fiveTwo (a : Rˣ) (m : ℕ) :
    eval₂ (Int.castRingHom R) a (cj (twistKnot 2) m)
      = qintOf (a : R) ((a⁻¹ : Rˣ) : R) (m + 1)
        * ∑ i ∈ range (m + 1), ((a : R) ^ 2) ^ i * QOU.BraidKnot.AJFiveTwo.masbaumU ((a : R) ^ 2) i
          * QOU.BraidKnot.AJSixOne.colourR ((a : R) ^ 2) (((a : R) ^ 2) ^ (m + 1))
            ((((a⁻¹ : Rˣ) : R) ^ 2) ^ (m + 1)) i := by
  rw [eval_cj_eq_coloredJonesAt, coloredJonesAt]
  congr 1
  have hq : (a : R) ^ 2 * ((a⁻¹ : Rˣ) : R) ^ 2 = 1 := by rw [← mul_pow, Units.mul_inv, one_pow]
  refine sum_congr rfl fun i hi => ?_
  have hi' := mem_range.1 hi
  have h1 : twistCoeff a 2 i = (-1) ^ i * (a : R) ^ (i * (i + 3)) * QOU.BraidKnot.AJFiveTwo.masbaumU ((a : R) ^ 2) i := by
    change _ * QCalculus.MasbaumTwist.chain _ 1 i = _
    simp only [QCalculus.MasbaumTwist.chain, QOU.BraidKnot.AJFiveTwo.masbaumU, QOU.BraidKnot.AJFiveTwo.twistS,
      mul_one, one_mul, pow_two]
  rw [h1, QOU.BraidKnot.AJSixOne.colourR, prod_mul_distrib, prod_shift hq hi'.le,
    prod_shift' ((a : R) ^ 2) (m + 1) i]
  have hs : ((-1 : R)) ^ i * (-1) ^ i = 1 := by rw [← mul_pow]; simp
  have he : (a : R) ^ (i * (i + 3)) * (((a⁻¹ : Rˣ) : R) ^ 2) ^ (i + 1).choose 2 = ((a : R) ^ 2) ^ i := by
    have h2 : (a : R) ^ (i * (i + 1)) * ((a⁻¹ : Rˣ) : R) ^ (i * (i + 1)) = 1 := by
      rw [← mul_pow, Units.mul_inv, one_pow]
    rw [← pow_mul, choose_succ_two, ← pow_mul, show i * (i + 3) = 2 * i + i * (i + 1) by ring, pow_add]
    linear_combination (a : R) ^ (2 * i) * h2
  rw [← he]
  linear_combination ((a : R) ^ (i * (i + 3)) * (((a⁻¹ : Rˣ) : R) ^ 2) ^ (i + 1).choose 2
    * QOU.BraidKnot.AJFiveTwo.masbaumU ((a : R) ^ 2) i * ((∏ k ∈ range i, (1 - ((a : R) ^ 2) ^ (m + 1 + 1 + k)))
        * ∏ k ∈ range i, (1 - (((a⁻¹ : Rˣ) : R) ^ 2) ^ (m + 1 - 1 - k)))) * hs

end QOU.Mass.QuantumSl2.TwistKnot
