import Mathlib.Analysis.SpecialFunctions.Sqrt
import QOU.Core.GeodesicArc
import QOU.Transcendental.HyperbolicVolume.Neumann.Tiling.CurlTurnPotential

/-!
# The primitive along a geodesic

Let `c, d` be two points of the plane and `m ∈ (0, 1)` the parameter of the geodesic from `c` to `d` (`GeodesicArc`). Along the geodesic the
1-forms `-log cos φ · d log r` and `-log cos φ · dθ` are the product of `½ log (R / (m (1 - m) |d - c|²))` with `½ R' / R` and with
`(c × d) / |(1 - m) c + m d|²`, where `R = (1 - m) |c|² + m |d|²`. So their integrals are integrals of a logarithm against
rational functions with simple poles.

Archimedean step: T3 potential_arc
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.UnitSphereInversion QOU.Core.GeodesicArc

/-- The point with the parameter `m` on the geodesic from `c` to `d`. -/
noncomputable def arc (c d : Fin 2 → ℝ) (m : ℝ) : Fin 3 → ℝ :=
  ![(1 - m) * c 0 + m * d 0, (1 - m) * c 1 + m * d 1, Real.sqrt (m * (1 - m) * ((d 0 - c 0) ^ 2 + (d 1 - c 1) ^ 2))]

/-- **The two 1-forms along a geodesic.** -/
theorem potential_arc {c d : Fin 2 → ℝ} (hcd : 0 < (d 0 - c 0) ^ 2 + (d 1 - c 1) ^ 2) {m : ℝ} (h0 : 0 < m) (h1 : m < 1) :
    ∃ v : Fin 3 → ℝ, (∀ i, HasDerivAt (fun m => arc c d m i) (v i) m) ∧
      logSec (arc c d m) = Real.log (((1 - m) * (c 0 ^ 2 + c 1 ^ 2) + m * (d 0 ^ 2 + d 1 ^ 2)) /
        (m * (1 - m) * ((d 0 - c 0) ^ 2 + (d 1 - c 1) ^ 2))) / 2 ∧
      ∑ i, radialPotential (arc c d m) i * v i = logSec (arc c d m) *
        (((d 0 ^ 2 + d 1 ^ 2) - (c 0 ^ 2 + c 1 ^ 2)) / 2 / ((1 - m) * (c 0 ^ 2 + c 1 ^ 2) + m * (d 0 ^ 2 + d 1 ^ 2))) ∧
      ∑ i, anglePotential (arc c d m) i * v i = logSec (arc c d m) *
        ((c 0 * d 1 - c 1 * d 0) / (((1 - m) * c 0 + m * d 0) ^ 2 + ((1 - m) * c 1 + m * d 1) ^ 2)) := by
  obtain ⟨D, hD⟩ : ∃ D, D = (d 0 - c 0) ^ 2 + (d 1 - c 1) ^ 2 := ⟨_, rfl⟩
  rw [← hD] at hcd ⊢
  have hg : 0 < m * (1 - m) * D := mul_pos (mul_pos h0 (sub_pos.2 h1)) hcd
  obtain ⟨t, ht⟩ : ∃ t, t = Real.sqrt (m * (1 - m) * D) := ⟨_, rfl⟩
  have ht0 : 0 < t := ht ▸ Real.sqrt_pos.2 hg
  have ht2 : t ^ 2 = m * (1 - m) * D := by rw [ht, Real.sq_sqrt hg.le]
  have ha : arc c d m = ![(1 - m) * c 0 + m * d 0, (1 - m) * c 1 + m * d 1, t] := by rw [arc, ← hD, ← ht]
  have hN : nsq (arc c d m) = (1 - m) * (c 0 ^ 2 + c 1 ^ 2) + m * (d 0 ^ 2 + d 1 ^ 2) := by
    rw [ha]; exact nsq_arc c d m t (by rw [ht2, hD])
  have hNp : 0 < nsq (arc c d m) := nsq_pos_of_mem (x := arc c d m) (by rw [ha]; exact ht0)
  have dl : HasDerivAt (fun m : ℝ => 1 - m) (-1) m := by simpa using (hasDerivAt_id m).const_sub 1
  have da : ∀ i, HasDerivAt (fun m => (1 - m) * c i + m * d i) (d i - c i) m := fun i =>
    ((dl.mul_const (c i)).add ((hasDerivAt_id m).mul_const (d i))).congr_deriv (by ring)
  have dt : HasDerivAt (fun m => Real.sqrt (m * (1 - m) * D)) ((1 - 2 * m) * D / (2 * t)) m := by
    have h2 : HasDerivAt (fun m : ℝ => m * (1 - m) * D) ((1 - 2 * m) * D) m :=
      (((hasDerivAt_id m).mul dl).mul_const D).congr_deriv (by simp only [id]; ring)
    exact ht ▸ h2.sqrt hg.ne'
  refine ⟨![d 0 - c 0, d 1 - c 1, (1 - 2 * m) * D / (2 * t)], fun i => ?_, ?_, ?_, ?_⟩
  · fin_cases i
    · exact da 0
    · exact da 1
    · show HasDerivAt (fun m => Real.sqrt (m * (1 - m) * ((d 0 - c 0) ^ 2 + (d 1 - c 1) ^ 2))) _ m
      rw [← hD]; exact dt
  · rw [Real.log_div (hN ▸ hNp.ne') hg.ne', ← hN, ← ht2, Real.log_pow, logSec, ha]
    show _ - Real.log t = _
    push_cast; ring
  · rw [← hN]
    generalize hL : logSec (arc c d m) = l
    generalize hM : nsq (arc c d m) = M at *
    simp only [radialPotential, hL, hM, Fin.sum_univ_three]
    rw [ha]
    show l * (((1 - m) * c 0 + m * d 0) * M⁻¹) * (d 0 - c 0) + l * (((1 - m) * c 1 + m * d 1) * M⁻¹) * (d 1 - c 1) +
      l * (t * M⁻¹) * ((1 - 2 * m) * D / (2 * t)) = _
    field_simp
    rw [hD]; ring
  · generalize hL : logSec (arc c d m) = l
    simp only [anglePotential, hL, Fin.sum_univ_three]
    rw [ha]
    show l * (-((1 - m) * c 1 + m * d 1) * (((1 - m) * c 0 + m * d 0) ^ 2 + ((1 - m) * c 1 + m * d 1) ^ 2)⁻¹) * (d 0 - c 0) +
      l * (((1 - m) * c 0 + m * d 0) * (((1 - m) * c 0 + m * d 0) ^ 2 + ((1 - m) * c 1 + m * d 1) ^ 2)⁻¹) * (d 1 - c 1) +
      l * (0 * (((1 - m) * c 0 + m * d 0) ^ 2 + ((1 - m) * c 1 + m * d 1) ^ 2)⁻¹) * ((1 - 2 * m) * D / (2 * t)) = _
    rw [div_eq_mul_inv]; ring

end QOU.HyperbolicVolume.Neumann
