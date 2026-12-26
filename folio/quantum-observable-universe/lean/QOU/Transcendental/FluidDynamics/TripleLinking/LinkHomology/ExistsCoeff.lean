import QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology.ContinuousOffChart
import QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology.ExistsCoeffNear
import QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology.GenericOff0
import QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology.IsLkOfLink
import QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology.IsOpenOff0
import QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology.KnotPairCurves
import QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology.KnotPairSymm
import QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology.StereoMemOff0

/-!
# Additive functions of loops in the complement of a two-component link: `exists_coeff`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology`.

Archimedean step: T2 `exists_coeff`

-- Ref: J. W. Alexander, *A proof and extension of the Jordan–Brouwer separation theorem*, Trans. AMS 23 (1922); [dgkmsv2009] §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

/-- **The first homology of the complement of a two-component link.** Every additive function of loops is a combination of the two linking numbers. -/
theorem exists_coeff {X Y : ℝ → S3} (h : KnotPair X Y) {r : ℤ} (hr : IsLink X Y r) {P Q : PathHom (Off X Y) ℤ} (H : IsLk X Y r P Q) {A : Type}
    [AddCommGroup A] (F : PathHom (Off X Y) A) : ∃ α β : A, ∀ (a : Off X Y) (γ : Path a a), F.val γ = Q.val γ • α + P.val γ • β := by
  have sw : Off X Y = Off Y X := by ext z; exact and_comm
  obtain ⟨α, hα⟩ := exists_coeff_near h rfl F P Q fun a γ c c1 c2 c3 c4 => H.of_link h hr γ c1 c2 c4 c3
  obtain ⟨β, hβ⟩ := exists_coeff_near h.symm sw F Q P fun a γ c c1 c2 c3 c4 => (H.of_link h hr γ c1 c2 c3 c4).symm
  refine ⟨α, β, fun a γ => ?_⟩
  let G : PathHom (Off X Y) A := ⟨fun γ => F.val γ - (Q.val γ • α + P.val γ • β), fun γ γ' => by
    simp only [F.trans, P.trans, Q.trans]; module, fun h => by simp only [F.htp h, P.htp h, Q.htp h]⟩
  suffices hG : G.val γ = 0 from sub_eq_zero.1 hG
  have cj := continuous_offChart X Y
  have loc : PathHom.LocallyZero (G.pullHom cj) := fun x => by
    have pull : ∀ {O : Set S3}, O ∈ 𝓝 (unst (X 0) x) → ∃ ε > 0, ∀ y ∈ Metric.ball x ε, unst (X 0) y ∈ O := fun hO => by
      obtain ⟨ε, hε, hb⟩ := Metric.mem_nhds_iff.1 ((continuous_unst (X 0)).continuousAt.preimage_mem_nhds hO)
      exact ⟨ε, hε, hb⟩
    by_cases hx : x ∈ Off0 X Y
    · obtain ⟨ε, hε, hb⟩ := Metric.isOpen_iff.1 (isOpen_off0 h.curves) x hx
      refine ⟨ε, hε, fun a γ hγ => ?_⟩
      rw [(G.pullHom cj).eq_of_convex (convex_ball x ε) hb γ (Path.refl a) hγ fun _ => by simpa using hγ 0, PathHom.refl]
    · have hx' : (∃ s, X s = unst (X 0) x) ∨ ∃ s, Y s = unst (X 0) x := by
        by_contra hn
        rw [not_or, not_exists, not_exists] at hn
        exact hx hn
      rcases hx' with ⟨s, hs⟩ | ⟨s, hs⟩
      · obtain ⟨O, hO, h1⟩ := hα s
        obtain ⟨ε, hε, hb⟩ := pull (hs ▸ hO)
        refine ⟨ε, hε, fun a γ hγ => ?_⟩
        obtain ⟨e1, e2⟩ := h1 _ (γ.map cj) fun t => hb _ (hγ t)
        show F.val (γ.map cj) - (Q.val (γ.map cj) • α + P.val (γ.map cj) • β) = 0
        rw [e1, e2]; simp
      · obtain ⟨O, hO, h1⟩ := hβ s
        obtain ⟨ε, hε, hb⟩ := pull (hs ▸ hO)
        refine ⟨ε, hε, fun a γ hγ => ?_⟩
        obtain ⟨e1, e2⟩ := h1 _ (γ.map cj) fun t => hb _ (hγ t)
        show F.val (γ.map cj) - (Q.val (γ.map cj) • α + P.val (γ.map cj) • β) = 0
        rw [e1, e2]; simp
  have hc : Continuous fun s => stereo (X 0) (γ s : S3) := continuous_iff_continuousAt.2 fun s =>
    ContinuousAt.comp (g := stereo (X 0)) (f := fun s => (γ s : S3)) (continuousAt_stereo ((γ s).2.1 0).symm)
      (continuous_subtype_val.comp γ.continuous).continuousAt
  let γ' : Path (⟨_, stereo_mem_off0 a⟩ : Off0 X Y) ⟨_, stereo_mem_off0 a⟩ :=
    ⟨⟨fun s => ⟨_, stereo_mem_off0 (γ s)⟩, hc.subtype_mk _⟩, Subtype.ext (by simp), Subtype.ext (by simp)⟩
  have e1 : G.val γ = (G.pullHom cj).val γ' := G.congr fun s => Subtype.ext (unst_stereo ((γ s).2.1 0).symm).symm
  rw [e1]
  exact PathHom.eq_zero_of_local (isOpen_off0 h.curves) (generic_off0 h) loc _ γ'

end QOU.TripleLinking
