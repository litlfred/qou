import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf.ChernClassTangent4EvOfFace
import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf

/-! Chain step of `QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf`: `vals_chernClass_tangent4_deg1`. Statement and proof unchanged. -/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech.Genus4
open CechGerbe

theorem vals_chernClass_tangent4_deg1 (x y : Fin 19) :
    vals (chernClass tangentCocycle4 tangentRealLift4 isRealLift_tangent4) x x y = 0 := by
  simp only [vals, nval]
  split_ifs with hne
  · obtain ⟨f, hf⟩ := (star3_nonempty_iff x x y).mp hne
    have hx : x ∈ face4 f := hf (by simp)
    have hy : y ∈ face4 f := hf (by simp)
    rw [chernClass_tangent4_ev_of_face f hx hx hy]
    change Multiplicative.toAdd (Multiplicative.ofAdd (tripleChernOnFace f x x y)) = 0
    simp [tripleChernOnFace]
  · rfl

end CentralExtension.Cech.Genus4
