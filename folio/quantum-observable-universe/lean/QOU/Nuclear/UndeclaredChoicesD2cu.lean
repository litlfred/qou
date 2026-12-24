import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Order.Floor.Ring
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.IntervalCases

/-!
# Undeclared choices of the derivations (bean `qou-d2cu`)

Audit: `docs/audits/2026-12-07-qou-d2cu-undeclared-choices.md`. No measured value, no `sorry`,
no new axiom. Scope (a): these results locate choices; they do not wire anything.

## §1 The Reeb lift and the spin-orbit weight (items 2 and 3)

With the Reeb lift written `m • L` for an orbital lift `L`, the kinetic-normalised square of the
corpus operator `q⁻¹∇ + ℏ_q m L` has coefficient `(q - 1)·m` on `{∇, L}`
(`kinetic_sq_lift`). So the weight `w` of N43(a), `C = -(q - 1)·w`, **is** the lift multiplier:
orbital `m = 1` (production), Levi-Civita `m = ½` (the N43 premise, at `q = 1`), Kosmann `m = 0`.
At `q ≠ 1` the `q`-Levi-Civita value `m = 1/(1 + q²)` of PR #13051 (§9 L2, cited) differs from `½`
by `-(q - 1)²(q + 1)m/2` (`twice_w_qLC_sub`), and neither `½` nor `1/(1 + q²)` gives a bar-odd
coupling (`bar_sum_half`, `bar_qLC`). On an even spinor module the cross term vanishes for every
`m` (`cross_vanishes_of_anticomm`); with the `q`-chirality of PR #13051 it is a multiple of `∇`
(`cross_of_qchirality`).

## §2 Cell locality fixes the strong cutoff at second neighbours (item 4)

`D₃ = {x ∈ ℤ³ : x₁ + x₂ + x₃ even}` with nearest-neighbour squared distance `2`. Its covering
radius squared is at most `1` (`fcc_covering`). Two lattice points on a common empty sphere (the
two ends of an edge of a Delaunay cell) are therefore at squared distance at most `4`
(`empty_sphere_pair_le_four`), so third neighbours (squared distance `6`) share no cell
(`third_neighbours_share_no_cell`), while second neighbours do: they are opposite vertices of the
octahedron about the deep hole `(1, 0, 0)` (`second_neighbours_on_empty_sphere`).

## §3 The A₃ count given rank two (item 1)

For the internal space `V ⊗ V` of rank `n²`, the root system of `sl(V ⊗ V)` has rank `n² - 1` and
`n²(n² - 1)` roots. Both equal the FCC values (`3`, `12`) exactly when `n = 2`
(`sl_tensor_rank_three_iff`, `sl_tensor_roots_twelve_iff`). A count, not a derivation: it does not
say that positions are roots.
-/

set_option autoImplicit false

namespace QOU.Nuclear.UndeclaredChoicesD2cu

/-! ## §1 The Reeb lift and the spin-orbit weight -/

section Lift

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- The corpus operator with Reeb lift `m • L`: `q⁻¹ ∇ + ℏ_q m L`, `ℏ_q = 1 - q⁻¹`. -/
def corpusLift (qi m : R) (N L : A) : A := qi • N + ((1 - qi) * m) • L

/-- **Kinetic-normalised square with lift multiplier `m`.** The cross coefficient is `(q - 1)·m`:
linear in the lift, so the N43(a) weight `w` in `C = -(q - 1)·w` is the lift multiplier. At
`m = 1` this is `FramingSpinOrbitDiracScale.kinetic_normalized_dirac_sq_expansion`. -/
theorem kinetic_sq_lift (q qi m : R) (hq : q * qi = 1) (N L : A) :
    (q * q) • (corpusLift qi m N L * corpusLift qi m N L) =
      N * N + ((q - 1) * m) • (N * L + L * N) + ((q - 1) ^ 2 * m ^ 2) • (L * L) := by
  unfold corpusLift
  simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, smul_smul, smul_add]
  match_scalars
  · linear_combination (q * qi + 1) * hq
  · linear_combination (q * (1 - qi) * m - m) * hq
  · linear_combination (q * (1 - qi) * m - m) * hq
  · linear_combination (-(q * (1 - qi) + q - 1) * m ^ 2) * hq

/-- The spin-orbit coefficient `C(m) = -(q - 1)·m` of the lift with multiplier `m`. -/
def soCoeff (q m : R) : R := -((q - 1) * m)

/-- Orbital lift (`m = 1`): the production coefficient `C = -(q - 1)`. -/
theorem soCoeff_orbital (q : R) : soCoeff q 1 = -(q - 1) := by
  unfold soCoeff; ring

/-- Kosmann lift (`m = 0`): no spin-orbit term. -/
theorem soCoeff_kosmann (q : R) : soCoeff q 0 = 0 := by
  unfold soCoeff; ring

/-- Levi-Civita lift at `q = 1` (`2m = 1`): twice its coefficient is the orbital one. So it is the
N43(a) premise `-(q - 1)/2`, and production is twice the premise. -/
theorem twice_soCoeff_levi_civita (q h : R) (hh : 2 * h = 1) :
    2 * soCoeff q h = soCoeff q 1 := by
  unfold soCoeff; linear_combination (-(q - 1)) * hh

/-- **The `q`-Levi-Civita value misses `½` at second order.** With `m (1 + q²) = 1`
(PR #13051 §9 L2, cited), `2 (q - 1) m - (q - 1) = -(q - 1)² (q + 1) m`. -/
theorem twice_w_qLC_sub (q m : R) (hm : m * (1 + q * q) = 1) :
    2 * ((q - 1) * m) - (q - 1) = -((q - 1) ^ 2 * (q + 1) * m) := by
  linear_combination (q - 1) * hm

/-- Over a domain, the `q`-Levi-Civita weight is `½` only at `q = ±1`. -/
theorem qLC_ne_half {K : Type*} [CommRing K] [IsDomain K] (q m : K) (hm : m * (1 + q * q) = 1)
    (h1 : q - 1 ≠ 0) (h2 : q + 1 ≠ 0) :
    2 * ((q - 1) * m) ≠ q - 1 := by
  intro h
  have hm0 : m ≠ 0 := by
    rintro rfl; simp at hm
  have hsub := twice_w_qLC_sub q m hm
  rw [h, sub_self] at hsub
  have hz : (q - 1) ^ 2 * (q + 1) * m = 0 := by linear_combination hsub
  rcases mul_eq_zero.mp hz with hz1 | hz1
  · rcases mul_eq_zero.mp hz1 with hz2 | hz2
    · exact h1 ((pow_eq_zero_iff (n := 2) (by norm_num)).mp hz2)
    · exact h2 hz2
  · exact hm0 hz1

/-- **Bar parity, premise `κ = (q - 1)/2`.** `2q (κ(q) + κ(q⁻¹)) = (q - 1)²`: not bar-odd. -/
theorem bar_sum_half (q qi h : R) (hq : q * qi = 1) (hh : 2 * h = 1) :
    2 * q * ((q - 1) * h + (qi - 1) * h) = (q - 1) ^ 2 := by
  linear_combination hq + (q * (q + qi - 2)) * hh

/-- **Bar parity, `q`-Levi-Civita `κ = (q - 1)/(1 + q²)`.** `κ(q⁻¹) = -q κ(q)`: not bar-odd. -/
theorem bar_qLC (q qi m mi : R) (hq : q * qi = 1) (hm : m * (1 + q * q) = 1)
    (hmi : mi * (1 + qi * qi) = 1) :
    (qi - 1) * mi = -(q * ((q - 1) * m)) := by
  have hmi' : mi = q * q * m := by
    linear_combination (m * q * q) * hmi + (-mi) * hm + (-(m * mi * (q * qi + 1))) * hq
  linear_combination (qi - 1) * hmi' + (q * m) * hq

/-- **Even spinor module.** If the lift anticommutes with an odd `∇`, the cross term vanishes for
every multiplier: the `l·s` slot of the square is empty (spinor audit S5). -/
theorem cross_vanishes_of_anticomm (q m : R) (N L : A) (h : N * L = -(L * N)) :
    ((q - 1) * m) • (N * L + L * N) = 0 := by
  rw [h, neg_add_cancel, smul_zero]

/-- **`q`-chirality.** If `N L + L N = c • N` (PR #13051 Q2: `c = 1 - q²`), the cross term is a
multiple of `∇`: a first-order term, not an `l·s` operator. -/
theorem cross_of_qchirality (q m c : R) (N L : A) (h : N * L + L * N = c • N) :
    ((q - 1) * m) • (N * L + L * N) = ((q - 1) * m * c) • N := by
  rw [h, smul_smul]

end Lift

/-! ## §2 Cell locality fixes the strong cutoff at second neighbours -/

section Cells

variable {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]

/-- Moving one coordinate to the other neighbouring integer: `(x - a₁)² + 2 (x - a₀)² ≤ 1`
when `|2 (x - a₀)| ≤ 1`. -/
theorem flip_coord (x : F) (a0 : ℤ) (h1 : -1 ≤ 2 * (x - a0)) (h2 : 2 * (x - a0) ≤ 1) :
    ∃ a1 : ℤ, (a1 = a0 + 1 ∨ a1 = a0 - 1) ∧ (x - a1) ^ 2 + 2 * (x - a0) ^ 2 ≤ 1 := by
  by_cases he : 0 ≤ x - a0
  · refine ⟨a0 + 1, Or.inl rfl, ?_⟩
    push_cast
    nlinarith [mul_nonneg he (by linarith : (0 : F) ≤ 1 - 2 * (x - a0))]
  · refine ⟨a0 - 1, Or.inr rfl, ?_⟩
    push_cast
    push_neg at he
    nlinarith [mul_nonneg (by linarith : (0 : F) ≤ -(x - a0))
      (by linarith : (0 : F) ≤ 1 + 2 * (x - a0))]

/-- A coordinate error with `|2e| ≤ 1` has `4e² ≤ 1`. -/
theorem four_sq_le_one (e : F) (h1 : -1 ≤ 2 * e) (h2 : 2 * e ≤ 1) : 4 * e ^ 2 ≤ 1 := by
  nlinarith [mul_nonneg (by linarith : (0 : F) ≤ 1 - 2 * e) (by linarith : (0 : F) ≤ 1 + 2 * e)]

/-- Every element of an ordered ring with a floor is within `½` of an integer, stated without
fractions: `-1 ≤ 2 (x - a) ≤ 1`. -/
theorem exists_near_int [FloorRing F] (x : F) : ∃ a : ℤ, -1 ≤ 2 * (x - a) ∧ 2 * (x - a) ≤ 1 := by
  have hf := Int.floor_le x
  have hl := Int.lt_floor_add_one x
  by_cases h : 2 * (x - ⌊x⌋) ≤ 1
  · exact ⟨⌊x⌋, by linarith, h⟩
  · push_neg at h
    refine ⟨⌊x⌋ + 1, ?_, ?_⟩ <;> push_cast <;> linarith

/-- The odd case of the covering bound, with `x` the coordinate of largest error. -/
theorem cover_of_max (x y z : F) (a0 b0 c0 : ℤ) (h1 : -1 ≤ 2 * (x - a0)) (h2 : 2 * (x - a0) ≤ 1)
    (hodd : Odd (a0 + b0 + c0)) (hy : (y - b0) ^ 2 ≤ (x - a0) ^ 2)
    (hz : (z - c0) ^ 2 ≤ (x - a0) ^ 2) :
    ∃ a b c : ℤ, Even (a + b + c) ∧ (x - a) ^ 2 + (y - b) ^ 2 + (z - c) ^ 2 ≤ 1 := by
  obtain ⟨a1, ha1, hb⟩ := flip_coord x a0 h1 h2
  refine ⟨a1, b0, c0, ?_, by linarith⟩
  rcases ha1 with rfl | rfl
  · have he := hodd.add_one
    rwa [show a0 + 1 + b0 + c0 = a0 + b0 + c0 + 1 by ring]
  · have he := hodd.sub_odd odd_one
    rwa [show a0 - 1 + b0 + c0 = a0 + b0 + c0 - 1 by ring]

/-- **Covering radius of `D₃`.** Every point is within squared distance `1` of an FCC site
(nearest-neighbour squared distance `2`). The deep hole `(1, 0, 0)` attains it. -/
theorem fcc_covering [FloorRing F] (x y z : F) :
    ∃ a b c : ℤ, Even (a + b + c) ∧ (x - a) ^ 2 + (y - b) ^ 2 + (z - c) ^ 2 ≤ 1 := by
  obtain ⟨a0, hx1, hx2⟩ := exists_near_int x
  obtain ⟨b0, hy1, hy2⟩ := exists_near_int y
  obtain ⟨c0, hz1, hz2⟩ := exists_near_int z
  by_cases hev : Even (a0 + b0 + c0)
  · refine ⟨a0, b0, c0, hev, ?_⟩
    nlinarith [four_sq_le_one _ hx1 hx2, four_sq_le_one _ hy1 hy2, four_sq_le_one _ hz1 hz2]
  · have hodd : Odd (a0 + b0 + c0) := Int.not_even_iff_odd.mp hev
    rcases le_total ((y - b0) ^ 2) ((x - a0) ^ 2) with h1 | h1
    · rcases le_total ((z - c0) ^ 2) ((x - a0) ^ 2) with h2 | h2
      · exact cover_of_max x y z a0 b0 c0 hx1 hx2 hodd h1 h2
      · obtain ⟨c, a, b, he, hb⟩ := cover_of_max z x y c0 a0 b0 hz1 hz2
          (by rwa [show c0 + a0 + b0 = a0 + b0 + c0 by ring]) h2 (h1.trans h2)
        exact ⟨a, b, c, by rwa [show a + b + c = c + a + b by ring], by linarith⟩
    · rcases le_total ((z - c0) ^ 2) ((y - b0) ^ 2) with h2 | h2
      · obtain ⟨b, a, c, he, hb⟩ := cover_of_max y x z b0 a0 c0 hy1 hy2
          (by rwa [show b0 + a0 + c0 = a0 + b0 + c0 by ring]) h1 h2
        exact ⟨a, b, c, by rwa [show a + b + c = b + a + c by ring], by linarith⟩
      · obtain ⟨c, a, b, he, hb⟩ := cover_of_max z x y c0 a0 b0 hz1 hz2
          (by rwa [show c0 + a0 + b0 = a0 + b0 + c0 by ring]) (h1.trans h2) h2
        exact ⟨a, b, c, by rwa [show a + b + c = c + a + b by ring], by linarith⟩

/-- **Cell diameter.** Two FCC sites on a common empty sphere (no site strictly inside), which is
what it means for them to share a Delaunay cell, are at squared distance at most `4`. -/
theorem empty_sphere_pair_le_four [FloorRing F] (u1 u2 u3 v1 v2 v3 : ℤ) (c1 c2 c3 r : F)
    (hu : (c1 - u1) ^ 2 + (c2 - u2) ^ 2 + (c3 - u3) ^ 2 = r)
    (hv : (c1 - v1) ^ 2 + (c2 - v2) ^ 2 + (c3 - v3) ^ 2 = r)
    (hempty : ∀ a b c : ℤ, Even (a + b + c) → r ≤ (c1 - a) ^ 2 + (c2 - b) ^ 2 + (c3 - c) ^ 2) :
    ((u1 : F) - v1) ^ 2 + ((u2 : F) - v2) ^ 2 + ((u3 : F) - v3) ^ 2 ≤ 4 := by
  obtain ⟨a, b, c, he, hcov⟩ := fcc_covering c1 c2 c3
  have hr : r ≤ 1 := (hempty a b c he).trans hcov
  nlinarith [sq_nonneg ((c1 - u1) + (c1 - v1)), sq_nonneg ((c2 - u2) + (c2 - v2)),
    sq_nonneg ((c3 - u3) + (c3 - v3))]

/-- **Third neighbours share no cell.** Squared distance `6` exceeds the cell-diameter bound. -/
theorem third_neighbours_share_no_cell [FloorRing F] (u1 u2 u3 v1 v2 v3 : ℤ) (c1 c2 c3 r : F)
    (hd : (u1 - v1) ^ 2 + (u2 - v2) ^ 2 + (u3 - v3) ^ 2 = 6)
    (hu : (c1 - u1) ^ 2 + (c2 - u2) ^ 2 + (c3 - u3) ^ 2 = r)
    (hv : (c1 - v1) ^ 2 + (c2 - v2) ^ 2 + (c3 - v3) ^ 2 = r)
    (hempty : ∀ a b c : ℤ, Even (a + b + c) → r ≤ (c1 - a) ^ 2 + (c2 - b) ^ 2 + (c3 - c) ^ 2) :
    False := by
  have h4 := empty_sphere_pair_le_four u1 u2 u3 v1 v2 v3 c1 c2 c3 r hu hv hempty
  have h6 : ((u1 : F) - v1) ^ 2 + ((u2 : F) - v2) ^ 2 + ((u3 : F) - v3) ^ 2 = 6 := by
    exact_mod_cast hd
  linarith

/-- The open ball of squared radius `1` about the deep hole `(1, 0, 0)` holds no FCC site. -/
theorem deep_hole_empty (a b c : ℤ) (he : Even (a + b + c)) :
    (1 : ℤ) ≤ (1 - a) ^ 2 + (0 - b) ^ 2 + (0 - c) ^ 2 := by
  by_contra hlt
  push_neg at hlt
  have ha : (1 - a) ^ 2 = 0 := by nlinarith [sq_nonneg (1 - a), sq_nonneg (0 - b), sq_nonneg (0 - c)]
  have hb : (0 - b) ^ 2 = 0 := by nlinarith [sq_nonneg (1 - a), sq_nonneg (0 - b), sq_nonneg (0 - c)]
  have hc : (0 - c) ^ 2 = 0 := by nlinarith [sq_nonneg (1 - a), sq_nonneg (0 - b), sq_nonneg (0 - c)]
  have ha' : a = 1 := by have h0 := (pow_eq_zero_iff (n := 2) (by norm_num)).mp ha; linarith
  have hb' : b = 0 := by have h0 := (pow_eq_zero_iff (n := 2) (by norm_num)).mp hb; linarith
  have hc' : c = 0 := by have h0 := (pow_eq_zero_iff (n := 2) (by norm_num)).mp hc; linarith
  subst ha' hb' hc'
  exact absurd he (by decide)

/-- **Second neighbours share a cell.** `0` and `(2, 0, 0)` (squared distance `4`) lie on the empty
sphere of squared radius `1` about the deep hole `(1, 0, 0)`: opposite vertices of an octahedron. -/
theorem second_neighbours_on_empty_sphere :
    ((1 : ℤ) - 0) ^ 2 + (0 - 0) ^ 2 + (0 - 0) ^ 2 = 1 ∧
      ((1 : ℤ) - 2) ^ 2 + (0 - 0) ^ 2 + (0 - 0) ^ 2 = 1 ∧
      ((0 : ℤ) - 2) ^ 2 + (0 - 0) ^ 2 + (0 - 0) ^ 2 = 4 ∧
      ∀ a b c : ℤ, Even (a + b + c) → (1 : ℤ) ≤ (1 - a) ^ 2 + (0 - b) ^ 2 + (0 - c) ^ 2 :=
  ⟨by norm_num, by norm_num, by norm_num, deep_hole_empty⟩

end Cells

/-! ## §3 The A₃ count given rank two -/

/-- The rank `n² - 1` of `sl(V ⊗ V)` is the spatial dimension `3` exactly when `rank V = 2`. -/
theorem sl_tensor_rank_three_iff (n : ℕ) : n ^ 2 - 1 = 3 ↔ n = 2 := by
  constructor
  · intro h
    have h4 : n ^ 2 = 2 ^ 2 := by omega
    exact Nat.pow_left_injective (by norm_num) h4
  · rintro rfl; norm_num

/-- The root count `n²(n² - 1)` of `sl(V ⊗ V)` is the FCC coordination `12` exactly when
`rank V = 2`. -/
theorem sl_tensor_roots_twelve_iff (n : ℕ) : n ^ 2 * (n ^ 2 - 1) = 12 ↔ n = 2 := by
  constructor
  · intro h
    have hn : n < 3 := by
      by_contra hc
      push_neg at hc
      have h9 : 9 ≤ n ^ 2 := by nlinarith
      have h8 : 8 ≤ n ^ 2 - 1 := by omega
      have h72 : 72 ≤ n ^ 2 * (n ^ 2 - 1) := by nlinarith
      omega
    interval_cases n <;> simp_all
  · rintro rfl; norm_num

end QOU.Nuclear.UndeclaredChoicesD2cu
