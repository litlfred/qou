import QOU.Transcendental.MathlibExt.ReebFlow.Flow.IntegralCurveUnique

/-!
# Flow, step 2 of 3: `exists_integralCurve`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.Flow.IntegralCurveUnique`.

Archimedean step: T3 exists_integralCurve
-/

set_option autoImplicit false

open Set Topology MeasureTheory

open scoped ContDiff NNReal

namespace MathlibExt.LipschitzFlow

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {v : E → E}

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

end MathlibExt.LipschitzFlow
