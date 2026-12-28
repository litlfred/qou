import QOU.Core.GluingOrder
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.SumTiles

/-!
# The exact constant in Neumann's formula, step 1 of 3: `exists_sum_rogQuad_of_order`

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.ComplexVolumeExact`.

Archimedean step: T3 exists_sum_rogQuad_of_order
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex ExtendedBloch QOU.Core.IdealGluingCombinatorics QOU.Core.GluingFlags Equiv TilePt

variable {n : ℕ} {G : Gluing n}

/-- **The Rogers dilogarithms over the flags of a gluing with ordered vertices.** The integer `C` is known modulo three. -/
theorem exists_sum_rogQuad_of_order (h : G.WellFormed) (W : VertexOrder G) : ∃ C : ℤ, (C : ZMod 3) = ∑ i, orderNumber (W.r i) ∧ ∀ L : TileLabels G,
    ∑ i, ∑ σ : Perm (Fin 4), (Perm.sign σ : ℤ) • rogQuad (labelP (L.x i)) (L.c i) (v (σ 0)) (e s(σ 0, σ 1)) (f (σ 3)) o =
      ∑ i, L.R i (v 0) (v 1) (v 2) (v 3) - ∑ p ∈ faceRep G, L.defect p + C • cls (Real.pi ^ 2 / 3) := by
  obtain ⟨C, h1, hC⟩ := W.exists_sum_faces h
  refine ⟨C, h1, fun L => ?_⟩
  have := hC (M := CModPiSq) (Φ := L.face) (X := L.defect) L.face_swap_first L.face_swap_second L.defect_two (L.face_cross h)
  rw [Finset.sum_congr rfl fun i _ => L.sum_flags_tile i, Finset.sum_sub_distrib, this]
  module

end QOU.HyperbolicVolume.Neumann
