import QOU.Transcendental.BringsSurface.LinearizingChart
import Mathlib.Analysis.Complex.OpenMapping
import Mathlib.RingTheory.RootsOfUnity.Complex
import Mathlib.FieldTheory.IsAlgClosed.Basic
import Mathlib.Analysis.Complex.Polynomial.Basic

/-!
# Charts on the quotient of a Riemann surface by a finite group

Let a finite group `G` act faithfully by holomorphic maps on a connected Hausdorff Riemann
surface `M`, let `π : M → M/G` be the orbit map, and let `p ∈ M` have stabiliser of order `k`.
Take the linearizing chart `ψ` at `p` onto `B(0, r)`
(`QOU.BringsSurface.LinearizingChart.exists_linearizing_chart`), in which the stabiliser acts by
the `k`-th roots of unity. Then `π x ↦ ψ(x)ᵏ` is a chart of `M/G` from `π(source ψ)` onto
`B(0, rᵏ)` (`exists_quotient_chart`), with inverse `w ↦ π(ψ⁻¹(z))` for any `z` with `zᵏ = w`.
The statement also records the rotation character `d` of the stabiliser, which takes every
`k`-th root of unity.

Two points of the source of `ψ` have the same image under `π` exactly when their coordinates
have the same `k`-th power: by the slice property only the stabiliser can relate them, it acts by
`k`-th roots of unity, and an injective character of a group of order `k` takes every `k`-th root
of unity (there are `k` of them in `ℂ`). So the chart is well defined and injective. It is
continuous because `π` is an open map, and open because `ψ` is and `z ↦ zᵏ` is a nonconstant
holomorphic map (the open mapping theorem).

Archimedean step: T3 exists_quotient_chart
-/

set_option autoImplicit false

noncomputable section

namespace QOU.BringsSurface.QuotientChart

open Set Filter Function
open scoped Manifold Topology

universe u v

variable {M : Type u} [TopologicalSpace M] [ChartedSpace ℂ M] [IsManifold 𝓘(ℂ) 1 M]

/-- **A chart of the quotient at the image of `p`.** For the linearizing chart `ψ` at `p` onto
`B(0, r)` and `k` the order of the stabiliser, `π x ↦ ψ(x)ᵏ` is a chart of `M / G` onto
`B(0, rᵏ)` whose inverse sends `zᵏ` to `π(ψ⁻¹ z)`. -/
theorem exists_quotient_chart [T2Space M] [ConnectedSpace M] {G : Type v} [Group G]
    [Finite G] [MulAction G M] [FaithfulSMul G M]
    (hhol : ∀ g : G, MDifferentiable 𝓘(ℂ) 𝓘(ℂ) (fun x : M => g • x)) (p : M) :
    ∃ (χ : OpenPartialHomeomorph (MulAction.orbitRel.Quotient G M) ℂ)
      (ψ : OpenPartialHomeomorph M ℂ) (r : ℝ) (k : ℕ),
      0 < r ∧ 0 < k ∧ p ∈ ψ.source ∧ ψ p = 0 ∧ ψ.target = Metric.ball 0 r ∧
      ψ.source ⊆ (chartAt ℂ p).source ∧
      χ.source = Quotient.mk _ '' ψ.source ∧ χ.target = Metric.ball 0 (r ^ k) ∧
      (∀ x ∈ ψ.source, χ (Quotient.mk _ x) = ψ x ^ k) ∧
      (∀ z ∈ ψ.target, χ.symm (z ^ k) = Quotient.mk _ (ψ.symm z)) ∧
      (∀ x ∈ ψ.source,
        DifferentiableAt ℂ (fun w => ψ ((chartAt ℂ p).symm w)) (chartAt ℂ p x)) ∧
      (∀ z ∈ ψ.target, DifferentiableAt ℂ (fun w => chartAt ℂ p (ψ.symm w)) z) ∧
      ∃ d : MulAction.stabilizer G p →* ℂ, Injective d ∧
        (∀ h : MulAction.stabilizer G p, ∀ x ∈ ψ.source,
          (h : G) • x ∈ ψ.source ∧ ψ ((h : G) • x) = d h * ψ x) ∧
        (∀ g : G, ∀ x ∈ ψ.source, g • x ∈ ψ.source → g ∈ MulAction.stabilizer G p) ∧
        (∀ ζ : ℂ, ζ ^ k = 1 → ∃ h : MulAction.stabilizer G p, d h = ζ) ∧
        k = Nat.card (MulAction.stabilizer G p) := by
  haveI : Fintype G := Fintype.ofFinite G
  haveI : ContinuousConstSMul G M := ⟨fun g => (hhol g).continuous⟩
  obtain ⟨ψ, r, d, hr, hpψ, hψp, hψt, hψs, hdinj, hrot, hslice, hhol1, hhol2⟩ :=
    LinearizingChart.exists_linearizing_chart hhol p
  set π := Quotient.mk (MulAction.orbitRel G M) with hπ
  have hopen : IsOpenMap π := isOpenMap_quotient_mk'_mul
  have hπeq : ∀ a b : M, π a = π b ↔ ∃ g : G, g • b = a := fun a b =>
    Quotient.eq.trans (MulAction.orbitRel_apply.trans MulAction.mem_orbit_iff)
  set U := ψ.source with hU
  haveI : Fintype (MulAction.stabilizer G p) := Fintype.ofFinite _
  set k := Fintype.card (MulAction.stabilizer G p) with hk
  have hk0 : 0 < k := Fintype.card_pos
  haveI : NeZero k := ⟨hk0.ne'⟩
  have hdk : ∀ h : MulAction.stabilizer G p, d h ^ k = 1 := fun h => by
    rw [← map_pow, pow_card_eq_one, map_one]
  -- every `k`-th root of unity is a value of `d`
  have hdsurj : ∀ ζ : ℂ, ζ ^ k = 1 → ∃ h : MulAction.stabilizer G p, d h = ζ := by
    intro ζ hζ
    have hd0 : ∀ h : MulAction.stabilizer G p, d h ≠ 0 := fun h h0 => by
      have := hdk h; rw [h0, zero_pow hk0.ne'] at this; exact zero_ne_one this
    let f : MulAction.stabilizer G p → rootsOfUnity k ℂ := fun h => ⟨Units.mk0 (d h) (hd0 h), by
      rw [mem_rootsOfUnity]; ext; simp [hdk h]⟩
    have hfinj : Injective f := fun a b hab => hdinj (by
      have := congrArg (fun u : rootsOfUnity k ℂ => ((u : ℂˣ) : ℂ)) hab
      simpa [f] using this)
    haveI : Fintype (rootsOfUnity k ℂ) := Fintype.ofFinite _
    have hfbij : Bijective f := (Fintype.bijective_iff_injective_and_card f).2
      ⟨hfinj, by rw [← Nat.card_eq_fintype_card (α := rootsOfUnity k ℂ), Complex.card_rootsOfUnity]⟩
    have hζ0 : ζ ≠ 0 := fun h0 => by rw [h0, zero_pow hk0.ne'] at hζ; exact zero_ne_one hζ
    obtain ⟨h, hh⟩ := hfbij.2 ⟨Units.mk0 ζ hζ0, by rw [mem_rootsOfUnity]; ext; simp [hζ]⟩
    exact ⟨h, by simpa [f] using congrArg (fun u : rootsOfUnity k ℂ => ((u : ℂˣ) : ℂ)) hh⟩
  have hψball : ∀ x ∈ U, ‖ψ x‖ < r := fun x hx => by
    have := ψ.map_source hx; rw [hψt, Metric.mem_ball, dist_zero_right] at this; exact this
  -- two points of `U` lie in one orbit iff their coordinates have the same `k`-th power
  have hsame : ∀ x ∈ U, ∀ y ∈ U, π x = π y ↔ ψ x ^ k = ψ y ^ k := by
    intro x hx y hy
    constructor
    · intro hxy
      obtain ⟨g, hg⟩ := (hπeq x y).1 hxy
      have hgH : g ∈ MulAction.stabilizer G p := hslice g y hy (hg ▸ hx)
      have := (hrot ⟨g, hgH⟩ y hy).2
      simp only at this
      rw [← hg, this, mul_pow, hdk, one_mul]
    · intro hpow
      by_cases hy0 : ψ y = 0
      · have hx0 : ψ x = 0 := by
          rw [hy0, zero_pow hk0.ne'] at hpow; exact pow_eq_zero_iff hk0.ne' |>.1 hpow
        rw [ψ.injOn hx hy (hx0.trans hy0.symm)]
      · obtain ⟨h, hh⟩ := hdsurj (ψ x / ψ y) (by rw [div_pow, hpow, div_self (pow_ne_zero _ hy0)])
        obtain ⟨hhy, hψhy⟩ := hrot h y hy
        have : ψ ((h : G) • y) = ψ x := by rw [hψhy, hh, div_mul_cancel₀ _ hy0]
        rw [← ψ.injOn hhy hx this]
        exact ((hπeq _ _).2 ⟨h, rfl⟩)
  -- a representative in `U`
  haveI : Nonempty M := ⟨p⟩
  set rep : MulAction.orbitRel.Quotient G M → M := Function.invFunOn π U with hrep
  have hrepU : ∀ x ∈ U, rep (π x) ∈ U ∧ π (rep (π x)) = π x := fun x hx => by
    have h : ∃ y ∈ U, π y = π x := ⟨x, hx, rfl⟩
    exact ⟨Function.invFunOn_mem h, Function.invFunOn_eq h⟩
  set F : MulAction.orbitRel.Quotient G M → ℂ := fun q => ψ (rep q) ^ k with hF
  have hFπ : ∀ x ∈ U, F (π x) = ψ x ^ k := fun x hx =>
    ((hsame _ (hrepU x hx).1 x hx).1 (hrepU x hx).2)
  -- a `k`-th root in the disc
  have hroot : ∀ w : ℂ, ‖w‖ < r ^ k → ∃ z : ℂ, ‖z‖ < r ∧ z ^ k = w := fun w hw => by
    obtain ⟨z, hz⟩ := IsAlgClosed.exists_pow_nat_eq w hk0
    refine ⟨z, ?_, hz⟩
    have : ‖z‖ ^ k < r ^ k := by rw [← norm_pow, hz]; exact hw
    exact (pow_lt_pow_iff_left₀ (norm_nonneg _) hr.le hk0.ne').1 this
  set root : ℂ → ℂ := fun w => if h : ‖w‖ < r ^ k then (hroot w h).choose else 0 with hrootdef
  have hroot' : ∀ w : ℂ, ‖w‖ < r ^ k → ‖root w‖ < r ∧ root w ^ k = w := fun w hw => by
    simp only [hrootdef, dif_pos hw]; exact (hroot w hw).choose_spec
  have hrootU : ∀ w : ℂ, ‖w‖ < r ^ k → ψ.symm (root w) ∈ U := fun w hw =>
    ψ.map_target (by rw [hψt, Metric.mem_ball, dist_zero_right]; exact (hroot' w hw).1)
  have hψψ : ∀ w : ℂ, ‖w‖ < r ^ k → ψ (ψ.symm (root w)) = root w := fun w hw =>
    ψ.right_inv (by rw [hψt, Metric.mem_ball, dist_zero_right]; exact (hroot' w hw).1)
  have hUo : IsOpen U := ψ.open_source
  have hpowopen : ∀ s : Set ℂ, IsOpen s → IsOpen ((fun z : ℂ => z ^ k) '' s) := by
    have han : AnalyticOnNhd ℂ (fun z : ℂ => z ^ k) univ := fun z _ => analyticAt_id.pow k
    rcases han.is_constant_or_isOpen isPreconnected_univ with ⟨w, hw⟩ | h
    · exfalso
      have h0 := hw 0 trivial; have h1 := hw 1 trivial
      rw [zero_pow hk0.ne'] at h0; rw [one_pow] at h1; exact zero_ne_one (h0.trans h1.symm)
    · exact fun s hs => h s (subset_univ _) hs
  let χ : OpenPartialHomeomorph (MulAction.orbitRel.Quotient G M) ℂ :=
    { toFun := F
      invFun := fun w => π (ψ.symm (root w))
      source := π '' U
      target := Metric.ball 0 (r ^ k)
      map_source' := by
        rintro _ ⟨x, hx, rfl⟩
        rw [hFπ x hx, Metric.mem_ball, dist_zero_right, norm_pow]
        exact pow_lt_pow_left₀ (hψball x hx) (norm_nonneg _) hk0.ne'
      map_target' := fun w hw => ⟨_, hrootU w (by simpa using hw), rfl⟩
      left_inv' := by
        rintro _ ⟨x, hx, rfl⟩
        have hw : ‖ψ x ^ k‖ < r ^ k := by
          rw [norm_pow]; exact pow_lt_pow_left₀ (hψball x hx) (norm_nonneg _) hk0.ne'
        show π (ψ.symm (root (F (π x)))) = π x
        rw [hFπ x hx]
        refine (hsame _ (hrootU _ hw) x hx).2 ?_
        rw [hψψ _ hw, (hroot' _ hw).2]
      right_inv' := fun w hw => by
        have hw' : ‖w‖ < r ^ k := by simpa using hw
        show F (π (ψ.symm (root w))) = w
        rw [hFπ _ (hrootU w hw'), hψψ w hw', (hroot' w hw').2]
      open_source := hopen U hUo
      open_target := Metric.isOpen_ball
      continuousOn_toFun := by
        refine (continuousOn_open_iff (hopen U hUo)).2 fun O hO => ?_
        have h : π '' U ∩ F ⁻¹' O = π '' (U ∩ (fun x => ψ x ^ k) ⁻¹' O) := by
          ext q
          constructor
          · rintro ⟨⟨x, hx, rfl⟩, hq⟩
            exact ⟨x, ⟨hx, by rw [mem_preimage, ← hFπ x hx]; exact hq⟩, rfl⟩
          · rintro ⟨x, ⟨hx, hxO⟩, rfl⟩
            exact ⟨⟨x, hx, rfl⟩, by rw [mem_preimage, hFπ x hx]; exact hxO⟩
        rw [h]
        exact hopen _ ((ψ.continuousOn.pow k).isOpen_inter_preimage hUo hO)
      continuousOn_invFun := by
        refine (continuousOn_open_iff Metric.isOpen_ball).2 fun V hV => ?_
        have h : Metric.ball 0 (r ^ k) ∩ (fun w => π (ψ.symm (root w))) ⁻¹' V =
            (fun z : ℂ => z ^ k) '' (ψ '' (U ∩ π ⁻¹' V)) := by
          ext w
          constructor
          · rintro ⟨hw, hwV⟩
            have hw' : ‖w‖ < r ^ k := by simpa using hw
            exact ⟨root w, ⟨ψ.symm (root w), ⟨hrootU w hw', hwV⟩, hψψ w hw'⟩, (hroot' w hw').2⟩
          · rintro ⟨_, ⟨x, ⟨hx, hxV⟩, rfl⟩, rfl⟩
            have hw : ‖ψ x ^ k‖ < r ^ k := by
              rw [norm_pow]; exact pow_lt_pow_left₀ (hψball x hx) (norm_nonneg _) hk0.ne'
            refine ⟨by simpa using hw, ?_⟩
            show π (ψ.symm (root (ψ x ^ k))) ∈ V
            have : π (ψ.symm (root (ψ x ^ k))) = π x := by
              refine (hsame _ (hrootU _ hw) x hx).2 ?_
              rw [hψψ _ hw, (hroot' _ hw).2]
            rw [this]; exact hxV
        rw [h]
        exact hpowopen _ (ψ.isOpen_image_of_subset_source
          (hUo.inter (hV.preimage continuous_quot_mk)) inter_subset_left) }
  refine ⟨χ, ψ, r, k, hr, hk0, hpψ, hψp, hψt, hψs, rfl, rfl, hFπ, fun z hz => ?_, hhol1, hhol2,
    d, hdinj, hrot, hslice, hdsurj, Nat.card_eq_fintype_card.symm⟩
  have hz' : ‖z‖ < r := by rw [hψt, Metric.mem_ball, dist_zero_right] at hz; exact hz
  have hw : ‖z ^ k‖ < r ^ k := by
    rw [norm_pow]; exact pow_lt_pow_left₀ hz' (norm_nonneg _) hk0.ne'
  show π (ψ.symm (root (z ^ k))) = π (ψ.symm z)
  refine (hsame _ (hrootU _ hw) _ (ψ.map_target hz)).2 ?_
  rw [hψψ _ hw, (hroot' _ hw).2, ψ.right_inv hz]

end QOU.BringsSurface.QuotientChart
