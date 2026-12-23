import QOU.Transcendental.MathlibExt.ArnoldSphere.ArnoldTheorem
import QOU.Transcendental.MathlibExt.ArnoldSphere.CarriedFlow

/-!
# Arnold's theorem on a closed 3-manifold that is a 3-sphere

`M` is a `3`-manifold with a homeomorphism `e : M → S³` that is differentiable as a map to `ℝ⁴`.
`ν` is a measure on `M` that `e` carries to a volume form `ρ` on `S³`, and `Ξ` a vector field on
`M` whose image `ξ = de(Ξ)` has a potential `a`, that is `i_ξ ρ = da`. Then for every flow of `Ξ`
the normalised linking integrals converge in `L¹(M × M)`, for every system of short paths, and the
integral of the limit is the helicity `∫ a(ξ) dν` (`arnold_closed_manifold`).

Khesin states the theorem for a simply connected manifold. By Perelman's theorem every closed
simply connected `3`-manifold is diffeomorphic to `S³`, so this is the closed case. Perelman's
theorem is not used here: the map `e` is given.

Archimedean step: T2 transport of the convergence in `L¹` along a measure-preserving homeomorphism
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped NNReal ENNReal RealInnerProductSpace Manifold
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere

variable {H : Type*} [TopologicalSpace H]
  {I : ModelWithCorners ℝ (EuclideanSpace ℝ (Fin 3)) H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [MeasurableSpace M] [BorelSpace M]
  {a ξ : Eu4 → Eu4} {ρ : Eu4 → ℝ}

/-- **Arnold's theorem on a closed `3`-manifold that is a `3`-sphere** (Khesin 2003, Theorem 2.5,
for a closed manifold and a given map to `S³`). -/
theorem arnold_closed_manifold (ha : ContDiff ℝ 2 a) (hρc : ContDiff ℝ 1 ρ) (hρ : ∀ x, 0 < ρ x)
    (h : IsPotential ρ a ξ) {e : M ≃ₜ Sph 4}
    (he : MDifferentiable I 𝓘(ℝ, Eu4) fun x => (e x : Eu4)) {ν : Measure M}
    (hν : ν.map e = volS ρ) {Ξ : ∀ x : M, TangentSpace I x}
    (hΞ : ∀ x, ξ (e x) = mfderiv I 𝓘(ℝ, Eu4) (fun y => (e y : Eu4)) x (Ξ x))
    {g : ℝ → M → M} (hg : IsManifoldFlow Ξ g) :
    let lk : ShortPaths → ℝ × ℝ → M × M → ℝ := fun P T p =>
      gaussInt (T.1 + 1) (T.2 + 1) (closedOrbit P (carried e g) T.1 (e p.1))
        (closedOrbit P (carried e g) T.2 (e p.2))
    ∃ lam : M × M → ℝ, Integrable lam (ν.prod ν) ∧
      (∀ b : Eu4 → Eu4, ContDiff ℝ 2 b → IsPotential ρ b ξ →
        ∫ p, lam p ∂(ν.prod ν) = ∫ x, ⟪b (e x), ξ (e x)⟫ ∂ν) ∧
      ∀ (P : ShortPaths) (L : ℝ≥0∞), L ≠ ⊤ →
        (∀ x y, ∫⁻ t in Ioc (0 : ℝ) 1, ENNReal.ofReal (nrm (P.w x y t) * h1 (P.c x y t)) ≤ L) →
        (∀ᶠ T in atTop ×ˢ atTop, Integrable (fun p => lk P T p / (T.1 * T.2)) (ν.prod ν)) ∧
        Tendsto (fun T : ℝ × ℝ => ∫ p, |lk P T p / (T.1 * T.2) - lam p| ∂(ν.prod ν))
          (atTop ×ˢ atTop) (𝓝 0) := by
  intro lk
  haveI := isFiniteMeasure_volS hρc.continuous
  have hm : MeasurePreserving e.toMeasurableEquiv ν (volS ρ) := ⟨e.measurable, hν⟩
  haveI : IsFiniteMeasure ν := ⟨by
    have h0 := hm.measure_preimage MeasurableSet.univ.nullMeasurableSet
    rw [preimage_univ] at h0
    exact h0 ▸ measure_lt_top _ _⟩
  have hm2 : MeasurePreserving (e.toMeasurableEquiv.prodCongr e.toMeasurableEquiv) (ν.prod ν)
    ((volS ρ).prod (volS ρ)) := hm.prod hm
  have hemb := (e.toMeasurableEquiv.prodCongr e.toMeasurableEquiv).measurableEmbedding
  obtain ⟨-, lam, l1, l2, l3⟩ := (arnold_sphere_paths ha hρc hρ h).2 _
    (isSphereFlow_carried he hΞ hg)
  refine ⟨fun p => lam (e p.1, e p.2), (hm2.integrable_comp_emb hemb).2 l1,
    fun b hb hbp => ?_, fun P L hL hlen => ?_⟩
  · refine (hm2.integral_comp hemb lam).trans ((l2 b hb hbp).trans ?_)
    exact (hm.integral_comp e.toMeasurableEquiv.measurableEmbedding
      fun p : Sph 4 => ⟪b p, ξ p⟫).symm
  · obtain ⟨m1, m2⟩ := l3 P L hL hlen
    refine ⟨m1.mono fun T hT => (hm2.integrable_comp_emb hemb).2 hT, m2.congr fun T => ?_⟩
    exact (hm2.integral_comp hemb fun p => |gaussInt (T.1 + 1) (T.2 + 1)
      (closedOrbit P (carried e g) T.1 p.1) (closedOrbit P (carried e g) T.2 p.2) /
        (T.1 * T.2) - lam p|).symm

end MathlibExt.ArnoldSphere
