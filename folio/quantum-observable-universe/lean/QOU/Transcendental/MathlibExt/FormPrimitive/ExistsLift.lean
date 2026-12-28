import QOU.Transcendental.MathlibExt.FormPrimitive.Along
import QOU.Transcendental.MathlibExt.QuotientCovering
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Algebra.Module.Submodule.Lattice

/-!
# Integrals of a form modulo a lattice

`IsTorusMap Λ ω u`: the function `u` is locally a primitive of `ω` modulo the group `Λ`. So `u` is a
map to `ℂ / Λ`, and all integrals of `ω` along closed curves lie in `Λ`. Along a map from a simply
connected space, `u` lifts to a primitive of `ω`, because the plane covers `ℂ / Λ`.

Archimedean step: T3 `IsTorusMap.exists_lift`
-/

set_option autoImplicit false
open Filter Topology
open scoped Manifold

namespace MathlibExt.FormPrimitive

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {Z : Type*} [TopologicalSpace Z]

/-- **`u` is a primitive of `ω` modulo the group `Λ`.** -/
def IsTorusMap (Λ : AddSubgroup ℂ) (ω : ∀ x : X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ) (u : X → ℂ) : Prop :=
  ∀ p, ∃ W, IsPrim ω W p ∧ ∀ᶠ x in 𝓝 p, u x - W x ∈ Λ

/-- A group of complex numbers in which zero is isolated. -/
def IsDiscreteGroup (Λ : AddSubgroup ℂ) : Prop := ∃ ε : ℝ, 0 < ε ∧ ∀ l ∈ Λ, ‖l‖ < ε → l = 0

variable {Λ : AddSubgroup ℂ} {ω : ∀ x : X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ} {u : X → ℂ}

theorem IsPrim.continuousAt {W : X → ℂ} {p : X} (h : IsPrim ω W p) : ContinuousAt W p :=
  h.self_of_nhds.continuousAt

/-- **A lift along a map from a simply connected space.** -/
theorem IsTorusMap.exists_lift [SimplyConnectedSpace Z] [LocPathConnectedSpace Z] (hΛ :
    IsDiscreteGroup Λ)
    (h : IsTorusMap Λ ω u) {f : Z → X} (hf : Continuous f) :
    ∃ G : Z → ℂ, Continuous G ∧ IsPrimAlong ω f G ∧ ∀ z, G z - u (f z) ∈ Λ := by
  obtain ⟨ε, hε, hΛ⟩ := hΛ
  letI act : MulAction (Multiplicative Λ) ℂ :=
    { smul := fun g z => (g.toAdd : ℂ) + z
      one_smul := fun z => zero_add z
      mul_smul := fun a b z => add_assoc _ _ z }
  have hsmul : ∀ (g : Multiplicative Λ) (z : ℂ), g • z = (g.toAdd : ℂ) + z := fun _ _ => rfl
  haveI : ContinuousConstSMul (Multiplicative Λ) ℂ := ⟨fun g => by
    simp only [hsmul]; exact continuous_const.add continuous_id⟩
  set π := Quotient.mk (MulAction.orbitRel (Multiplicative Λ) ℂ) with hπ
  have hrel : ∀ a b : ℂ, π a = π b ↔ a - b ∈ Λ := fun a b => by
    rw [hπ, Quotient.eq, MulAction.orbitRel_apply, MulAction.mem_orbit_iff]
    constructor
    · rintro ⟨g, hg⟩
      rw [← hg, hsmul, add_sub_cancel_right]; exact g.toAdd.2
    · exact fun hab => ⟨Multiplicative.ofAdd ⟨a - b, hab⟩, by rw [hsmul]; exact sub_add_cancel a b⟩
  have hcov : IsCoveringMap π := by
    refine MathlibExt.FreeQuotientCovering.isCoveringMap_quotient_of_disjoint fun e =>
      ⟨Metric.ball e (ε / 2), Metric.isOpen_ball, Metric.mem_ball_self (half_pos hε),
          fun g v h1 h2 => ?_⟩
    have h3 : ((g.toAdd : Λ) : ℂ) = 0 := by
      refine hΛ _ g.toAdd.2 ?_
      have h4 : ((g.toAdd : Λ) : ℂ) = (g • v - e) - (v - e) := by rw [hsmul]; ring
      rw [Metric.mem_ball, dist_eq_norm] at h1 h2
      rw [h4]
      linarith [norm_sub_le (g • v - e) (v - e)]
    exact Multiplicative.toAdd.injective (Subtype.ext h3)
  have hc : Continuous fun z => π (u (f z)) := continuous_iff_continuousAt.2 fun z => by
    obtain ⟨W, hW, e⟩ := h (f z)
    have h1 : ContinuousAt (fun z => π (W (f z))) z :=
      hcov.continuous.continuousAt.comp (hW.continuousAt.comp hf.continuousAt)
    refine h1.congr ?_
    filter_upwards [hf.continuousAt.eventually e] with v hv
    exact ((hrel _ _).2 hv).symm
  obtain ⟨z₀⟩ : Nonempty Z := inferInstance
  obtain ⟨G, ⟨-, hG⟩, -⟩ := hcov.existsUnique_continuousMap_lifts ⟨_, hc⟩ z₀ (u (f z₀)) rfl
  have hG' : ∀ z, G z - u (f z) ∈ Λ := fun z => (hrel _ _).1 (congrFun hG z)
  refine ⟨G, G.continuous, fun z => ?_, hG'⟩
  obtain ⟨W, hW, e⟩ := h (f z)
  -- the difference of `G` and `W ∘ f` lies in the lattice, so it is constant near `z`
  have h1 : ∀ᶠ v in 𝓝 z, G v - W (f v) ∈ Λ := by
    filter_upwards [hf.continuousAt.eventually e] with v hv
    have := Λ.add_mem (hG' v) hv
    rwa [sub_add_sub_cancel] at this
  have h2 : ContinuousAt (fun v => G v - W (f v)) z :=
    G.continuous.continuousAt.sub (hW.continuousAt.comp hf.continuousAt)
  have h3 : ∀ᶠ v in 𝓝 z, G v - W (f v) = G z - W (f z) := by
    filter_upwards [h1, Metric.continuousAt_iff'.1 h2 ε hε] with v hv hd
    refine sub_eq_zero.1 (hΛ _ (Λ.sub_mem hv h1.self_of_nhds) ?_)
    rwa [dist_eq_norm] at hd
  refine ⟨fun x => W x + (G z - W (f z)), hW.mono fun x hx => ?_, h3.mono fun v hv => ?_⟩
  · have := hx.add (hasMFDerivAt_const (I := 𝓘(ℂ)) (I' := 𝓘(ℂ)) (G z - W (f z)) x)
    rwa [add_zero] at this
  · linear_combination hv

end MathlibExt.FormPrimitive
