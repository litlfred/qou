import QOU.Nuclear.FccPairGroundState
import QOU.Transcendental.Nuclear.FccPairEnergy.Poisson
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GreenEquation

/-!
# The Green function in the basis of the lattice

Part of `QOU.Transcendental.Nuclear.FccPairEnergy`. Beans qou-jzsq and qou-nkm8.

Archimedean step: T3 fccG_fccPos
-/

set_option autoImplicit false

namespace QOU.Transcendental.Nuclear.FccPairEnergy

open QOU.Nuclear.KashiwaraCrystalAndA3D3RootLattice QOU.Nuclear.FccOctahedralMoves
open QOU.Nuclear.FccPairGroundState
open MeasureTheory Filter Topology Real LatticeWalk LatticeWalk.Decay

/-- In the basis of the lattice, the Green function is the one of the nearest-neighbour walk. -/
theorem fccG_fccPos (n : Fin 3 → ℤ) : fccG (fccPos n) = 12 * (fccWalk ℝ).green n := by
  have h : (fun n => LatticeGreen.green fccNearestNeighbors (fun _ => 1) (fccPos n))
      = (fccWalk ℝ).green := by
    refine ((fccWalk ℝ).eq_green_iff (by simp) _).2 ⟨fun x => ?_, ?_⟩
    · rw [fccWalk, Walk.sum_ofSteps]
      have h := LatticeGreen.green_poisson (S := fccNearestNeighbors) (w := fun _ => 1) (by simp)
        (fun _ _ => zero_le_one) fccFrame_linearIndependent
        (fun i => ⟨fccFrame_mem i, one_pos⟩) (fun e he => ⟨fcc_neg e he, rfl⟩) (fccPos x)
      have himg : fccNearestNeighbors = fccList.toFinset.image fccPos := by decide +kernel
      have hadd (y : Fin 3 → ℤ) : fccPos (x + y) = fccPos x + fccPos y := by
        ext i; fin_cases i <;> simp [fccPos] <;> ring
      have hz : fccPos x = 0 ↔ x = 0 :=
        ⟨fun h => fccPos_injective (h.trans (by decide)), fun h => by subst h; decide⟩
      simp only [hadd]
      conv at h => enter [1, 1]; rw [himg]
      rw [Finset.sum_image fccPos_injective.injOn] at h
      simpa only [one_mul, hz] using h
    · exact (LatticeGreen.tendsto_green (S := fccNearestNeighbors) (w := fun _ => 1) (by simp)
        (fun _ _ => zero_le_one) fccFrame_linearIndependent
        (fun i => ⟨fccFrame_mem i, one_pos⟩)).comp fccPos_injective.tendsto_cofinite
  rw [fccG, ← h]

end QOU.Transcendental.Nuclear.FccPairEnergy
