import QOU.Transcendental.MathlibExt.HelicityManifold.SimplyConnected.EventuallyConst

/-!
# Closed one-forms on a simply connected manifold are exact

Archimedean step: T3 `isExactForm_of_simplyConnected`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

variable [IsManifold I ∞ M]

/-- **On a simply connected manifold, possibly with boundary, every closed one-form of class `C¹`
is the derivative of a function.** -/
theorem isExactForm_of_simplyConnected [SimplyConnectedSpace M] {β : OneForm I M}
    (hβ : IsClosedForm β) : IsExactForm β := by
  haveI : LocallyPathConnectedSpace H := locPathConnectedSpace_model I
  haveI : LocallyPathConnectedSpace M := ChartedSpace.locPathConnectedSpace H M
  choose r hr hrT using exists_ball_target (I := I) (M := M)
  choose g hg using fun x₀ => exists_chart_primitive hβ (hrT x₀)
  have hmem : ∀ x, x ∈ chartBall I x (r x) := fun x =>
    ⟨mem_extChartAt_source x, Metric.mem_ball_self (hr x)⟩
  obtain ⟨x₁⟩ : Nonempty M := inferInstance
  obtain ⟨s, -, hs⟩ := exists_section_of_localSystem (S := fun _ : M => ℝ) (F := ℝ)
    (fun x => chartBall I x (r x)) (fun x => isOpen_chartBall x (r x)) id hmem
    (fun i x => Equiv.addRight (g i x)) (fun i j x hi hj => by
      have h1 := eventually_const (h := fun y => g i y - g j y)
        ((isOpen_chartBall i (r i)).inter (isOpen_chartBall j (r j))) ⟨hi, hj⟩ fun y hy => by
          have h2 := (hg i y hy.1).sub (hg j y hy.2)
          rw [sub_self] at h2
          exact h2
      filter_upwards [h1] with y hy v
      change v + g i y + -g j y = v + g i x + -g j x
      linarith) x₁ 0
  refine ⟨s, fun x => ?_⟩
  have h1 := hs x x (hmem x)
  have h2 : s =ᶠ[𝓝 x] fun y => g x y + (s x - g x x) := by
    filter_upwards [h1] with y hy
    change s y + -g x y = s x + -g x x at hy
    linarith
  refine HasMFDerivAt.congr_of_eventuallyEq ?_ h2
  have h3 := (hg x x (hmem x)).add (hasMFDerivAt_const (I := I) (I' := 𝓘(ℝ, ℝ)) (s x - g x x) x)
  exact h3.congr_mfderiv (add_zero _)

end

end MathlibExt.HelicityManifold
