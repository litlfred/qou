import Mathlib.Geometry.Manifold.Algebra.LieGroup
import MathlibExt.FreeActionSection
import QOU.Transcendental.MathlibExt.PrincipalBundle

/-!
# Smooth principal bundles are principal bundles

Archimedean step: T3 IsSmoothPrincipalBundle.isPrincipalBundle
-/

set_option autoImplicit false

namespace PrincipalBundle

open Set Topology Filter Manifold
open scoped ContDiff

variable {EM HM M : Type*} [NormedAddCommGroup EM] [NormedSpace ℝ EM]
  [TopologicalSpace HM] {IM : ModelWithCorners ℝ EM HM} [TopologicalSpace M] [ChartedSpace HM M]
  {EP HP P : Type*} [NormedAddCommGroup EP] [NormedSpace ℝ EP]
  [TopologicalSpace HP] {IP : ModelWithCorners ℝ EP HP} [TopologicalSpace P] [ChartedSpace HP P]
  {E H G : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace H]
  {I : ModelWithCorners ℝ E H} [TopologicalSpace G] [ChartedSpace H G] [Group G]
  [MulAction G P] {n : ℕ∞}

variable (IM IP I n) in
/-- `π : P → M` is a principal bundle of class `C^n` for the Lie group `G`. -/
structure IsSmoothPrincipalBundle (π : P → M) : Prop where
  /-- The projection is `C^n`. -/
  contMDiff_proj : ContMDiff IP IM n π
  /-- The action is `C^n`. -/
  contMDiff_smul : ContMDiff (I.prod IP) IP n fun z : G × P => z.1 • z.2
  /-- The action preserves the fibres. -/
  proj_smul : ∀ (g : G) (p : P), π (g • p) = π p
  /-- The action is free. -/
  free : ∀ (g : G) (p : P), g • p = p → g = 1
  /-- Near each point there is a `C^n` section `σ`, and the group element that carries `σ (π p)` to
  `p` is a `C^n` function of `p`. -/
  local_triv : ∀ x : M, ∃ U, IsOpen U ∧ x ∈ U ∧ ∃ (σ : M → P) (κ : P → G),
    ContMDiffOn IM IP n σ U ∧ (∀ y ∈ U, π (σ y) = y) ∧ ContMDiffOn IP I n κ (π ⁻¹' U) ∧
      ∀ p ∈ π ⁻¹' U, κ p • σ (π p) = p

namespace IsSmoothPrincipalBundle

variable {π : P → M}

/-- A smooth principal bundle is a principal bundle. -/
theorem isPrincipalBundle [LieGroup I n G]
    (hπ : IsSmoothPrincipalBundle (G := G) IM IP I n π) : IsPrincipalBundle G π where
  continuous_proj := hπ.contMDiff_proj.continuous
  proj_smul := hπ.proj_smul
  free := hπ.free
  translation := by
    haveI : IsTopologicalGroup G := topologicalGroup_of_lieGroup I n
    have ex : ∀ z : P × P, ∃ g : G, π z.1 = π z.2 → g • z.1 = z.2 := fun z => by
      by_cases h : π z.1 = π z.2
      · obtain ⟨U, -, hx, σ, κ, -, -, -, hκ⟩ := hπ.local_triv (π z.2)
        refine ⟨κ z.2 * (κ z.1)⁻¹, fun _ => ?_⟩
        have h1 : κ z.1 • σ (π z.1) = z.1 := hκ z.1 (by rw [mem_preimage, h]; exact hx)
        rw [mul_smul, ← eq_inv_smul_iff.2 h1, h]
        exact hκ z.2 hx
      · exact ⟨1, fun h' => absurd h' h⟩
    choose τ hτ using ex
    refine ⟨τ, fun z hz => ?_, hτ⟩
    obtain ⟨U, hU, hx, σ, κ, -, -, sκ, hκ⟩ := hπ.local_triv (π z.2)
    have hUo : IsOpen (π ⁻¹' U) := hU.preimage hπ.contMDiff_proj.continuous
    have h1 : π z.1 ∈ U := by rw [show π z.1 = π z.2 from hz]; exact hx
    have c1 : ContinuousAt (fun z : P × P => κ z.1) z :=
      (sκ.continuousOn.continuousAt (hUo.mem_nhds h1)).comp continuousAt_fst
    have c2 : ContinuousAt (fun z : P × P => κ z.2) z :=
      (sκ.continuousOn.continuousAt (hUo.mem_nhds hx)).comp continuousAt_snd
    refine (c2.mul c1.inv).continuousWithinAt.congr_of_eventuallyEq ?_ ?_
    · filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds
        ((hUo.preimage continuous_fst).mem_nhds h1)] with w hw hw1
      have := FreeActionSection.coord_smul hπ.free hπ.proj_smul hκ hw1 (τ w)
      rw [hτ w hw] at this
      simp only [Pi.mul_apply, Pi.inv_apply]
      rw [this, mul_inv_cancel_right]
    · have := FreeActionSection.coord_smul hπ.free hπ.proj_smul hκ h1 (τ z)
      rw [hτ z hz] at this
      simp only [Pi.mul_apply, Pi.inv_apply]
      rw [this, mul_inv_cancel_right]
  local_section := fun x => by
    obtain ⟨U, hU, hx, σ, κ, sσ, hσ, -, -⟩ := hπ.local_triv x
    exact ⟨U, hU.mem_nhds hx, σ, sσ.continuousOn, hσ⟩

end IsSmoothPrincipalBundle

end PrincipalBundle
