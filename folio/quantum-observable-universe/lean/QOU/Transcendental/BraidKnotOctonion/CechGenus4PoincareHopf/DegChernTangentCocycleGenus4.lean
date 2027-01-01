import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf.DegSChernClassTangent4
import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-! Chain step of `QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf`: `deg_chern_tangentCocycle`, stated for any valid `TriSurface`. -/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech.TriSurface

variable {nV nE nF : ℕ} (S : TriSurface nV nE nF) [NeZero nF] [hS : S.Valid]

open CechGerbe

/-- **Discrete Gauss–Bonnet / Poincaré–Hopf on `S.Surf` (bean `qou-bvxd` 4d, `qou-mlo7`):**
for every `n ≥ 1`, the colimit degree `(S.kummerSurfaceData n).deg` of the Čech first Chern
class of `S.tangentCocycle` is the face sum `∑ f, S.faceChernInt f`, which the combinatorics
evaluates to `V − E + F = χ(S.Surf)`. -/
theorem deg_chern_tangentCocycle (n : ℕ) [NeZero n] :
    (S.kummerSurfaceData n).deg
        (cechClass (Cov := SupForm.IsOpenCover (X := S.Surf)) S.cover S.cover_isOpenCover
          (chernTwoCocycle S.tangentCocycle S.tangentRealLift S.isRealLift_tangent)) =
      ∑ f, S.faceChernInt f := by
  change Multiplicative.toAdd
      (S.cechEquiv
        (cechClass (Cov := SupForm.IsOpenCover (X := S.Surf)) S.cover S.cover_isOpenCover
          (chernTwoCocycle S.tangentCocycle S.tangentRealLift S.isRealLift_tangent))) =
      ∑ f, S.faceChernInt f
  rw [S.cechEquiv_cechClass]
  change Multiplicative.toAdd
      (S.degS (chernClass S.tangentCocycle S.tangentRealLift S.isRealLift_tangent)) =
      ∑ f, S.faceChernInt f
  rw [S.degS_chernClass_tangent]
  rfl

/-! ## §4. The genus-4 and Bring surfaces -/

/-- The 19-vertex genus-4 surface: `deg c₁(T) = −6`. -/
example (n : ℕ) [NeZero n] :
    (Genus4.genus4.kummerSurfaceData n).deg
        (cechClass (Cov := SupForm.IsOpenCover (X := Genus4.genus4.Surf)) Genus4.genus4.cover
          Genus4.genus4.cover_isOpenCover
          (chernTwoCocycle Genus4.genus4.tangentCocycle Genus4.genus4.tangentRealLift
            Genus4.genus4.isRealLift_tangent)) = -6 :=
  (Genus4.genus4.deg_chern_tangentCocycle n).trans Genus4.sum_faceChernInt

/-- Bring's 24-vertex, 60-triangle surface: `deg c₁(T) = −6`. -/
example (n : ℕ) [NeZero n] :
    (Bring.bring.kummerSurfaceData n).deg
        (cechClass (Cov := SupForm.IsOpenCover (X := Bring.bring.Surf)) Bring.bring.cover
          Bring.bring.cover_isOpenCover
          (chernTwoCocycle Bring.bring.tangentCocycle Bring.bring.tangentRealLift
            Bring.bring.isRealLift_tangent)) = -6 :=
  (Bring.bring.deg_chern_tangentCocycle n).trans (by rw [Bring.bring_sum_faceChernInt]; norm_num)

end CentralExtension.Cech.TriSurface
