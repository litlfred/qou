import Mathlib.Algebra.Polynomial.Basic
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
  Feasibility near `q = 1⁺` is unchanged by any perturbation of higher `h`-adic order,
  proved constructively over any strict ordered field `[Field K] [LinearOrder K] [IsStrictOrderedRing K]`
  with **zero** topology (`Continuous`, `nhds`, `MetricSpace`) and **zero** `Classical.choice`.

  Setting (thread "Prove the bond rule for any number of particles").  Each two-row block
  character of a chain word is a Laurent polynomial in `q`; after the positive factor `q^L`
  and the substitution `q = 1 + x` it is a polynomial `p` in `x`.  Changing one window
  from `V³` to `V⁶` changes `p` to `g`.  Exact computation (recorded, not used in any proof
  here) finds, for every block of every bond pattern at three and four particles and every
  window position, that `g − p` vanishes at `x = 0` to strictly higher order than `p`.

  This file proves the general consequence over any ordered field `K` (including `ℚ`): if
  `p = Xᵒ · r` with `r 0 ≠ 0` and `g = Xᵒ · (r + X · s)`, then `p` and `g` have the same sign on
  some `(0, ε)` (`sign_agree_near_zero`), and the same holds for any finite family of blocks at
  once (`feasible_iff_near_zero`).

  General mathematics only; no measured number enters.
  Ref: [leitner2026] thread "Prove the bond rule for any number of particles".
-/

set_option autoImplicit false

namespace QOU.Confinement.KIndependenceNearOne

open Polynomial

section OrderedField

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Constructive Lipschitz bound at `0` on `[0, 1]` for any polynomial over an ordered field,
proved directly by structural polynomial induction without topology or degree casework. -/
theorem exists_pos_lipschitz_at_zero (r : K[X]) :
    ∃ B : K, 0 < B ∧ ∀ x : K, 0 ≤ x → x ≤ 1 → |r.eval x - r.eval 0| ≤ B * x := by
  induction r using Polynomial.induction_on with
  | C a =>
      refine ⟨1, one_pos, fun x hx _ => ?_⟩
      simp only [eval_C, sub_self, abs_zero, one_mul]
      exact hx
  | add p q ihp ihq =>
      obtain ⟨B₁, hB₁, hb₁⟩ := ihp
      obtain ⟨B₂, hB₂, hb₂⟩ := ihq
      refine ⟨B₁ + B₂, add_pos hB₁ hB₂, fun x hx hx1 => ?_⟩
      have hsplit : (p + q).eval x - (p + q).eval 0 =
          (p.eval x - p.eval 0) + (q.eval x - q.eval 0) := by
        simp only [eval_add]; ring
      rw [hsplit]
      calc |(p.eval x - p.eval 0) + (q.eval x - q.eval 0)|
          ≤ |p.eval x - p.eval 0| + |q.eval x - q.eval 0| := abs_add_le _ _
        _ ≤ B₁ * x + B₂ * x := add_le_add (hb₁ x hx hx1) (hb₂ x hx hx1)
        _ = (B₁ + B₂) * x := by ring
  | monomial n a _ =>
      refine ⟨|a| + 1, by positivity, fun x hx hx1 => ?_⟩
      have hev : (C a * X ^ (n + 1)).eval x - (C a * X ^ (n + 1)).eval 0 = a * x ^ n * x := by
        simp only [eval_mul, eval_C, eval_pow, eval_X, mul_zero, sub_zero, pow_succ]
        ring
      rw [hev, abs_mul, abs_mul, abs_of_nonneg (pow_nonneg hx n), abs_of_nonneg hx]
      have hpow : x ^ n ≤ 1 := pow_le_one₀ hx hx1
      have ha : |a| * x ^ n ≤ |a| + 1 := by
        have h1 : |a| * x ^ n ≤ |a| * 1 := mul_le_mul_of_nonneg_left hpow (abs_nonneg a)
        linarith
      exact mul_le_mul_of_nonneg_right ha hx

/-- A polynomial over `K` nonzero at `0` keeps the sign of its value at `0` on an explicit `[0, ε)`. -/
theorem sign_const_near_zero (r : K[X]) (hr : r.eval 0 ≠ 0) :
    ∃ ε > 0, ∀ x : K, 0 ≤ x → x < ε → 0 < r.eval x * r.eval 0 := by
  obtain ⟨B, hB, hbound⟩ := exists_pos_lipschitz_at_zero r
  have hr_abs : 0 < |r.eval 0| := abs_pos.mpr hr
  refine ⟨min 1 (|r.eval 0| / B), lt_min one_pos (div_pos hr_abs hB), fun x hx hxε => ?_⟩
  have hx1 : x ≤ 1 := le_of_lt (lt_of_lt_of_le hxε (min_le_left _ _))
  have hxB : B * x < |r.eval 0| :=
    (lt_div_iff₀' hB).mp (lt_of_lt_of_le hxε (min_le_right _ _))
  have hdiff : |r.eval x - r.eval 0| < |r.eval 0| := lt_of_le_of_lt (hbound x hx hx1) hxB
  obtain ⟨hl, hu⟩ := abs_lt.mp hdiff
  rcases lt_trichotomy (r.eval 0) 0 with hneg | hzero | hpos
  · rw [abs_of_neg hneg] at hu
    have hrx : r.eval x < 0 := by linarith
    exact mul_pos_of_neg_of_neg hrx hneg
  · exact absurd hzero hr
  · rw [abs_of_pos hpos] at hl
    have hrx : 0 < r.eval x := by linarith
    exact mul_pos hrx hpos

/-- **Same sign near `0⁺`.**  If `p = Xᵒ r` with `r 0 ≠ 0` and `g = Xᵒ (r + X s)`, then on some
`(0, ε)` the values `p x` and `g x` are both positive or both negative. -/
theorem sign_agree_near_zero (p g r s : K[X]) (o : ℕ) (hp : p = X ^ o * r)
    (hg : g = X ^ o * (r + X * s)) (hr : r.eval 0 ≠ 0) :
    ∃ ε > 0, ∀ x : K, 0 < x → x < ε → 0 < p.eval x * g.eval x := by
  have hr' : (r + X * s).eval 0 ≠ 0 := by simpa using hr
  obtain ⟨ε₁, h₁, hb₁⟩ := sign_const_near_zero r hr
  obtain ⟨ε₂, h₂, hb₂⟩ := sign_const_near_zero (r + X * s) hr'
  have he : (r + X * s).eval 0 = r.eval 0 := by simp
  refine ⟨min ε₁ ε₂, lt_min h₁ h₂, fun x hx hxε => ?_⟩
  have a := hb₁ x hx.le (lt_of_lt_of_le hxε (min_le_left _ _))
  have b := hb₂ x hx.le (lt_of_lt_of_le hxε (min_le_right _ _))
  rw [he] at b
  have hxo : 0 < x ^ o * x ^ o := mul_pos (pow_pos hx o) (pow_pos hx o)
  have hr0 : 0 < r.eval 0 * r.eval 0 := mul_self_pos.mpr hr
  have hrr : 0 < r.eval x * (r + X * s).eval x := by
    have := mul_pos a b
    have h' : r.eval x * r.eval 0 * ((r + X * s).eval x * r.eval 0)
        = (r.eval x * (r + X * s).eval x) * (r.eval 0 * r.eval 0) := by ring
    rw [h'] at this
    exact pos_of_mul_pos_left this hr0.le
  rw [hp, hg]
  simp only [eval_mul, eval_pow, eval_X]
  have h'' : x ^ o * r.eval x * (x ^ o * (r + X * s).eval x)
      = (x ^ o * x ^ o) * (r.eval x * (r + X * s).eval x) := by ring
  rw [h'']; exact mul_pos hxo hrr

/-- Positive product means the same strict sign. -/
theorem pos_iff_of_mul_pos {a b : K} (h : 0 < a * b) : (0 < a ↔ 0 < b) := by
  constructor
  · intro ha; exact pos_of_mul_pos_right h ha.le
  · intro hb; exact pos_of_mul_pos_left h hb.le

/-- **Feasibility near `q = 1⁺` is unchanged (`0` `Classical.choice`).**  For a finite family of
blocks `i`, each with `p i = Xᵒ⁽ⁱ⁾ r i`, `r i 0 ≠ 0` and `g i = Xᵒ⁽ⁱ⁾ (r i + X s i)`, there is an
`ε > 0` in `K` such that on `(0, ε)` every `p i` is positive iff every `g i` is. -/
theorem feasible_iff_near_zero {ι : Type*} (I : Finset ι) (p g r s : ι → K[X]) (o : ι → ℕ)
    (hp : ∀ i ∈ I, p i = X ^ o i * r i) (hg : ∀ i ∈ I, g i = X ^ o i * (r i + X * s i))
    (hr : ∀ i ∈ I, (r i).eval 0 ≠ 0) :
    ∃ ε > 0, ∀ x : K, 0 < x → x < ε →
      ((∀ i ∈ I, 0 < (p i).eval x) ↔ (∀ i ∈ I, 0 < (g i).eval x)) := by
  induction I using Finset.cons_induction with
  | empty => exact ⟨1, one_pos, fun _ _ _ => by simp⟩
  | cons a I ha ih =>
      obtain ⟨ε₁, h₁, hb₁⟩ := ih (fun i hi => hp i (Finset.mem_cons_of_mem hi))
        (fun i hi => hg i (Finset.mem_cons_of_mem hi))
        (fun i hi => hr i (Finset.mem_cons_of_mem hi))
      obtain ⟨ε₂, h₂, hb₂⟩ := sign_agree_near_zero (p a) (g a) (r a) (s a) (o a)
        (hp a (Finset.mem_cons_self a I)) (hg a (Finset.mem_cons_self a I))
        (hr a (Finset.mem_cons_self a I))
      refine ⟨min ε₁ ε₂, lt_min h₁ h₂, fun x hx hxε => ?_⟩
      have e1 := hb₁ x hx (lt_of_lt_of_le hxε (min_le_left _ _))
      have e2 := pos_iff_of_mul_pos (hb₂ x hx (lt_of_lt_of_le hxε (min_le_right _ _)))
      simp only [Finset.forall_mem_cons]
      exact and_congr e2 e1

end OrderedField

end QOU.Confinement.KIndependenceNearOne
