import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# `QOU.Nuclear.WignerContentOrdering` — Wigner's spatial-symmetry ordering as a content-sum inequality

Gap G5 (`T = |T_z|` across the p-shell) rests on Wigner's ordering: the most symmetric spatial Young
diagram `f` lies lowest.  The 0p-shell probe
(`computations/probes/wigner_ordering`, issue #11221) shows that for a pair force diagonal in the
pair orbital angular momentum, in the SU(4) limit,

`H = −w [α n(n−1)/2 + β Σ_{i<j} P^r_ij + (γ/2)(L² − 2n)]`,

and `Σ_{i<j} P^r_ij` acts on spatial symmetry `f` as the content sum `Σ_{b ∈ f} (col b − row b)`
(Frobenius; Jucys–Murphy).  So the ordering reduces to an inequality about contents.

## What is proved (no `sorry`, no measured input)

1. `pair_decomposition`: any three pair-`L` weights `(c₀, c₁, c₂)` are `α + β P + γ l·l` with
   `P = (1, −1, 1)` and `l·l = (−2, −1, 1)` on `L = 0, 1, 2`; `α, β, γ` explicit.
2. `energy_lt_boxMove`: for ANY strictly increasing box weight `w : ℤ → R`, moving one box from
   row `j` to a higher row `i < j` with `f j ≤ f i` (an elementary dominance step) strictly
   increases `Σ_b w(content b)`.  Instances:
   * `contentSum_lt_boxMove` (`w = id`): the Majorana/class-sum eigenvalue, Wigner's case.
   * `heckeJM_lt_boxMove` (`w c = q^(2c)`, `1 < q`): the sum of multiplicative Jucys–Murphy
     elements of the Hecke algebra, so the ordering survives the `q`-deformation for `q > 1`.
3. `energy_lt_of_threshold`: with attractive scale `w > 0`, `β > 0`, `γ ≤ 0`, a diagram with larger
   content is lower whenever `β Δc > (−γ/2) Δ[L(L+1)]`.  The probe finds the threshold
   `−γ/β < 5` over the whole 0p shell; the contact force has `−γ/β = 1/2`.

## What is NOT proved here

* That `Σ P^r` acts as the content sum (classical; checked in the probe for every `n ≤ 12`).
* That the model's pair force has a spatial contact form in a 0p shell: that is the reading of
  #11188, and stays a Reading.
* Any ordering outside the 0p shell.  Lieb–Mattis (1962) proves the full dominance ordering only in
  one dimension; in three dimensions only "the fully symmetric state is the absolute ground state".
-/

namespace QOU.Nuclear.WignerContentOrdering

open Finset

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/- Division is `Ring.inverse` by units, and the Hecke parameter is a unit `q : Rˣ` (§7c base-ring
restatement; over a field these are the original statements). -/
local notation "inv" => Ring.inverse

/-! ### 1. Pair-space decomposition -/

/-- Any pair weights `(c₀, c₁, c₂)` on `L = 0, 1, 2` decompose as `α·1 + β·P^r + γ·(l·l)`. -/
theorem pair_decomposition (h3 : IsUnit (3 : R)) (h4 : IsUnit (4 : R)) (c₀ c₁ c₂ : R) :
    let γ := (c₂ - c₀) * inv 3
    let β := (c₀ + c₂ - 2 * c₁ - γ) * inv 4
    let α := c₀ - β + 2 * γ
    (α + β - 2 * γ = c₀) ∧ (α - β - γ = c₁) ∧ (α + β + γ = c₂) := by
  have e3 := Ring.mul_inverse_cancel _ h3
  have e4 := Ring.mul_inverse_cancel _ h4
  intro γ β α
  refine ⟨?_, ?_, ?_⟩
  all_goals simp only [α, β, γ]
  · ring
  · linear_combination (-4*c₀*Ring.inverse 3*Ring.inverse 4 + c₀*Ring.inverse 3
      + 2*c₀*Ring.inverse 4 - c₀ + 4*c₂*Ring.inverse 3*Ring.inverse 4 - c₂*Ring.inverse 3
      + 2*c₂*Ring.inverse 4 - 4*c₁*Ring.inverse 4 + c₁) * e3
      + (3*Ring.inverse 3*(c₀*Ring.inverse 3 - c₀ - c₂*Ring.inverse 3 + c₁)) * e4
  · linear_combination (-c₀ + c₂) * e3

/-- The contact force `(1, 0, 2/5)` has `β = 2/5`, `γ = −1/5`, so `−γ/β = 1/2`. -/
theorem contact_coeffs (h3 : IsUnit (3 : R)) (h4 : IsUnit (4 : R)) (h5 : IsUnit (5 : R)) :
    ((2 : R) * inv 5 - 1) * inv 3 = -1 * inv 5 ∧
      ((1 : R) + 2 * inv 5 - 2 * 0 - (-1 * inv 5)) * inv 4 = 2 * inv 5 := by
  have e3 := Ring.mul_inverse_cancel _ h3
  have e4 := Ring.mul_inverse_cancel _ h4
  have e5 := Ring.mul_inverse_cancel _ h5
  constructor
  · linear_combination (-5*Ring.inverse 3*Ring.inverse 5 + Ring.inverse 3 - Ring.inverse 5) * e3
      + (3*Ring.inverse 3^2) * e5
  · linear_combination (5*Ring.inverse 4*Ring.inverse 5 - Ring.inverse 4 + 2*Ring.inverse 5) * e4
      + (-4*Ring.inverse 4^2) * e5

/-! ### 2. Content sums and the elementary dominance step -/

/-- Weight of row `r` of length `len`: `Σ_{col < len} w(col − r)`. -/
def rowW (w : ℤ → R) (r len : ℕ) : R := ∑ col ∈ range len, w ((col : ℤ) - r)

/-- Weight of a diagram with row lengths `f 0, f 1, …, f (k−1)`. -/
def energy (w : ℤ → R) (f : ℕ → ℕ) (k : ℕ) : R := ∑ r ∈ range k, rowW w r (f r)

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem rowW_succ (w : ℤ → R) (r len : ℕ) :
    rowW w r (len + 1) = rowW w r len + w ((len : ℤ) - r) := by
  simp [rowW, sum_range_succ]

/-- Move one box from the end of row `j` to the end of row `i`. -/
def boxMove (f : ℕ → ℕ) (i j : ℕ) : ℕ → ℕ :=
  fun r => if r = i then f i + 1 else if r = j then f j - 1 else f r

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- Exact change of the weight under a box move. -/
theorem energy_boxMove (w : ℤ → R) (f : ℕ → ℕ) {i j k : ℕ} (hij : i < j) (hjk : j < k)
    (hj : 1 ≤ f j) :
    energy w (boxMove f i j) k
      = energy w f k + w ((f i : ℤ) - i) - w ((f j : ℤ) - 1 - j) := by
  have hik : i < k := lt_trans hij hjk
  have key : ∀ r, rowW w r (boxMove f i j r)
      = rowW w r (f r) + (if r = i then w ((f i : ℤ) - i) else 0)
          - (if r = j then w ((f j : ℤ) - 1 - j) else 0) := by
    intro r
    by_cases hri : r = i
    · subst hri
      have hrj : r ≠ j := ne_of_lt hij
      simp [boxMove, rowW_succ, hrj]
    · by_cases hrj : r = j
      · subst hrj
        obtain ⟨m, hm⟩ : ∃ m, f r = m + 1 := ⟨f r - 1, by omega⟩
        have hcast : ((m + 1 : ℕ) : ℤ) - 1 - r = (m : ℤ) - r := by push_cast; ring
        simp only [boxMove, hri, if_false, if_true, hm, Nat.add_sub_cancel, rowW_succ, hcast]
        ring
      · simp [boxMove, hri, hrj]
  unfold energy
  rw [sum_congr rfl (fun r _ => key r), sum_sub_distrib, sum_add_distrib,
    sum_ite_eq' (range k) i, sum_ite_eq' (range k) j]
  simp [mem_range.mpr hik, mem_range.mpr hjk]

/-- **Elementary dominance step.**  For any strictly increasing box weight, moving a box from row
`j` up to row `i < j` with `f j ≤ f i` strictly increases the weight: the box lands at a strictly
larger content (`f i − i > f j − 1 − j`). -/
theorem energy_lt_boxMove (w : ℤ → R) (hw : StrictMono w) (f : ℕ → ℕ) {i j k : ℕ}
    (hij : i < j) (hjk : j < k) (hj : 1 ≤ f j) (hfij : f j ≤ f i) :
    energy w f k < energy w (boxMove f i j) k := by
  rw [energy_boxMove w f hij hjk hj]
  have hc : (f j : ℤ) - 1 - j < (f i : ℤ) - i := by omega
  have := hw hc
  linarith

/-- Wigner's case: the content sum (eigenvalue of `Σ_{i<j} (i j)` on `S^f`) strictly increases
along an elementary dominance step. -/
theorem contentSum_lt_boxMove (f : ℕ → ℕ) {i j k : ℕ}
    (hij : i < j) (hjk : j < k) (hj : 1 ≤ f j) (hfij : f j ≤ f i) :
    energy (fun c : ℤ => (c : R)) f k < energy (fun c : ℤ => (c : R)) (boxMove f i j) k :=
  energy_lt_boxMove _ Int.cast_strictMono f hij hjk hj hfij

/-- Hecke case: `w c = q^(2c)` (eigenvalue of the multiplicative Jucys–Murphy element on a box of
content `c`), `1 < q`, for a unit `q : Rˣ`.  The ordering survives the deformation. -/
theorem unit_zpow_pos (q : Rˣ) (hq : 0 < (q : R)) (n : ℤ) : 0 < ((q ^ n : Rˣ) : R) := by
  rcases n with m | m
  · rw [Int.ofNat_eq_coe, zpow_natCast, Units.val_pow_eq_pow_val]; exact pow_pos hq m
  · rw [zpow_negSucc]
    have h1 : ((q ^ (m + 1) : Rˣ) : R) * (((q ^ (m + 1))⁻¹ : Rˣ) : R) = 1 := Units.mul_inv _
    rw [Units.val_pow_eq_pow_val] at h1
    exact pos_of_mul_pos_right (by rw [h1]; exact one_pos) (pow_pos hq _).le

theorem heckeJM_lt_boxMove (q : Rˣ) (hq : 1 < (q : R)) (f : ℕ → ℕ) {i j k : ℕ}
    (hij : i < j) (hjk : j < k) (hj : 1 ≤ f j) (hfij : f j ≤ f i) :
    energy (fun c : ℤ => ((q ^ (2 * c) : Rˣ) : R)) f k <
      energy (fun c : ℤ => ((q ^ (2 * c) : Rˣ) : R)) (boxMove f i j) k := by
  apply energy_lt_boxMove _ _ f hij hjk hj hfij
  intro a b hab
  obtain ⟨n, hn⟩ : ∃ n : ℕ, 2 * (b - a) = (n : ℤ) + 1 := ⟨(2 * (b - a) - 1).toNat, by omega⟩
  have e : q ^ (2 * b) = q ^ (2 * a) * q ^ ((n : ℤ) + 1) := by
    rw [← zpow_add, ← hn]; ring_nf
  have hn1 : ((n : ℤ) + 1) = ((n + 1 : ℕ) : ℤ) := by push_cast; ring
  show ((q ^ (2 * a) : Rˣ) : R) < ((q ^ (2 * b) : Rˣ) : R)
  rw [e, hn1, zpow_natCast, Units.val_mul, Units.val_pow_eq_pow_val]
  have h1 : 1 < (q : R) ^ (n + 1) := one_lt_pow₀ hq (by omega)
  have hp := unit_zpow_pos q (by linarith) (2 * a)
  nlinarith

/-! ### 3. The `L` term threshold -/

/-- With attractive scale `w > 0`, `β > 0` and `γ ≤ 0`, the energy
`E(c, Λ) = −w (β c + (γ/2) Λ)` (`Λ = L(L+1)`) is lower for the diagram with larger content
whenever `β (c₁ − c₂) > (−γ/2)(Λ₁ − Λ₂)` (`/2` is `Ring.inverse 2`). -/
theorem energy_lt_of_threshold (w β γ c₁ c₂ Λ₁ Λ₂ : R) (hw : 0 < w)
    (hthr : (-γ * inv 2) * (Λ₁ - Λ₂) < β * (c₁ - c₂)) :
    -w * (β * c₁ + γ * inv 2 * Λ₁) < -w * (β * c₂ + γ * inv 2 * Λ₂) := by
  have h : 0 < β * (c₁ - c₂) - (-γ * inv 2) * (Λ₁ - Λ₂) := by linarith
  nlinarith [mul_pos hw h]

end QOU.Nuclear.WignerContentOrdering
