import QOU.Transcendental.MathlibExt.CompactSurface.Places
import QOU.Transcendental.MathlibExt.CompactSurface.DerivOrder
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.Deriv
import Mathlib.Analysis.Calculus.ContDiff.RCLike

/-!
# A field automorphism gives a holomorphic map of the surface

If `ord y H = ord x (σ H)` for all `H`, with `y = φ x`, then `φ` is continuous
(`continuous_pointMap`) and holomorphic (`mdifferentiable_pointMap`).

Archimedean step: T3 mdifferentiable_pointMap
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

universe u

open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

/-- **The value of the regular representative.** -/
theorem near_regular {F : Mero X} {x : X} (h : 0 ≤ ord x F) :
    Near (ord x) 1 (F - algebraMap ℂ _ (regular F x)) := by
  obtain ⟨c, hc⟩ := hasValues x F (.inr h)
  have hx := mem_chart_source ℂ x
  have h2 : ∀ᶠ y in 𝓝[≠] x, regular F y = (rep F : X → ℂ) y := (regular_spec F (mk_rep F) x).1
  have h3 : Tendsto (regular F) (𝓝[≠] x) (𝓝 c) := by
    set f : merFun X := rep F - algebraMap ℂ (merFun X) c with hf
    have h4 : mk f = F - algebraMap ℂ _ c := by rw [hf, map_sub, mk_rep, mk.commutes]
    have h5 : Tendsto (f : X → ℂ) (𝓝[≠] x) (𝓝 0) := by
      by_cases h0 : mk f = 0
      · exact tendsto_const_nhds.congr' ((mk_eq_zero.1 h0 x).mono fun y hy => hy.symm)
      · have h6 : 1 ≤ ord x (mk f) := by rw [h4] at h0 ⊢; exact hc.resolve_left h0
        have h7 := (tendsto_zero_iff_meromorphicOrderAt_pos (f.2 x)).2 (by
          rw [show meromorphicOrderAt _ _ = _ from coe_ord h0 x]
          exact_mod_cast (by omega : 0 < ord x (mk f)))
        refine (h7.comp (tendsto_coordinate hx)).congr' ?_
        filter_upwards [mem_nhdsWithin_of_mem_nhds ((chartAt ℂ x).open_source.mem_nhds hx)]
          with y hy
        simp only [Function.comp_apply, (chartAt ℂ x).left_inv hy]
    have h8 := h5.add_const c
    rw [zero_add] at h8
    refine h8.congr' (h2.mono fun y hy => ?_)
    rw [hy]
    change (rep F : X → ℂ) y - c + c = _
    ring
  haveI := neBot_punctured x
  have h1 : regular F x = c := tendsto_nhds_unique
    ((regular_mdifferentiableAt h).continuousAt.tendsto.mono_left
      (nhdsWithin_le_nhds (s := {x}ᶜ))) h3
  rw [h1]; exact hc

/-- Transport of values. -/
theorem regular_transport {F G : Mero X} {x y : X} (σ : Mero X ≃ₐ[ℂ] Mero X)
    (h : ∀ H, ord y H = ord x (σ H)) (hG : σ F = G) (h0 : 0 ≤ ord y F) :
    regular G x = regular F y := by
  subst hG
  have h1 := near_regular (F := σ F) (x := x) (by rw [← h]; exact h0)
  have h2 := near_regular h0
  have h3 : Near (ord x) 1 (σ F - algebraMap ℂ _ (regular F y)) := by
    rcases h2 with h2 | h2
    · refine .inl ?_
      have := congrArg σ h2
      rwa [map_sub, map_zero, AlgEquiv.commutes] at this
    · refine .inr ?_
      rwa [h, map_sub, AlgEquiv.commutes] at h2
  exact Near.value_unique (ord_mem x).1 (ord_mem x).2.2 h1 h3

variable {φ : X → X} {σ : Mero X ≃ₐ[ℂ] Mero X} (h : ∀ x H, ord (φ x) H = ord x (σ H))
include h

/-- At a pole the regular representative is unbounded. -/
theorem tendsto_pole {F : Mero X} {x : X} (hF : ord x F < 0) :
    Tendsto (fun y => ‖regular F y‖) (𝓝[≠] x) atTop := by
  have h0 : F ≠ 0 := fun h0 => by rw [h0, ord_zero] at hF; exact lt_irrefl _ hF
  have h1 : Tendsto (rep F : X → ℂ) (𝓝[≠] x) (Bornology.cobounded ℂ) := by
    have h2 := (tendsto_cobounded_iff_meromorphicOrderAt_neg ((rep F).2 x)).2 (by
      rw [show meromorphicOrderAt _ _ = _ from ordAt_eq_of_mk (mk_rep F) h0 x]
      exact_mod_cast hF)
    refine (h2.comp (tendsto_coordinate (mem_chart_source ℂ x))).congr' ?_
    filter_upwards [mem_nhdsWithin_of_mem_nhds
      ((chartAt ℂ x).open_source.mem_nhds (mem_chart_source ℂ x))] with y hy
    simp only [Function.comp_apply, (chartAt ℂ x).left_inv hy]
  refine (tendsto_norm_cobounded_atTop.comp h1).congr' ?_
  filter_upwards [(regular_spec F (mk_rep F) x).1] with y hy
  rw [Function.comp_apply, hy]

/-- **The map on points is continuous.** -/
theorem continuous_pointMap : Continuous φ := by
  refine continuous_iff_continuousAt.2 fun x => ?_
  obtain ⟨d, F, hd, hF, ho⟩ := exists_one_pole (φ x)
  have hval : ∀ y, y ≠ φ x → 0 ≤ ord y F := fun y hy =>
    (hF.1 y hy).elim (fun h0 => by rw [h0, ord_zero]) id
  refine tendsto_nhds.2 fun U hU hxU => ?_
  obtain ⟨C, hC⟩ : ∃ C, ∀ y ∈ Uᶜ, ‖regular F y‖ ≤ C :=
    (hU.isClosed_compl.isCompact).exists_bound_of_continuousOn fun y hy =>
      (regular_mdifferentiableAt (hval y fun e => hy (e ▸ hxU))).continuousAt.continuousWithinAt
  have h1 : ord x (σ F) < 0 := by rw [← h, ho]; omega
  have h2 := (tendsto_pole h h1).eventually (eventually_gt_atTop C)
  have h3 : ∀ᶠ y in 𝓝[≠] x, φ y ∈ U := by
    filter_upwards [h2] with y hy
    by_cases hy2 : φ y = φ x
    · rw [hy2]; exact hxU
    by_contra hy3
    rw [regular_transport σ (h y) rfl (hval _ hy2)] at hy
    exact absurd (hC _ hy3) (not_le.2 hy)
  filter_upwards [eventually_nhdsWithin_iff.1 h3] with y hy
  by_cases hyx : y = x
  · rw [hyx]; exact hxU
  · exact hy hyx

/-- **The map on points is holomorphic.** -/
theorem mdifferentiable_pointMap : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) φ := fun x => by
  set P := φ x with hP
  obtain ⟨H, hH0, hH⟩ := (ord_mem P).1.surj
  have hH' : ord (φ x) H = 1 := hH
  set g : ℂ → ℂ := fun w => regular H ((chartAt ℂ P).symm w) with hg
  have hga : AnalyticAt ℂ g (chartAt ℂ P P) := (regular_spec H (mk_rep H) P).2 (by omega)
  have ho : meromorphicOrderAt g (chartAt ℂ P P) = (1 : ℤ) := by
    have := ordAt_congr (regular_spec H (mk_rep H) P).1
    refine Eq.trans this ?_
    rw [ordAt_eq_of_mk (mk_rep H) hH0 P, hH]
  have hd : deriv g (chartAt ℂ P P) ≠ 0 := by
    have h1 := order_deriv hga.meromorphicAt one_ne_zero ho
    obtain ⟨c, hc0, hc⟩ := (tendsto_ne_zero_iff_meromorphicOrderAt_eq_zero
      hga.deriv.meromorphicAt).2 (by rw [h1]; rfl)
    rw [tendsto_nhds_unique (hga.deriv.continuousAt.tendsto.mono_left
      (nhdsWithin_le_nhds (s := {chartAt ℂ P P}ᶜ))) hc]
    exact hc0
  have hs : HasStrictDerivAt g (deriv g (chartAt ℂ P P)) (chartAt ℂ P P) :=
    (hga.contDiffAt (n := 1)).hasStrictDerivAt le_rfl
  have hPs := mem_chart_source ℂ P
  have hc : ContinuousAt φ x := (continuous_pointMap h).continuousAt
  have hgP : g (chartAt ℂ P P) = regular (σ H) x := by
    change regular H ((chartAt ℂ P).symm (chartAt ℂ P P)) = _
    rw [(chartAt ℂ P).left_inv hPs, regular_transport σ (h x) rfl (by omega)]
  -- near `P` the function `H` has no pole
  have hn : ∀ᶠ y in 𝓝 P, 0 ≤ ord y H := by
    filter_upwards [eventually_nhdsWithin_iff.1 (eventually_ord_eq_zero hH0 P)] with y hy
    by_cases hyP : y = P
    · rw [hyP]; omega
    · exact (hy hyP).ge
  set ι := hs.localInverse g _ _ hd with hι
  have hιd : MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ) ι (regular (σ H) x) := by
    rw [← hgP]
    exact mdifferentiableAt_iff_differentiableAt.2
      (hs.to_localInverse hd).hasDerivAt.differentiableAt
  have hleft : ∀ᶠ w in 𝓝 (chartAt ℂ P P), ι (g w) = w :=
    (hs.hasStrictFDerivAt_equiv hd).eventually_left_inverse
  have h2 : MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ) (fun y => ι (regular (σ H) y)) x :=
    hιd.comp x (regular_mdifferentiableAt (by rw [← h]; omega))
  have h3 : ∀ᶠ y in 𝓝 x, ι (regular (σ H) y) = chartAt ℂ P (φ y) ∧
      φ y ∈ (chartAt ℂ P).source := by
    filter_upwards [hc.eventually hn, hc.eventually ((chartAt ℂ P).open_source.mem_nhds hPs),
      hc.eventually (((chartAt ℂ P).continuousAt hPs).eventually hleft)] with y h4 h5 h6
    refine ⟨?_, h5⟩
    rw [regular_transport σ (h y) rfl h4]
    change ι (regular H ((chartAt ℂ P).symm (chartAt ℂ P (φ y)))) = _ at h6
    rwa [(chartAt ℂ P).left_inv h5] at h6
  have h4 : ι (regular (σ H) x) = chartAt ℂ P P := h3.self_of_nhds.1
  have h5 : MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ) (chartAt ℂ P).symm (ι (regular (σ H) x)) := by
    rw [h4]
    exact (mdifferentiable_chart P).mdifferentiableAt_symm (mem_chart_target ℂ P)
  refine (h5.comp x h2).congr_of_eventuallyEq ?_
  filter_upwards [h3] with y hy
  change φ y = (chartAt ℂ P).symm (ι (regular (σ H) y))
  rw [hy.1, (chartAt ℂ P).left_inv hy.2]

end CompactSurface
