/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SeriesDuality.DualSmall

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `dual`

Duality of the `q`-hypergeometric series and the dual series.

Archimedean step: T3 `dual`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι]

variable {a b : ι → ℂ} {q : ℂ}

/-- **Duality of the series**, for all `t` off the poles. -/
theorem dual [DecidableEq ι] (h : GenericParam a b q) {m : ℕ} (hm : m < Fintype.card ι) {t : ℂ} (ht : ∀ n : ℕ, t * q ^ n ≠ 1)
    (ht' : ∀ n : ℕ, (t * ∏ i, q * a i / b i) * q ^ n ≠ 1) : nodeSum a b q m t = if m = 0 then (1 - t)⁻¹ else 0 := by
  set C := ∏ i, q * a i / b i
  let G : Set ℂ := {t | (∀ n : ℕ, t * q ^ n ≠ 1) ∧ ∀ n : ℕ, (t * C) * q ^ n ≠ 1}
  have hsub : ∀ c : ℂ, {t : ℂ | t * c = 1}.Subsingleton := fun c s hs t ht => by
    have hc : c ≠ 0 := by rintro rfl; simp at hs
    exact mul_right_cancel₀ hc (hs.trans ht.symm)
  have hG : Gᶜ.Countable := by
    refine ((Set.countable_iUnion fun n : ℕ => (hsub (q ^ n)).countable).union (Set.countable_iUnion fun n : ℕ => (hsub (C * q ^ n)).countable)).mono fun t ht => ?_
    by_contra hcon
    simp only [mem_union, mem_iUnion, not_or, not_exists, mem_setOf_eq] at hcon
    exact ht ⟨hcon.1, fun n => by rw [mul_assoc]; exact hcon.2 n⟩
  have hGc : IsPreconnected G := by
    have := isPreconnected_compl_countable hG
    rwa [compl_compl] at this
  have a1 : AnalyticOnNhd ℂ (nodeSum a b q m) G := fun t ht => by
    unfold nodeSum
    refine Finset.analyticAt_fun_sum _ fun j _ => analyticAt_const.mul (AnalyticAt.mul ?_ ?_)
    · refine (qhCont_ana (h.fw j (q ^ m * t)) fun n => ?_).along (u := fun t => nodeParam a b q j (q ^ m * t)) ?_ rfl
      · have := ht.1 (n + m); simp only [nodeParam]; rw [pow_add] at this; intro h2; exact this (by rw [← h2]; ring)
      · exact (analyticAt_const.mul analyticAt_id).prod analyticAt_const
    · refine (qhCont_ana (h.gw j t) fun n => ht.2 n).along (u := fun t => dualNodeParam a b q j t) ?_ rfl
      exact (analyticAt_id.mul analyticAt_const).prod analyticAt_const
  have a2 : AnalyticOnNhd ℂ (fun t : ℂ => if m = 0 then (1 - t)⁻¹ else 0) G := fun t ht => by
    split_ifs
    · refine (analyticAt_const.sub analyticAt_id).inv (sub_ne_zero.2 fun h2 => ht.1 0 ?_)
      rw [pow_zero, mul_one]; exact h2.symm
    · exact analyticAt_const
  refine a1.eqOn_of_preconnected_of_eventuallyEq a2 hGc (z₀ := 0) ⟨by simp, by simp⟩ ?_ ⟨ht, ht'⟩
  have c1 : ContinuousAt (fun t : ℂ => ‖t‖) 0 := by fun_prop
  have c2 : ContinuousAt (fun t : ℂ => ‖t * C‖) 0 := by fun_prop
  filter_upwards [c1.eventually (gt_mem_nhds (b := 1) (by simp)), c2.eventually (gt_mem_nhds (b := 1) (by simp))] with t h1 h2
  exact dual_small h hm h1 h2

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
