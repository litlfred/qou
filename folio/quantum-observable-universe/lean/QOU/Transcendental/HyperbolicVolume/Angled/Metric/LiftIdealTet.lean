import QOU.Transcendental.HyperbolicVolume.Angled.Metric.CompleteAtlas
import QOU.Transcendental.HyperbolicVolume.Angled.Metric.SimplexIsometry
import QOU.Transcendental.HyperbolicVolume.Angled.Metric.IsometrySurjective
import MathlibExt.LiftContractible

/-!
# The simplices of a complete structure lift to ideal tetrahedra

Let the glued simplices without their vertices have a hyperbolic structure `A`, in whose charts each simplex is an ideal
tetrahedron, and let `q` be a covering by `ℍ³` that is an isometry in the charts. A simplex without its vertices is
contractible, so it lifts. The lift differs from the given tetrahedron by an isometry near each point, so it is an ideal
tetrahedron with the same angles.

Archimedean step: T3 exists_lift_isIdealTet
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.SimplexGluing QOU.FluidDynamics Topology

/-- **The simplices of a complete structure lift to ideal tetrahedra with the same angles.** -/
theorem exists_lift_isIdealTet {T : Type*} {S : Glue T (Fin 4)} {a : T → Fin 3 → ℝ}
    {A : Set (OpenPartialHomeomorph (Glue.Space S ℝ 2) H3)}
    (hcover : ∀ x, ∃ e ∈ A, x ∈ e.source) {φ : T → Point (Fin 4) ℝ 2 → H3}
    (hφ : ∀ i, IsIdealTet (a i) (φ i))
    (hφA : ∀ e ∈ A, ∀ i x, Glue.pt S i x ∈ e.source →
      ∃ g : H3 → H3, Isometry g ∧ ∀ᶠ y in 𝓝 x, e (Glue.pt S i y) = g (φ i y))
    {q : H3 → Glue.Space S ℝ 2} (hq : IsHyperbolicCover q)
    (hqA : ∀ e ∈ A, ∀ y, q y ∈ e.source → ∃ g : H3 → H3, Isometry g ∧ ∀ᶠ z in 𝓝 y, e (q z) = g z) :
    ∃ ψ : T → Point (Fin 4) ℝ 2 → H3, (∀ i, IsIdealTet (a i) (ψ i)) ∧
      ∀ i x, q (ψ i x) = Glue.pt S i x := by
  have hpt : ∀ i, Continuous (Glue.pt S i : Point (Fin 4) ℝ 2 → _) := fun i =>
    continuous_quot_mk.comp continuous_sigmaMk
  have hlift : ∀ i, ∃ ψ : C(Point (Fin 4) ℝ 2, H3), ∀ x, q (ψ x) = Glue.pt S i x :=
    fun i => by
      haveI : ContractibleSpace (Point (Fin 4) ℝ 2) := Point.exists_segment.2.2.2 ⟨
        { coord := fun _ => 1 / 4
          nonneg := fun _ => by norm_num
          sum_eq := by norm_num
          card := by norm_num }⟩
      exact MathlibExt.exists_lift_of_contractible hq.cov hq.surj ⟨_, hpt i⟩
  choose ψ hψ using hlift
  refine ⟨fun i => ψ i, fun i => isIdealTet_of_eventually (hφ i) fun x => ?_, hψ⟩
  obtain ⟨e, he, hx⟩ := hcover (Glue.pt S i x)
  obtain ⟨g, hg, h1⟩ := hφA e he i x hx
  obtain ⟨g', hg', h2⟩ := hqA e he (ψ i x) (by rw [hψ]; exact hx)
  let G' : H3 ≃ᵢ H3 := ⟨Equiv.ofBijective g' ⟨hg'.injective, isometry_surjective hg'⟩, hg'⟩
  refine ⟨G'.symm ∘ g, G'.symm.isometry.comp hg, ?_⟩
  filter_upwards [h1, (ψ i).continuous.continuousAt.eventually h2] with y h3 h4
  rw [hψ, h3] at h4
  exact G'.injective (h4.symm.trans (G'.apply_symm_apply _).symm)

end QOU.HyperbolicVolume.Angled
