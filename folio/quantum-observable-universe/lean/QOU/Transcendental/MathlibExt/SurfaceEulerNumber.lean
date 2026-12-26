import QOU.Transcendental.MathlibExt.SimplicialComplexEuler
import MathlibExt.FaceCount
import QOU.Transcendental.BraidKnotOctonion.SurfaceKummer.EulerNumberTangent
import QOU.Core.Cech.OrientedTriangulationFaceCount

/-!
# The Euler number of the tangent circle bundle of a triangulated surface is its Euler
characteristic

For every closed connected oriented triangulated surface `T` (`OrientedTriangulation nV nF`)
and singular homology over a commutative Artinian ring `k` (for instance a field), the realised
surface has finite homology, and the degree of the Čech first Chern class of its tangent circle
cocycle, times the length `ℓ(k)` of `k`, equals the singular Euler characteristic of the surface
(`euler_number_singular`); over a field `ℓ(k) = 1`. This
is the surface case of Milnor–Stasheff Cor. 11.12, for triangulated surfaces.

**Why.** The degree is `V − E + F`
(`CentralExtension.Cech.OrientedTriangulation.euler_number_tangent`). The singular Euler
characteristic of a realised simplicial complex is the alternating count of the nonempty vertex
sets lying in a face (`MathlibExt.SimplicialComplexEuler.euler_simplicial`), and for a
triangulated surface these are the vertices, edges and faces
(`CentralExtension.Cech.OrientedTriangulation.face_count`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.SurfaceEulerNumber

open CentralExtension CentralExtension.Cech CentralExtension.CechGerbe
  MathlibExt.EulerCharFinite MathlibExt.SingularOpenMayerVietoris MathlibExt.MayerVietorisChains
  MathlibExt.SingularAffine MathlibExt.SingularChainsBridge

variable (k : Type) [CommRing k] {nV nF : ℕ} [NeZero nF] (T : OrientedTriangulation nV nF)

local notation "χ" => EulerCharExactSequence.eulerChar

/-- **Euler number = singular Euler characteristic for a triangulated surface.** -/
theorem euler_number_singular [IsArtinianRing k] :
    FinLen (fullCpx k (singular T.toTriSurface.Surf)) ∧ ∃ M,
      Bdd (fullCpx k (singular T.toTriSurface.Surf)) M ∧ ∀ M', M ≤ M' →
        EulerCharExactSequence.len (k := k) k * Multiplicative.toAdd (T.toTriSurface.cechEquiv
          (cechClass (Cov := SupForm.IsOpenCover (X := T.toTriSurface.Surf)) T.toTriSurface.cover
            T.toTriSurface.cover_isOpenCover (chernTwoCocycle T.toTriSurface.tangentCocycle
              T.toTriSurface.tangentRealLift T.toTriSurface.isRealLift_tangent))) =
          χ (fullCpx k (singular T.toTriSurface.Surf)) M' := by
  obtain ⟨f, M, b, h⟩ :=
    MathlibExt.SimplicialComplexEuler.euler_simplicial k (Finset.univ.image T.toTriSurface.face)
  refine ⟨f, M, b, fun M' hM' => ?_⟩
  rw [h M' hM', MathlibExt.FaceCount.sum_subfaces, T.euler_number_tangent]
  exact congrArg (_ * ·) T.face_count.symm

end MathlibExt.SurfaceEulerNumber

end
