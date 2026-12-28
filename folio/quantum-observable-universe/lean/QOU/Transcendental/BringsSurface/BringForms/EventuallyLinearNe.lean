/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.IsEmbeddingEventuallyCoordNe

/-!
# The zeros of a linear form on a curve are isolated

Archimedean step: T3 `eventually_linear_ne`
-/

set_option autoImplicit false

open Filter Topology

namespace RiemannSurfaceField

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {n : ℕ}

theorem eventually_linear_ne [T1Space X] [PreconnectedSpace X] {F : X → X → Fin n → ℂ}
    (h : IsEmbedding F) (e : (Fin n → ℂ) →ₗ[ℂ] ℂ) {p : X} (hp : e (F p p) ≠ 0) (q : X) :
    ∀ᶠ x in 𝓝[≠] q, e (F x x) ≠ 0 := by
  have key : ∀ q, ∀ᶠ x in 𝓝[≠] q, (e (F x x) = 0 ↔ e (F q x) = 0) := fun q =>
    nhdsWithin_le_nhds ((h.scale q).mono fun x hx => by
      obtain ⟨c, hc, e'⟩ := hx
      rw [e', map_smul, smul_eq_mul, mul_eq_zero, or_iff_right hc])
  have han : ∀ q, AnalyticAt ℂ (coordFun q fun x => e (F q x)) (chartAt ℂ q q) := fun q => by
    have h1 : AnalyticAt ℂ (fun z => F q ((chartAt ℂ q).symm z)) (chartAt ℂ q q) :=
      analyticAt_pi_iff.2 fun i => h.holo q i
    exact ((LinearMap.toContinuousLinearMap e).analyticAt _).comp h1
  refine eventually_ne_zero (f := fun x => e (F x x)) (fun q => ?_) (q := p) (fun h0 => ?_) q
  · refine (MeroAt.dichotomy (f := fun x => e (F q x)) (han q).meromorphicAt).imp (fun h1 => ?_)
      fun h1 => ?_
    · filter_upwards [h1, key q] with x a b using b.2 a
    · filter_upwards [h1, key q] with x a b using fun e => a (b.1 e)
  · have h2 : ContinuousAt (fun x => e (F p x)) p :=
      (LinearMap.continuous_of_finiteDimensional e).continuousAt.comp
        (continuousAt_pi.2 fun i => h.continuousAt_lift p i)
    have h1 := nhdsWithin_le_nhds (h2.eventually_ne hp) (s := {p}ᶜ)
    have := punctured_neBot p
    obtain ⟨x, a, b, c⟩ := (h0.and ((key p).and h1)).exists
    exact c (b.1 a)

end RiemannSurfaceField
