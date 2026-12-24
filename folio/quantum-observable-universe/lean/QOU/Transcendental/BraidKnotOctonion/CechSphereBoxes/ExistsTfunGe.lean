import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes.SphereSq

/-!
# `CechSphereBoxes`, step 13 of 19: `exists_tfun_ge`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 exists_tfun_ge
-/

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech

open CechGerbe
local notation "E3" => EuclideanSpace ℝ (Fin 3)

/-- Every unit vector has a hemisphere form at least `1/2`. -/
theorem exists_tfun_ge (p : S2) : ∃ i, 1 / 2 ≤ tfun i p.1 := by
  by_contra h
  push_neg at h
  have hs := sphere_sq p
  have hq := tfun_sq_sum p.1
  have hz := tfun_sum p.1
  have h0 := h 0; have h1 := h 1; have h2 := h 2; have h3 := h 3
  have l0 : -3/2 < tfun 0 p.1 := by linarith
  have l1 : -3/2 < tfun 1 p.1 := by linarith
  have l2 : -3/2 < tfun 2 p.1 := by linarith
  have l3 : -3/2 < tfun 3 p.1 := by linarith
  nlinarith [mul_pos (sub_pos.2 h0) (by linarith : (0:ℝ) < tfun 0 p.1 + 3/2),
    mul_pos (sub_pos.2 h1) (by linarith : (0:ℝ) < tfun 1 p.1 + 3/2),
    mul_pos (sub_pos.2 h2) (by linarith : (0:ℝ) < tfun 2 p.1 + 3/2),
    mul_pos (sub_pos.2 h3) (by linarith : (0:ℝ) < tfun 3 p.1 + 3/2)]

end CentralExtension.Cech
