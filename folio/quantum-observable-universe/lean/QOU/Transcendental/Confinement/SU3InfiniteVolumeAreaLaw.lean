import QOU.Transcendental.Confinement.SU3InfiniteVolume
import QOU.Transcendental.Confinement.SU3WilsonAreaLawExplicit

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The area law for `SU(3)` in infinite volume

For `0 ≤ β ≤ 1 / 12` the Wilson loop of the `Rt × Rx` rectangle has a limit `w` as the finite set of
plaquettes grows to the whole four-dimensional lattice, and

  `|w| ≤ 3 · 2 ^ (2 (Rt + Rx)) · ((50/7) (exp (3β/2) - 1)) ^ (Rt Rx)`

(`su3_infinite_volume_area_law`). The bound holds in every finite volume with the same constants
(`su3_wilson_area_law`), so it passes to the limit.

Archimedean step: T2 `su3_infinite_volume_area_law`
-/

namespace QOU.Transcendental.Confinement.SU3WilsonAreaLaw

open Finset Filter Topology
open QOU.StandardModel.CubicalMinimalSurface QOU.StandardModel.CubicalAreaLawVolumeUniform
open QOU.Transcendental.Confinement.CompactGaugeHaarModel
open QOU.Transcendental.Confinement.HeatBath

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
  [FiniteDimensional ℂ V]

/-- **Area law for `SU(3)` on the infinite lattice**, for `0 ≤ β ≤ 1 / 12`. -/
theorem su3_infinite_volume_area_law (h3 : Module.finrank ℂ V = 3) {T : Type*} [AddCommGroup T]
    [DecidableEq T] [Countable T] {ε : Fin 2 → T} (hε : ∀ k, ε k ≠ 0) (Rt Rx : ℕ)
    {β : ℝ} (hβ : 0 ≤ β) (hβ' : β ≤ 1 / 12) :
    ∃ w, Tendsto (wilsonMean ε β (ofHol (reTr V) (rword T (Fin 2) Rt Rx))) atTop (𝓝 w) ∧
      |w| ≤ 3 * (2 ^ (2 * (Rt + Rx)) * (50 / 7 * (Real.exp (3 * β / 2) - 1)) ^ (Rt * Rx)) := by
  obtain ⟨w, hw, -⟩ := su3_infinite_volume h3 hε hβ (by linarith) (ofHol (reTr V) (rword T (Fin 2) Rt Rx))
    (letters (rword T (Fin 2) Rt Rx)) fun U U' h => congrArg (reTr V) (hol_congr h)
  refine ⟨w, hw, le_of_tendsto hw.abs (Eventually.of_forall fun Λ => ?_)⟩
  have h := su3_wilson_area_law h3 ε (ordered_cells Λ) Rt Rx hβ (by linarith)
  have e : ∏ q : cells Λ, ofHol (wilson V β) (pword ε q.1) =
      ∏ q ∈ Λ, ofHol (wilson V β) (pword ε q.1) := by
    rw [prod_coe_sort (cells Λ) fun q => ofHol (wilson V β) (pword ε q), cells, prod_map]
    rfl
  rw [e] at h
  have hZ : 0 < linkIntegral (Edge T (Fin 2)) (SU V)
      (∏ q ∈ Λ, ofHol (wilson V β) (pword ε q.1)) :=
    (linkAverage (Edge T (Fin 2)) (SU V)).I_pos _ fun U => by
      rw [ContinuousMap.coe_prod, Finset.prod_apply]
      exact prod_pos fun _ _ => Real.exp_pos _
  rw [wilsonMean, abs_div, abs_of_pos hZ, div_le_iff₀ hZ]
  exact h

end QOU.Transcendental.Confinement.SU3WilsonAreaLaw
