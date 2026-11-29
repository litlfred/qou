/-
  Feasibility near `q = 1⁺` is unchanged by any perturbation of higher `h`-adic order.

  Setting (thread "Prove the bond rule for any number of particles").  Each two-row block
  character of a chain word is a Laurent polynomial in `q`; after the positive factor `q^L`
  and the substitution `q = 1 + x` it is a real polynomial `p` in `x`.  Changing one window
  from `V³` to `V⁶` changes `p` to `g`.  Exact computation (recorded, not used in any proof
  here) finds, for every block of every bond pattern at three and four particles and every
  window position, that `g − p` vanishes at `x = 0` to strictly higher order than `p`.

  This file proves the general consequence: if `p = Xᵒ · r` with `r 0 ≠ 0` and
  `g = Xᵒ · (r + X · s)`, then `p` and `g` have the same sign on some `(0, ε)`
  (`sign_agree_near_zero`), and the same holds for any finite family of blocks at once
  (`feasible_iff_near_zero`).  So the valuation gap is exactly what makes reading-3
  feasibility near `q = 1⁺` independent of the window exponent.  The valuation gaps
  themselves enter only as hypotheses.

  General mathematics only; no measured number enters.
  Ref: [leitner2026] thread "Prove the bond rule for any number of particles".
-/
import Mathlib.Topology.Algebra.Polynomial
import Mathlib.Topology.MetricSpace.Pseudo.Defs
import Mathlib.Algebra.Order.Field.Basic

namespace QOU.Confinement.KIndependenceNearOne

open Polynomial

/-- A real polynomial nonzero at `0` keeps the sign of its value at `0` on some `[0, ε)`. -/
theorem sign_const_near_zero (r : ℝ[X]) (hr : r.eval 0 ≠ 0) :
    ∃ ε > 0, ∀ x : ℝ, 0 ≤ x → x < ε → 0 < r.eval x * r.eval 0 := by
  have h0 : 0 < r.eval 0 * r.eval 0 := mul_self_pos.mpr hr
  have hc : Continuous fun x => r.eval x * r.eval 0 := (r.continuous.mul continuous_const)
  have hev : ∀ᶠ x in nhds (0 : ℝ), 0 < r.eval x * r.eval 0 :=
    continuousAt_const.eventually_lt hc.continuousAt h0
  obtain ⟨ε, hε, hball⟩ := Metric.eventually_nhds_iff.mp hev
  exact ⟨ε, hε, fun x hx hxε =>
    hball (by rw [Real.dist_eq, sub_zero, abs_of_nonneg hx]; exact hxε)⟩

/-- **Same sign near `0⁺`.**  If `p = Xᵒ r` with `r 0 ≠ 0` and `g = Xᵒ (r + X s)`, then on some
`(0, ε)` the values `p x` and `g x` are both positive or both negative. -/
theorem sign_agree_near_zero (p g r s : ℝ[X]) (o : ℕ) (hp : p = X ^ o * r)
    (hg : g = X ^ o * (r + X * s)) (hr : r.eval 0 ≠ 0) :
    ∃ ε > 0, ∀ x : ℝ, 0 < x → x < ε → 0 < p.eval x * g.eval x := by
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
  -- r x and (r + X s) x share the sign of r 0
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
theorem pos_iff_of_mul_pos {a b : ℝ} (h : 0 < a * b) : (0 < a ↔ 0 < b) := by
  constructor
  · intro ha; exact pos_of_mul_pos_right h ha.le
  · intro hb; exact pos_of_mul_pos_left h hb.le

/-- **Feasibility near `q = 1⁺` is unchanged.**  For a finite family of blocks `i`, each with
`p i = Xᵒ⁽ⁱ⁾ r i`, `r i 0 ≠ 0` and `g i = Xᵒ⁽ⁱ⁾ (r i + X s i)`, there is an `ε > 0` such that on
`(0, ε)` every `p i` is positive exactly when every `g i` is. -/
theorem feasible_iff_near_zero {ι : Type*} (I : Finset ι) (p g r s : ι → ℝ[X]) (o : ι → ℕ)
    (hp : ∀ i ∈ I, p i = X ^ o i * r i) (hg : ∀ i ∈ I, g i = X ^ o i * (r i + X * s i))
    (hr : ∀ i ∈ I, (r i).eval 0 ≠ 0) :
    ∃ ε > 0, ∀ x : ℝ, 0 < x → x < ε →
      ((∀ i ∈ I, 0 < (p i).eval x) ↔ (∀ i ∈ I, 0 < (g i).eval x)) := by
  classical
  induction I using Finset.induction_on with
  | empty => exact ⟨1, one_pos, fun _ _ _ => by simp⟩
  | insert a I ha ih =>
      obtain ⟨ε₁, h₁, hb₁⟩ := ih (fun i hi => hp i (Finset.mem_insert_of_mem hi))
        (fun i hi => hg i (Finset.mem_insert_of_mem hi)) (fun i hi => hr i (Finset.mem_insert_of_mem hi))
      obtain ⟨ε₂, h₂, hb₂⟩ := sign_agree_near_zero (p a) (g a) (r a) (s a) (o a)
        (hp a (Finset.mem_insert_self a I)) (hg a (Finset.mem_insert_self a I))
        (hr a (Finset.mem_insert_self a I))
      refine ⟨min ε₁ ε₂, lt_min h₁ h₂, fun x hx hxε => ?_⟩
      have e1 := hb₁ x hx (lt_of_lt_of_le hxε (min_le_left _ _))
      have e2 := pos_iff_of_mul_pos (hb₂ x hx (lt_of_lt_of_le hxε (min_le_right _ _)))
      simp only [Finset.forall_mem_insert]
      exact and_congr e2 e1

end QOU.Confinement.KIndependenceNearOne
