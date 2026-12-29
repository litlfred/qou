import QOU.Transcendental.BringsSurface.CurveTriangulation.ChamberPointEqIff

/-!
# The chambers lie in the triangulated surface

Archimedean step: T3 `chamberPoint_mem`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold QOU.Brings.TriangleSides QOU.Brings.ChamberTable
open CentralExtension.Cech.Bring

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

/-- The chambers lie in the triangulated surface. -/
theorem chamberPoint_mem (i : Fin 240) {t : Fin 3 → ℝ} (ht : t ∈ Tri) :
    chamberPoint i t ∈ CentralExtension.Cech.PL.Real4 (Finset.univ.image bring.face) := by
  have n0 := ht.1 0
  have n1 := ht.1 1
  have n2 := ht.1 2
  have hs := ht.2
  rw [Fin.sum_univ_three] at hs
  refine ⟨fun x => ?_, ?_, bring.face _, Finset.mem_image_of_mem _ (Finset.mem_univ (Fin.ofNat 60 (i.val / 4))), fun x hx => ?_⟩
  · unfold chamberPoint psi; positivity
  · rw [chamberPoint, sum_psi i _ _ _ (fun _ y => y) (fun _ => rfl), psi_r1, psi_r2, psi_u1]
    rcases v5_cases i with hv | hv
    · rw [if_pos hv, if_neg (by rw [hv]; exact r1_ne_u1 i)]; linarith
    · rw [if_neg (by rw [hv]; exact u1_ne_r1 i), if_pos hv]; linarith
  · by_contra hn
    rw [chamber_face] at hn
    simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hn
    rw [chamberPoint, psi_off i _ _ _ hn.1 hn.2.1 hn.2.2] at hx
    exact lt_irrefl _ hx

end QOU.Brings.CurveChambers
