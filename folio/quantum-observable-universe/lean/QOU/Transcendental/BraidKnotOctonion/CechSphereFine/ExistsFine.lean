import QOU.Transcendental.BraidKnotOctonion.CechSphereFine.ExistsRound
import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes
import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes.HemiCoreBijective

/-!
# `CechSphereFine`, step 18 of 18: `exists_fine`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSphereFine` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 exists_fine
-/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech
open CechGerbe
variable (G : Type) [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G] [DiscreteTopology G]
variable {G}

/-- **Fine box covers.** For every `η > 0` some reached covering box family has
all sides at most `η`. -/
theorem exists_fine {η : ℝ} (hη : 0 < η) :
    ∃ (κ : Type) (_ : Fintype κ) (D : BoxData κ), Reach G D.fam ∧ Covers D.fam ∧
      (∀ j, D.b j - D.a j ≤ η) ∧ (∀ j, D.d j - D.c j ≤ η) := by
  obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one (show 0 < η / 6 by positivity)
    (show (3 / 4 : ℝ) < 1 by norm_num)
  obtain ⟨κ, i, _, D, h, hc, hL, hM⟩ := exists_round (G := G) k
  refine ⟨κ, i, D, h, hc, fun j => ?_, fun j => ?_⟩
  · have := hL j; linarith
  · have := hM j; linarith

end CentralExtension.Cech
