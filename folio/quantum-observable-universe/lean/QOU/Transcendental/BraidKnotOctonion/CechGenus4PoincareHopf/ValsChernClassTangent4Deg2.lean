import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf.ValsChernClassTangent4Deg1
import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf

/-! Chain step of `QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf`: `vals_chernClass_tangent_deg2`, stated for any valid `TriSurface`. -/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech.TriSurface

variable {nV nE nF : ℕ} (S : TriSurface nV nE nF) [NeZero nF] [hS : S.Valid]

open CechGerbe

theorem vals_chernClass_tangent_deg2 (x y : Fin nV) :
    S.vals (chernClass S.tangentCocycle S.tangentRealLift S.isRealLift_tangent) y x y = 0 := by
  simp only [vals, nval]
  split_ifs with hne
  · obtain ⟨f, hf⟩ := (S.star3_nonempty_iff y x y).mp hne
    have hx : x ∈ S.face f := hf (by simp)
    have hy : y ∈ S.face f := hf (by simp)
    rw [S.chernClass_tangent_ev_of_face f hy hx hy]
    change Multiplicative.toAdd (Multiplicative.ofAdd (S.tripleChernOnFace f y x y)) = 0
    simp [TriSurface.tripleChernOnFace]
  · rfl

end CentralExtension.Cech.TriSurface
