import QOU.FluidDynamics.q_ns_haar_triad_weight

/-!
# QOU.FluidDynamics.q_ns_skew_block_coupling — the skew advection `B̃` on the PBW blocks

Bean `qou-q3dc` (progress on `qou-pa7n`, Part A of `conj:regularity-breakdown`, which stays
open). Owner ruling 2026-12-05 (card tap, option "D: skew form B̃"): Part A uses Temam's skew
form `B̃` beside the corpus advection `B`; `def:q-navier-stokes` is unchanged and `B − B̃` is a
separate term. `q_ns_skew_advection.lean` defines `B̃` abstractly and proves it conserves energy.
This file computes `B̃` on the whole of `O_q(SU(2))`, block by torus weight block, for the three
twisted fields `X₊, X₋, X₀`.

## The two-mode couplings

For a field `X` write `D_X(x, y) = h(x · X y)`, the transfer from block `y` into block `x`
(`q_ns_haar_triad_weight.lean`). Its skew and symmetric parts, doubled so that no `2` is
inverted, are

  `skewD X x y = D_X(x, y) − D_X(y, x)`,   `symD X x y = D_X(x, y) + D_X(y, x)`.

`skewD / 2` is the coupling of `B̃`; `symD / 2` is the coupling of the remainder `B − B̃`.

## Results (over a commutative ring `K`, `q : Kˣ` not a root of unity)

For weight vectors `x : (a, m)` and `y : (b, n)` on the selection support of `X`:

* **`B̃` is `B` times one scalar per block** (`skewD_plus_eq`, `skewD_minus_eq`,
  `skewD_zero_eq`): `skewD X x y = (1 + q^{a+m}) · D_X(x, y)`.
* **The remainder is the complementary scalar** (`symD_plus_eq`, …):
  `symD X x y = (1 − q^{a+m}) · D_X(x, y)`.
* **On the diagonal `a + m = 0` the remainder vanishes** (`symD_plus_eq_zero_of_diag`, …), so
  `B̃ = B` there. The spin-raising coupling of `q_ns_triad_raising_coupling.lean` (velocity `βδ`,
  Cartan-block modes) lies on this diagonal, so its closed form holds for `B̃` unchanged.
* **`B̃` keeps every coupling of `B`** (`skewD_plus_ne_zero` …): over a field in which
  `1 + q^{a+m} ≠ 0` (for example any ordered field with `q > 0`), `skewD X x y ≠ 0` iff
  `D_X(x, y) ≠ 0`. So `B̃` and `B` have the same triad support; passing to `B̃` deletes no
  channel of the cascade. Off the diagonal the doubled `B̃` coupling is `(1 + q^{a+m})` times the
  `B` coupling, a factor that tends to `2` as `q → 1` (so `B̃ → B` there).

Off the selection support both sides vanish (`coupling_plus_eq_zero` …), so the support
statements are complete.

## What is not established

* That the fields `X₊, X₋, X₀` are the q-NS transport; as in `q_ns_haar_triad_weight.lean` the
  corpus has no `∇_q` on `O_q(SU(2))`.
* Any coupling value beyond the spin-raising closed form, any flux bound, and Part A.

No empirical value enters any proof. Sorry-free.

## References

- [temam1977] R. Temam, *Navier–Stokes Equations*, North-Holland (1977), Ch. II §1 (the skew
  form `b̃(u, v, w) = (b(u, v, w) − b(u, w, v))/2`).
- [woronowicz1987-twisted-su2] S. L. Woronowicz, *Twisted SU(2) group*, Publ. RIMS 23 (1987) 117–181.
-/

namespace QOU.FluidDynamics.SkewBlockCoupling

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2
open QOU.FluidDynamics.HaarFieldInvarianceFull QOU.FluidDynamics.HaarBudgetFull
open QOU.FluidDynamics.HaarTriadWeight

variable {K : Type*} [CommRing K] {q : Kˣ}

/-- Twice the `B̃` (skew) coupling between two blocks along a field `X`. -/
noncomputable def skewD (X : OqSU2 K q → OqSU2 K q) (x y : OqSU2 K q) : K :=
  haarState q (x * X y) - haarState q (y * X x)

/-- Twice the `B − B̃` (symmetric) coupling between two blocks along a field `X`. -/
noncomputable def symD (X : OqSU2 K q → OqSU2 K q) (x y : OqSU2 K q) : K :=
  haarState q (x * X y) + haarState q (y * X x)

/-- **Algebraic core.** If `D(x,y) = −q^{−k} D(y,x)` then the skew and symmetric parts are
`(1 ± q^k) D(x,y)`. -/
theorem parts_of_twist (k : ℤ) {d e : K} (h : d = -((q ^ (-k) : Kˣ) : K) * e) :
    d - e = (1 + ((q ^ k : Kˣ) : K)) * d ∧ d + e = (1 - ((q ^ k : Kˣ) : K)) * d := by
  have hu : ((q ^ k : Kˣ) : K) * ((q ^ (-k) : Kˣ) : K) = 1 := by
    rw [← Units.val_mul, ← zpow_add, add_neg_cancel, zpow_zero, Units.val_one]
  have he : e = -((q ^ k : Kˣ) : K) * d := by
    rw [h]; linear_combination (-e) * hu
  constructor <;> rw [he] <;> ring

variable (hq : ∀ n : ℕ, 0 < n → IsUnit ((q : K) ^ n - 1))
include hq

theorem skewD_plus_eq {x y : OqSU2 K q} {a m b n : ℤ} (hx : IsWeight q x a m)
    (hy : IsWeight q y b n) (hb : a + b + 1 = 0) (hn : m + n - 1 = 0) :
    skewD (fieldPlus q) x y = (1 + ((q ^ (a + m) : Kˣ) : K)) * haarState q (x * fieldPlus q y) :=
  (parts_of_twist (a + m) (coupling_plus_skew_on_support hq hx hy hb hn)).1

theorem symD_plus_eq {x y : OqSU2 K q} {a m b n : ℤ} (hx : IsWeight q x a m)
    (hy : IsWeight q y b n) (hb : a + b + 1 = 0) (hn : m + n - 1 = 0) :
    symD (fieldPlus q) x y = (1 - ((q ^ (a + m) : Kˣ) : K)) * haarState q (x * fieldPlus q y) :=
  (parts_of_twist (a + m) (coupling_plus_skew_on_support hq hx hy hb hn)).2

theorem skewD_minus_eq {x y : OqSU2 K q} {a m b n : ℤ} (hx : IsWeight q x a m)
    (hy : IsWeight q y b n) (hb : a + b - 1 = 0) (hn : m + n + 1 = 0) :
    skewD (fieldMinus q) x y =
      (1 + ((q ^ (a + m) : Kˣ) : K)) * haarState q (x * fieldMinus q y) :=
  (parts_of_twist (a + m) (coupling_minus_skew_on_support hq hx hy hb hn)).1

theorem symD_minus_eq {x y : OqSU2 K q} {a m b n : ℤ} (hx : IsWeight q x a m)
    (hy : IsWeight q y b n) (hb : a + b - 1 = 0) (hn : m + n + 1 = 0) :
    symD (fieldMinus q) x y =
      (1 - ((q ^ (a + m) : Kˣ) : K)) * haarState q (x * fieldMinus q y) :=
  (parts_of_twist (a + m) (coupling_minus_skew_on_support hq hx hy hb hn)).2

theorem skewD_zero_eq {x y : OqSU2 K q} {a m b n : ℤ} (hx : IsWeight q x a m)
    (hy : IsWeight q y b n) (hb : a + b = 0) (hn : m + n = 0) :
    skewD (fieldZero q) x y = (1 + ((q ^ (a + m) : Kˣ) : K)) * haarState q (x * fieldZero q y) :=
  (parts_of_twist (a + m) (coupling_zero_skew_on_support hq hx hy hb hn)).1

theorem symD_zero_eq {x y : OqSU2 K q} {a m b n : ℤ} (hx : IsWeight q x a m)
    (hy : IsWeight q y b n) (hb : a + b = 0) (hn : m + n = 0) :
    symD (fieldZero q) x y = (1 - ((q ^ (a + m) : Kˣ) : K)) * haarState q (x * fieldZero q y) :=
  (parts_of_twist (a + m) (coupling_zero_skew_on_support hq hx hy hb hn)).2

/-- **On the diagonal `a + m = 0`, `B̃ = B` along `X₊`:** the remainder coupling vanishes. -/
theorem symD_plus_eq_zero_of_diag {x y : OqSU2 K q} {a m b n : ℤ} (hx : IsWeight q x a m)
    (hy : IsWeight q y b n) (hb : a + b + 1 = 0) (hn : m + n - 1 = 0) (hd : a + m = 0) :
    symD (fieldPlus q) x y = 0 := by
  rw [symD_plus_eq hq hx hy hb hn, hd, zpow_zero, Units.val_one, sub_self, zero_mul]

theorem symD_minus_eq_zero_of_diag {x y : OqSU2 K q} {a m b n : ℤ} (hx : IsWeight q x a m)
    (hy : IsWeight q y b n) (hb : a + b - 1 = 0) (hn : m + n + 1 = 0) (hd : a + m = 0) :
    symD (fieldMinus q) x y = 0 := by
  rw [symD_minus_eq hq hx hy hb hn, hd, zpow_zero, Units.val_one, sub_self, zero_mul]

theorem symD_zero_eq_zero_of_diag {x y : OqSU2 K q} {a m b n : ℤ} (hx : IsWeight q x a m)
    (hy : IsWeight q y b n) (hb : a + b = 0) (hn : m + n = 0) (hd : a + m = 0) :
    symD (fieldZero q) x y = 0 := by
  rw [symD_zero_eq hq hx hy hb hn, hd, zpow_zero, Units.val_one, sub_self, zero_mul]

/-- **`B̃` keeps every `X₊` channel of `B`** when `1 + q^{a+m}` is a non-zero-divisor. -/
theorem skewD_plus_ne_zero_iff [IsDomain K] {x y : OqSU2 K q} {a m b n : ℤ}
    (hx : IsWeight q x a m) (hy : IsWeight q y b n) (hb : a + b + 1 = 0) (hn : m + n - 1 = 0)
    (h1 : 1 + ((q ^ (a + m) : Kˣ) : K) ≠ 0) :
    skewD (fieldPlus q) x y ≠ 0 ↔ haarState q (x * fieldPlus q y) ≠ 0 := by
  rw [skewD_plus_eq hq hx hy hb hn]
  exact ⟨fun h h0 => h (by rw [h0, mul_zero]), fun h => mul_ne_zero h1 h⟩

theorem skewD_minus_ne_zero_iff [IsDomain K] {x y : OqSU2 K q} {a m b n : ℤ}
    (hx : IsWeight q x a m) (hy : IsWeight q y b n) (hb : a + b - 1 = 0) (hn : m + n + 1 = 0)
    (h1 : 1 + ((q ^ (a + m) : Kˣ) : K) ≠ 0) :
    skewD (fieldMinus q) x y ≠ 0 ↔ haarState q (x * fieldMinus q y) ≠ 0 := by
  rw [skewD_minus_eq hq hx hy hb hn]
  exact ⟨fun h h0 => h (by rw [h0, mul_zero]), fun h => mul_ne_zero h1 h⟩

theorem skewD_zero_ne_zero_iff [IsDomain K] {x y : OqSU2 K q} {a m b n : ℤ}
    (hx : IsWeight q x a m) (hy : IsWeight q y b n) (hb : a + b = 0) (hn : m + n = 0)
    (h1 : 1 + ((q ^ (a + m) : Kˣ) : K) ≠ 0) :
    skewD (fieldZero q) x y ≠ 0 ↔ haarState q (x * fieldZero q y) ≠ 0 := by
  rw [skewD_zero_eq hq hx hy hb hn]
  exact ⟨fun h h0 => h (by rw [h0, mul_zero]), fun h => mul_ne_zero h1 h⟩

end QOU.FluidDynamics.SkewBlockCoupling
