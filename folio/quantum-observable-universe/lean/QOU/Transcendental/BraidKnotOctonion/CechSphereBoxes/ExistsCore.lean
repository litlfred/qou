import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes.ExistsTfunGe

/-!
# `CechSphereBoxes`, step 14 of 19: `exists_core`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 exists_core
-/

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech

open CechGerbe
local notation "E3" => EuclideanSpace ℝ (Fin 3)

/-- **The core boxes cover `S²`.** -/
theorem exists_core (p : S2) : ∃ i, p ∈ core i := by
  obtain ⟨i, hi⟩ := exists_tfun_ge p
  have hs := sphere_sq p
  have a0 : p.1 0 ≤ 1 := by nlinarith [sq_nonneg (p.1 1), sq_nonneg (p.1 2), sq_nonneg (p.1 0 - 1)]
  have b0 : -1 ≤ p.1 0 := by nlinarith [sq_nonneg (p.1 1), sq_nonneg (p.1 2), sq_nonneg (p.1 0 + 1)]
  have a1 : p.1 1 ≤ 1 := by nlinarith [sq_nonneg (p.1 0), sq_nonneg (p.1 2), sq_nonneg (p.1 1 - 1)]
  have b1 : -1 ≤ p.1 1 := by nlinarith [sq_nonneg (p.1 0), sq_nonneg (p.1 2), sq_nonneg (p.1 1 + 1)]
  refine ⟨i, mem_box.2 ⟨?_, ?_, ?_, ?_⟩⟩ <;> linarith

end CentralExtension.Cech
