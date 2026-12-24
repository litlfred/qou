import QOU.Transcendental.MathlibExt.FibreEulerStep
import QOU.Transcendental.MathlibExt.SingularPoint
import MathlibExt.MayerVietorisFinite

/-!
# Multiplicativity of the Euler characteristic: trivial pieces

Over a commutative Artinian ring `k`, an open set `W` of the base is good
(`MathlibExt.FibreEulerStep.Good`) when it is empty, or when it is contractible and `p⁻¹(W)` is
homotopy equivalent to the fibre `F` (`Good.of_trivial`): then `χ(W) = χ(point) = ℓ(k)`, the
length of `k`, and
`χ(p⁻¹(W)) = χ(F)`, by homotopy invariance
(`MathlibExt.SingularChainsBridge.chainHomotopyEquiv`) and the homology of a point
(`MathlibExt.SingularPoint.point`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.FibreEulerBase

open Set MathlibExt.EulerCharFinite MathlibExt.SingularOpenMayerVietoris
  MathlibExt.MayerVietorisChains MathlibExt.SingularAffine MathlibExt.FibreEulerStep
  MathlibExt.SingularChainsBridge MathlibExt.LinearSimplices

universe u

variable (k : Type u) [CommRing k] {E B F : Type u} [TopologicalSpace E] [TopologicalSpace B]
  [TopologicalSpace F]

local notation "χ" => EulerCharExactSequence.eulerChar

/-- **An empty set, or a contractible one over which `p` is a homotopy-trivial fibration, is
good.** -/
theorem Good.of_trivial [IsArtinianRing k] {p : C(E, B)} {N : ℕ}
    (fF : FinLen (fullCpx k (singular F))) (bF : Bdd (fullCpx k (singular F)) N) {W : Set B}
    (hW : W = ∅ ∨ (Nonempty (ContinuousMap.HomotopyEquiv W PUnit.{u + 1}) ∧
      Nonempty (ContinuousMap.HomotopyEquiv (p ⁻¹' W) F))) :
    Good k p F N W := by
  rcases hW with rfl | ⟨⟨eW⟩, ⟨eE⟩⟩
  · rw [Good, preimage_empty]
    obtain ⟨f, b, h⟩ := MathlibExt.MayerVietorisFinite.empty (k := k)
      (Y := singular (∅ : Set B)) fun n => ⟨fun (σ : C(Δ n, (∅ : Set B))) => (σ (vert n 0)).2⟩
    obtain ⟨f', b', h'⟩ := MathlibExt.MayerVietorisFinite.empty (k := k)
      (Y := singular (∅ : Set E)) fun n => ⟨fun (σ : C(Δ n, (∅ : Set E))) => (σ (vert n 0)).2⟩
    exact ⟨f, f', 0, b, b', fun M' _ => by rw [h, h', mul_zero, mul_zero]⟩
  · obtain ⟨fP, bP, hP⟩ := MathlibExt.SingularPoint.point k
    let cW := chainHomotopyEquiv k eW
    let cE := chainHomotopyEquiv k eE
    refine ⟨fP.of_homotopyEquiv cW.symm, fF.of_homotopyEquiv cE.symm, N,
      (bP.mono (Nat.zero_le N)).of_homotopyEquiv cW.symm, bF.of_homotopyEquiv cE.symm,
      fun M' hM' => ?_⟩
    rw [eulerChar_eq cW, eulerChar_eq cE, eulerChar_stable bF hM',
      eulerChar_stable bP (Nat.zero_le M'), hP, mul_comm]

end MathlibExt.FibreEulerBase

end
