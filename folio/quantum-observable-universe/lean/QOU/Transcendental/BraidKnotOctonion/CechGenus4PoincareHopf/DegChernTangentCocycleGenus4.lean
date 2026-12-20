import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf.DegSChernClassTangent4
import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf

/-! Chain step of `QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf`: `deg_chern_tangentCocycle_genus4`. Statement and proof unchanged. -/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech.Genus4
open CechGerbe

/-- **Discrete Gauss–Bonnet / Poincaré–Hopf Theorem on `Genus4.Surf` (`deg_chern_tangentCocycle_genus4`,
Bean `qou-bvxd` 4d):**
For every `n ≥ 1`, the colimit degree `(kummerSurfaceData_genus4 n).deg` of the Čech first Chern
class of `tangentCocycle4` equals `-6 = χ(Surf)`. -/
theorem deg_chern_tangentCocycle_genus4 (n : ℕ) [NeZero n] :
    (kummerSurfaceData_genus4 n).deg
        (cechClass (Cov := SupForm.IsOpenCover (X := Surf)) cover4 cover4_isOpenCover
          (chernTwoCocycle tangentCocycle4 tangentRealLift4 isRealLift_tangent4)) = -6 := by
  change Multiplicative.toAdd
      (genus4Equiv
        (cechClass (Cov := SupForm.IsOpenCover (X := Surf)) cover4 cover4_isOpenCover
          (chernTwoCocycle tangentCocycle4 tangentRealLift4 isRealLift_tangent4))) = -6
  rw [genus4Equiv_cechClass]
  change Multiplicative.toAdd
      (degS (chernClass tangentCocycle4 tangentRealLift4 isRealLift_tangent4)) = -6
  rw [degS_chernClass_tangent4]
  rfl

end CentralExtension.Cech.Genus4
