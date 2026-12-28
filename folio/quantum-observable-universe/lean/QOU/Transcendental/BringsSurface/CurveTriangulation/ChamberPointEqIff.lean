import QOU.Transcendental.BringsSurface.CurveTriangulation.ExistsStandard
import QOU.BringsSurface.CurveTriangulation.ChamberCoordinates
import QOU.Transcendental.BraidKnotOctonion.CechGenus4Space

/-!
# Coordinates in the triangulated surface

Archimedean step: T3 `chamberPoint_eq_iff`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold QOU.Brings.TriangleSides QOU.Brings.ChamberTable
open CentralExtension.Cech.Bring

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

/-- The point of the triangulated surface with weights `t` in the chamber `i`. -/
noncomputable def chamberPoint (i : Fin 240) (t : Fin 3 → ℝ) : Fin 24 → ℝ := psi i (t 0) (t 1 / 2) (t 2 / 2)

/-- Two chamber points agree exactly when their weights and the corners with positive weight agree. -/
theorem chamberPoint_eq_iff {i j : Fin 240} {t u : Fin 3 → ℝ} (ht : t ∈ Tri) (hu : u ∈ Tri) :
    chamberPoint i t = chamberPoint j u ↔ t = u ∧ ∀ k, 0 < t k → wt k i = wt k j := by
  have s1 := ht.2
  have s2 := hu.2
  rw [Fin.sum_univ_three] at s1 s2
  constructor
  · intro h
    obtain ⟨⟨a, b, c⟩, p, q, r⟩ := psi_eq (ht.1 0) (by linarith [ht.1 1]) (by linarith [ht.1 2]) (by linarith)
      (hu.1 0) (by linarith [hu.1 1]) (by linarith [hu.1 2]) (by linarith) h
    refine ⟨funext fun k => ?_, fun k hk => ?_⟩
    · fin_cases k
      · exact a
      · change t 1 = u 1; linarith
      · change t 2 = u 2; linarith
    · fin_cases k
      · exact p hk
      · exact q (half_pos hk)
      · exact r (half_pos hk)
  · rintro ⟨rfl, hw⟩
    have c : ∀ k, t k ≠ 0 → 0 < t k := fun k hk => lt_of_le_of_ne (ht.1 k) hk.symm
    exact psi_congr (fun k => hw 0 (c 0 k)) (fun k => hw 1 (c 1 fun h0 => k (by rw [h0, zero_div])))
      fun k => hw 2 (c 2 fun h0 => k (by rw [h0, zero_div]))

end QOU.Brings.CurveChambers
