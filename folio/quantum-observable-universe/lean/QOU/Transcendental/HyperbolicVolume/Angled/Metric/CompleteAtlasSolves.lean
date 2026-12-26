import QOU.Transcendental.HyperbolicVolume.Angled.Metric.CompleteAtlas
import QOU.Transcendental.HyperbolicVolume.Angled.Metric.CompleteOfCover
import QOU.Transcendental.HyperbolicVolume.Angled.Metric.SimplexIsometry
import QOU.Transcendental.HyperbolicVolume.Angled.Metric.LiftContractible

/-!
# A complete structure solves the completeness equations

Let the glued simplices without their vertices have a complete hyperbolic structure, in whose charts each
simplex is an ideal tetrahedron with the angles of `p`. The simplices lift to `ℍ³`, and each lift is an ideal
tetrahedron with the same angles (`isIdealTet_of_eventually`). So `completenessEquations_of_cover`
applies.

Archimedean step: T3 completenessEquations_of_completeAtlas
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.SimplexGluing
open QOU.FluidDynamics Topology

/-- **The shapes of a complete structure solve the completeness equations.** -/
theorem completenessEquations_of_completeAtlas {n : ℕ} {G : Gluing n} (h : G.WellFormed)
    {p : Fin n × Fin 3 → ℝ} (hp : IsAngled G Real.pi p)
    {A : Set (OpenPartialHomeomorph (Glue.Space (Glue.ofGluing G) ℝ 2) H3)}
    (hcover : ∀ x, ∃ e ∈ A, x ∈ e.source) {φ : Fin n → Point (Fin 4) ℝ 2 → H3}
    (hφ : ∀ i, IsIdealTet (fun j => p (i, j)) (φ i))
    (hφA : ∀ e ∈ A, ∀ i x, Glue.pt _ i x ∈ e.source →
      ∃ g : H3 → H3, Isometry g ∧ ∀ᶠ y in 𝓝 x, e (Glue.pt _ i y) = g (φ i y))
    (hA : IsCompleteAtlas A) : CompletenessEquations G (shape p) := by
  obtain ⟨q, hq, hqA⟩ := hA
  have hpt : ∀ i, Continuous (Glue.pt (Glue.ofGluing G) i : Point (Fin 4) ℝ 2 → _) := fun i =>
    continuous_quot_mk.comp continuous_sigmaMk
  have hlift : ∀ i, ∃ ψ : C(Point (Fin 4) ℝ 2, H3), ∀ x, q (ψ x) = Glue.pt (Glue.ofGluing G) i x :=
    fun i => by
      obtain ⟨f, e, -⟩ := hφ i
      haveI : ContractibleSpace (Point (Fin 4) ℝ 2) := Point.exists_segment.2.2.2 ⟨
        { coord := fun _ => 1 / 4
          nonneg := fun _ => by norm_num
          sum_eq := by norm_num
          card := by norm_num }⟩
      exact exists_lift_of_contractible hq.cov hq.surj ⟨_, hpt i⟩
  choose ψ hψ using hlift
  refine completenessEquations_of_cover h hp hq (φ := fun i => ψ i) (fun i =>
    isIdealTet_of_eventually (hφ i) fun x => ?_) hψ
  obtain ⟨e, he, hx⟩ := hcover (Glue.pt _ i x)
  obtain ⟨g, hg, h1⟩ := hφA e he i x hx
  obtain ⟨g', hg', h2⟩ := hqA e he (ψ i x) (by rw [hψ]; exact hx)
  let G' : H3 ≃ᵢ H3 := ⟨Equiv.ofBijective g' ⟨hg'.injective, isometry_surjective hg'⟩, hg'⟩
  refine ⟨G'.symm ∘ g, G'.symm.isometry.comp hg, ?_⟩
  filter_upwards [h1, (ψ i).continuous.continuousAt.eventually h2] with y h3 h4
  rw [hψ, h3] at h4
  exact G'.injective (h4.symm.trans (G'.apply_symm_apply _).symm)

end QOU.HyperbolicVolume.Angled
