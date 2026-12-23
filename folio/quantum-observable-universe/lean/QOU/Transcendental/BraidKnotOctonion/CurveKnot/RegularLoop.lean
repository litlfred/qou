/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.CurveKnot.KnotType
import Mathlib.Analysis.NormedSpace.HahnBanach.Extension
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Shift
import Mathlib.Topology.UniformSpace.HeineCantor

/-!
# A regular closed curve has a knot type

`IsRegularLoop γ`: `γ : ℝ → E` has period `1`, is differentiable with continuous nowhere-zero
derivative, and is injective on `[0, 1)`. Such a curve satisfies `FineBounds`
(`IsRegularLoop.exists_fineBounds`), so it has exactly one knot type
(`IsRegularLoop.existsUnique_isKnotTypeOf`).

* The Lipschitz constant is a bound on `‖γ'‖` over one period, by the mean value inequality.
* The window: `‖γ'‖` has a positive minimum `m` over one period and `γ'` is uniformly continuous,
  so on a short window from `a`, `γ'` stays within `m/2` of `γ' a`. A functional of norm one
  equal to `‖γ' a‖` at `γ' a` then has derivative above `m/2` along `γ` there.
* The separation: on the compact set of pairs of times in `[0, 1] × [0, 2]` between `δ/4` and
  `1 - δ/4` apart, `‖γ t - γ s‖` is positive, by injectivity, and attains its minimum.

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

open Set Function

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- **A regular closed curve of period `1`.** -/
structure IsRegularLoop (γ : ℝ → E) : Prop where
  periodic : Periodic γ 1
  differentiable : Differentiable ℝ γ
  continuous_deriv : Continuous (deriv γ)
  deriv_ne_zero : ∀ t, deriv γ t ≠ 0
  injOn : InjOn γ (Ico 0 1)

/-- Values of a function of period `1` are values on `[0, 1)`. -/
lemma _root_.Function.Periodic.eq_fract {F : Type*} {g : ℝ → F} (hg : Periodic g 1) (t : ℝ) :
    g t = g (Int.fract t) := by
  rw [Int.fract, ← (hg.sub_int_mul_eq ⌊t⌋), mul_one]

namespace IsRegularLoop

variable {γ : ℝ → E} (hγ : IsRegularLoop γ)
include hγ

lemma periodic_deriv : Periodic (deriv γ) 1 := fun t => by
  rw [← deriv_comp_add_const]
  congr 1; funext x; exact hγ.periodic x

/-- `γ` is Lipschitz. -/
lemma exists_lip : ∃ M, 0 ≤ M ∧ ∀ s t, ‖γ t - γ s‖ ≤ M * |t - s| := by
  obtain ⟨C, hC⟩ := (isCompact_Icc (a := (0 : ℝ)) (b := 1)).exists_bound_of_continuousOn
    hγ.continuous_deriv.continuousOn
  have hb : ∀ x, ‖deriv γ x‖ ≤ max C 0 := fun x => by
    rw [hγ.periodic_deriv.eq_fract]
    exact (hC _ ⟨Int.fract_nonneg x, (Int.fract_lt_one x).le⟩).trans (le_max_left _ _)
  refine ⟨max C 0, le_max_right _ _, fun s t => ?_⟩
  have := convex_univ.norm_image_sub_le_of_norm_deriv_le (fun x _ => hγ.differentiable x)
    (fun x _ => hb x) (mem_univ s) (mem_univ t)
  rwa [Real.norm_eq_abs] at this

/-- `‖γ'‖` has a positive lower bound. -/
lemma exists_deriv_lower : ∃ m, 0 < m ∧ ∀ x, m ≤ ‖deriv γ x‖ := by
  obtain ⟨x₀, hx₀, hmin⟩ := (isCompact_Icc (a := (0 : ℝ)) (b := 1)).exists_isMinOn
    (nonempty_Icc.mpr zero_le_one) hγ.continuous_deriv.norm.continuousOn
  refine ⟨‖deriv γ x₀‖, norm_pos_iff.mpr (hγ.deriv_ne_zero x₀), fun x => ?_⟩
  rw [hγ.periodic_deriv.eq_fract x]
  exact hmin ⟨Int.fract_nonneg x, (Int.fract_lt_one x).le⟩

/-- `γ'` is uniformly continuous. -/
lemma exists_deriv_close {ε : ℝ} (hε : 0 < ε) :
    ∃ δ, 0 < δ ∧ δ ≤ 1 ∧ ∀ s t, |t - s| ≤ δ → ‖deriv γ t - deriv γ s‖ < ε := by
  obtain ⟨δ₀, hδ₀, hδ⟩ := Metric.uniformContinuousOn_iff.mp
    ((isCompact_Icc (a := (-1 : ℝ)) (b := 2)).uniformContinuousOn_of_continuous
      hγ.continuous_deriv.continuousOn) ε hε
  refine ⟨min (δ₀ / 2) 1, by positivity, min_le_right _ _, fun s t hst => ?_⟩
  have hδ' := min_le_left (δ₀ / 2) 1
  have h1 := min_le_right (δ₀ / 2) 1
  set k : ℤ := ⌊s⌋
  have hs : deriv γ s = deriv γ (s - k * 1) := (hγ.periodic_deriv.sub_int_mul_eq k).symm
  have ht : deriv γ t = deriv γ (t - k * 1) := (hγ.periodic_deriv.sub_int_mul_eq k).symm
  rw [hs, ht, mul_one, ← dist_eq_norm]
  have hk1 := Int.floor_le s; have hk2 := Int.lt_floor_add_one s
  have := abs_le.mp (hst.trans (h1))
  refine hδ _ ⟨by linarith, by linarith⟩ _ ⟨by linarith, by linarith⟩ ?_
  rw [Real.dist_eq, show t - k - (s - k) = t - s by ring]
  linarith

/-- **The window.** -/
lemma exists_window : ∃ δ, 0 < δ ∧ δ ≤ 1 ∧
    ∀ a, ∃ f : E →ₗ[ℝ] ℝ, StrictMonoOn (fun s => f (γ s)) (Icc a (a + δ)) := by
  obtain ⟨m, hm, hmx⟩ := hγ.exists_deriv_lower
  obtain ⟨δ, hδ, hδ1, hclose⟩ := hγ.exists_deriv_close (half_pos hm)
  refine ⟨δ, hδ, hδ1, fun a => ?_⟩
  obtain ⟨g, hg1, hga⟩ := exists_dual_vector ℝ (deriv γ a) (hγ.deriv_ne_zero a)
  refine ⟨(g : E →ₗ[ℝ] ℝ), ?_⟩
  have hd : ∀ x, HasDerivAt (fun s => g (γ s)) (g (deriv γ x)) x := fun x =>
    g.hasFDerivAt.comp_hasDerivAt x (hγ.differentiable x).hasDerivAt
  refine strictMonoOn_of_hasDerivWithinAt_pos (convex_Icc _ _)
    (fun x _ => (hd x).continuousAt.continuousWithinAt) (fun x _ => (hd x).hasDerivWithinAt)
    (fun x hx => ?_)
  have hx' := interior_subset hx
  have hc := hclose a x (by rw [abs_le]; constructor <;> linarith [hx'.1, hx'.2])
  have hle : |g (deriv γ x - deriv γ a)| ≤ ‖deriv γ x - deriv γ a‖ := by
    have := g.le_opNorm (deriv γ x - deriv γ a)
    rwa [hg1, one_mul, Real.norm_eq_abs] at this
  rw [map_sub] at hle
  have hga' : g (deriv γ a) = ‖deriv γ a‖ := by simpa using hga
  have := hmx a
  show 0 < g (deriv γ x)
  linarith [(abs_le.mp hle).1]

/-- Points of `γ` at times less than one period apart, but not equal, are distinct. -/
lemma ne_of_lt_of_lt_one {s t : ℝ} (hst : s < t) (ht : t < s + 1) : γ s ≠ γ t := by
  intro e
  rw [hγ.periodic.eq_fract s, hγ.periodic.eq_fract t] at e
  have := hγ.injOn ⟨Int.fract_nonneg s, Int.fract_lt_one s⟩
    ⟨Int.fract_nonneg t, Int.fract_lt_one t⟩ e
  rw [Int.fract, Int.fract, sub_eq_sub_iff_sub_eq_sub] at this
  -- `t - s` would be an integer strictly between `0` and `1`
  have h0 : (0 : ℝ) < (⌊t⌋ : ℝ) - ⌊s⌋ := by linarith
  have h1 : (⌊t⌋ : ℝ) - ⌊s⌋ < 1 := by linarith
  have h0' : (0 : ℤ) < ⌊t⌋ - ⌊s⌋ := by exact_mod_cast h0
  have h1' : ⌊t⌋ - ⌊s⌋ < (1 : ℤ) := by exact_mod_cast h1
  omega

/-- **The separation.** -/
lemma exists_far {δ : ℝ} (hδ : 0 < δ) (hδ1 : δ ≤ 1) :
    ∃ η, 0 < η ∧ ∀ s t, δ / 4 ≤ t - s → t - s ≤ 1 - δ / 4 → η ≤ ‖γ t - γ s‖ := by
  set C : Set (ℝ × ℝ) := (Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 2) ∩
    {p | δ / 4 ≤ p.2 - p.1 ∧ p.2 - p.1 ≤ 1 - δ / 4}
  have hC : IsCompact C := (isCompact_Icc.prod isCompact_Icc).inter_right
    ((isClosed_le continuous_const (continuous_snd.sub continuous_fst)).inter
      (isClosed_le (continuous_snd.sub continuous_fst) continuous_const))
  have hne : C.Nonempty := ⟨(0, δ / 4), ⟨⟨⟨le_rfl, zero_le_one⟩, ⟨by positivity, by linarith⟩⟩,
    by simp, by simp; linarith⟩⟩
  have hcont : Continuous fun p : ℝ × ℝ => ‖γ p.2 - γ p.1‖ :=
    ((hγ.differentiable.continuous.comp continuous_snd).sub
      (hγ.differentiable.continuous.comp continuous_fst)).norm
  obtain ⟨p₀, hp₀, hmin⟩ := hC.exists_isMinOn hne hcont.continuousOn
  refine ⟨‖γ p₀.2 - γ p₀.1‖, ?_, fun s t h1 h2 => ?_⟩
  · obtain ⟨-, hd1, hd2⟩ := hp₀
    exact norm_pos_iff.mpr (sub_ne_zero.mpr (hγ.ne_of_lt_of_lt_one (s := p₀.1) (t := p₀.2)
      (by linarith) (by linarith)).symm)
  · set k : ℤ := ⌊s⌋
    have hs : γ s = γ (s - k * 1) := (hγ.periodic.sub_int_mul_eq k).symm
    have ht : γ t = γ (t - k * 1) := (hγ.periodic.sub_int_mul_eq k).symm
    have hk1 := Int.floor_le s; have hk2 := Int.lt_floor_add_one s
    rw [hs, ht, mul_one]
    refine hmin (a := (s - k, t - k)) ⟨⟨⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩⟩,
      by simp only [mem_setOf_eq]; constructor <;> linarith⟩

/-- **A regular closed curve satisfies `FineBounds`.** -/
theorem exists_fineBounds : ∃ δ η M, FineBounds γ δ η M := by
  obtain ⟨δ, hδ, hδ1, hwin⟩ := hγ.exists_window
  obtain ⟨η, hη, hfar⟩ := hγ.exists_far hδ hδ1
  obtain ⟨M, hM, hlip⟩ := hγ.exists_lip
  exact ⟨δ, η, M, hγ.periodic, hδ, hη, hM, hwin, hfar, hlip⟩

/-- **A regular closed curve has exactly one knot type.** -/
theorem existsUnique_isKnotTypeOf : ∃! K, IsKnotTypeOf γ K := by
  obtain ⟨δ, η, M, hB⟩ := hγ.exists_fineBounds
  exact hB.existsUnique_isKnotTypeOf

end IsRegularLoop

end QOU.MathlibExt.PL
