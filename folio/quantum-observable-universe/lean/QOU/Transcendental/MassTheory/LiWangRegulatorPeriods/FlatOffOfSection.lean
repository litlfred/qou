import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.InChartChartPoint
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.TendstoInChart
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.TurnsEq
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.ConnFormSymb
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.TransitionSymb
import Mathlib.Geometry.Manifold.HasGroupoid

/-!
# `LiWangRegulatorPeriods`, step 46 of 51: `flatOff_of_section`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T3 flatOff_of_section
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex Metric Set
open scoped Manifold ContDiff TensorProduct

variable {M : Type*} [TopologicalSpace M] [ChartedSpace ℂ M]

/-- A flat section on the complement of `T`, as a function on `M`. -/
theorem flatOff_of_section {U : TopologicalSpace.Opens M} {N : ℕ} {f g : HoloUnits U} {Φ : U →
    (HoloUnits U → ℂ) → ℂˣ}
    (h : IsSection (N • symb f g) Φ) {l m : M → ℂ} (hl : ∀ y : U, l y = f.1 y) (hm : ∀ y : U, m y = g.1 y) :
    ∃ Ψ, FlatOff (U : Set M)ᶜ N l m Ψ := by
  obtain ⟨_⟩ : Nonempty (DecidableEq (HoloUnits U)) := inferInstance
  obtain ⟨_⟩ : Nonempty (DecidablePred (· ∈ U)) := inferInstance
  let Λ : U → ℂ → HoloUnits U → ℂ := fun y u => Function.update (fun a => log (a.1 y)) g u
  have hΛ : ∀ (y : U) u, exp u = m y → IsLog y (Λ y u) := fun y u hu a => by
    by_cases ha : a = g
    · subst ha; simp only [Λ, Function.update_self]; rw [hu, hm]
    · simp only [Λ, Function.update_of_ne ha]; exact exp_log (a.1 y).ne_zero
  have hg : ∀ (y : U) u, Λ y u g = u := fun y u => Function.update_self _ _ _
  have tr : ∀ (y : U) (L L' : HoloUnits U → ℂ), ((transition y L L' (N • symb f g)).toMul : ℂˣ) = f.1 y ^
      (N * turns (L' g - L g)) := by
    intro y L L'
    rw [map_nsmul, toMul_nsmul, transition_symb, mul_comm, zpow_mul, zpow_natCast]
  -- a section depends on the logarithm of `g` only
  have dep : ∀ (y : U) (L L' : HoloUnits U → ℂ), IsLog y L → IsLog y L' → L g = L' g → Φ y L = Φ y L' := by
    intro y L L' h1 h2 h3
    rw [h.shift y L L' h1 h2, tr, h3, sub_self, show turns 0 = 0 from turns_eq
        (by simp), mul_zero, zpow_zero, mul_one]
  let Ψ : M → ℂ → ℂ := fun y u => if hy : y ∈ U then (Φ ⟨y, hy⟩ (Λ ⟨y, hy⟩ u) : ℂ) else 0
  have eΨ : ∀ (y : U) u, Ψ y u = (Φ y (Λ y u) : ℂ) := fun y u => dif_pos y.2
  refine ⟨Ψ, fun y hy u hu => ?_, fun y hy u hu k => ?_, fun y hy q hq hq' => ?_⟩
  · lift y to U using not_not.1 hy
    rw [eΨ]; exact Units.ne_zero _
  · lift y to U using not_not.1 hy
    have hu' : exp (u + k * (2 * Real.pi * I)) = m y := by rw [exp_add, exp_int_mul_two_pi_mul_I, mul_one, hu]
    rw [eΨ, eΨ, h.shift y _ _ (hΛ y u hu) (hΛ y _ hu'), tr, hg, hg, add_sub_cancel_left, turns_eq rfl,
        Units.val_mul,
      Units.val_zpow_eq_zpow_val, hl]
  · lift y to U using not_not.1 hy
    -- logarithms near `y`
    have ex : ∃ L : U → HoloUnits U → ℂ, (∀ x, IsLog x (L x)) ∧ (∀ a, ContinuousAt (fun x => L x a) y) ∧
        ∀ᶠ x in 𝓝 y, L x g = q x := by
      have hq'' : ∀ᶠ x : U in 𝓝 y, exp (q x) = m x := continuous_subtype_val.continuousAt.eventually hq'
      have loc_log : ∀ a : HoloUnits U, ∃ b : U → ℂ, (∀ x, exp (b x) = a.1 x) ∧ ContinuousAt b y := by
        intro a
        have ca : ContinuousAt (fun x => (a.1 x : ℂ)) y := by
          have h1 : ContinuousAt (fun x => inChart y (fun x => (a.1 x : ℂ)) (chartAt ℂ y x)) y :=
            ContinuousAt.comp (g := inChart y fun x => (a.1 x : ℂ)) (a.2 y).continuousAt
                ((chartAt ℂ y).continuousAt (mem_chart_source ℂ y))
          refine h1.congr ?_
          filter_upwards [(chartAt ℂ y).open_source.mem_nhds (mem_chart_source ℂ y)] with x hx
          simp only [inChart]; rw [(chartAt ℂ y).left_inv hx]
        refine ⟨fun x => log (a.1 x / a.1 y) + log (a.1 y), fun x => ?_, ?_⟩
        · rw [exp_add, exp_log (div_ne_zero (a.1 x).ne_zero (a.1 y).ne_zero), exp_log (a.1 y).ne_zero,
            div_mul_cancel₀ _ (a.1 y).ne_zero]
        · refine ContinuousAt.add (ContinuousAt.clog (ca.div_const _) ?_) continuousAt_const
          rw [div_self (a.1 y).ne_zero]; exact one_mem_slitPlane
      choose b hb1 hb2 using loc_log
      let bg : U → ℂ := fun x => if exp (q x) = m x then q x else log (g.1 x)
      have hbg : ∀ᶠ x in 𝓝 y, bg x = q x := by filter_upwards [hq''] with x hx; exact if_pos hx
      refine ⟨fun x => Function.update (fun a => b a x) g (bg x), fun x a => ?_, fun a => ?_, ?_⟩
      · by_cases ha : a = g
        · subst ha; beta_reduce; rw [Function.update_self]; simp only [bg]; split_ifs with h1
          · rw [h1, hm]
          · exact exp_log (a.1 x).ne_zero
        · beta_reduce; rw [Function.update_of_ne ha]; exact hb1 a x
      · by_cases ha : a = g
        · subst ha; simp only [Function.update_self]
          exact (ContinuousAt.comp (g := q) hq continuous_subtype_val.continuousAt).congr
              (EventuallyEq.symm hbg)
        · simp only [Function.update_of_ne ha]; exact hb2 a
      · filter_upwards [hbg] with x hx; rw [Function.update_self, hx]
    obtain ⟨L, L1, L2, L3⟩ := ex
    have hf := h.flat y L L1 L2
    have pe : chartPoint (y : M) = chartPoint y := rfl
    have se := U.chartAt_subtype_val_symm_eventuallyEq (H := ℂ) (x := y)
    have e1 : (inChart (y : M) fun x => Ψ x (q x)) =ᶠ[𝓝 (chartPoint (y : M))] inChart y fun x => (Φ x
        (L x) : ℂ) := by
      have h1 := (tendsto_inChart y).eventually (L3.and (continuous_subtype_val.continuousAt.eventually hq'))
      filter_upwards [se, h1] with w h2 h3
      simp only [inChart]; rw [h2]; simp only [Function.comp]
      rw [eΨ, dep _ _ _ (hΛ _ _ h3.2) (L1 _) (by rw [hg]; exact h3.1.symm)]
    have e2 : inChart (y : M) l =ᶠ[𝓝 (chartPoint (y : M))] inChart y fun x => (f.1 x : ℂ) := by
      filter_upwards [se] with w h2
      simp only [inChart]; rw [h2]; exact hl _
    refine (HasDerivAt.congr_of_eventuallyEq (hf : HasDerivAt _ _ (chartPoint (y : M))) e1).congr_deriv ?_
    have v := e1.self_of_nhds
    rw [inChart_chartPoint] at v
    rw [v, e2.deriv_eq, hl, ← L3.self_of_nhds]
    have : inChart y (fun x => (Φ x (L x) : ℂ)) (chartPoint (y : M)) = Φ y (L y) := inChart_chartPoint y _
    rw [this, map_nsmul, connForm_symb, nsmul_eq_mul]; unfold dlog
    rw [pe]; ring

end QOU.MassTheory.LiWangRegulatorPeriods
