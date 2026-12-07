/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Core.FigureEightFormalSaddleSeries
import Mathlib.Algebra.Order.BigOperators.Group.List
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.NormNum

/-!
# Checks on the all-order `4₁` saddle series, and the first majorant

Owner, 2026-12-07: "Keep going lean proof what you can".

1. **The pieces are what they claim to be** (kernel computation, `decide +kernel`):
   * `gaussian_coeff`: the quadratic coefficient of `G` is `G₁ = −2√3`, so the Gaussian
     weight is `e^{−√3 λ v²}`; the critical point `x = 5/6` is `e^{2πi·5/6} = e^{−iπ/3}`, a
     root of `x² − x + 1` (`FigureEightCriticalPoints`);
   * `todd_values`: the Todd coefficients are `B₂/2! = 1/12`, `B₄/4! = −1/720`,
     `B₆/6! = 1/30240`;
   * `tan_values`: `tan v = v + v³/3 + 2v⁵/15 + 17v⁷/315 + …`.
2. **First Gevrey step, for every `n`** (`tan_bound`): every tan coefficient has zero `√3`
   part and `|T_n| ≤ 1`. This is the majorant the Lagrange-inversion bound for the full
   series starts from; it is proved from the recursion `T′ = 1 + T²` alone.

No limit, no `π`, no measured value.
-/

set_option autoImplicit false

namespace QOU.Core.FigureEightFormalSaddleChecks

open QOU.Core.FigureEightFormalSaddleSeries Q3

theorem gaussian_coeff : at' (gCoeffs 4) 1 = ⟨0, -2⟩ := by decide +kernel

theorem todd_values :
    at' (toddCoeffs 7) 2 = ⟨1 / 12, 0⟩ ∧ at' (toddCoeffs 7) 4 = ⟨-1 / 720, 0⟩ ∧
      at' (toddCoeffs 7) 6 = ⟨1 / 30240, 0⟩ := by decide +kernel

theorem tan_values :
    at' (tanCoeffs 8) 1 = ⟨1, 0⟩ ∧ at' (tanCoeffs 8) 3 = ⟨1 / 3, 0⟩ ∧
      at' (tanCoeffs 8) 5 = ⟨2 / 15, 0⟩ ∧ at' (tanCoeffs 8) 7 = ⟨17 / 315, 0⟩ := by
  decide +kernel

/-! ## The tan majorant for every `n` -/

theorem tanCoeffs_length (n : ℕ) : (tanCoeffs n).length = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [tanCoeffs, ih]

theorem at'_append_of_lt {l : List Q3} {x : Q3} {i : ℕ} (hi : i < l.length) :
    at' (l ++ [x]) i = at' l i := by
  simp [at', List.getElem?_append_left hi]

theorem at'_append_length {l : List Q3} {x : Q3} : at' (l ++ [x]) l.length = x := by
  simp [at']

/-- Coefficients are stable once computed. -/
theorem tanCoeffs_stable {i m : ℕ} (hi : i < m) :
    at' (tanCoeffs (m + 1)) i = at' (tanCoeffs m) i := by
  simp only [tanCoeffs]
  exact at'_append_of_lt (by rw [tanCoeffs_length]; exact hi)

theorem tanCoeffs_stable' {i m : ℕ} (hi : i < m) :
    at' (tanCoeffs m) i = at' (tanCoeffs (i + 1)) i := by
  induction m with
  | zero => omega
  | succ m ih =>
    rcases Nat.lt_succ_iff_lt_or_eq.mp hi with h | h
    · rw [tanCoeffs_stable h, ih h]
    · subst h; rfl

/-- `T_n`, the `n`-th tan coefficient. -/
def tanAt (n : ℕ) : Q3 := at' (tanCoeffs (n + 1)) n

theorem tanAt_eq {n : ℕ} :
    tanAt n = if n = 0 then zero else
      smul (1 / (n : ℚ)) (add (if n = 1 then one else zero)
        (at' (smulSeries n (tanCoeffs n) (tanCoeffs n)) (n - 1))) := by
  have hl := tanCoeffs_length n
  simp only [tanAt, tanCoeffs, at', List.getD_eq_getElem?_getD]
  rw [List.getElem?_append_right (by omega), hl, Nat.sub_self]
  simp

/-- `lsum` adds componentwise. -/
theorem lsum_a (l : List Q3) : (lsum l).a = (l.map Q3.a).sum := by
  induction l with
  | nil => rfl
  | cons x l ih => simp only [lsum, List.foldr] at *; simp [add, ih]

theorem lsum_b (l : List Q3) : (lsum l).b = (l.map Q3.b).sum := by
  induction l with
  | nil => rfl
  | cons x l ih => simp only [lsum, List.foldr] at *; simp [add, ih]

/-- "Real, of absolute value at most `c`". -/
def Small (c : ℚ) (x : Q3) : Prop := x.b = 0 ∧ |x.a| ≤ c

theorem sum_small {c : ℚ} (f : ℕ → Q3) (n : ℕ) (hf : ∀ i < n, Small c (f i)) :
    Small (n * c) (lsum ((List.range n).map f)) := by
  induction n with
  | zero => simp [Small, lsum_a, lsum_b]
  | succ n ih =>
    have h1 := ih fun i hi => hf i (by omega)
    have h2 := hf n (by omega)
    unfold Small at h1 h2 ⊢
    rw [lsum_a, lsum_b] at h1 ⊢
    rw [List.range_succ]
    simp only [List.map_append, List.sum_append]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero]
    refine ⟨by rw [h1.1, h2.1, add_zero], ?_⟩
    calc |(List.map Q3.a (List.map f (List.range n))).sum + (f n).a|
        ≤ |(List.map Q3.a (List.map f (List.range n))).sum| + |(f n).a| := abs_add_le _ _
      _ ≤ n * c + c := add_le_add h1.2 h2.2
      _ = ((n + 1 : ℕ) : ℚ) * c := by push_cast; ring

theorem mul_small {x y : Q3} (hx : Small 1 x) (hy : Small 1 y) : Small 1 (mul x y) := by
  refine ⟨by simp [mul, hx.1, hy.1], ?_⟩
  simp only [mul, hx.1, hy.1, mul_zero, add_zero]
  rw [abs_mul]
  have := hx.2; have := hy.2
  nlinarith [abs_nonneg x.a, abs_nonneg y.a]

/-- **The tan majorant.** Every tan coefficient is rational and `|T_n| ≤ 1`. -/
theorem tan_bound : ∀ n, Small 1 (tanAt n) := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    rw [tanAt_eq]
    split_ifs with h0 h1
    · simp [Small, zero]
    · subst h1
      unfold Small
      decide +kernel
    · -- `n ≥ 2`: `T_n = (1/n) Σ_{i<n} T_i T_{n−1−i}`
      have hlt : n - 1 < n := by omega
      have e : at' (smulSeries n (tanCoeffs n) (tanCoeffs n)) (n - 1) =
          lsum ((List.range n).map fun i => mul (at' (tanCoeffs n) i) (at' (tanCoeffs n) (n - 1 - i))) := by
        unfold smulSeries
        conv_lhs => unfold at'
        rw [List.getD_eq_getElem?_getD, List.getElem?_map, List.getElem?_range hlt]
        simp only [Option.map_some, Option.getD_some]
        rw [show n - 1 + 1 = n by omega]
        rfl
      have hsq : Small (n * 1) (at' (smulSeries n (tanCoeffs n) (tanCoeffs n)) (n - 1)) := by
        rw [e]
        apply sum_small
        intro i hi
        apply mul_small
        · rw [tanCoeffs_stable' (by omega)]; exact ih i (by omega)
        · rw [tanCoeffs_stable' (by omega)]; exact ih (n - 1 - i) (by omega)
      have hn : (0 : ℚ) < n := by exact_mod_cast Nat.pos_of_ne_zero h0
      refine ⟨by simp [smul, add, zero, hsq.1], ?_⟩
      simp only [smul, add, zero, zero_add]
      rw [abs_mul, abs_of_pos (by positivity : (0 : ℚ) < 1 / n)]
      have := hsq.2
      rw [mul_one] at this
      calc 1 / (n : ℚ) * |(at' (smulSeries n (tanCoeffs n) (tanCoeffs n)) (n - 1)).a|
          ≤ 1 / n * n := by gcongr
        _ = 1 := one_div_mul_cancel (ne_of_gt hn)

end QOU.Core.FigureEightFormalSaddleChecks
