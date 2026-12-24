import QOU.Transcendental.MathlibExt.CompactSurface.Correction.ErrorContDiffAt

/-!
# Solving `∂̄ u = Ω` up to an integral operator

A `(0,1)`-form is a family `Ω i` on the discs of a cover, with the rule `Compat`. `exists_dbar`:
from Cauchy transforms in the discs one gets a function whose `∂̄` differs from the form by an
error with a continuous kernel.

Archimedean step: T3 exists_dbar
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology Metric Dolbeault
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] {ι : Type*} [Fintype ι]

namespace DiscCover

variable (C : DiscCover X ι)

section cutoff

variable {χ : ℂ → ℂ} (hχ : ContDiff ℝ 2 χ) (h1 : ∀ w, ‖w‖ ≤ 2 → χ w = 1)
  (h0 : ∀ w, 3 < ‖w‖ → χ w = 0)
include hχ h1 h0

/-- **Correction of the local solutions.** If `g` solves the integral equation, the Cauchy
transforms of the `g i` glue to a function `u` with `∂̄u = Ω`. -/
theorem exists_dbar {ψ : ι → ℂ → ℂ} (hψ : ∀ i, ContDiff ℝ 2 (ψ i))
    (hψ0 : ∀ i w, 3 / 4 < ‖w‖ → ψ i w = 0) (hψ1 : ∀ x, ∑ i, ext (C.e i) (ψ i) x = 1)
    {Ω : ι → ℂ → ℂ} (hΩ : C.Compat Ω) (hΩs : ∀ i w, ‖w‖ < 1 → ContDiffAt ℝ 1 (Ω i) w)
    {g : ι → ℂ → ℂ} (hg : ∀ i, ContinuousOn (g i) (closedBall 0 1))
    (hg0 : ∀ i w, 3 / 4 < ‖w‖ → g i w = 0)
    (heq : ∀ i w, ‖w‖ ≤ 1 → g i w +
      ψ i w * ∑ l, C.θ χ i l w * cauchy (g l) (C.e l ((C.e i).symm w)) = ψ i w * Ω i w) :
    ∃ u : X → ℂ, ∀ i w, ‖w‖ < 1 → DifferentiableAt ℝ (fun w => u ((C.e i).symm w)) w ∧
      dzbar (fun w => u ((C.e i).symm w)) w = Ω i w := by
  have hg1 : ∀ i w, 1 < ‖w‖ → g i w = 0 := fun i w hw => hg0 i w (by linarith)
  let E : ι → ℂ → ℂ := fun i w => ∑ l, C.θ χ i l w * cauchy (g l) (C.e l ((C.e i).symm w))
  have hgE : ∀ i w, ‖w‖ ≤ 1 → g i w = ψ i w * (Ω i w - E i w) := fun i w hw => by
    linear_combination heq i w hw
  have hT : ∀ i w, ‖w‖ < 1 → w ∈ (C.e i).target := fun i w hw =>
    C.mem_target i (hw.le.trans (by norm_num))
  have hsm : ∀ i, ContDiff ℝ 1 (g i) := fun i => by
    refine contDiff_iff_contDiffAt.2 fun w => ?_
    rcases lt_or_ge ‖w‖ 1 with hw | hw
    · have h2 : ContDiffAt ℝ 1 (fun w => ψ i w * (Ω i w - E i w)) w := by
        refine (((hψ i).contDiffAt).of_le (by norm_num)).mul ((hΩs i w hw).sub ?_)
        exact ContDiffAt.sum fun l _ => C.error_contDiffAt hχ h1 h0 (hg l) (hg1 l) i l (hT i w hw)
      refine h2.congr_of_eventuallyEq ?_
      filter_upwards [(isOpen_lt continuous_norm continuous_const).eventually_mem hw] with v hv
      exact hgE i v (le_of_lt hv)
    · refine (contDiffAt_const (c := (0 : ℂ))).congr_of_eventuallyEq ?_
      filter_upwards [(isOpen_lt continuous_const continuous_norm).eventually_mem
        (show (3 / 4 : ℝ) < ‖w‖ by linarith)] with v hv
      exact hg0 i v hv
  have hcs : ∀ i, HasCompactSupport (g i) := fun i =>
    HasCompactSupport.of_support_subset_isCompact (isCompact_closedBall (0 : ℂ) 1) fun w hw => by
      by_contra h
      exact hw (hg1 i w (by simpa using h))
  have hcd : ∀ i z, DifferentiableAt ℝ (cauchy (g i)) z := fun i z =>
    (cauchy_hasFDerivAt (hsm i) (hcs i) z 1).1
  have hχd : ∀ z, DifferentiableAt ℝ χ z := fun z => hχ.differentiable (by norm_num) z
  let F : ι → ℂ → ℂ := fun l z => χ z * cauchy (g l) z
  have hFd : ∀ l z, DifferentiableAt ℝ (F l) z := fun l z => (hχd z).mul (hcd l z)
  have hF : ∀ l z, dzbar (F l) z = dzbar χ z * cauchy (g l) z + g l z := fun l z => by
    rw [dzbar_mul (hχd z) (hcd l z), dzbar_cauchy (hsm l) (hcs l)]
    rcases le_or_gt ‖z‖ 1 with hz | hz
    · rw [h1 z (hz.trans (by norm_num)), one_mul]
    · rw [hg1 l z hz, mul_zero]
  -- one summand
  have term : ∀ i w, ‖w‖ < 1 → ∀ l,
      DifferentiableAt ℝ (fun w => ext (C.e l) (F l) ((C.e i).symm w)) w ∧
      dzbar (fun w => ext (C.e l) (F l) ((C.e i).symm w)) w =
        C.θ χ i l w * cauchy (g l) (C.e l ((C.e i).symm w)) +
          ext (C.e l) (ψ l) ((C.e i).symm w) * (Ω i w - E i w) := by
    intro i w hw l
    have hwt := hT i w hw
    by_cases hs : (C.e i).symm w ∈ (C.e l).source
    · set τ : ℂ → ℂ := fun w => C.e l ((C.e i).symm w) with hτ
      have hτd := transition (C.md i) (C.md l) hwt hs
      have hev : (fun w => ext (C.e l) (F l) ((C.e i).symm w)) =ᶠ[𝓝 w] fun w => F l (τ w) := by
        filter_upwards [transition_eventually hwt hs] with v hv
        exact ext_of_mem hv.2
      have hθ : C.θ χ i l w = dzbar χ (τ w) * (starRingEnd ℂ) (deriv τ w) := by
        rw [← dzbar_comp_holo (hχd _) hτd.hasDerivAt]
        refine dzbar_congr ?_
        filter_upwards [transition_eventually hwt hs] with v hv
        exact ext_of_mem hv.2
      refine ⟨((hFd l _).comp w (hτd.restrictScalars ℝ)).congr_of_eventuallyEq hev, ?_⟩
      rw [dzbar_congr hev, dzbar_comp_holo (hFd l _) hτd.hasDerivAt, hF, hθ, ext_of_mem hs]
      have h4 : g l (τ w) * (starRingEnd ℂ) (deriv τ w) = ψ l (τ w) * (Ω i w - E i w) := by
        rcases lt_or_ge ‖τ w‖ 1 with h5 | h5
        · have h6 : E i w = E l (τ w) * (starRingEnd ℂ) (deriv τ w) := by
            simp only [E, Finset.sum_mul]
            refine Finset.sum_congr rfl fun m _ => ?_
            have h7 := dzbar_transition (C.md i) (C.md l) hwt hs (v := ext (C.e m) χ)
              ((ext_contDiffAt (C.md l) (C.md m) (C.ball m) hχ (by norm_num) h0
                ((C.e l).map_source hs)).differentiableAt (by norm_num))
            rw [show C.θ χ i m w = C.θ χ l m (τ w) * (starRingEnd ℂ) (deriv τ w) from h7]
            simp only [hτ, (C.e l).left_inv hs]
            ring
          rw [hgE l _ h5.le, hΩ i l w hw hs h5, h6]
          ring
        · rw [hg0 l _ (by linarith), hψ0 l _ (by linarith), zero_mul, zero_mul]
      change _ = _ + ψ l (τ w) * _
      rw [← h4]
      ring
    · have h3 : ∀ᶠ v in 𝓝 w, ext (C.e l) (F l) ((C.e i).symm v) = 0 := by
        have h2 := ext_eventually (C.ball l) (r := 3) (by norm_num) (x := (C.e i).symm w)
          fun h => absurd h hs
        filter_upwards [((C.e i).continuousAt_symm hwt).eventually h2] with v hv
        by_cases hv' : (C.e i).symm v ∈ (C.e l).source
        · rw [ext_of_mem hv']; simp only [F, h0 _ (hv hv'), zero_mul]
        · exact ext_of_notMem hv'
      refine ⟨(differentiableAt_const (0 : ℂ)).congr_of_eventuallyEq h3, ?_⟩
      rw [dzbar_congr (g := fun _ => 0) h3, dzbar_const, ext_of_notMem hs, zero_mul,
        (C.θ_eventually_zero hχ h1 h0 i l hwt fun h => absurd h hs).self_of_nhds, zero_mul,
        add_zero]
  have hsum : ∀ (s : Finset ι) i w, ‖w‖ < 1 →
      DifferentiableAt ℝ (fun w => ∑ l ∈ s, ext (C.e l) (F l) ((C.e i).symm w)) w ∧
      dzbar (fun w => ∑ l ∈ s, ext (C.e l) (F l) ((C.e i).symm w)) w =
        ∑ l ∈ s, dzbar (fun w => ext (C.e l) (F l) ((C.e i).symm w)) w := fun s i w hw => by
    have hd : ∀ l ∈ s, DifferentiableAt ℝ (fun w => ext (C.e l) (F l) ((C.e i).symm w)) w :=
      fun l _ => (term i w hw l).1
    refine ⟨DifferentiableAt.fun_sum hd, ?_⟩
    simp only [dzbar, fderiv_fun_sum hd, ContinuousLinearMap.sum_apply, Finset.mul_sum,
      ← Finset.sum_add_distrib, Finset.sum_div]
  refine ⟨fun x => ∑ l, ext (C.e l) (F l) x, fun i w hw => ⟨(hsum _ i w hw).1, ?_⟩⟩
  rw [(hsum _ i w hw).2, Finset.sum_congr rfl fun l _ => (term i w hw l).2, Finset.sum_add_distrib,
    ← Finset.sum_mul, hψ1, one_mul]
  change E i w + _ = _
  ring

end cutoff

end DiscCover

end CompactSurface
