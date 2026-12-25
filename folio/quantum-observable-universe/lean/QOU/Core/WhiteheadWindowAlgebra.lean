import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Algebra.Order.Ring.Cast
import Mathlib.Data.Int.Interval
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# QOU.Core.WhiteheadWindowAlgebra — the algebra of the window estimates

Van der Veen's asymptotics of the Whitehead link compare a sum over a lattice window with a
Gaussian. The steps of that comparison that use no analysis are stated here over an ordered
commutative ring, with denominators cleared:

* telescoping: if neighbouring values of `f` differ by at most `ε` between `a` and `b`, then
  `|f b − f a| ≤ ε·|b − a|` (`abs_sub_le_steps`);
* the floor of `N/m` is within one of `N/m` (`abs_mul_div_sub_le`);
* the two quadratic forms are at least a multiple of `R²` outside the window
  (`sq_le_quad_out`, `sq_le_two_mul_quad`).

Over any commutative ring: twice the sum `1 + 2 + … + n` is `n(n+1)`, the reflection
`n ↦ N − n` fixes `(n − h)²` when `2h = N`, and a shifted index casts back to its offset.

Used by the files `WhiteheadWindowTaylor`, `WhiteheadInnerGaussianProof`,
`WhiteheadLemma1RootOfUnityKashaev` and `KashaevWindowAssembly` under
`QOU/Transcendental/BraidKnotOctonion`. No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.WhiteheadWindowAlgebra

section Ring

variable {R : Type*} [CommRing R]

/-- `2·(1 + 2 + … + n) = n(n + 1)`. -/
theorem two_mul_sum_succ (n : ℕ) :
    2 * ∑ j ∈ Finset.range n, (((j : ℤ) + 1 : ℤ) : R) = (n : R) * (n + 1) := by
  induction n with
  | zero => simp
  | succ n ih => rw [Finset.sum_range_succ, mul_add, ih]; push_cast; ring

/-- Reflection around the midpoint `h` of `[0, N]` keeps the square of the offset. -/
theorem sq_reflect {N h : R} (hh : 2 * h = N) (n : R) : ((N - n) - h) ^ 2 = (n - h) ^ 2 := by
  subst hh; ring

/-- Inside a symmetric window that does not run below `0`, the shifted index casts back to the
offset. Without `W ≤ k` this is false, because `Int.toNat` clamps. -/
theorem cast_toNat_shift_sub {W k : ℕ} (hW : W ≤ k) {n : ℤ}
    (hn : n ∈ Finset.Icc (-(W : ℤ)) (W : ℤ)) :
    ((((k : ℤ) + n).toNat : ℕ) : R) - (k : R) = (n : R) := by
  rw [Finset.mem_Icc] at hn
  have h : ((((k : ℤ) + n).toNat : ℕ) : ℤ) = (k : ℤ) + n := Int.toNat_of_nonneg (by omega)
  have hc := congrArg (Int.cast : ℤ → R) h
  push_cast at hc
  linear_combination hc

end Ring

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Telescoping upwards: `d` steps of size at most `ε` move `f` by at most `ε·d`. -/
theorem abs_sub_le_steps_of_le (f : ℕ → R) (a : ℕ) (ε : R) :
    ∀ d : ℕ, (∀ i, a ≤ i → i < a + d → |f (i + 1) - f i| ≤ ε) → |f (a + d) - f a| ≤ ε * d := by
  intro d
  induction d with
  | zero => intro _; simp
  | succ d ih =>
    intro hs
    have h1 := ih (fun i hi1 hi2 => hs i hi1 (by omega))
    have h2 := hs (a + d) (by omega) (by omega)
    have htri : |f (a + (d + 1)) - f a| ≤ |f (a + d + 1) - f (a + d)| + |f (a + d) - f a| :=
      abs_sub_le _ _ _
    push_cast
    linarith

/-- **Telescoping.** If neighbouring values of `f` between `a` and `b` differ by at most `ε`,
then `|f b − f a| ≤ ε·|b − a|`. -/
theorem abs_sub_le_steps (f : ℕ → R) (a b : ℕ) (ε : R)
    (hs : ∀ i, min a b ≤ i → i < max a b → |f (i + 1) - f i| ≤ ε) :
    |f b - f a| ≤ ε * |(b : R) - a| := by
  rcases le_total a b with hab | hab
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hab
    have := abs_sub_le_steps_of_le f a ε d
      (fun i h1 h2 => hs i (by rw [min_eq_left hab]; exact h1) (by rw [max_eq_right hab]; exact h2))
    push_cast
    rwa [show (a : R) + d - a = d by ring, abs_of_nonneg (Nat.cast_nonneg (α := R) d)]
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hab
    have := abs_sub_le_steps_of_le f b ε d
      (fun i h1 h2 => hs i (by rw [min_eq_right hab]; exact h1) (by rw [max_eq_left hab]; exact h2))
    rw [abs_sub_comm]
    push_cast
    rwa [show (b : R) - (b + d) = -d by ring, abs_neg, abs_of_nonneg (Nat.cast_nonneg (α := R) d)]

/-- The floor of `N/m` is within one of `N/m`, with the denominator cleared. -/
theorem abs_mul_div_sub_le {m : ℕ} (hm : 0 < m) (N : ℕ) :
    |(m : R) * ((N / m : ℕ) : R) - N| ≤ m := by
  have h1 : m * (N / m) ≤ N := Nat.mul_div_le N m
  have h2 : N < m * (N / m + 1) := Nat.lt_mul_div_succ N hm
  have h1' : (m : R) * ((N / m : ℕ) : R) ≤ N := by exact_mod_cast h1
  have h2' : (N : R) < m * (((N / m : ℕ) : R) + 1) := by exact_mod_cast h2
  rw [abs_le]
  constructor <;> linarith

/-- An index between `a` and `b` is within `M` of `c` when both ends are. -/
theorem abs_between_le {a b i : ℕ} {c M : R} (ha : |(a : R) - c| ≤ M) (hb : |(b : R) - c| ≤ M)
    (h1 : min a b ≤ i) (h2 : i ≤ max a b) : |(i : R) - c| ≤ M := by
  obtain ⟨ha1, ha2⟩ := abs_le.mp ha
  obtain ⟨hb1, hb2⟩ := abs_le.mp hb
  rw [abs_le]
  constructor
  · rcases min_le_iff.mp h1 with h | h <;>
      have h' := (Nat.cast_le (α := R)).mpr h <;> linarith
  · rcases le_max_iff.mp h2 with h | h <;>
      have h' := (Nat.cast_le (α := R)).mpr h <;> linarith

/-- `R² ≤ x²` when `0 ≤ R < |x|`. -/
theorem sq_le_sq_of_lt_abs {r x : R} (hr : 0 ≤ r) (h : r < |x|) : r ^ 2 ≤ x ^ 2 := by
  rw [← sq_abs x]
  exact pow_le_pow_left₀ hr h.le 2

/-- Outside the window, `R² ≤ x² + s(x + 2y)²`, where `1 ≤ 2s` is needed only if `|x| ≤ R`. -/
theorem sq_le_quad_out {x y r s : R} (hr : 0 ≤ r) (hs0 : 0 ≤ s)
    (hout : r < |x| ∨ (r < |y| ∧ 1 ≤ 2 * s)) : r ^ 2 ≤ x ^ 2 + s * (x + 2 * y) ^ 2 := by
  rcases hout with h | ⟨hy, hs⟩
  · have h1 := sq_le_sq_of_lt_abs hr h
    have : 0 ≤ s * (x + 2 * y) ^ 2 := by positivity
    linarith
  · have h1 := sq_le_sq_of_lt_abs hr hy
    have h2 : 1 * (x + 2 * y) ^ 2 ≤ 2 * s * (x + 2 * y) ^ 2 :=
      mul_le_mul_of_nonneg_right hs (by positivity)
    nlinarith [sq_nonneg (3 * x + 2 * y)]

/-- The Gaussian form `x² + 2xy + 2y² = (x + y)² + y²` is not negative. -/
theorem quad_nonneg (x y : R) : 0 ≤ x ^ 2 + 2 * x * y + 2 * y ^ 2 := by
  nlinarith [sq_nonneg (x + y), sq_nonneg y]

/-- Outside the window, `R² ≤ 2(x² + 2xy + 2y²)`. -/
theorem sq_le_two_mul_quad {x y r : R} (hr : 0 ≤ r) (hout : r < |x| ∨ r < |y|) :
    r ^ 2 ≤ 2 * (x ^ 2 + 2 * x * y + 2 * y ^ 2) := by
  rcases hout with h | h
  · nlinarith [sq_le_sq_of_lt_abs hr h, sq_nonneg (x + 2 * y)]
  · nlinarith [sq_le_sq_of_lt_abs hr h, sq_nonneg (x + y), sq_nonneg y]

end QOU.Core.WhiteheadWindowAlgebra
