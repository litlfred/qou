import Mathlib.Analysis.Calculus.ContDiff.RCLike
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Topology.OpenPartialHomeomorph.Basic
import Mathlib.Topology.OpenPartialHomeomorph.Composition
import Mathlib.Topology.OpenPartialHomeomorph.Constructions
import Mathlib.Topology.OpenPartialHomeomorph.Continuity
import Mathlib.Topology.OpenPartialHomeomorph.IsImage
import QOU.Transcendental.MathlibExt.ConvexSublevel

/-!
# In a chart, small round balls are convex

Let `ι : Y → H` be a topological embedding into an inner product space and `ψ` a chart of `Y` at `y` in
which `ι` is twice continuously differentiable with injective derivative. Then for all balls of radius at
most some `ε`, with centre within `ε` of `ι y`, the part of `Y` in the ball lies in a given
neighbourhood of `y` and is convex in the chart `ψ` (`exists_ball_convex`).

Archimedean step: T3 exists_ball_convex
-/

set_option autoImplicit false

namespace MathlibExt.ChartInduction

open Set Topology Metric

/-- **Small round balls are convex in a chart.** -/
theorem exists_ball_convex {Y E H : Type*} [TopologicalSpace Y] [NormedAddCommGroup E]
    [NormedSpace ℝ E] [FiniteDimensional ℝ E] [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    {ι : Y → H} (hι : IsEmbedding ι) (ψ : OpenPartialHomeomorph Y E) {y : Y} (hy : y ∈ ψ.source)
    (hsm : ContDiffAt ℝ 2 (ι ∘ ψ.symm) (ψ y))
    (hinj : Function.Injective (fderiv ℝ (ι ∘ ψ.symm) (ψ y))) {U : Set Y} (hU : U ∈ 𝓝 y) :
    ∃ ε > 0, ∀ c : H, ‖c - ι y‖ < ε → ∀ r ≤ ε, {z | ‖ι z - c‖ < r} ⊆ U ∩ ψ.source ∧
      Convex ℝ (ψ '' {z | ‖ι z - c‖ < r}) := by
  set F : E → H := ι ∘ ψ.symm with hFdef
  set x₀ := ψ y
  set A := fderiv ℝ F x₀
  have hFx : F x₀ = ι y := by simp [F, x₀, ψ.left_inv hy]
  -- `A` is bounded below
  obtain ⟨K, hK, hAK⟩ := (A : E →ₗ[ℝ] H).exists_antilipschitzWith (LinearMap.ker_eq_bot.2 hinj)
  have hK' : (0 : ℝ) < K := hK
  set a : ℝ := (K : ℝ)⁻¹
  have ha : 0 < a := inv_pos.2 hK'
  have hA : ∀ w, a * ‖w‖ ≤ ‖A w‖ := fun w => by
    have := hAK.le_mul_dist w 0
    rw [dist_zero_right, map_zero, dist_zero_right] at this
    rw [inv_mul_le_iff₀ hK']; exact this
  -- the derivative is Lipschitz near `x₀`
  have hd : ContDiffAt ℝ 1 (fderiv ℝ F) x₀ := hsm.fderiv_right (by norm_num)
  obtain ⟨L, t, ht, hL⟩ := hd.exists_lipschitzOnWith
  have h1 : ∀ᶠ u in 𝓝 x₀, ‖fderiv ℝ F u - A‖ ≤ a / 4 := by
    have := (hd.continuousAt.sub continuousAt_const).norm (f := fun u => fderiv ℝ F u - A)
    have h0 : ‖fderiv ℝ F x₀ - A‖ < a / 4 := by simp [A]; exact ha
    exact (this.eventually_lt continuousAt_const h0).mono fun _ h => h.le
  have h2 : ∀ᶠ u in 𝓝 x₀, DifferentiableAt ℝ F u :=
    (hsm.eventually (by simp)).mono fun u hu => hu.differentiableAt (by norm_num)
  set ε₁ : ℝ := 7 / 32 * a ^ 2 / (L + 1)
  have hL1 : (0 : ℝ) < L + 1 := by positivity
  have hε₁ : 0 < ε₁ := by positivity
  have h3 : ∀ᶠ u in 𝓝 x₀, ‖F u - ι y‖ ≤ ε₁ := by
    have := (hsm.continuousAt.sub continuousAt_const).norm (f := fun u => F u - ι y)
    have h0 : ‖F x₀ - ι y‖ < ε₁ := by rw [hFx, sub_self, norm_zero]; exact hε₁
    exact (this.eventually_lt continuousAt_const h0).mono fun _ h => h.le
  have h4 : ∀ᶠ u in 𝓝 x₀, ψ.symm u ∈ U := by
    have := ψ.continuousAt_symm (ψ.map_source hy)
    rw [ContinuousAt, ψ.left_inv hy] at this
    exact this hU
  obtain ⟨ρ, hρ, hball⟩ := Metric.eventually_nhds_iff_ball.1
    ((((h1.and h2).and h3).and h4).and
      (Filter.Eventually.and ht (ψ.open_target.mem_nhds (ψ.map_source hy))))
  -- points near `ι y` come from the ball
  have hN : ψ.source ∩ ψ ⁻¹' ball x₀ ρ ∈ 𝓝 y :=
    Filter.inter_mem (ψ.open_source.mem_nhds hy)
      ((ψ.continuousAt hy).preimage_mem_nhds (ball_mem_nhds _ hρ))
  rw [hι.nhds_eq_comap, Filter.mem_comap] at hN
  obtain ⟨V, hV, hVN⟩ := hN
  obtain ⟨η, hη, hηV⟩ := Metric.mem_nhds_iff.1 hV
  refine ⟨min ε₁ (η / 2), lt_min hε₁ (half_pos hη), fun c hc r hr => ?_⟩
  have hc1 := hc.trans_le (min_le_left _ _)
  have hc2 := hc.trans_le (min_le_right _ _)
  have hr2 := hr.trans (min_le_right _ _)
  have hsub : {z | ‖ι z - c‖ < r} ⊆ ψ.source ∩ ψ ⁻¹' ball x₀ ρ := fun z hz => by
    refine hVN (hηV ?_)
    rw [mem_ball, dist_eq_norm]
    calc ‖ι z - ι y‖ = ‖(ι z - c) + (c - ι y)‖ := by congr 1; abel
      _ ≤ ‖ι z - c‖ + ‖c - ι y‖ := norm_add_le _ _
      _ < η := by have := mem_setOf_eq ▸ hz; linarith
  refine ⟨fun z hz => ⟨?_, (hsub hz).1⟩, ?_⟩
  · have := (hball _ (hsub hz).2).1.2
    rwa [ψ.left_inv (hsub hz).1] at this
  have himage : ψ '' {z | ‖ι z - c‖ < r} = {u ∈ ball x₀ ρ | ‖F u - c‖ < r} := by
    ext u
    constructor
    · rintro ⟨z, hz, rfl⟩
      exact ⟨(hsub hz).2, by simpa [F, ψ.left_inv (hsub hz).1] using hz⟩
    · rintro ⟨hu, h⟩
      exact ⟨ψ.symm u, h, ψ.right_inv (hball u hu).2.2⟩
  rw [himage]
  have hconv : ConvexOn ℝ (ball x₀ ρ) fun u => ‖F u - c‖ ^ 2 := by
    refine convexOn_normSq_sub (F' := fderiv ℝ F) (A := A) (a := a) (δ := a / 4) (L := L)
      (ε := 2 * ε₁) (convex_ball _ _) (fun u hu => (hball u hu).1.1.1.2.hasFDerivAt) hA ha.le
      (by linarith) (fun u hu => (hball u hu).1.1.1.1) (fun u hu v hv => ?_) (fun u hu => ?_) ?_
    · simpa [dist_eq_norm] using hL.dist_le_mul u (hball u hu).2.1 v (hball v hv).2.1
    · calc ‖F u - c‖ = ‖(F u - ι y) - (c - ι y)‖ := by congr 1; abel
        _ ≤ ‖F u - ι y‖ + ‖c - ι y‖ := norm_sub_le _ _
        _ ≤ 2 * ε₁ := by have := (hball u hu).1.1.2; linarith
    · have : ε₁ * (L + 1) = 7 / 32 * a ^ 2 := div_mul_cancel₀ _ hL1.ne'
      nlinarith
  rcases le_or_gt r 0 with h0 | h0
  · convert convex_empty (𝕜 := ℝ) (E := E)
    ext u
    simp only [mem_setOf_eq, mem_empty_iff_false, iff_false, not_and, not_lt]
    exact fun _ => h0.trans (norm_nonneg _)
  · convert hconv.convex_lt (r ^ 2) using 3 with u
    exact and_congr_right fun _ => (pow_lt_pow_iff_left₀ (norm_nonneg (F u - c)) h0.le two_ne_zero).symm

end MathlibExt.ChartInduction
