import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Tactic

/-!
# The massive Kenyon chain on `ℤ` and the hyperboloid right triangle — algebraic layer

Lean for `prop:colour-ladder-green-function-unique` (`green_unique`) and the algebraic half of
`prop:colour-ladder-hyperbolic-right-triangle` (`right_triangle_minkowski`); bean qou-u7rv.
Ring-first: no field, no `ℝ`.

**Green function on `ℤ`.** Over a commutative ring with `q qi = 1`:
* `three_term_closed_form`, `homogeneous_closed_form`: every solution of
  `(q + qi) d(x) − d(x − 1) − d(x + 1) = 0` on `ℤ` is `(q − qi) d(±n) = q^{±n} α − q^{∓n} β`;
* `green_kernel_row`: `e(x) = qi^{|x|}` solves the equation with right side `(q − qi) δ₀`.
Over an archimedean ordered commutative ring with `q > 1`:
* `eq_zero_of_pow_mul_bounded`: `qⁿ a` bounded forces `a = 0` (Bernoulli + Archimedes);
* `green_unique`: a bounded solution of `(q + qi) g(x) − g(x − 1) − g(x + 1) = δ₀(x)` has
  `(q − qi) g(x) = qi^{|x|}`. So `q^{−|x|}/h` is the only bounded Green function.

**Hyperboloid right triangle.** On triples over a commutative ring, the Minkowski form
`⟪x, y⟫ = x₀y₀ − x₁y₁ − x₂y₂` and the tangent direction `tangentAt p x = x − ⟪x, p⟫ p`
(at `p`, towards `x`). For `C = (1, 0, 0)`, `B = (cb, sb, 0)`, `A = (ca, 0, sa)` with
`cb² − sb² = ca² − sa² = 1` (`right_triangle_minkowski`): the three points lie on the
hyperboloid, `⟪C, B⟫ = cb`, `⟪A, B⟫ = ca cb` (Pythagoras), the tangents at `C` are orthogonal
(right angle at `C`), and at `B` the tangent products are `⟪t_C, t_A⟫ = −ca sb²`,
`⟪t_C, t_C⟫ = −sb²`, `⟪t_A, t_A⟫ = 1 − (ca cb)²`. The real evaluation (cosh, sinh, arccos)
is `QOU/Transcendental/MassTheory/MTower/KenyonChainHyperbolicTriangle.lean`.

Axioms: `propext`, `Classical.choice`, `Quot.sound`.
-/

namespace QOU.MassTheory.MTower.KenyonChainGreen

section Ring
variable {R : Type*} [CommRing R]

/-- Closed form of a solution of the three-term recurrence `u(n+2) = (q + qi) u(n+1) − u(n)`,
`q qi = 1`: `(q − qi) u(n) = qⁿ (u₁ − qi u₀) − qiⁿ (u₁ − q u₀)`. -/
theorem three_term_closed_form (q qi : R) (hq : q * qi = 1) (u : ℕ → R)
    (hu : ∀ n, u (n + 2) = (q + qi) * u (n + 1) - u n) (n : ℕ) :
    (q - qi) * u n = q ^ n * (u 1 - qi * u 0) - qi ^ n * (u 1 - q * u 0) := by
  have key : ∀ n : ℕ,
      (q - qi) * u n = q ^ n * (u 1 - qi * u 0) - qi ^ n * (u 1 - q * u 0) ∧
      (q - qi) * u (n + 1) = q ^ (n + 1) * (u 1 - qi * u 0) - qi ^ (n + 1) * (u 1 - q * u 0) := by
    intro n
    induction n with
    | zero => constructor <;> simp <;> linear_combination (-(u 0)) * hq + u 0 * hq
    | succ n ih =>
      refine ⟨ih.2, ?_⟩
      rw [show n + 1 + 1 = n + 2 by ring, hu n]
      linear_combination (q + qi) * ih.2 - ih.1 +
        (q ^ n * (u 1 - qi * u 0) - qi ^ n * (u 1 - q * u 0)) * hq
  exact (key n).1

/-- **Homogeneous solutions on `ℤ`.** If `(q + qi) d(x) − d(x − 1) − d(x + 1) = 0` for all
`x`, then with `α = d(1) − qi d(0)` and `β = d(1) − q d(0)`,
`(q − qi) d(n) = qⁿ α − qiⁿ β` and `(q − qi) d(−n) = qiⁿ α − qⁿ β`. -/
theorem homogeneous_closed_form (q qi : R) (hq : q * qi = 1) (d : ℤ → R)
    (hd : ∀ x : ℤ, (q + qi) * d x - d (x - 1) - d (x + 1) = 0) (n : ℕ) :
    (q - qi) * d n = q ^ n * (d 1 - qi * d 0) - qi ^ n * (d 1 - q * d 0) ∧
    (q - qi) * d (-(n : ℤ)) = qi ^ n * (d 1 - qi * d 0) - q ^ n * (d 1 - q * d 0) := by
  constructor
  · have := three_term_closed_form q qi hq (fun n : ℕ => d n) (fun n => by
      have h := hd ((n : ℤ) + 1)
      simp only [add_sub_cancel_right] at h
      push_cast
      rw [show (n : ℤ) + 2 = (n : ℤ) + 1 + 1 by ring]
      linear_combination -h) n
    simpa using this
  · have hm1 : d (-1) = (q + qi) * d 0 - d 1 := by
      have h := hd 0; simp at h; linear_combination -h
    have := three_term_closed_form q qi hq (fun n : ℕ => d (-(n : ℤ))) (fun n => by
      have h := hd (-(n : ℤ) - 1)
      simp only [sub_add_cancel] at h
      push_cast
      rw [show -((n : ℤ) + 2) = -(n : ℤ) - 1 - 1 by ring,
        show -((n : ℤ) + 1) = -(n : ℤ) - 1 by ring]
      linear_combination -h) n
    simp only [Nat.cast_zero, neg_zero, Nat.cast_one] at this
    rw [this, hm1]; ring

end Ring

section Ordered
variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] [Archimedean R]

/-- In an archimedean ordered ring with `q > 1`, if `|qⁿ a| ≤ C` for all `n`, then `a = 0`. -/
theorem eq_zero_of_pow_mul_bounded {q a C : R} (hq : 1 < q) (h : ∀ n : ℕ, |q ^ n * a| ≤ C) :
    a = 0 := by
  by_contra ha
  have hpos : 0 < (q - 1) * |a| := mul_pos (sub_pos.2 hq) (abs_pos.2 ha)
  obtain ⟨n, hn⟩ := Archimedean.arch C hpos
  have hb : 1 + (n : R) * (q - 1) ≤ q ^ n := by
    have := one_add_mul_le_pow (show (-2 : R) ≤ q - 1 by linarith) n
    simpa using this
  have h1 := h n
  rw [abs_mul, abs_of_pos (pow_pos (by linarith) n)] at h1
  have : (n : R) * ((q - 1) * |a|) + |a| ≤ q ^ n * |a| := by
    nlinarith [abs_nonneg a]
  rw [nsmul_eq_mul] at hn
  linarith [abs_pos.2 ha]

/-- The kernel `e(x) = qi^{|x|}` solves `(q + qi) e(x) − e(x − 1) − e(x + 1) = (q − qi) δ₀(x)`
(over any commutative ring with `q qi = 1`). -/
theorem green_kernel_row {R : Type*} [CommRing R] (q qi : R) (hq : q * qi = 1) (x : ℤ) :
    (q + qi) * qi ^ x.natAbs - qi ^ (x - 1).natAbs - qi ^ (x + 1).natAbs =
      if x = 0 then q - qi else 0 := by
  obtain ⟨n, rfl | rfl⟩ := Int.eq_nat_or_neg x
  · rcases n with _ | n
    · simp
    · have e1 : ((n + 1 : ℕ) : ℤ) - 1 = (n : ℤ) := by push_cast; ring
      have e2 : ((n + 1 : ℕ) : ℤ) + 1 = ((n + 2 : ℕ) : ℤ) := by push_cast; ring
      rw [e1, e2, Int.natAbs_natCast, Int.natAbs_natCast, Int.natAbs_natCast,
        if_neg (by omega)]
      linear_combination qi ^ n * hq
  · rcases n with _ | n
    · simp
    · have e1 : -((n + 1 : ℕ) : ℤ) - 1 = -((n + 2 : ℕ) : ℤ) := by push_cast; ring
      have e2 : -((n + 1 : ℕ) : ℤ) + 1 = -(n : ℤ) := by push_cast; ring
      rw [e1, e2, Int.natAbs_neg, Int.natAbs_neg, Int.natAbs_neg, Int.natAbs_natCast,
        Int.natAbs_natCast, Int.natAbs_natCast, if_neg (by omega)]
      linear_combination qi ^ n * hq

/-- **Uniqueness of the bounded Green function on `ℤ`.** Let `q > 1` in an archimedean ordered
commutative ring, with inverse `qi` (`q qi = 1`), and `h = q − qi`. If `g : ℤ → R` solves
`(q + qi) g(x) − g(x − 1) − g(x + 1) = δ₀(x)` and is bounded, then `h g(x) = qi^{|x|}` for
every `x`: `g = q^{−|x|}/h` is the only bounded (in particular the only decaying) Green
function of the massive chain on `ℤ`. -/
theorem green_unique {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    [Archimedean R] (q qi : R) (hq1 : 1 < q) (hq : q * qi = 1) (g : ℤ → R)
    (hT : ∀ x, (q + qi) * g x - g (x - 1) - g (x + 1) = if x = 0 then 1 else 0)
    (hb : ∃ M, ∀ x, |g x| ≤ M) (x : ℤ) :
    (q - qi) * g x = qi ^ x.natAbs := by
  obtain ⟨M, hM⟩ := hb
  have hqi0 : 0 < qi := by
    by_contra h; push_neg at h; nlinarith
  have hqi1 : qi < 1 := by
    by_contra h; push_neg at h; nlinarith
  have hh : 0 < q - qi := by linarith
  have hpow : ∀ n : ℕ, |qi ^ n| ≤ 1 := fun n => by
    rw [abs_of_pos (pow_pos hqi0 n)]; exact pow_le_one₀ hqi0.le hqi1.le
  set d : ℤ → R := fun x => (q - qi) * g x - qi ^ x.natAbs with hd_def
  have hd : ∀ x : ℤ, (q + qi) * d x - d (x - 1) - d (x + 1) = 0 := fun x => by
    have h1 := hT x
    have h2 := green_kernel_row q qi hq x
    simp only [hd_def]
    split_ifs at h1 h2 <;> linear_combination (q - qi) * h1 - h2
  have hdb : ∀ x, |d x| ≤ (q - qi) * M + 1 := fun x => by
    have := hM x
    calc |d x| ≤ |(q - qi) * g x| + |qi ^ x.natAbs| := abs_sub _ _
      _ ≤ (q - qi) * M + 1 := by
        rw [abs_mul, abs_of_pos hh]
        exact add_le_add (mul_le_mul_of_nonneg_left this hh.le) (hpow _)
  have hcf := homogeneous_closed_form q qi hq d hd
  set α := d 1 - qi * d 0
  set β := d 1 - q * d 0
  have hα : α = 0 := by
    refine eq_zero_of_pow_mul_bounded (C := (q - qi) * ((q - qi) * M + 1) + |β|) hq1 fun n => ?_
    have e : q ^ n * α = (q - qi) * d n + qi ^ n * β := by rw [(hcf n).1]; ring
    rw [e]
    calc |(q - qi) * d n + qi ^ n * β| ≤ |(q - qi) * d n| + |qi ^ n * β| := abs_add_le _ _
      _ ≤ (q - qi) * ((q - qi) * M + 1) + |β| := by
        rw [abs_mul, abs_mul, abs_of_pos hh]
        exact add_le_add (mul_le_mul_of_nonneg_left (hdb _) hh.le)
          (by simpa using mul_le_mul_of_nonneg_right (hpow n) (abs_nonneg β))
  have hβ : β = 0 := by
    refine eq_zero_of_pow_mul_bounded (C := (q - qi) * ((q - qi) * M + 1) + |α|) hq1 fun n => ?_
    have e : q ^ n * β = qi ^ n * α - (q - qi) * d (-(n : ℤ)) := by rw [(hcf n).2]; ring
    rw [e]
    calc |qi ^ n * α - (q - qi) * d (-(n : ℤ))| ≤ |qi ^ n * α| + |(q - qi) * d (-(n : ℤ))| :=
          abs_sub _ _
      _ ≤ (q - qi) * ((q - qi) * M + 1) + |α| := by
        rw [abs_mul, abs_mul, abs_of_pos hh, add_comm]
        exact add_le_add (mul_le_mul_of_nonneg_left (hdb _) hh.le)
          (by simpa using mul_le_mul_of_nonneg_right (hpow n) (abs_nonneg α))
  have hzero : d x = 0 := by
    have hx : (q - qi) * d x = 0 := by
      obtain ⟨n, rfl | rfl⟩ := Int.eq_nat_or_neg x
      · rw [(hcf n).1, hα, hβ]; ring
      · rw [(hcf n).2, hα, hβ]; ring
    exact (mul_eq_zero.mp hx).resolve_left hh.ne'
  simp only [hd_def] at hzero
  linear_combination hzero

end Ordered

/-! ## The hyperboloid right triangle -/

section Minkowski
variable {R : Type*} [CommRing R]

/-- The Minkowski form `x₀y₀ − x₁y₁ − x₂y₂` on triples. -/
def mink (x y : R × R × R) : R := x.1 * y.1 - x.2.1 * y.2.1 - x.2.2 * y.2.2

/-- The tangent direction at `p` towards `x`: `x − ⟪x, p⟫ p`. -/
def tangentAt (p x : R × R × R) : R × R × R :=
  (x.1 - mink x p * p.1, x.2.1 - mink x p * p.2.1, x.2.2 - mink x p * p.2.2)

/-- **The hyperboloid right triangle, algebraically.** For `C = (1, 0, 0)`, `B = (cb, sb, 0)`,
`A = (ca, 0, sa)` with `cb² − sb² = 1` and `ca² − sa² = 1`: all three points lie on the
hyperboloid `⟪x, x⟫ = 1`; `⟪C, B⟫ = cb`, `⟪C, A⟫ = ca` and `⟪A, B⟫ = ca cb` (the hyperbolic
Pythagoras theorem `cosh c = cosh a cosh b`); the tangents at `C` towards `B` and `A` are
orthogonal; and at `B` the tangents towards `C` and `A` have `⟪t_C, t_A⟫ = −ca sb²`,
`⟪t_C, t_C⟫ = −sb²`, `⟪t_A, t_A⟫ = 1 − (ca cb)²`. -/
theorem right_triangle_minkowski (cb sb ca sa : R) (hb : cb ^ 2 - sb ^ 2 = 1)
    (ha : ca ^ 2 - sa ^ 2 = 1) :
    mink ((1, 0, 0) : R × R × R) (1, 0, 0) = 1 ∧ mink ((cb, sb, 0) : R × R × R) (cb, sb, 0) = 1 ∧
    mink ((ca, 0, sa) : R × R × R) (ca, 0, sa) = 1 ∧
    mink ((1, 0, 0) : R × R × R) (cb, sb, 0) = cb ∧ mink ((1, 0, 0) : R × R × R) (ca, 0, sa) = ca ∧
    mink ((ca, 0, sa) : R × R × R) (cb, sb, 0) = ca * cb ∧
    mink (tangentAt (1, 0, 0) (cb, sb, 0)) (tangentAt ((1, 0, 0) : R × R × R) (ca, 0, sa)) = 0 ∧
    mink (tangentAt (cb, sb, 0) (1, 0, 0)) (tangentAt ((cb, sb, 0) : R × R × R) (ca, 0, sa)) =
      -(ca * sb ^ 2) ∧
    mink (tangentAt (cb, sb, 0) (1, 0, 0)) (tangentAt ((cb, sb, 0) : R × R × R) (1, 0, 0)) =
      -sb ^ 2 ∧
    mink (tangentAt (cb, sb, 0) (ca, 0, sa)) (tangentAt ((cb, sb, 0) : R × R × R) (ca, 0, sa)) =
      1 - (ca * cb) ^ 2 := by
  simp only [mink, tangentAt]
  refine ⟨by ring, by linear_combination hb, by linear_combination ha, by ring, by ring, by ring,
    by ring, ?_, ?_, ?_⟩
  · linear_combination (ca * cb ^ 2 - ca) * hb
  · linear_combination (cb ^ 2 - 1) * hb
  · linear_combination (ca * cb) ^ 2 * hb + ha
end Minkowski

end QOU.MassTheory.MTower.KenyonChainGreen
