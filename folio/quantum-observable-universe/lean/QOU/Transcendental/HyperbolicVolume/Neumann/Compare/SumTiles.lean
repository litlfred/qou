import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.TileLabels
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.SumTiles.SumFlagsTile

/-!
# From the flags of a gluing to its tetrahedra: the dilogarithms

The signed sum of the Rogers dilogarithms over all flags of a gluing is the sum over the tetrahedra of the corrected Rogers dilogarithms of the
four vertices, up to `½ π²` for the signs at the faces and a multiple of `⅓ π²` that depends on the gluing only.

Archimedean step: T3 exists_sum_rogQuad
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex ExtendedBloch QOU.Core.IdealGluingCombinatorics QOU.Core.GluingFlags Equiv TilePt

variable {n : ℕ} {G : Gluing n}

namespace TileLabels

variable (L : TileLabels G)

/-- **The Rogers dilogarithms over the flags of a gluing.** The integer `C` depends on the gluing only. -/
theorem _root_.QOU.HyperbolicVolume.Neumann.exists_sum_rogQuad (h : G.WellFormed) : ∃ C : ℤ, ∀ L : TileLabels G,
    ∑ i, ∑ σ : Perm (Fin 4), (Perm.sign σ : ℤ) • rogQuad (labelP (L.x i)) (L.c i) (v (σ 0)) (e s(σ 0, σ 1)) (f (σ 3)) o =
      ∑ i, L.R i (v 0) (v 1) (v 2) (v 3) - ∑ p ∈ faceRep G, L.defect p + C • cls (Real.pi ^ 2 / 3) := by
  obtain ⟨C, hC⟩ := exists_sum_faces h
  refine ⟨C, fun L => ?_⟩
  have := hC (M := CModPiSq) (Φ := L.face) (X := L.defect) L.face_swap_first L.face_swap_second L.defect_two (L.face_cross h)
  rw [Finset.sum_congr rfl fun i _ => L.sum_flags_tile i, Finset.sum_sub_distrib, this]
  module

end TileLabels

end QOU.HyperbolicVolume.Neumann
