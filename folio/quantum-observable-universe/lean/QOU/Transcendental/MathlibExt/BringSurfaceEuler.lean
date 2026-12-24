import QOU.Transcendental.MathlibExt.SimplicialComplexEuler
import QOU.Transcendental.BraidKnotOctonion.CechGenus4Space
import QOU.Core.Cech.BringTriSurface
import MathlibExt.FaceCount

/-!
# The Euler characteristic of Bring's triangulated surface is `−6`

The realised surface `CentralExtension.Cech.Bring.bring.Surf` (24 vertices, 90 edges,
60 triangles) has finite singular homology over any commutative Artinian ring `k`, and its
Euler characteristic is `−6 · ℓ(k)`, with `ℓ(k)` the length of `k`: `−6` over a field
(`bring_euler`). This is singular homology of the
topological space, not a count: the count enters through
`MathlibExt.SimplicialComplexEuler.euler_simplicial`, and the number through
`CentralExtension.Cech.Bring.bring_face_count`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.BringSurfaceEuler

open CentralExtension.Cech MathlibExt.EulerCharFinite MathlibExt.MayerVietorisChains
  MathlibExt.SingularAffine

variable (k : Type) [CommRing k]

local notation "χ" => EulerCharExactSequence.eulerChar

/-- **`χ(Bring's surface) = −6` in singular homology.** -/
theorem bring_euler [IsArtinianRing k] :
    FinLen (fullCpx k (singular Bring.bring.Surf)) ∧ ∃ M,
      Bdd (fullCpx k (singular Bring.bring.Surf)) M ∧
        ∀ M', M ≤ M' → χ (fullCpx k (singular Bring.bring.Surf)) M' =
          -6 * EulerCharExactSequence.len (k := k) k := by
  obtain ⟨f, M, b, h⟩ :=
    MathlibExt.SimplicialComplexEuler.euler_simplicial k (Finset.univ.image Bring.bring.face)
  refine ⟨f, M, b, fun M' hM' => ?_⟩
  rw [h M' hM', MathlibExt.FaceCount.sum_subfaces, Bring.bring_face_count, mul_comm]

end MathlibExt.BringSurfaceEuler

end
