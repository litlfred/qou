import Mathlib.Analysis.Calculus.ContDiff.RCLike
import Mathlib.Analysis.ODE.PicardLindelof
import Mathlib.Analysis.ODE.Gronwall
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-!
# The global flow of a smooth vector field with compact support

* `exists_integralCurve`: every point has an integral curve defined for all times;
* `integralCurve_unique`: it is unique;
* `eq_of_reparam`: a curve that follows the direction of the field, with a positive speed factor `r`, is
  the integral curve up to the change of time `∫ r`.
-/

set_option autoImplicit false

open Set Topology MeasureTheory
open scoped ContDiff NNReal

namespace MathlibExt.LipschitzFlow

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {v : E → E}

theorem exists_lipschitz (hv : ContDiff ℝ ∞ v) (hc : HasCompactSupport v) :
    ∃ C : ℝ≥0, LipschitzWith C v := hv.lipschitzWith_of_hasCompactSupport hc (by simp)

/-- **Uniqueness.** -/
theorem integralCurve_unique {C : ℝ≥0} (hC : LipschitzWith C v) {γ γ' : ℝ → E}
    (h : ∀ t, HasDerivAt γ (v (γ t)) t) (h' : ∀ t, HasDerivAt γ' (v (γ' t)) t) (h0 : γ 0 = γ' 0) :
    γ = γ' :=
  ODE_solution_unique_univ (v := fun _ => v) (s := fun _ => univ) (K := C) (t₀ := 0)
    (fun _ => hC.lipschitzOnWith) (fun t => ⟨h t, mem_univ _⟩) (fun t => ⟨h' t, mem_univ _⟩) h0

/-- **Existence for all times.** -/
theorem exists_integralCurve [CompleteSpace E] (hv : ContDiff ℝ ∞ v) (hc : HasCompactSupport v) (x : E) :
    ∃ γ : ℝ → E, γ 0 = x ∧ ∀ t, HasDerivAt γ (v (γ t)) t := by
  obtain ⟨C, hC⟩ := exists_lipschitz hv hc
  obtain ⟨M, hM⟩ : ∃ M, ∀ y, ‖v y‖ ≤ M := hv.continuous.bounded_above_of_compact_support hc
  have hM0 : 0 ≤ M := (norm_nonneg _).trans (hM x)
  -- a solution on `[-T, T]` for every `T`
  have loc : ∀ n : ℕ, ∃ γ : ℝ → E, γ 0 = x ∧
      ∀ t ∈ Ioo (-((n : ℝ) + 1)) ((n : ℝ) + 1), HasDerivAt γ (v (γ t)) t := fun n => by
    have hT : (0 : ℝ) < (n : ℝ) + 1 := by positivity
    have hpl : IsPicardLindelof (fun _ => v) (tmin := -((n : ℝ) + 1)) (tmax := (n : ℝ) + 1)
        ⟨0, by constructor <;> linarith⟩ x (M.toNNReal * ((n : ℝ) + 1).toNNReal) 0 M.toNNReal C :=
      { lipschitzOnWith := fun _ _ => hC.lipschitzOnWith
        continuousOn := fun _ _ => continuousOn_const
        norm_le := fun _ _ y _ => by rw [Real.coe_toNNReal _ hM0]; exact hM y
        mul_max_le := by
          simp }
    obtain ⟨γ, h0, h1⟩ := hpl.exists_eq_forall_mem_Icc_hasDerivWithinAt₀
    exact ⟨γ, h0, fun t ht => (h1 t (Ioo_subset_Icc_self ht)).hasDerivAt (Icc_mem_nhds ht.1 ht.2)⟩
  choose γ h0 h1 using loc
  have agree : ∀ m n : ℕ, m ≤ n → EqOn (γ m) (γ n) (Ioo (-((m : ℝ) + 1)) ((m : ℝ) + 1)) := by
    intro m n hmn
    have hmn' : (m : ℝ) ≤ n := by exact_mod_cast hmn
    have hm : (0 : ℝ) < (m : ℝ) + 1 := by positivity
    exact ODE_solution_unique_of_mem_Ioo (v := fun _ => v) (s := fun _ => univ) (K := C) (t₀ := 0)
      (fun _ _ => hC.lipschitzOnWith) ⟨by linarith, hm⟩ (fun t ht => ⟨h1 m t ht, mem_univ _⟩)
      (fun t ht => ⟨h1 n t ⟨by linarith [ht.1], by linarith [ht.2]⟩, mem_univ _⟩) (by rw [h0, h0])
  refine ⟨fun t => γ ⌈|t|⌉₊ t, h0 _, fun t => ?_⟩
  have ht : ∀ s : ℝ, s ∈ Ioo (-((⌈|s|⌉₊ : ℝ) + 1)) ((⌈|s|⌉₊ : ℝ) + 1) := fun s => by
    have h := Nat.le_ceil |s|
    exact abs_lt.1 (by linarith)
  set n := ⌈|t|⌉₊ with hn
  have hev : (fun s => γ ⌈|s|⌉₊ s) =ᶠ[𝓝 t] γ (n + 1) := by
    have ho : ∀ᶠ s in 𝓝 t, |s| < (n : ℝ) + 1 :=
      continuous_abs.continuousAt.eventually (gt_mem_nhds (by linarith [Nat.le_ceil |t|]))
    filter_upwards [ho] with s hs
    exact agree _ _ (Nat.ceil_le.2 (by push_cast; linarith)) (ht s)
  have hd : HasDerivAt (γ (n + 1)) (v (γ (n + 1) t)) t := h1 _ t
    ⟨by push_cast; linarith [(ht t).1], by push_cast; linarith [(ht t).2]⟩
  rw [← hev.eq_of_nhds] at hd
  exact hd.congr_of_eventuallyEq hev

/-- **Change of time.** -/
theorem eq_of_reparam {C : ℝ≥0} (hC : LipschitzWith C v) {γ c : ℝ → E} {r : ℝ → ℝ} {b B : ℝ}
    (hr : Continuous r) (hB : ∀ t ∈ Icc 0 b, |r t| ≤ B)
    (hγ : ∀ t, HasDerivAt γ (v (γ t)) t) (hc : ∀ t ∈ Icc 0 b, HasDerivAt c (r t • v (c t)) t)
    (h0 : γ 0 = c 0) : ∀ t ∈ Icc 0 b, γ (∫ x in (0 : ℝ)..t, r x) = c t := by
  have dS : ∀ t, HasDerivAt (fun t => ∫ x in (0 : ℝ)..t, r x) (r t) t := fun t =>
    intervalIntegral.integral_hasDerivAt_right (hr.intervalIntegrable _ _)
      (hr.stronglyMeasurableAtFilter _ _) hr.continuousAt
  have dγ : ∀ t, HasDerivAt (fun t => γ (∫ x in (0 : ℝ)..t, r x))
      (r t • v (γ (∫ x in (0 : ℝ)..t, r x))) t := fun t => (hγ _).scomp t (dS t)
  refine ODE_solution_unique_of_mem_Icc_right (v := fun t x => r t • v x) (s := fun _ => univ)
    (K := B.toNNReal * C) (fun t ht => ?_) (fun t _ => (dγ t).continuousAt.continuousWithinAt)
    (fun t _ => (dγ t).hasDerivWithinAt) (fun _ _ => mem_univ _)
    (fun t ht => (hc t ht).continuousAt.continuousWithinAt)
    (fun t ht => (hc t (Ico_subset_Icc_self ht)).hasDerivWithinAt) (fun _ _ => mem_univ _) (by simpa using h0)
  refine LipschitzOnWith.of_dist_le_mul fun x _ y _ => ?_
  have hb := hB t (Ico_subset_Icc_self ht)
  have hB0 : 0 ≤ B := (abs_nonneg _).trans hb
  rw [dist_eq_norm, ← smul_sub, norm_smul, Real.norm_eq_abs, ← dist_eq_norm, NNReal.coe_mul,
    Real.coe_toNNReal _ hB0, mul_assoc]
  exact mul_le_mul hb (hC.dist_le_mul x y) dist_nonneg hB0

end MathlibExt.LipschitzFlow
