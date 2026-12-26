import QOU.Transcendental.HyperbolicVolume.Smearing.RobustTetrahedra
import QOU.Transcendental.HyperbolicVolume.Smearing.StraightSystem
import QOU.Transcendental.HyperbolicVolume.Smearing.ProperSpace
import QOU.Transcendental.HyperbolicVolume.Smearing.CompactAction
import QOU.Transcendental.HyperbolicVolume.Smearing.ContinuousAction
import QOU.Transcendental.HyperbolicVolume.Smearing.Connected
import QOU.Transcendental.HyperbolicVolume.Smearing.SL2Unimodular
import QOU.Transcendental.MathlibExt.Smearing.SimplicialVolume
import QOU.Transcendental.MathlibExt.StraightDegree.Hyperbolic.Quotient

/-!
# `v₃ ‖M‖ ≤ Vol(M)` for closed hyperbolic 3-manifolds

Let `M = Γ\H³` be a closed 3-manifold, `Γ ⊂ SL₂(ℂ)`, with its hyperbolic orientation. Thurston's
smearing gives `v₃ ‖M‖ ≤ Vol(M)`, where `v₃ = Cl₂(π/3)` is the volume of the regular ideal tetrahedron.

The group `Γ` need not act freely: its elements `±1` act trivially. What acts freely is its image in
the group of bijections of `H³`, as `H³` is connected and `H³ → M` is a covering.

Archimedean step: T3 mul_simplicialVolume_le
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Set Filter Topology MeasureTheory QOU.FluidDynamics MathlibExt.StraightDegree
  MathlibExt.Smearing MathlibExt.LinearSimplices MathlibExt.CycleClass

variable {M : Type} [TopologicalSpace M] {p : C(H3, M)} [T2Space M] [CompactSpace M]
  [MeasurableSpace M] [BorelSpace M]

/-- **`v₃ ‖M‖ ≤ Vol(M)`, by smearing.** -/
theorem mul_simplicialVolume_le (hc : IsCoveringMap p) (hs : Function.Surjective p)
    (Γ : Subgroup SL2) (hΓ : ∀ x y, p x = p y ↔ ∃ γ ∈ Γ, smulH γ x = y) {μ : Measure M}
    (hμ : Descends p H3.vol μ) {o : MathlibExt.FundamentalClass.Orientation ℝ M 2}
    (ho : ∀ (y : M) (τ : C(Δ 3, H3)) (x : H3) (H : Hyperbolic.geom.Marks p y τ x), o.μ y = H.cls)
    {z : absCyc (X := M) (k := ℝ) 2}
    (hz : absCls 2 z = (Hyperbolic.quot hc hs Γ hΓ).cover.fund Hyperbolic.full o) :
    ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3) *
      GromovNorm.gromovNorm (TopCat.of M) 3 (MathlibExt.GromovSingularChains.toGromov ℝ M 3 z.1) ≤
        (μ univ).toReal := by
  haveI : ConnectedSpace M := hs.connectedSpace p.continuous
  let η : Measure SL2 := Measure.haar
  haveI : η.IsMulRightInvariant := isMulRightInvariant_SL2 η
  let D : Subgroup (Equiv.Perm H3) := Γ.map (MulAction.toPermHom SL2 H3)
  have hD : ∀ a : D, ∃ γ ∈ Γ, ∀ y : H3, smulH γ y = a • y := by
    rintro ⟨_, γ, hγ, rfl⟩
    exact ⟨γ, hγ, fun y => rfl⟩
  refine (Hyperbolic.quot hc hs Γ hΓ).mul_gromovNorm_fund_le (G := SL2) (Γ := D) η Hyperbolic.full
    Hyperbolic.nullPlanes Hyperbolic.finHull hμ ho hz
    (straightH3 fun a => (hD a).imp fun γ h => h.2) (fun y y' => (hΓ y y').trans ?_) ?_
    (fun a => (hD a).imp fun γ h => h.2) (fun b => ⟨Hyperbolic.act b, Hyperbolic.sym b, fun _ => rfl⟩)
    (fun y => (continuous_smulH_left y).measurable) (fun y y' r => ?_) robust_svol
  · constructor
    · rintro ⟨γ, hγ, h⟩
      exact ⟨⟨_, γ, hγ, rfl⟩, h⟩
    · rintro ⟨a, h⟩
      obtain ⟨γ, hγ, ha⟩ := hD a
      exact ⟨γ, hγ, (ha y).trans h⟩
  · intro a y hy
    obtain ⟨γ, hγ, ha⟩ := hD a
    have h1 : smulH γ = id := hc.eq_of_comp_eq (continuous_smulH γ) continuous_id
      (funext fun x => ((hΓ x _).2 ⟨γ, hγ, rfl⟩).symm) y ((ha y).trans hy)
    exact Subtype.ext (Equiv.ext fun x => (ha x).symm.trans (congrFun h1 x))
  · obtain ⟨K, hK, hsub⟩ := exists_compact_smulH y y' r
    exact measure_ne_top_of_subset hsub hK.measure_lt_top.ne

end QOU.HyperbolicVolume
