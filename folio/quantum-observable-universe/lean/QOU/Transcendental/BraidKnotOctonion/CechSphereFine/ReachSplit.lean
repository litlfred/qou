import QOU.Transcendental.BraidKnotOctonion.CechSphereFine
import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes
import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes.HemiCoreBijective

/-!
# `CechSphereFine`, step 12 of 18: `reach_split`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSphereFine` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 reach_split
-/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech
open CechGerbe
variable (G : Type) [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G] [DiscreteTopology G]

variable {G}

/-- **A split keeps a family reached.** -/
theorem reach_split {κ : Type} [DecidableEq κ] {U : κ → Opens S2} {v : κ} {A B : Opens S2}
    (hA : A ≤ U v) (hB : B ≤ U v) (hcov : U v ≤ A ⊔ B) (hU : ConnFamily U)
    (hU' : ConnFamily (splitFam U v A B)) (h : Reach G U) : Reach G (splitFam U v A B) := by
  obtain ⟨r, hr, hb⟩ := h
  refine ⟨r ∘ splitR v, fun x => (splitFam_le hA hB x).trans (hr _), ?_⟩
  have hc := (split_pull_bijective (G := G) hA hB hcov hU hU').comp hb
  have e : H2.pull (𝒜 := contPresheaf S2 G) (U := hemi) (r ∘ splitR v)
      (fun x => homOfLE ((splitFam_le hA hB x).trans (hr _))) =
      (H2.pull (splitR v) (fun x => homOfLE (splitFam_le hA hB x))) ∘
        (H2.pull r (fun j => homOfLE (hr j))) :=
    funext fun z => (H2.pull_pull' _ _ _ _ z).symm
  rw [e]; exact hc
end CentralExtension.Cech
