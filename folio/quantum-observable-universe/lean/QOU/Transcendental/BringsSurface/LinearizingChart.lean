import QOU.Transcendental.BringsSurface.ChartStep
import QOU.Transcendental.BringsSurface.IdentityTheorem
import Mathlib.Analysis.Calculus.Deriv.Inverse
import Mathlib.Analysis.Calculus.FDeriv.Analytic

/-!
# A linearizing chart at a point of a finite holomorphic action

Let a finite group `G` act faithfully by holomorphic maps on a connected Hausdorff Riemann
surface `M`, and let `p ∈ M` have stabiliser `H`. There is a chart `ψ` centred at `p` whose
image is a disc `B(0, r)`, with these properties (`exists_linearizing_chart`):

* `H` acts by rotations in `ψ`: `ψ (h • x) = d h · ψ x`, with `d : H →* ℂ` injective;
* `ψ` is a slice: no `g ∉ H` maps a point of the source of `ψ` into it;
* `ψ` is biholomorphic with respect to the chart of `M` at `p`.

Construction. In the chart at `p`, moved so that `p` sits at `0`, the coordinate expressions of
the elements of `H` form a group of holomorphic germs fixing `0`
(`QOU.RiemannSurface.ChartStep.germAction`). Cartan's averaging linearizer
`L(z) = Σ_h (d h)⁻¹ · h(z)` has derivative `|H| ≠ 0` at `0` and satisfies `L ∘ h = d h · L` near
`0` (`GermStabiliserCyclic.GermAction.linearizer_comp`); by the inverse function theorem it is
a local biholomorphism, and composing it with the chart gives `ψ`, cut down to a small disc.
Each `d h` is a root of unity, so the disc is preserved. Effectiveness of the germs, which
makes `d` injective, is the identity theorem on `M`
(`QOU.RiemannSurface.IdentityTheorem.local_effective_of_faithful`). The slice property comes
from separating `p` from the finitely many points `g • p ≠ p`.

Archimedean step: T3 exists_linearizing_chart
-/

set_option autoImplicit false

noncomputable section

namespace QOU.BringsSurface.LinearizingChart

open Set Filter Function
open scoped Manifold Topology
open QOU.RiemannSurface GermStabiliserCyclic

universe u v

variable {M : Type u} [TopologicalSpace M] [ChartedSpace ℂ M] [IsManifold 𝓘(ℂ) 1 M]

/-- **Linearizing chart.** At a point `p` of a connected Riemann surface with a faithful finite
holomorphic action, there is a chart onto a disc, centred at `p`, in which the stabiliser acts
by multiplication through an injective `d : Stab(p) →* ℂ`, which is a slice for the action and is
biholomorphic with respect to the chart at `p`. -/
theorem exists_linearizing_chart [T2Space M] [ConnectedSpace M] {G : Type v} [Group G]
    [Finite G] [MulAction G M] [FaithfulSMul G M]
    (hhol : ∀ g : G, MDifferentiable 𝓘(ℂ) 𝓘(ℂ) (fun x : M => g • x)) (p : M) :
    ∃ (ψ : OpenPartialHomeomorph M ℂ) (r : ℝ) (d : MulAction.stabilizer G p →* ℂ),
      0 < r ∧ p ∈ ψ.source ∧ ψ p = 0 ∧ ψ.target = Metric.ball 0 r ∧
      ψ.source ⊆ (chartAt ℂ p).source ∧ Injective d ∧
      (∀ h : MulAction.stabilizer G p, ∀ x ∈ ψ.source,
        (h : G) • x ∈ ψ.source ∧ ψ ((h : G) • x) = d h * ψ x) ∧
      (∀ g : G, ∀ x ∈ ψ.source, g • x ∈ ψ.source → g ∈ MulAction.stabilizer G p) ∧
      (∀ x ∈ ψ.source,
        DifferentiableAt ℂ (fun w => ψ ((chartAt ℂ p).symm w)) (chartAt ℂ p x)) ∧
      (∀ z ∈ ψ.target, DifferentiableAt ℂ (fun w => chartAt ℂ p (ψ.symm w)) z) := by
  haveI : Fintype G := Fintype.ofFinite G
  set H := MulAction.stabilizer G p with hH
  haveI : Fintype H := Fintype.ofFinite H
  haveI : ContinuousConstSMul H M := ⟨fun h => (hhol (h : G)).continuous⟩
  -- the chart at `p`, moved so that `p` sits at `0`
  set φ0 := chartAt ℂ p with hφ0
  set c := φ0 p with hc
  set φ : OpenPartialHomeomorph M ℂ :=
    φ0.transHomeomorph (Homeomorph.addRight (-c)) with hφdef
  have hφapp : ∀ x, φ x = φ0 x + -c := fun x => rfl
  have hφsymm : ∀ z, φ.symm z = φ0.symm (z + c) := fun z => by
    show φ0.symm (z - -c) = _; rw [sub_neg_eq_add]
  have hφsrc : φ.source = φ0.source := rfl
  have hφtgt : ∀ z, z ∈ φ.target ↔ z + c ∈ φ0.target := fun z => by
    show z - -c ∈ φ0.target ↔ _; rw [sub_neg_eq_add]
  have hpφ : p ∈ φ.source := mem_chart_source ℂ p
  have hφp : φ p = 0 := by rw [hφapp, ← hc, add_neg_cancel]
  -- the coordinate expressions of the stabiliser are holomorphic near `0`
  have hcoord : ∀ h : H, ∀ᶠ z in 𝓝 (0 : ℂ), DifferentiableAt ℂ (ChartStep.coord φ h) z := by
    intro h
    filter_upwards [ChartStep.target_mem_nhds φ p hpφ hφp,
      ChartStep.eventually_smul_symm_mem φ p hpφ hφp h h.2] with z hz hzs
    have hz' : z + c ∈ φ0.target := (hφtgt z).1 hz
    have hzs' : (h : G) • φ0.symm (z + c) ∈ φ0.source := by rw [← hφsymm]; exact hzs
    have hd := IdentityTheorem.differentiableAt_coord (hhol h) p hz' hzs'
    have he : ChartStep.coord φ h = fun w => φ0 ((h : G) • φ0.symm (w + c)) + -c :=
      funext fun w => by rw [ChartStep.coord, hφsymm, hφapp]; rfl
    rw [he]
    exact (hd.comp z (differentiableAt_id.add_const c)).add_const _
  set A : GermAction H ℂ := ChartStep.germAction φ p hpφ hφp (fun h => h.2) hcoord with hA
  have hAact : ∀ h : H, A.act h = ChartStep.coord φ h := fun _ => rfl
  have heff : ∀ h : H, A.act h =ᶠ[𝓝 0] id → h = 1 :=
    ChartStep.germ_effective_of_local φ p hpφ hφp (fun h => h.2) fun h hh =>
      Subtype.ext (IdentityTheorem.local_effective_of_faithful hhol p (h : G) hh)
  set d : H →* ℂ := A.derivHom with hd
  have hd_inj : Injective d := A.derivHom_injective heff
  -- each `d h` is a root of unity
  have hdnorm : ∀ h : H, ‖d h‖ = 1 := fun h => by
    have h1 : d h ^ orderOf h = 1 := by rw [← map_pow, pow_orderOf_eq_one, map_one]
    have h2 : ‖d h‖ ^ orderOf h = 1 := by rw [← norm_pow, h1, norm_one]
    exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) (orderOf_pos h).ne').1 h2
  -- the linearizer
  set L := A.linearizer with hLdef
  have hL : HasStrictDerivAt L (Fintype.card H : ℂ) 0 := A.linearizer_hasStrictDerivAt
  have hcard : (Fintype.card H : ℂ) ≠ 0 := Nat.cast_ne_zero.2 Fintype.card_ne_zero
  have hL0 : L 0 = 0 := by simp [hLdef, GermAction.linearizer, A.map_zero]
  have hLd : ∀ᶠ z in 𝓝 (0 : ℂ), DifferentiableAt ℂ L z := by
    filter_upwards [eventually_all.2 fun h : H => hcoord h] with z hz
    have hfun : L = fun w => ∑ h : H, (A.d h)⁻¹ * ChartStep.coord φ h w := by
      funext w; simp [hLdef, GermAction.linearizer, hAact]
    rw [hfun]
    exact DifferentiableAt.fun_sum fun h _ => (hz h).const_mul _
  have hLan : AnalyticAt ℂ L 0 := Complex.analyticAt_iff_eventually_differentiableAt.2 hLd
  have hderiv0 : deriv L 0 ≠ 0 := by rw [hL.hasDerivAt.deriv]; exact hcard
  have hgood : ∀ᶠ z in 𝓝 (0 : ℂ), DifferentiableAt ℂ L z ∧ deriv L z ≠ 0 :=
    hLd.and (hLan.deriv.continuousAt.eventually_ne hderiv0)
  set Λ := (hL.hasStrictFDerivAt_equiv hcard).toOpenPartialHomeomorph L with hΛ
  have hΛapp : ∀ z, Λ z = L z := fun _ => rfl
  have h0Λ : (0 : ℂ) ∈ Λ.source :=
    (hL.hasStrictFDerivAt_equiv hcard).mem_toOpenPartialHomeomorph_source
  set ψ0 := φ.trans Λ with hψ0
  have hψ0app : ∀ x, ψ0 x = L (φ x) := fun _ => rfl
  have hpψ0 : p ∈ ψ0.source := ⟨hpφ, by show φ p ∈ Λ.source; rw [hφp]; exact h0Λ⟩
  have hψ0p : ψ0 p = 0 := by rw [hψ0app, hφp, hL0]
  have hφt : Tendsto φ (𝓝 p) (𝓝 0) := by
    have := φ.continuousAt hpφ; rwa [ContinuousAt, hφp] at this
  -- separating `p` from the points `g • p ≠ p`
  have sep : ∀ g : G, ∃ V W : Set M, IsOpen V ∧ IsOpen W ∧ p ∈ V ∧ g • p ∈ W ∧
      (g ∉ H → Disjoint V W) := by
    intro g
    by_cases hg : g ∈ H
    · exact ⟨univ, univ, isOpen_univ, isOpen_univ, trivial, trivial, fun h => (h hg).elim⟩
    · have hne : p ≠ g • p := fun h => hg h.symm
      obtain ⟨V, W, hV, hW, hpV, hgW, hdisj⟩ := t2_separation hne
      exact ⟨V, W, hV, hW, hpV, hgW, fun _ => hdisj⟩
  choose V W hV hW hpV hgW hVW using sep
  -- the good points near `p`
  set N : Set M := {x | x ∈ ψ0.source ∧
      (∀ h : H, (h : G) • x ∈ ψ0.source ∧ L (φ ((h : G) • x)) = d h * L (φ x)) ∧
      (∀ g : G, x ∈ V g ∧ g • x ∈ W g) ∧
      (DifferentiableAt ℂ L (φ x) ∧ deriv L (φ x) ≠ 0)} with hN
  have hNp : N ∈ 𝓝 p := by
    have h1 : ψ0.source ∈ 𝓝 p := ψ0.open_source.mem_nhds hpψ0
    have h2 : ∀ h : H, ∀ᶠ x in 𝓝 p, (h : G) • x ∈ ψ0.source ∧
        L (φ ((h : G) • x)) = d h * L (φ x) := by
      intro h
      have hsm : Tendsto (fun x => (h : G) • x) (𝓝 p) (𝓝 p) := by
        have := ((hhol (h : G)).continuous.tendsto p); rwa [h.2] at this
      filter_upwards [hsm h1, hφt (A.linearizer_comp h), φ.open_source.mem_nhds hpφ] with
        x hx hxL hxs
      refine ⟨hx, ?_⟩
      have hact : A.act h (φ x) = φ ((h : G) • x) := by
        rw [hAact, ChartStep.coord, φ.left_inv hxs]; rfl
      rw [← hact]; exact hxL
    have h3 : ∀ g : G, ∀ᶠ x in 𝓝 p, x ∈ V g ∧ g • x ∈ W g := fun g =>
      Filter.Eventually.and ((hV g).mem_nhds (hpV g))
        ((hhol g).continuous.continuousAt.preimage_mem_nhds ((hW g).mem_nhds (hgW g)))
    filter_upwards [h1, eventually_all.2 h2, eventually_all.2 h3, hφt hgood] with x a b c' e
    exact ⟨a, b, c', e⟩
  -- a disc around `0` whose preimage consists of good points
  have hS : ψ0.target ∩ ψ0.symm ⁻¹' N ∈ 𝓝 (0 : ℂ) := by
    have h0t : (0 : ℂ) ∈ ψ0.target := hψ0p ▸ ψ0.map_source hpψ0
    refine inter_mem (ψ0.open_target.mem_nhds h0t) ?_
    have hc' := ψ0.continuousAt_symm h0t
    rw [ContinuousAt, ← hψ0p, ψ0.left_inv hpψ0] at hc'
    have := hc' hNp
    rwa [hψ0p] at this
  obtain ⟨r, hr, hrS⟩ := Metric.mem_nhds_iff.1 hS
  have hB : IsOpen (ψ0.source ∩ ψ0 ⁻¹' Metric.ball 0 r) :=
    ψ0.isOpen_inter_preimage Metric.isOpen_ball
  set ψ := ψ0.restrOpen _ hB with hψ
  have hψapp : ∀ x, ψ x = ψ0 x := fun _ => rfl
  have hψsymm : ∀ z, ψ.symm z = ψ0.symm z := fun _ => rfl
  have hψsrc : ∀ x, x ∈ ψ.source ↔ x ∈ ψ0.source ∧ ψ0 x ∈ Metric.ball 0 r := fun x => by
    rw [OpenPartialHomeomorph.restrOpen_source]
    exact ⟨fun h => ⟨h.1, h.2.2⟩, fun h => ⟨h.1, h.1, h.2⟩⟩
  have hψN : ∀ x ∈ ψ.source, x ∈ N := fun x hx => by
    have h := ((hψsrc x).1 hx)
    have := (hrS h.2).2
    rwa [mem_preimage, ψ0.left_inv h.1] at this
  have hψtgt : ψ.target = Metric.ball 0 r := by
    ext z
    constructor
    · rintro ⟨_, _, hz⟩
      have := hz; simp only [mem_preimage] at this
      rwa [ψ0.right_inv ‹z ∈ ψ0.target›] at this
    · intro hz
      have hzt : z ∈ ψ0.target := (hrS hz).1
      exact ⟨hzt, ψ0.map_target hzt, by rw [mem_preimage, ψ0.right_inv hzt]; exact hz⟩
  have hpψ : p ∈ ψ.source := (hψsrc p).2 ⟨hpψ0, by rw [hψ0p]; exact Metric.mem_ball_self hr⟩
  refine ⟨ψ, r, d, hr, hpψ, by rw [hψapp, hψ0p], hψtgt, fun x hx => ((hψsrc x).1 hx).1.1,
    hd_inj, ?_, ?_, ?_, ?_⟩
  · -- the stabiliser acts by rotations
    intro h x hx
    obtain ⟨hx0, hxb⟩ := (hψsrc x).1 hx
    obtain ⟨hhx, hL'⟩ := (hψN x hx).2.1 h
    have heq : ψ0 ((h : G) • x) = d h * ψ0 x := by rw [hψ0app, hψ0app, hL']
    refine ⟨(hψsrc _).2 ⟨hhx, ?_⟩, by rw [hψapp, hψapp, heq]⟩
    rw [heq, Metric.mem_ball, dist_zero_right, norm_mul, hdnorm, one_mul]
    rwa [Metric.mem_ball, dist_zero_right] at hxb
  · -- slice
    intro g x hx hgx
    by_contra hg
    exact Set.disjoint_left.1 (hVW g hg) ((hψN _ hgx).2.2.1 g).1 ((hψN x hx).2.2.1 g).2
  · -- holomorphic in the chart at `p`
    intro x hx
    have hxs : x ∈ φ0.source := ((hψsrc x).1 hx).1.1
    have hev : (fun w => ψ (φ0.symm w)) =ᶠ[𝓝 (φ0 x)] fun w => L (w + -c) := by
      filter_upwards [φ0.open_target.mem_nhds (φ0.map_source hxs)] with w hw
      rw [hψapp, hψ0app, hφapp, φ0.right_inv hw]
    refine DifferentiableAt.congr_of_eventuallyEq ?_ hev
    have hdL : DifferentiableAt ℂ L (φ0 x + -c) := (hψN x hx).2.2.2.1
    have hadd : DifferentiableAt ℂ (fun w : ℂ => w + -c) (φ0 x) :=
      differentiableAt_id.add_const (-c)
    exact DifferentiableAt.comp (g := L) (f := fun w : ℂ => w + -c) (φ0 x) hdL hadd
  · -- the inverse is holomorphic in the chart at `p`
    intro z hz
    have hzt : z ∈ ψ0.target := (hrS (hψtgt ▸ hz)).1
    have hzΛ : z ∈ Λ.target := hzt.1
    have hN' : ψ0.symm z ∈ N := (hrS (hψtgt ▸ hz)).2
    have hsym : Λ.symm z = φ (ψ0.symm z) := by
      show Λ.symm z = φ (φ.symm (Λ.symm z)); rw [φ.right_inv hzt.2]
    have hder : HasDerivAt L (deriv L (Λ.symm z)) (Λ.symm z) := by
      rw [hsym]; exact hN'.2.2.2.1.hasDerivAt
    have hΛs : DifferentiableAt ℂ Λ.symm z :=
      (Λ.hasDerivAt_symm hzΛ (by rw [hsym]; exact hN'.2.2.2.2) hder).differentiableAt
    have hev : (fun w => φ0 (ψ.symm w)) =ᶠ[𝓝 z] fun w => Λ.symm w + c := by
      filter_upwards [ψ0.open_target.mem_nhds hzt] with w hw
      have hw' : Λ.symm w + c ∈ φ0.target := (hφtgt _).1 hw.2
      show φ0 (φ.symm (Λ.symm w)) = _
      rw [hφsymm, φ0.right_inv hw']
    exact (hΛs.add_const c).congr_of_eventuallyEq hev

end QOU.BringsSurface.LinearizingChart
