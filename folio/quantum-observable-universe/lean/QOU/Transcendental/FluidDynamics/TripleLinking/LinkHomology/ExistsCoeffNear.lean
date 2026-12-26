import QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology.ExistsLocal
import QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology.KnotPairSymm

/-!
# Additive functions of loops in the complement of a two-component link: `exists_coeff_near`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology`.

Archimedean step: T2 `exists_coeff_near`

-- Ref: J. W. Alexander, *A proof and extension of the Jordan–Brouwer separation theorem*, Trans. AMS 23 (1922); [dgkmsv2009] §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

/-- **The values near one of the two knots are given by the linking number.** -/
lemma exists_coeff_near {X Y : ℝ → S3} {U : Set S3} (h : KnotPair X Y) (hU : U = Off X Y) {A : Type} [AddCommGroup A] (F : PathHom U A)
    (P Q : PathHom U ℤ) (HL : ∀ (a : U) (γ : Path a a) (c : ℝ → S3), S3.ClosedCurve 1 c → (∀ t : unitInterval, c t = γ t) → IsLink c X 1 → IsLink c Y 0 →
      P.val γ = 0 ∧ Q.val γ = 1) :
    ∃ α : A, ∀ s, ∃ O ∈ 𝓝 (X s), ∀ (a : U) (γ : Path a a), (∀ t, (γ t : S3) ∈ O) → F.val γ = Q.val γ • α ∧ P.val γ = 0 := by
  have H : ∀ s, ∃ (α : A), ∃ O ∈ 𝓝 (X s), (∀ (a : U) (γ : Path a a), (∀ t, (γ t : S3) ∈ O) → F.val γ = Q.val γ • α ∧ P.val γ = 0) ∧
      ∀ V ∈ 𝓝 (X s), ∃ (a : U) (m : Path a a), (∀ t, (m t : S3) ∈ V) ∧ Q.val m = 1 := fun s => by
    obtain ⟨O, hO, hl⟩ := exists_local h hU s
    obtain ⟨a, m, -, ⟨c, c1, c2, c3, c4⟩, hm⟩ := hl univ univ_mem
    obtain ⟨m1, m2⟩ := HL a m c c1.closedCurve c2 c3 c4
    refine ⟨F.val m, O, hO, fun a' γ hγ => ?_, fun V hV => ?_⟩
    · obtain ⟨n, hn⟩ := hm a' γ hγ
      rw [hn F, hn Q, hn P, m1, m2]; simp
    · obtain ⟨a, m, h1, ⟨c, c1, c2, c3, c4⟩, -⟩ := hl V hV
      exact ⟨a, m, h1, (HL a m c c1.closedCurve c2 c3 c4).2⟩
  choose α O hO hα hm using H
  have cX : Continuous X := isEmbedding_v.continuous_iff.2 h.hX.smooth.continuous
  have lc : IsLocallyConstant α := by
    refine (IsLocallyConstant.iff_eventually_eq _).2 fun s => ?_
    filter_upwards [cX.continuousAt.eventually (eventually_mem_nhds_iff.2 (hO s))] with u hu
    obtain ⟨a, m, h1, h2⟩ := hm u (O s ∩ O u) (Filter.inter_mem hu (hO u))
    have e1 := (hα s a m fun t => (h1 t).1).1
    have e2 := (hα u a m fun t => (h1 t).2).1
    rw [h2, one_smul] at e1 e2
    exact e2.symm.trans e1
  exact ⟨α 0, fun s => ⟨O s, hO s, by rw [← lc.apply_eq_of_isPreconnected isPreconnected_univ (mem_univ s) (mem_univ 0)]; exact hα s⟩⟩

end QOU.TripleLinking
