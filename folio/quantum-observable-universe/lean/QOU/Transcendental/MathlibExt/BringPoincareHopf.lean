import QOU.Transcendental.MathlibExt.BringSurfaceEuler
import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf.DegChernTangentCocycleGenus4

/-!
# Poincaré–Hopf on Bring's triangulated surface

On the realised surface `CentralExtension.Cech.Bring.bring.Surf`, the degree of the Čech first
Chern class of the tangent cocycle is the Euler characteristic of the surface in singular
homology, over any field (`bring_poincareHopf`); over a commutative Artinian ring `k` the degree
times the length `ℓ(k)` of `k` is the Euler characteristic. Over a field both sides are `−6`:
the degree by discrete Gauss–Bonnet (`CentralExtension.Cech.TriSurface.deg_chern_tangentCocycle`), the Euler
characteristic by `MathlibExt.BringSurfaceEuler.bring_euler`. So the integer `χ` in the degree
formula is now the topological Euler characteristic, not a number put in by hand.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.BringPoincareHopf

open CentralExtension CentralExtension.Cech CentralExtension.CechGerbe
  MathlibExt.MayerVietorisChains MathlibExt.SingularAffine

variable (k : Type) [CommRing k]

local notation "χ" => EulerCharExactSequence.eulerChar

/-- **Tangent degree = Euler characteristic on Bring's surface.** -/
theorem bring_poincareHopf [IsArtinianRing k] (n : ℕ) [NeZero n] :
    ∃ M, ∀ M', M ≤ M' →
      EulerCharExactSequence.len (k := k) k * (Bring.bring.kummerSurfaceData n).deg
        (cechClass (Cov := SupForm.IsOpenCover (X := Bring.bring.Surf)) Bring.bring.cover
          Bring.bring.cover_isOpenCover
          (chernTwoCocycle Bring.bring.tangentCocycle Bring.bring.tangentRealLift
            Bring.bring.isRealLift_tangent)) =
        χ (fullCpx k (singular Bring.bring.Surf)) M' := by
  obtain ⟨-, M, -, h⟩ := MathlibExt.BringSurfaceEuler.bring_euler k
  refine ⟨M, fun M' hM' => ?_⟩
  rw [h M' hM', TriSurface.deg_chern_tangentCocycle, Bring.bring_sum_faceChernInt]
  ring

end MathlibExt.BringPoincareHopf

end
