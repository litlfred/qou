import Mathlib.Algebra.Polynomial.Basic
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
  Feasibility near `q = 1⁺` is unchanged by any perturbation of higher `h`-adic order,
  proved constructively over any strict ordered commutative ring
  `[CommRing K] [LinearOrder K] [IsStrictOrderedRing K]`, with no topology and no division.

  Setting (thread "Prove the bond rule for any number of particles").  Each two-row block
  character of a chain word is a Laurent polynomial in `q`; after the positive factor `q^L`
  and the substitution `q = 1 + x` it is a polynomial `p` in `x`.  Changing one window
  from `V³` to `V⁶` changes `p` to `g`.  Exact computation (recorded, not used in any proof
  here) finds, for every block of every bond pattern at three and four particles and every
  window position, that `g − p` vanishes at `x = 0` to strictly higher order than `p`.

  This file proves the general consequence over any ordered commutative ring `K` (including `ℤ`
  and `ℚ`): if `p = Xᵒ · r` with `r 0 ≠ 0` and `g = Xᵒ · (r + X · s)`, then there is `B > 0` such
  that `p` and `g` have the same sign wherever `0 < x ≤ 1` and `B x < |r 0|`
  (`sign_agree_near_zero`), and the same holds for any finite family of blocks at once
  (`feasible_iff_near_zero`). Over a field the condition `B x < |r 0|` is the interval
  `x < |r 0| / B`; no division is needed to state it.

  General mathematics only; no measured number enters.
  Ref: [leitner2026] thread "Prove the bond rule for any number of particles".
-/

set_option autoImplicit false

namespace QOU.Confinement.KIndependenceNearOne

open Polynomial

section OrderedRing

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Constructive Lipschitz bound at `0` on `[0, 1]` for any polynomial over an ordered commutative ring,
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

/-- A polynomial over `K` nonzero at `0` keeps the sign of its value at `0` wherever
`0 ≤ x ≤ 1` and `B x < |r 0|`, for some `B > 0`. -/
theorem sign_const_near_zero (r : K[X]) (hr : r.eval 0 ≠ 0) :
    ∃ B > 0, ∀ x : K, 0 ≤ x → x ≤ 1 → B * x < |r.eval 0| → 0 < r.eval x * r.eval 0 := by
  obtain ⟨B, hB, hbound⟩ := exists_pos_lipschitz_at_zero r
  refine ⟨B, hB, fun x hx hx1 hxB => ?_⟩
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

/-- **Same sign near `0⁺`.**  If `p = Xᵒ r` with `r 0 ≠ 0` and `g = Xᵒ (r + X s)`, then for some
`B > 0` the values `p x` and `g x` are both positive or both negative wherever `0 < x ≤ 1` and
`B x < |r 0|`. -/
theorem sign_agree_near_zero (p g r s : K[X]) (o : ℕ) (hp : p = X ^ o * r)
    (hg : g = X ^ o * (r + X * s)) (hr : r.eval 0 ≠ 0) :
    ∃ B > 0, ∀ x : K, 0 < x → x ≤ 1 → B * x < |r.eval 0| → 0 < p.eval x * g.eval x := by
  have he : (r + X * s).eval 0 = r.eval 0 := by simp
  have hr' : (r + X * s).eval 0 ≠ 0 := by rw [he]; exact hr
  obtain ⟨B₁, h₁, hb₁⟩ := sign_const_near_zero r hr
  obtain ⟨B₂, h₂, hb₂⟩ := sign_const_near_zero (r + X * s) hr'
  refine ⟨B₁ + B₂, add_pos h₁ h₂, fun x hx hx1 hxB => ?_⟩
  have a := hb₁ x hx.le hx1 (by nlinarith)
  have b := hb₂ x hx.le hx1 (by rw [he]; nlinarith)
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

/-- **Feasibility near `q = 1⁺` is unchanged.**  For a finite family of
blocks `i`, each with `p i = Xᵒ⁽ⁱ⁾ r i`, `r i 0 ≠ 0` and `g i = Xᵒ⁽ⁱ⁾ (r i + X s i)`, there is
`B > 0` in `K` such that wherever `0 < x ≤ 1` and `B x < |r i 0|` for every block, every `p i` is
positive iff every `g i` is. -/
theorem feasible_iff_near_zero {ι : Type*} (I : Finset ι) (p g r s : ι → K[X]) (o : ι → ℕ)
    (hp : ∀ i ∈ I, p i = X ^ o i * r i) (hg : ∀ i ∈ I, g i = X ^ o i * (r i + X * s i))
    (hr : ∀ i ∈ I, (r i).eval 0 ≠ 0) :
    ∃ B > 0, ∀ x : K, 0 < x → x ≤ 1 → (∀ i ∈ I, B * x < |(r i).eval 0|) →
      ((∀ i ∈ I, 0 < (p i).eval x) ↔ (∀ i ∈ I, 0 < (g i).eval x)) := by
  induction I using Finset.cons_induction with
  | empty => exact ⟨1, one_pos, fun _ _ _ _ => by simp⟩
  | cons a I ha ih =>
      obtain ⟨B₁, h₁, hb₁⟩ := ih (fun i hi => hp i (Finset.mem_cons_of_mem hi))
        (fun i hi => hg i (Finset.mem_cons_of_mem hi))
        (fun i hi => hr i (Finset.mem_cons_of_mem hi))
      obtain ⟨B₂, h₂, hb₂⟩ := sign_agree_near_zero (p a) (g a) (r a) (s a) (o a)
        (hp a (Finset.mem_cons_self a I)) (hg a (Finset.mem_cons_self a I))
        (hr a (Finset.mem_cons_self a I))
      refine ⟨B₁ + B₂, add_pos h₁ h₂, fun x hx hx1 hxB => ?_⟩
      have hxB' : ∀ i ∈ Finset.cons a I ha, B₁ * x < |(r i).eval 0| ∧ B₂ * x < |(r i).eval 0| :=
        fun i hi => ⟨by nlinarith [hxB i hi], by nlinarith [hxB i hi]⟩
      have e1 := hb₁ x hx hx1 (fun i hi => (hxB' i (Finset.mem_cons_of_mem hi)).1)
      have e2 := pos_iff_of_mul_pos (hb₂ x hx hx1 (hxB' a (Finset.mem_cons_self a I)).2)
      simp only [Finset.forall_mem_cons]
      exact and_congr e2 e1

end OrderedRing

end QOU.Confinement.KIndependenceNearOne
