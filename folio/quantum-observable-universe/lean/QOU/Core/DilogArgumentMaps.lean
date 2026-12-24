import QOU.Core.PolylogArgumentAlgebra
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.GroupWithZero.Units.Basic

/-!
# QOU.Core.DilogArgumentMaps — the argument maps of the dilogarithm, and the cyclic recursion

Algebraic lemmas extracted from the complex-dilogarithm and cyclic quantum dilogarithm
files of `QOU/Transcendental/QCalculus/` (per-theorem transcendental strangler, batch 2,
bean `qou-tnz8`; §7e of `skills/local/qou-lean-rules.md`). In their source files they
were stated over `ℝ` or `ℂ`. Nothing in them uses analysis, so each is proved here over
a commutative ring (an ordered commutative ring for signs), with every denominator `d`
replaced by an explicit inverse `e`, `d · e = 1`. Where a source file used the field
form (`z / (z − 1)`), a one-line corollary states it with `Ring.inverse` and a unit
hypothesis, still over a commutative ring; the source file re-exports it under its old
name, and its `ℂ`/`ℝ` callers read it back with `Ring.inverse_eq_inv` and `div_eq_mul_inv`.

What they say, in words:

* **Landen's substitution `z ↦ z/(z−1)`.** `1 − z/(z−1) = 1/(1−z)`; and for `s ≤ 0`
  the substitution lands in `[0, 1)`, i.e. off the cut `[1, ∞)` of `Li₂`
  (from `ComplexDilogarithmLanden`).
* **The inversion `w ↦ 1/w`.** `(1 − 1/w)·(−w) = 1 − w` (from `ComplexDilogarithmInversion`).
* **Abel's five-term arguments.** On the open unit square the five pentagon arguments
  `1−xy`, `(1−x)/(1−xy)`, `(1−y)/(1−xy)`, `x(1−y)/(1−xy)`, `y(1−x)/(1−xy)` are all
  positive (from `ComplexRogersDilog`).
* **Cyclic shift recursion.** A solution of `f(k+1) = w(k)·f(k)` is its seed times the
  partial product of the multipliers, is determined by its seed, and is `N`-periodic as
  soon as the multipliers are `N`-periodic with full-period product `1` (the finite,
  cyclotomic shadow of the pentagon) (from `CyclicDilogPentagon`).

The analytic statements they serve (Landen's identity for `Li₂`, the Rogers derivative,
Faddeev–Volkov rigidity of `Φ_b`) stay in `QOU/Transcendental/`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.DilogArgumentMaps

open scoped BigOperators

/-! ## Landen's substitution `z ↦ z/(z−1)` -/

section LandenRing

variable {R : Type*} [CommRing R] {z e : R}

/-- **Landen complement.** If `(z − 1) e = 1` then `1 − z e = −e`: in field terms,
`1 − z/(z−1) = −1/(z−1) = 1/(1−z)`. -/
theorem one_sub_landen_mul (he : (z - 1) * e = 1) : 1 - z * e = -e := by
  linear_combination -he

/-- **Landen complement is the inverse of `1 − z`.** If `(z − 1) e = 1` then
`(1 − z e)(1 − z) = 1`: the complement `1 − z/(z−1)` of Landen's argument is `1/(1−z)`. -/
theorem one_sub_landen_mul_one_sub (he : (z - 1) * e = 1) : (1 - z * e) * (1 - z) = 1 := by
  linear_combination z * he

end LandenRing

/-! ## The inversion `w ↦ 1/w` -/

section InversionRing

variable {R : Type*} [CommRing R] {w e : R}

/-- **Inversion product.** If `w e = 1` then `(1 − e)(−w) = 1 − w`: in field terms,
`(1 − 1/w)·(−w) = 1 − w`, the product whose logarithm the inversion formula for `Li₂`
splits. -/
theorem one_sub_inv_mul_neg (he : w * e = 1) : (1 - e) * (-w) = 1 - w := by
  linear_combination he

end InversionRing

section LandenOrdered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {s e : R}

/-- The inverse of `s − 1` is negative when `s ≤ 0`: `(s − 1) e = 1` and `s ≤ 0`
give `e < 0`. -/
theorem landen_inv_neg (hs : s ≤ 0) (he : (s - 1) * e = 1) : e < 0 := by
  by_contra hc
  push_neg at hc
  nlinarith

/-- **Landen maps `(−∞, 0]` below `1`.** For `s ≤ 0` with `(s − 1) e = 1`, the Landen
argument `s e = s/(s−1)` is `< 1`. -/
theorem landen_mul_lt_one (hs : s ≤ 0) (he : (s - 1) * e = 1) : s * e < 1 := by
  have h := landen_inv_neg hs he
  have hse : s * e = 1 + e := by linear_combination he
  linarith

/-- **Landen maps `(−∞, 0]` into `[0, ∞)`.** For `s ≤ 0` with `(s − 1) e = 1`, the
Landen argument `s e = s/(s−1)` is `≥ 0`. -/
theorem landen_mul_nonneg (hs : s ≤ 0) (he : (s - 1) * e = 1) : 0 ≤ s * e :=
  mul_nonneg_of_nonpos_of_nonpos hs (landen_inv_neg hs he).le

end LandenOrdered

/-! ### Forms with `Ring.inverse` (re-exported by `ComplexDilogarithmLanden`)

`Ring.inverse x` is the inverse of a unit `x` and `0` otherwise; over a field it is `x⁻¹`
(`Ring.inverse_eq_inv`), which is how the `ℂ`/`ℝ` callers read these. -/

/-- **Landen complement, with `Ring.inverse`.** If `z − 1` is a unit, then
`1 − z/(z−1) = 1/(1−z)`: the substitution Landen turns on (inverses by `Ring.inverse`). -/
theorem one_sub_landen {R : Type*} [CommRing R] {z : R} (hz1 : IsUnit (z - 1)) :
    1 - z * Ring.inverse (z - 1) = Ring.inverse (1 - z) := by
  have h1z : IsUnit (1 - z) := by rw [← neg_sub]; exact hz1.neg
  rw [← one_mul (Ring.inverse (1 - z)), Ring.eq_mul_inverse_iff_mul_eq _ _ _ h1z]
  exact one_sub_landen_mul_one_sub (Ring.mul_inverse_cancel _ hz1)

/-- **Landen's argument stays below `1`.** In an ordered commutative ring, for `s ≤ 0` the
Landen argument `s/(s−1)` (inverse by `Ring.inverse`) is `< 1`, so it lies off the cut
`[1, ∞)`. (When `s − 1` is not a unit the argument is `0`.) -/
theorem landenArg_lt_one {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {s : R} (hs : s ≤ 0) : s * Ring.inverse (s - 1) < 1 := by
  by_cases hu : IsUnit (s - 1)
  · exact landen_mul_lt_one hs (Ring.mul_inverse_cancel _ hu)
  · rw [Ring.inverse_non_unit _ hu, mul_zero]
    exact zero_lt_one

/-! ## Abel's five-term (pentagon) arguments -/

section Pentagon

open QOU.Core.PolylogArgumentAlgebra

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {x y e : R}

/-- **All five pentagon arguments are positive on the open unit square.** For
`0 < x, y < 1` and `(1 − xy) e = 1`: `1 − xy`, `(1−x)e`, `(1−y)e`, `x(1−y)e` and
`y(1−x)e` are all positive, i.e. `1−xy`, `(1−x)/(1−xy)`, `(1−y)/(1−xy)`,
`x(1−y)/(1−xy)` and `y(1−x)/(1−xy)` are. -/
theorem pentagon_args_pos_mul (hx0 : 0 < x) (hx1 : x < 1) (hy0 : 0 < y) (hy1 : y < 1)
    (he : (1 - x * y) * e = 1) :
    0 < 1 - x * y ∧ 0 < (1 - x) * e ∧ 0 < (1 - y) * e
      ∧ 0 < x * (1 - y) * e ∧ 0 < y * (1 - x) * e := by
  have h0 := one_sub_mul_pos hx0 hx1 hy0 hy1
  have hpos := pos_of_mul_eq_one h0 he
  exact ⟨h0, mul_pos (by linarith) hpos, mul_pos (by linarith) hpos,
    inner_left_pos hx0 hx1 hy0 hy1 he, inner_right_pos hx0 hx1 hy0 hy1 he⟩

end Pentagon

/-- **Pentagon arguments, with `Ring.inverse`** (re-exported by `ComplexRogersDilog`). On
`0 < x, y < 1` in an ordered commutative ring where `1 − xy` is a unit (always, in an
ordered field), `1−xy`, `(1−x)/(1−xy)`, `(1−y)/(1−xy)`, `x(1−y)/(1−xy)` and
`y(1−x)/(1−xy)` are all positive (inverse by `Ring.inverse`). -/
theorem pentagon_args_pos {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {x y : R} (hx0 : 0 < x) (hx1 : x < 1) (hy0 : 0 < y) (hy1 : y < 1)
    (hu : IsUnit (1 - x * y)) :
    0 < 1 - x * y ∧ 0 < (1 - x) * Ring.inverse (1 - x * y)
      ∧ 0 < (1 - y) * Ring.inverse (1 - x * y)
      ∧ 0 < x * (1 - y) * Ring.inverse (1 - x * y)
      ∧ 0 < y * (1 - x) * Ring.inverse (1 - x * y) :=
  pentagon_args_pos_mul hx0 hx1 hy0 hy1 (Ring.mul_inverse_cancel _ hu)

/-! ## The cyclic shift recursion (re-exported by `CyclicDilogPentagon`)

A solution of the finite cyclic quantum dilogarithm on the shift lattice is
`f : ℕ → R` with `f (k+1) = w k · f k` (at `ζ_N` the multipliers are the `N`-periodic
family `1 + ζ^{2k+1} x`). -/

section Cyclic

variable {R : Type*} [CommRing R]

/-- **Explicit product form.** A solution of the multiplicative shift recursion
`f (k+1) = w k · f k` is its seed times the partial product of the multipliers. -/
theorem solution_eq_prod {w : ℕ → R} {f : ℕ → R}
    (hf : ∀ k, f (k + 1) = w k * f k) (k : ℕ) :
    f k = (∏ j ∈ Finset.range k, w j) * f 0 := by
  induction k with
  | zero => simp
  | succ n ih =>
      rw [hf n, ih, Finset.prod_range_succ]; ring

/-- **Shifted product form.** `f (k + m)` is `f k` times the product of the `m`
multipliers starting at `k`. -/
theorem solution_shift {w : ℕ → R} {f : ℕ → R}
    (hf : ∀ k, f (k + 1) = w k * f k) (k m : ℕ) :
    f (k + m) = (∏ j ∈ Finset.range m, w (k + j)) * f k := by
  induction m with
  | zero => simp
  | succ n ih =>
      have hkm : k + (n + 1) = (k + n) + 1 := by ring
      rw [hkm, hf (k + n), ih, Finset.prod_range_succ]; ring

/-- **Seed uniqueness (finite cyclic Faddeev–Volkov rigidity).** Two solutions of the
same multiplicative shift recursion that agree at the seed agree everywhere. -/
theorem solution_unique_of_seed {w : ℕ → R} {f g : ℕ → R}
    (hf : ∀ k, f (k + 1) = w k * f k) (hg : ∀ k, g (k + 1) = w k * g k)
    (h0 : f 0 = g 0) : ∀ k, f k = g k := by
  intro k
  rw [solution_eq_prod hf, solution_eq_prod hg, h0]

/-- **Pentagon closure datum.** The finite consequence of the pentagon at `ζ_N`:
`N`-periodic multipliers whose product over any full period is `1`. Carried as a
hypothesis; the operator pentagon itself is not formalised. -/
structure PentagonClosure (R : Type*) [CommRing R] where
  /-- Cyclic order (the `N` of `ζ_N`; `N = 5` is Bring's tetraplectic modulus). -/
  N : ℕ
  /-- Shift multipliers of the finite cyclic quantum dilogarithm. -/
  w : ℕ → R
  /-- `N`-periodicity of the multiplier family. -/
  period : ∀ k, w (k + N) = w k
  /-- Full-period product trivialises — the cyclotomic-collapse / pentagon closure. -/
  closure : ∀ k, (∏ j ∈ Finset.range N, w (k + j)) = 1

/-- **Cyclic periodicity of a solution.** Given the pentagon closure, every solution of
the recursion is `N`-periodic, so it descends to a function on `ℤ/N`. -/
theorem solution_periodic (P : PentagonClosure R) {f : ℕ → R}
    (hf : ∀ k, f (k + 1) = P.w k * f k) (k : ℕ) :
    f (k + P.N) = f k := by
  rw [solution_shift hf k P.N, P.closure k, one_mul]

end Cyclic

end QOU.Core.DilogArgumentMaps
