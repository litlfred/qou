import QOU.Transcendental.MathlibExt.CutoffGrowth.ExistsNormIteratedFDerivProdLe

/-!
# The growth of a cutoff function, step 6 of 7: `exists_norm_iteratedFDeriv_prod_bump_le`

The overview is in `QOU.Transcendental.MathlibExt.CutoffGrowth`.

Archimedean step: T3 `SmoothForms.exists_norm_iteratedFDeriv_prod_bump_le`
-/

namespace MathlibExt.SmoothForms

open Set TopologicalSpace
open scoped Topology ContDiff

section Composition

variable {X E V W : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup V]
  [NormedSpace ℝ V] [NormedAddCommGroup W] [NormedSpace ℝ W] {o : E} {H : X → ℝ}

/-- **The growth of a product of bump functions of real functions.**  It is enough to bound the
derivatives of the functions at the points where all of them are small. -/
theorem exists_norm_iteratedFDeriv_prod_bump_le (hH : ∀ x, 1 ≤ H x) {ι : Type*} [Fintype ι]
    (β : ContDiffBump (0 : ℝ)) {s : ι → X → E → ℝ} (hs : ∀ i x, ContDiffAt ℝ ∞ (s i x) o)
    (hs' : ∀ i j, ∃ C, ∀ x, (∀ k, |s k x o| ≤ β.rOut) →
      ‖iteratedFDeriv ℝ (j + 1) (s i x) o‖ ≤ C * H x ^ (j + 1)) (j : ℕ) :
    ∃ C, 0 ≤ C ∧ ∀ x, ‖iteratedFDeriv ℝ j (fun y => ∏ i, β (s i x y)) o‖ ≤ C * H x ^ j := by
  let X' : Type _ := {x : X // ∀ k, |s k x o| ≤ β.rOut}
  have hβ (j : ℕ) : ∃ C, ∀ r : ℝ, ‖iteratedFDeriv ℝ j β r‖ ≤ C := by
    have h₁ : Continuous (iteratedFDeriv ℝ j β) :=
      (β.contDiff (n := j)).continuous_iteratedFDeriv le_rfl
    exact (β.hasCompactSupport.iteratedFDeriv j).exists_bound_of_continuous h₁
  let H' : X' → ℝ := fun x => H x.1
  have hH' (x : X') : 1 ≤ H' x := hH x.1
  let u : ι → X' → E → ℝ := fun i x => s i x.1
  have hu (i : ι) (x : X') : ContDiffAt ℝ ∞ (u i x) o := hs i x.1
  have hu' (i : ι) (j : ℕ) : ∃ C, ∀ x, ‖iteratedFDeriv ℝ (j + 1) (u i x) o‖ ≤ C * H' x ^ (j + 1) :=
    (hs' i j).imp fun _ h x => h x.1 x.2
  have hβu (i : ι) (j : ℕ) : ∃ C, 0 ≤ C ∧
      ∀ x, ‖iteratedFDeriv ℝ j (fun y => β (u i x y)) o‖ ≤ C * H' x ^ j :=
    exists_norm_iteratedFDeriv_comp_le hH' (hu i) (fun _ => β.contDiffAt) (hu' i)
      (fun j => (hβ j).imp fun _ h _ => h _) j
  have hβs (i : ι) (x : X') : ContDiffAt ℝ ∞ (fun y => β (u i x y)) o :=
    ContDiffAt.comp (g := β) o β.contDiffAt (hu i x)
  obtain ⟨C, hC, h⟩ := exists_norm_iteratedFDeriv_prod_le hH' Finset.univ
    (χ := fun i x y => β (u i x y)) (fun i _ x => hβs i x) (fun i _ => hβu i) j
  refine ⟨C, hC, fun x => ?_⟩
  by_cases hx : ∀ k, |s k x o| ≤ β.rOut
  · exact h ⟨x, hx⟩
  · obtain ⟨k, hk⟩ := not_forall.1 hx
    have h₁ : (fun y => ∏ i, β (s i x y)) =ᶠ[𝓝 o] fun _ => 0 := by
      filter_upwards [(hs k x).continuousAt.abs.eventually (lt_mem_nhds (not_le.1 hk))] with y hy
      refine Finset.prod_eq_zero (Finset.mem_univ k) (β.zero_of_le_dist ?_)
      rw [Real.dist_eq, sub_zero]
      exact hy.le
    rw [(h₁.iteratedFDeriv ℝ j).eq_of_nhds]
    have h₂ : iteratedFDeriv ℝ j (fun _ : E => (0 : ℝ)) o = 0 := by
      rw [← Pi.zero_def, iteratedFDeriv_zero, Pi.zero_apply]
    rw [h₂, norm_zero]
    exact mul_nonneg hC (pow_nonneg (zero_le_one.trans (hH x)) _)

end Composition

end MathlibExt.SmoothForms
