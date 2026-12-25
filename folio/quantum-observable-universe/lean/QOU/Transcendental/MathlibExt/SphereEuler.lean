import QOU.Transcendental.MathlibExt.SimplexBoundarySphere
import QOU.Transcendental.MathlibExt.SimplicialComplexEuler

/-!
# The Euler characteristic of a sphere

Over a commutative Artinian ring `k`, the unit sphere `Sⁿ` of `ℝⁿ⁺¹` has finite singular
homology and Euler characteristic `ℓ(k) · (1 + (-1)ⁿ)` (`euler_sphere`), with `ℓ(k)` the length
of `k`; over a field this is `2` for even `n` and `0` for odd `n`.

**Why.** `Sⁿ` is homeomorphic to the boundary of the `(n + 1)`-simplex
(`MathlibExt.SimplexBoundarySphere.nonempty_homeomorph_sphere`), whose Euler characteristic is
the alternating count of its faces (`MathlibExt.SimplicialComplexEuler.euler_simplicial`), the
nonempty proper subsets of `n + 2` vertices, which is `1 + (-1)ⁿ`
(`MathlibExt.SphereFaceCount.sum_proper`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.SphereEuler

open Metric MathlibExt.EulerCharFinite MathlibExt.SingularOpenMayerVietoris
  MathlibExt.MayerVietorisChains MathlibExt.SingularAffine MathlibExt.SingularChainsBridge

variable (k : Type) [CommRing k]

local notation "χ" => EulerCharExactSequence.eulerChar

/-- **`χ(Sⁿ) = ℓ(k) · (1 + (-1)ⁿ)` in singular homology over a commutative Artinian ring.** -/
theorem euler_sphere [IsArtinianRing k] (n : ℕ) :
    FinLen (fullCpx k (singular (sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1))) ∧ ∃ M,
      Bdd (fullCpx k (singular (sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1))) M ∧
        ∀ M', M ≤ M' →
          χ (fullCpx k (singular (sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1))) M' =
            EulerCharExactSequence.len (k := k) k * (1 + (-1) ^ n) := by
  obtain ⟨e⟩ := MathlibExt.SimplexBoundarySphere.nonempty_homeomorph_sphere n
  obtain ⟨f, M, b, h⟩ :=
    MathlibExt.SimplicialComplexEuler.euler_simplicial k (MathlibExt.SphereFaceCount.properFaces n)
  let c := chainHomotopyEquiv k e.toHomotopyEquiv
  refine ⟨f.of_homotopyEquiv c, M, b.of_homotopyEquiv c, fun M' hM' => ?_⟩
  rw [← eulerChar_eq c, h M' hM', MathlibExt.SphereFaceCount.sum_proper]

end MathlibExt.SphereEuler

end
