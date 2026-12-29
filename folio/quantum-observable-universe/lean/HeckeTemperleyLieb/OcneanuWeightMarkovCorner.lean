import HeckeTemperleyLieb.OcneanuWeightBranching
import HeckeTemperleyLieb.SeminormalParam

/-!
# QOU.SchurWeyl.OcneanuWeightMarkovCorner — the Markov condition's arithmetic core

The general-`n` Markov condition `tr(x·σ_n) = z·tr(x)` is the one statement standing between this
corpus and its last external citation (see `OcneanuWeightWenzl`).  It reduces to a finite identity
in the **corner contents of a single partition**, and this file proves that identity at convention D.

## The reduction, and what it costs

For `x ∈ H_n` decompose `V_λ = ⊕_{μ = λ − □} V_μ` and set `A_μ = P_μ σ_n P_μ`.  Then `A_μ` commutes
with `H_{n−1}`; Hecke branching is multiplicity-free, so the commutant of `H_{n−1}` in `End(V_μ)` is
the Gelfand–Tsetlin algebra and `A_μ` is **diagonal** in the seminormal basis, with `(T,T)` entry the
Hoefsmit parameter `seminormalParam q (c(λ/μ) − c_T(n))`.  Since `H_n = ⊕_μ End(V_μ)` the diagonal
entries `x_{TT}` range freely, so coefficients may be matched pointwise; and `n` being `T`'s largest
entry, its cell is a **removable corner** of `μ`.  The condition collapses to

> for every `μ ⊢ n` and every removable corner `r` of `μ`:
> `∑_{s addable corner of μ} w_{μ+s} · a(c(s) − c(r)) = z · w_μ`.

**Update — the structural half of that reduction IS now formalised**, in
`SeminormalBlockTrace`, and by a much shorter route than the one described above: `genMat` has
exactly two nonzero entries per column, so `σ_k`'s off-diagonal crossing blocks is immediate and
needs no Okounkov–Vershik argument at all.  Read the justification below as the heavier route it
is; `SeminormalBlockTrace`'s docstring records the correction.

**Update 2 — the assembly is now formalised too**, in `MarkovAssembly`:
`markov_of_corner_identity` proves the Markov condition for the weighted seminormal trace *from*
the per-corner identity, taken as an explicit hypothesis, at every `m`.  So the reduction described
below is no longer paper-only — what remains outside Lean is the corner identity **at general `n`**
(this file proves it at convention D for the ≤2-row diagrams).  Read the caveat below with that
narrowing: it was written when the whole reduction was on paper.

**🛑 That reduction is NOT formalised, and this file does not formalise it.**  It is derived on
paper (`computations/schurweyl/ocneanu_markov_corner_reduction.py`, which also tests the resulting
identity exactly at symbolic `z` for every partition of `n ≤ 6`).  Steps (i) and (ii) —
multiplicity-freeness of branching, and the Hoefsmit entry — are what `seminormalRep` encodes, but
neither is proved in Lean.  **So the theorems below do not prove the Markov condition.**  They prove
its arithmetic core; the remaining gap is representation-theoretic, not arithmetic, and that is a
different and more tractable shape than the original statement.  Bean `qou-uer7`.

## What is proved here

At convention D the trace lives on the ≤2-row diagrams, and `μ = twoRow m k` has at most two
removable corners — `(0,m−1)` of content `m−1` (present iff `m > k`) and `(1,k−1)` of content `k−2`
(present iff `k > 0`) — and at most two addable corners of nonzero weight, `(0,m)` of content `m`
and `(1,k)` of content `k−1`; the third, `(2,0)`, has weight zero.  So the identity is two equations:

| | removable corner | statement |
|---|---|---|
| `markov_corner_row0` | `(0,m−1)`, needs `k < m` | `w_{(m+1,k)}·a(1) + w_{(m,k+1)}·a(k−m) = z_D·w_{(m,k)}` |
| `markov_corner_row1` | `(1,k−1)`, corner needs `k > 0` | `w_{(m+1,k)}·a(m−k+2) + w_{(m,k+1)}·a(1) = z_D·w_{(m,k)}` |
| `markov_corner_row1_diag` | as above at `k = m` | one term; `twoRow m (m+1)` is not a partition |

`markov_corner_row1` is stated without `0 < k` because the algebra does not need it — but at `k = 0`
row 1 has no removable corner, so there the identity corresponds to no corner and carries no
Markov content.

Both collapse, against the proved bracket form `schurPrincipal_twoRow`, to elementary geometric-sum
facts: row 0 to `[d+2] − 1 = x·[d+1]` and row 1 to `[d+1] = [d] + x^d`.

## Base ring (§7c)

Generic `[Field K]`, matching `Seminormal.seminormalParam`.  Using the corpus's own definition
rather than re-deriving the coefficient is the point — it ties these statements to the actual
seminormal representation.

LaTeX label: `thm:ocneanu-markov-corner`
-/

namespace QOU.SchurWeyl

variable {K : Type*} [Field K]

open Finset YoungDiagram QOU.QBeta.WenzlWeight QOU.SchurWeyl.Seminormal

variable {m k : ℕ}

/-! ### Over a commutative ring

`q` and `q² + 1` units and the seminormal poles units (`GenericParameter.GenericUnits`);
`z_D = q³·(q²+1)⁻¹` through `Ring.inverse`.  The field statements below are the specialisation. -/

section Ring

variable {R : Type*} [CommRing R]

open GenericParameter (rzpow)

/-- `1 - x` is a unit as soon as `x` has an inverse `y` with `1 - y` a unit. -/
theorem isUnit_one_sub_of_mul_eq_one {x y : R} (hxy : x * y = 1) (h : IsUnit (1 - y)) :
    IsUnit (1 - x) := by
  have e : 1 - x = -(x * (1 - y)) := by linear_combination -hxy
  rw [e]; exact ((IsUnit.of_mul_eq_one (a := x) y hxy).mul h).neg

/-- The pole `1 - q^{-2}` of `a(1)` is a unit when `1 - q²` is. -/
theorem isUnit_one_sub_rzpow_neg_two {q : R} (hq : IsUnit q) (h : IsUnit (1 - q ^ 2)) :
    IsUnit (1 - rzpow q (-2 * 1)) := by
  rw [show (-2 * 1 : ℤ) = -((2 : ℕ) : ℤ) by norm_num, GenericParameter.rzpow_neg_natCast]
  refine isUnit_one_sub_of_mul_eq_one ?_ h
  rw [← mul_pow, Ring.inverse_mul_cancel q hq, one_pow]

theorem markov_corner_row0_ring (q : R) (hq : IsUnit q) (hq21 : IsUnit (q ^ 2 + 1))
    (hgen : ∀ i : ℕ, 0 < i → IsUnit (1 - (q ^ 2) ^ i)) (hk : k < m) :
    ocneanuWeight q (q ^ 3 * Ring.inverse (q ^ 2 + 1)) (twoRow (m + 1) k (by omega))
        * seminormalParam q 1
      + ocneanuWeight q (q ^ 3 * Ring.inverse (q ^ 2 + 1)) (twoRow m (k + 1) (by omega))
        * seminormalParam q ((k : ℤ) - (m : ℤ))
      = (q ^ 3 * Ring.inverse (q ^ 2 + 1))
          * ocneanuWeight q (q ^ 3 * Ring.inverse (q ^ 2 + 1)) (twoRow m k hk.le) := by
  set d := m - k with hdd
  have hcast : (k : ℤ) - (m : ℤ) = -((d : ℕ) : ℤ) := by simp [hdd]; omega
  rw [ocneanuWeight_conventionD_eq_schurPrincipal_ring q hq hq21,
    ocneanuWeight_conventionD_eq_schurPrincipal_ring q hq hq21,
    ocneanuWeight_conventionD_eq_schurPrincipal_ring q hq hq21,
    schurPrincipal_twoRow_ring (q ^ 2) hgen (by omega : k ≤ m + 1),
    schurPrincipal_twoRow_ring (q ^ 2) hgen (by omega : k + 1 ≤ m),
    schurPrincipal_twoRow_ring (q ^ 2) hgen hk.le,
    card_twoRow, card_twoRow, card_twoRow,
    seminormalParam_one_of_isUnit q hq
      (isUnit_one_sub_rzpow_neg_two hq (by simpa using hgen 1 one_pos)), hcast, seminormalParam,
    show (-2 : ℤ) * -((d : ℕ) : ℤ) = ((2 * d : ℕ) : ℤ) by push_cast; ring,
    GenericParameter.rzpow_natCast, pow_mul,
    show m + 1 - k + 1 = d + 2 by omega, show m - (k + 1) + 1 = d by omega,
    show m - k + 1 = d + 1 by omega,
    show m + 1 + k = (m + k) + 1 by omega, show m + (k + 1) = (m + k) + 1 by omega]
  simp only [← Ring.inverse_pow]
  have hS : (∑ i ∈ range d, (q ^ 2 : R) ^ i) * (1 - q ^ 2) = 1 - (q ^ 2) ^ d :=
    geom_oneSub (q ^ 2) d
  have hM : (q ^ 2 : R) * (∑ i ∈ range (d + 1), (q ^ 2) ^ i) + 1
      = ∑ i ∈ range (d + 2), (q ^ 2) ^ i := mul_geom_succ (q ^ 2) (d + 1)
  have eq := Ring.mul_inverse_cancel q hq
  have e1 := Ring.mul_inverse_cancel _ hq21
  have eu := Ring.mul_inverse_cancel _ (hgen d (by omega))
  rw [pow_succ (Ring.inverse (q ^ 2 + 1))]
  rw [pow_succ (q ^ 2) k]
  generalize (∑ i ∈ range d, (q ^ 2 : R) ^ i) = S0 at *
  generalize (∑ i ∈ range (d + 1), (q ^ 2 : R) ^ i) = S1 at *
  generalize (∑ i ∈ range (d + 2), (q ^ 2 : R) ^ i) = S2 at *
  generalize ((q ^ 2 : R) ^ d) = X at *
  generalize ((q ^ 2 : R) ^ k) = Y at *
  generalize (Ring.inverse (q ^ 2 + 1) ^ (m + k)) = P at *
  clear hcast hdd hgen hq hq21
  · linear_combination (q*Y*P*Ring.inverse (q ^ 2
      + 1)*(q^2*S1 - q^2*S0*Ring.inverse (1 - X) - S2)) * eq
      + (q^2*Y*P*Ring.inverse q*Ring.inverse (q ^ 2
      + 1)*(q^2*S1 - S2)*(X*Ring.inverse (1 - X) - Ring.inverse (1 - X) + 1)) * e1
      + (q^2*Y*P*Ring.inverse q*Ring.inverse (q ^ 2 + 1)*Ring.inverse (1 - X)*(X - 1)) * hM
      + (q^2*Y*P*Ring.inverse q*Ring.inverse (q ^ 2 + 1)^2*(q^2 + 1)*(q^2*S1 - S2)) * eu
      + (-q^2*Y*P*Ring.inverse q*Ring.inverse (q ^ 2 + 1)*Ring.inverse (1 - X)) * hS

theorem markov_corner_row1_ring (q : R) (hq : IsUnit q) (hq21 : IsUnit (q ^ 2 + 1))
    (hgen : ∀ i : ℕ, 0 < i → IsUnit (1 - (q ^ 2) ^ i)) (hk : k < m) :
    ocneanuWeight q (q ^ 3 * Ring.inverse (q ^ 2 + 1)) (twoRow (m + 1) k (by omega))
        * seminormalParam q ((m : ℤ) - (k : ℤ) + 2)
      + ocneanuWeight q (q ^ 3 * Ring.inverse (q ^ 2 + 1)) (twoRow m (k + 1) (by omega))
        * seminormalParam q 1
      = (q ^ 3 * Ring.inverse (q ^ 2 + 1))
          * ocneanuWeight q (q ^ 3 * Ring.inverse (q ^ 2 + 1)) (twoRow m k hk.le) := by
  set d := m - k with hdd
  have hcast : (m : ℤ) - (k : ℤ) + 2 = ((d + 2 : ℕ) : ℤ) := by simp [hdd]; omega
  rw [ocneanuWeight_conventionD_eq_schurPrincipal_ring q hq hq21,
    ocneanuWeight_conventionD_eq_schurPrincipal_ring q hq hq21,
    ocneanuWeight_conventionD_eq_schurPrincipal_ring q hq hq21,
    schurPrincipal_twoRow_ring (q ^ 2) hgen (by omega : k ≤ m + 1),
    schurPrincipal_twoRow_ring (q ^ 2) hgen (by omega : k + 1 ≤ m),
    schurPrincipal_twoRow_ring (q ^ 2) hgen hk.le,
    card_twoRow, card_twoRow, card_twoRow,
    seminormalParam_one_of_isUnit q hq
      (isUnit_one_sub_rzpow_neg_two hq (by simpa using hgen 1 one_pos)), hcast, seminormalParam,
    show (-2 : ℤ) * ((d + 2 : ℕ) : ℤ) = -((2 * (d + 2) : ℕ) : ℤ) by push_cast; ring,
    GenericParameter.rzpow_neg_natCast, pow_mul,
    show m + 1 - k + 1 = d + 2 by omega, show m - (k + 1) + 1 = d by omega,
    show m - k + 1 = d + 1 by omega,
    show m + 1 + k = (m + k) + 1 by omega, show m + (k + 1) = (m + k) + 1 by omega]
  simp only [← Ring.inverse_pow]
  have hA : (∑ i ∈ range (d + 2), (q ^ 2 : R) ^ i) * (1 - q ^ 2) = 1 - (q ^ 2) ^ (d + 2) :=
    geom_oneSub (q ^ 2) (d + 2)
  have hC : (∑ i ∈ range (d + 1), (q ^ 2 : R) ^ i)
      = (∑ i ∈ range d, (q ^ 2 : R) ^ i) + (q ^ 2) ^ d := Finset.sum_range_succ _ _
  have hX2 : (q ^ 2 : R) ^ (d + 2) = (q ^ 2) ^ d * q ^ 4 := by ring
  have eq := Ring.mul_inverse_cancel q hq
  have e1 := Ring.mul_inverse_cancel _ hq21
  have hiu : IsUnit (1 - (Ring.inverse q ^ 2) ^ (d + 2)) := by
    refine isUnit_one_sub_of_mul_eq_one (y := (q ^ 2) ^ (d + 2)) ?_ (hgen (d + 2) (by omega))
    rw [← mul_pow, ← mul_pow, Ring.inverse_mul_cancel q hq, one_pow, one_pow]
  have eu := Ring.mul_inverse_cancel _ hiu
  rw [pow_succ (Ring.inverse (q ^ 2 + 1))]
  have hWX : (Ring.inverse q ^ 2) ^ (d + 2) * (q ^ 2) ^ (d + 2) = 1 := by
    rw [← mul_pow, ← mul_pow, Ring.inverse_mul_cancel q hq, one_pow, one_pow]
  rw [hX2] at hA hWX
  rw [pow_succ (q ^ 2) k]
  generalize (∑ i ∈ range d, (q ^ 2 : R) ^ i) = S0 at *
  generalize (∑ i ∈ range (d + 1), (q ^ 2 : R) ^ i) = S1 at *
  generalize (∑ i ∈ range (d + 2), (q ^ 2 : R) ^ i) = S2 at *
  generalize ((q ^ 2 : R) ^ d) = X at *
  generalize ((q ^ 2 : R) ^ k) = Y at *
  generalize ((Ring.inverse q ^ 2) ^ (d + 2)) = W at *
  generalize (Ring.inverse (q ^ 2 + 1) ^ (m + k)) = P at *
  clear hcast hdd hgen hq hq21 hiu hX2
  · linear_combination (q*P*Y*Ring.inverse (q ^ 2 + 1)*(q^2*X - S2*Ring.inverse (1 - W))) * eq
      + (q^4*P*X*Y*Ring.inverse q*Ring.inverse (q ^ 2
      + 1)*(W*Ring.inverse (1 - W) - Ring.inverse (1 - W) + 1)) * e1
      + (-q^3*P*Y*Ring.inverse (q ^ 2 + 1)) * hC + (-P*Y*Ring.inverse q*Ring.inverse (q ^ 2
      + 1)*Ring.inverse (1 - W)) * hA + (q^4*P*X*Y*Ring.inverse q*Ring.inverse (q ^ 2 + 1)^2*(q^2
      + 1)) * eu + (P*Y*Ring.inverse q*Ring.inverse (q ^ 2 + 1)*Ring.inverse (1 - W)) * hWX

theorem markov_corner_row1_diag_ring (q : R) (hq : IsUnit q) (hq21 : IsUnit (q ^ 2 + 1))
    (hgen : ∀ i : ℕ, 0 < i → IsUnit (1 - (q ^ 2) ^ i)) (m : ℕ) :
    ocneanuWeight q (q ^ 3 * Ring.inverse (q ^ 2 + 1)) (twoRow (m + 1) m (by omega))
        * seminormalParam q 2
      = (q ^ 3 * Ring.inverse (q ^ 2 + 1))
          * ocneanuWeight q (q ^ 3 * Ring.inverse (q ^ 2 + 1)) (twoRow m m le_rfl) := by
  rw [ocneanuWeight_conventionD_eq_schurPrincipal_ring q hq hq21,
    ocneanuWeight_conventionD_eq_schurPrincipal_ring q hq hq21,
    schurPrincipal_twoRow_ring (q ^ 2) hgen (by omega : m ≤ m + 1),
    schurPrincipal_twoRow_ring (q ^ 2) hgen (le_refl m),
    card_twoRow, card_twoRow, seminormalParam,
    show (-2 : ℤ) * 2 = -((2 * 2 : ℕ) : ℤ) by norm_num,
    GenericParameter.rzpow_neg_natCast, pow_mul,
    show m + 1 - m + 1 = 2 by omega, show m - m + 1 = 1 by omega,
    show m + 1 + m = (m + m) + 1 by omega]
  simp only [← Ring.inverse_pow]
  have hiu : IsUnit (1 - (Ring.inverse q ^ 2) ^ 2) := by
    refine isUnit_one_sub_of_mul_eq_one (y := (q ^ 2) ^ 2) ?_ (hgen 2 (by omega))
    rw [← mul_pow, ← mul_pow, Ring.inverse_mul_cancel q hq, one_pow, one_pow]
  have eq := Ring.mul_inverse_cancel q hq
  have e1 := Ring.mul_inverse_cancel _ hq21
  have eu := Ring.mul_inverse_cancel _ hiu
  rw [pow_succ (Ring.inverse (q ^ 2 + 1))]
  norm_num [Finset.sum_range_succ]
  generalize ((q ^ 2 : R) ^ m) = Y at *
  generalize (Ring.inverse (q ^ 2 + 1) ^ (m + m)) = P at *
  clear hgen hq hq21 hiu
  · linear_combination (Y*P*Ring.inverse (q ^ 2
      + 1)*(q^3*Ring.inverse q^4*Ring.inverse (1 - (Ring.inverse q ^ 2) ^ 2)
      - q^3*Ring.inverse (1 - (Ring.inverse q ^ 2) ^ 2) + q^3
      + q^2*Ring.inverse q^3*Ring.inverse (1 - (Ring.inverse q ^ 2) ^ 2)
      + q*Ring.inverse q^2*Ring.inverse (1 - (Ring.inverse q ^ 2) ^ 2) - q*Ring.inverse (1
      - (Ring.inverse q ^ 2) ^ 2)
      + Ring.inverse q*Ring.inverse (1 - (Ring.inverse q ^ 2) ^ 2))) * eq
      + (q^4*Y*P*Ring.inverse q*Ring.inverse (q ^ 2
      + 1)*(Ring.inverse q^4*Ring.inverse (1 - (Ring.inverse q ^ 2) ^ 2) - Ring.inverse (1
      - (Ring.inverse q ^ 2) ^ 2) + 1)) * e1 + (q^4*Y*P*Ring.inverse q*Ring.inverse (q ^ 2
      + 1)^2*(q^2 + 1)) * eu

end Ring


theorem seminormalParam_neg_nat (q : K) (d : ℕ) :
    seminormalParam q (-(d : ℤ)) = (q - q⁻¹) / (1 - q ^ (2 * d)) := by
  rw [seminormalParam_eq_div]
  congr 2
  rw [show (-2 : ℤ) * (-(d : ℤ)) = ((2 * d : ℕ) : ℤ) by push_cast; ring, zpow_natCast]

theorem seminormalParam_pos_nat (q : K) (d : ℕ) :
    seminormalParam q ((d : ℤ)) = (q - q⁻¹) / (1 - (q ^ (2 * d))⁻¹) := by
  rw [seminormalParam_eq_div]
  congr 2
  rw [show (-2 : ℤ) * (d : ℤ) = -((2 * d : ℕ) : ℤ) by push_cast; ring, zpow_neg, zpow_natCast]


theorem markov_corner_row0 (q : K) (hq : q ≠ 0) (hq21 : q ^ 2 + 1 ≠ 0)
    (hgen : ∀ i : ℕ, 0 < i → (q ^ 2 : K) ^ i ≠ 1) (hk : k < m) :
    ocneanuWeight q (q ^ 3 / (q ^ 2 + 1)) (twoRow (m + 1) k (by omega))
        * seminormalParam q 1
      + ocneanuWeight q (q ^ 3 / (q ^ 2 + 1)) (twoRow m (k + 1) (by omega))
        * seminormalParam q ((k : ℤ) - (m : ℤ))
      = (q ^ 3 / (q ^ 2 + 1)) * ocneanuWeight q (q ^ 3 / (q ^ 2 + 1)) (twoRow m k hk.le) := by
  have h := markov_corner_row0_ring q (isUnit_iff_ne_zero.mpr hq) (isUnit_iff_ne_zero.mpr hq21)
    (fun i hi => isUnit_iff_ne_zero.mpr (sub_ne_zero.mpr (hgen i hi).symm)) hk
  simpa only [Ring.inverse_eq_inv, ← div_eq_mul_inv] using h

theorem seminormalParam_pos_nat' (q : K) (hq : q ≠ 0) (j : ℕ) (hj : (q : K) ^ (2 * j) ≠ 1) :
    seminormalParam q ((j : ℤ)) = (q ^ 2 - 1) * q ^ (2 * j) / (q * (q ^ (2 * j) - 1)) := by
  have hz : (q : K) ^ (2 * j) ≠ 0 := pow_ne_zero _ hq
  have hz1 : (q : K) ^ (2 * j) - 1 ≠ 0 := sub_ne_zero_of_ne hj
  have e := mul_inv_cancel₀ hq
  have ez := mul_inv_cancel₀ hz
  have h1 : 1 - ((q : K) ^ (2 * j))⁻¹ ≠ 0 := fun h => hz1 (by linear_combination q ^ (2 * j) * h + ez)
  rw [seminormalParam_pos_nat q j, div_eq_div_iff h1 (mul_ne_zero hq hz1)]
  linear_combination (-(q ^ (2 * j) - 1)) * e + (q ^ 2 - 1) * ez

theorem markov_corner_row1 (q : K) (hq : q ≠ 0) (hq21 : q ^ 2 + 1 ≠ 0)
    (hgen : ∀ i : ℕ, 0 < i → (q ^ 2 : K) ^ i ≠ 1) (hk : k < m) :
    ocneanuWeight q (q ^ 3 / (q ^ 2 + 1)) (twoRow (m + 1) k (by omega))
        * seminormalParam q ((m : ℤ) - (k : ℤ) + 2)
      + ocneanuWeight q (q ^ 3 / (q ^ 2 + 1)) (twoRow m (k + 1) (by omega))
        * seminormalParam q 1
      = (q ^ 3 / (q ^ 2 + 1)) * ocneanuWeight q (q ^ 3 / (q ^ 2 + 1)) (twoRow m k hk.le) := by
  have h := markov_corner_row1_ring q (isUnit_iff_ne_zero.mpr hq) (isUnit_iff_ne_zero.mpr hq21)
    (fun i hi => isUnit_iff_ne_zero.mpr (sub_ne_zero.mpr (hgen i hi).symm)) hk
  simpa only [Ring.inverse_eq_inv, ← div_eq_mul_inv] using h

theorem markov_corner_row1_diag (q : K) (hq : q ≠ 0) (hq21 : q ^ 2 + 1 ≠ 0)
    (hgen : ∀ i : ℕ, 0 < i → (q ^ 2 : K) ^ i ≠ 1) (m : ℕ) :
    ocneanuWeight q (q ^ 3 / (q ^ 2 + 1)) (twoRow (m + 1) m (by omega))
        * seminormalParam q 2
      = (q ^ 3 / (q ^ 2 + 1)) * ocneanuWeight q (q ^ 3 / (q ^ 2 + 1)) (twoRow m m le_rfl) := by
  have h := markov_corner_row1_diag_ring q (isUnit_iff_ne_zero.mpr hq) (isUnit_iff_ne_zero.mpr hq21)
    (fun i hi => isUnit_iff_ne_zero.mpr (sub_ne_zero.mpr (hgen i hi).symm)) m
  simpa only [Ring.inverse_eq_inv, ← div_eq_mul_inv] using h

end QOU.SchurWeyl
