import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Flux.TriDet
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.Topology.Algebra.Module.Determinant
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Flux.TriDetMap.TriDetMul

/-!
# The determinant under a linear map

Archimedean step: T3 triDet_map
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

/-- **The determinant under a linear map** that takes the vector `w` to `det L · w'`. -/
theorem triDet_map (L : (Fin 3 → ℝ) →L[ℝ] Fin 3 → ℝ) {w w' : Fin 3 → ℂ} (h : ∀ i, (L.det : ℂ) * w' i = ∑ j, (L (Pi.single j 1) i : ℂ) * w j)
    (a b : Fin 3 → ℝ) : (L.det : ℂ) * triDet w' (L a) (L b) = L.det * triDet w a b := by
  obtain ⟨M, hM⟩ : ∃ M : Fin 3 → Fin 3 → ℝ, ∀ i j, M i j = L (Pi.single j 1) i := ⟨_, fun _ _ => rfl⟩
  have hL : ∀ (v : Fin 3 → ℝ) i, L v i = v 0 * M i 0 + v 1 * M i 1 + v 2 * M i 2 := fun v i => by
    have h3 : v = v 0 • (Pi.single 0 1 : Fin 3 → ℝ) + v 1 • (Pi.single 1 1 : Fin 3 → ℝ) + v 2 • (Pi.single 2 1 : Fin 3 → ℝ) := by
      funext j; fin_cases j <;> simp
    conv_lhs => rw [h3]
    simp only [map_add, map_smul, Pi.add_apply, Pi.smul_apply, smul_eq_mul, hM]
  have h' : (fun i => (L.det : ℂ) * w' i) = fun i => M i 0 * w 0 + M i 1 * w 1 + M i 2 * w 2 := funext fun i => by
    rw [h, Fin.sum_univ_three, hM, hM, hM]
  have h3 : (L.det : ℂ) * triDet w' (L a) (L b) = triDet (fun i => (L.det : ℂ) * w' i) (L a) (L b) := by simp only [triDet]; ring
  have h4 : ∀ j, (fun i => M i j) = L (Pi.single j 1) := fun j => funext fun i => hM i j
  rw [h3, h', show L a = _ from funext (hL a), show L b = _ from funext (hL b), triDet_mul, h4, h4, ← triDet_partialPt_eq_det]
  simp only [hM]

end QOU.HyperbolicVolume.Neumann
