import QOU.Transcendental.MathlibExt.EllipticUniformization.ExistsPoint
import QOU.Transcendental.MathlibExt.EllipticUniformization.ExistsSubEq
import QOU.Transcendental.MathlibExt.FormPrimitive.PuncturedConst
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.Deriv

/-!
# A map to an elliptic curve, as a map to the plane modulo a lattice

Let `A`, `B` be functions on a Riemann surface with `B² = 4 A³ - 60 G₄ A - 140 G₆`, outside a set
`S` without accumulation points, and let `dA = B ω` for a form `ω` with local primitives everywhere.
Then there is a function `u` that is locally a primitive of `ω` modulo the lattice, with `A = ℘(u)`
and `B = ℘'(u)` outside `S`.

Outside `S` the point `(A, B)` determines `u` modulo the lattice, and `u` is `℘⁻¹(A)` for a local
inverse of `℘`. Its derivative is `dA / ℘'(u) = ω`. Near a point of `S` the difference of `u` and a
primitive of `ω` is locally constant modulo the lattice on the punctured disc, so it is constant
there, and `u` extends.

Archimedean step: T3 `exists_isTorusMap`
-/

set_option autoImplicit false
open Filter Topology MathlibExt.ModularInvariantOrbits
open scoped Manifold

namespace MathlibExt.FormPrimitive

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [IsManifold 𝓘(ℂ) 1 X]
  {G : Type*} [AddCommGroup G] {ω₀ : G →+ ℂ} {ω : ∀ x : X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ}

theorem exists_isTorusMap (hL : IsLattice ω₀) (hω : ∀ p, ∃ W, IsPrim ω W p) {S : Set X}
    (hS : ∀ p, ∀ᶠ x in 𝓝[≠] p, x ∉ S) {A B : X → ℂ} (hB0 : ∀ x ∉ S, B x ≠ 0)
    (hB : ∀ x ∉ S, ContinuousAt B x)
    (hAB : ∀ x ∉ S, B x ^ 2 = 4 * A x ^ 3 - 60 * eis ω₀ 4 * A x - 140 * eis ω₀ 6)
    (hA : ∀ x ∉ S, HasMFDerivAt 𝓘(ℂ) 𝓘(ℂ) A x (B x • ω x)) :
    ∃ u : X → ℂ, IsTorusMap ω₀.range ω u ∧
      ∀ x ∉ S, u x ∈ off ω₀ ∧ wp ω₀ (u x) = A x ∧ deriv (wp ω₀) (u x) = B x := by
  have hnear : ∀ p ∉ S, ∀ᶠ x in 𝓝 p, x ∉ S := fun p hp => by
    have := hS p
    rw [eventually_nhdsWithin_iff] at this
    filter_upwards [this] with x hx
    by_cases h : x = p
    · rwa [h]
    · exact hx h
  have hex : ∀ x, ∃ z, x ∉ S → z ∈ off ω₀ ∧ wp ω₀ z = A x ∧ deriv (wp ω₀) z = B x := fun x => by
    by_cases hx : x ∈ S
    · exact ⟨0, fun h => absurd hx h⟩
    · obtain ⟨z, h1, h2, h3⟩ := hL.exists_point (hAB x hx)
      exact ⟨z, fun _ => ⟨h1, h2, h3⟩⟩
  choose v hv using hex
  -- the map outside `S`
  have reg : ∀ p ∉ S, ∃ W, IsPrim ω W p ∧ ∀ᶠ x in 𝓝 p, v x - W x ∈ ω₀.range := by
    intro p hp
    obtain ⟨h1, h2, h3⟩ := hv p hp
    have an₀ : AnalyticAt ℂ (wp ω₀) (v p) := DifferentiableOn.analyticAt
      (fun w hw => (hL.differentiableAt_wp hw).differentiableWithinAt) (hL.isOpen_off.mem_nhds h1)
    have hd0 : deriv (wp ω₀) (v p) ≠ 0 := by rw [h3]; exact hB0 p hp
    have hst₀ : HasStrictDerivAt (wp ω₀) (deriv (wp ω₀) (v p)) (v p) := by
      obtain ⟨P, hP⟩ := an₀
      exact hP.hasStrictDerivAt.congr_deriv hP.deriv.symm
    have hst := hst₀.hasStrictFDerivAt_equiv hd0
    set E := hst.toOpenPartialHomeomorph (wp ω₀) with hE
    have hc : (E : ℂ → ℂ) = wp ω₀ := hst.toOpenPartialHomeomorph_coe
    have hps : v p ∈ E.source := hst.mem_toOpenPartialHomeomorph_source
    have hpt : A p ∈ E.target := by rw [← h2, ← hc]; exact E.map_source hps
    have hVp : E.symm (A p) = v p := by rw [← h2, ← hc]; exact E.left_inv hps
    have hAc : ContinuousAt A p := (hA p hp).continuousAt
    have hVc : ContinuousAt (fun x => E.symm (A x)) p := (E.continuousAt_symm hpt).comp hAc
    have hwc : ContinuousAt (wp ω₀) (E.symm (A p)) := by rw [hVp]; exact an₀.continuousAt
    have hdc : ContinuousAt (deriv (wp ω₀)) (E.symm (A p)) := by
        rw [hVp]; exact an₀.deriv.continuousAt
    have hdc' : ContinuousAt (fun x => deriv (wp ω₀) (E.symm (A x))) p :=
        hdc.comp (f := fun x => E.symm (A x)) hVc
    have hoff : ∀ᶠ x in 𝓝 p, E.symm (A x) ∈ off ω₀ :=
      hVc.eventually (by
        show off ω₀ ∈ 𝓝 (E.symm (A p))
        rw [hVp]; exact hL.isOpen_off.mem_nhds h1)
    have hT : ∀ᶠ x in 𝓝 p, A x ∈ E.target := hAc.eventually (E.open_target.mem_nhds hpt)
    have hwp : ∀ᶠ x in 𝓝 p, wp ω₀ (E.symm (A x)) = A x := hT.mono fun x hx => by
      rw [← hc]; exact E.right_inv hx
    -- the derivative of `℘` at the lift is `B`, not `-B`
    have hsum : ∀ᶠ x in 𝓝 p, deriv (wp ω₀) (E.symm (A x)) + B x ≠ 0 := by
      refine (hdc'.add (hB p hp)).eventually_ne ?_
      show deriv (wp ω₀) (E.symm (A p)) + B p ≠ 0
      rw [hVp, h3, ← two_mul]; exact mul_ne_zero two_ne_zero (hB0 p hp)
    have hder : ∀ᶠ x in 𝓝 p, deriv (wp ω₀) (E.symm (A x)) = B x := by
      filter_upwards [hoff, hwp, hsum, hnear p hp] with x a1 a2 a3 a4
      have a5 := hL.deriv_sq a1
      rw [a2, ← hAB x a4] at a5
      have a6 : (deriv (wp ω₀) (E.symm (A x)) + B x) * (deriv (wp ω₀) (E.symm (A x)) - B x) =
          0 := by
        linear_combination a5
      exact sub_eq_zero.1 ((mul_eq_zero.1 a6).resolve_left a3)
    refine ⟨fun x => E.symm (A x), ?_, ?_⟩
    · filter_upwards [hoff, hT, hder, hnear p hp] with x a1 a2 a3 a4
      have b1 : HasDerivAt E.symm (B x)⁻¹ (A x) := by
        refine HasDerivAt.of_local_left_inverse (E.continuousAt_symm a2)
          (a3 ▸ (hL.differentiableAt_wp a1).hasDerivAt) (hB0 x a4) ?_
        filter_upwards [E.open_target.mem_nhds a2] with y hy
        rw [← hc]; exact E.right_inv hy
      have b2 := b1.hasFDerivAt.hasMFDerivAt.comp x (hA x a4)
      refine b2.congr_mfderiv ?_
      refine ContinuousLinearMap.ext fun t => ?_
      show ((B x • ω x : TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ) t) * (B x)⁻¹ = ω x t
      rw [_root_.smul_apply, smul_eq_mul, mul_right_comm, mul_inv_cancel₀ (hB0 x a4),
          one_mul]
    · filter_upwards [hoff, hwp, hder, hnear p hp] with x a1 a2 a3 a4
      obtain ⟨b1, b2, b3⟩ := hv x a4
      obtain ⟨g, hg⟩ := hL.exists_sub_eq b1 a1 (b2.trans a2.symm) (b3.trans a3.symm)
      exact ⟨g, hg.symm⟩
  -- the extension to `S`
  have ext : ∀ p, ∃ W : X → ℂ, IsPrim ω W p ∧ (∀ᶠ x in 𝓝[≠] p, v x - W x ∈ ω₀.range) ∧
      (p ∉ S → v p - W p ∈ ω₀.range) := by
    intro p
    by_cases hp : p ∉ S
    · obtain ⟨W, hW, e⟩ := reg p hp
      exact ⟨W, hW, nhdsWithin_le_nhds e, fun _ => e.self_of_nhds⟩
    obtain ⟨W, hW⟩ := hω p
    obtain ⟨c, hc⟩ := exists_eventually_sub_mem (Λ := ω₀.range) (g := fun x => v x - W x) (p :=
        p) (by
      have h1 : ∀ᶠ q in 𝓝[≠] p, IsPrim ω W q := by
        filter_upwards [nhdsWithin_le_nhds hW.eventually_nhds] with q hq using hq
      filter_upwards [h1, hS p] with q hq hqS
      obtain ⟨W', hW', e⟩ := reg q hqS
      filter_upwards [e, hW'.eventually_sub_eq hq] with x h2 h3
      have h4 := AddSubgroup.sub_mem _ h2 e.self_of_nhds
      refine (show (v x - W x) - (v q - W q) = _ from ?_) ▸ h4
      linear_combination h3)
    refine ⟨fun x => W x + c, hW.mono fun x hx => ?_, hc.mono fun x hx => ?_, fun h => absurd h hp⟩
    · have := hx.add (hasMFDerivAt_const (I := 𝓘(ℂ)) (I' := 𝓘(ℂ)) c x)
      exact this.congr_mfderiv (add_zero _)
    · rwa [sub_sub] at hx
  choose W hW e e' using ext
  have hex : ∀ x, ∃ z, (x ∉ S → z = v x) ∧ (x ∈ S → z = W x x) := fun x => by
    by_cases hx : x ∈ S
    · exact ⟨_, fun h => absurd hx h, fun _ => rfl⟩
    · exact ⟨_, fun _ => rfl, fun h => absurd h hx⟩
  choose u hu hu' using hex
  refine ⟨u, fun p => ⟨W p, hW p, ?_⟩, fun x hx => by rw [hu x hx]; exact hv x hx⟩
  have h1 := (e p).and (hS p)
  rw [eventually_nhdsWithin_iff] at h1
  filter_upwards [h1] with x hx
  by_cases hxp : x = p
  · rw [hxp]
    by_cases hp : p ∈ S
    · rw [hu' p hp, sub_self]; exact AddSubgroup.zero_mem _
    · rw [hu p hp]; exact e' p hp
  · obtain ⟨h2, h3⟩ := hx hxp
    rwa [hu x h3]

end MathlibExt.FormPrimitive
