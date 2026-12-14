/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.MassTheory.ConeJacksonVolume
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Trace

/-!
# QOU.Transcendental.ConeJacksonLimit — the archimedean half of `rem:hbar-square-cone-jackson`

`ConeJacksonVolume` proves the finite cone identity over any commutative ring. This file
proves the remaining assertions of the remark that need an order or a limit, over `ℝ`, with
`p = q⁻¹ ∈ [0,1)` and `ħ_q = 1 − p`:

* `inv_hbar_eq_one_add_lightSpeed`: `1/ħ_q = 1 + c_q` with `c_q = 1/(q − 1)`.
* `catMap_eq`, `catMap_trace`, `catMap_det`, `catMap_maps_cone`: the monodromy `RL` is the
  positive matrix `[[2,1],[1,1]]` of trace 3 and determinant 1, and it maps the quadrant
  `ℕ² ⊂ ℤ²` into itself.
* `jacksonInt_mono`, `jacksonInt_lt_inv_hbar`, `tendsto_jacksonInt`: the Jackson integers
  `[m]_p` increase, stay below `1/ħ_q`, and tend to `1/ħ_q`.
* `tendsto_cone_sum`, `tendsto_cone_sum_theta`: if `F (pᴺ) → 0` the cone sums of `Δ_p² F`
  over the squares `[0,N)²` tend to `F 1`, and those of `θ_p² F` tend to `F 1 / ħ_q²`.
* `tendsto_F_pow_of_continuousAt`: the hypothesis `F (pᴺ) → 0` holds when `F` is continuous
  at `0` with `F 0 = 0`.

No measured value. The identification `F 1 = Vol(4₁)` for the Bloch–Wigner volume function is
cited, not proved here.
-/

namespace QOU.MassTheory.ConeJacksonLimit

open Finset Filter Topology QOU.MassTheory.ConeJacksonVolume

/-- `1/ħ_q = 1 + c_q`, with `ħ_q = 1 − q⁻¹` and `c_q = 1/(q − 1)`. -/
theorem inv_hbar_eq_one_add_lightSpeed (q : ℝ) (hq0 : q ≠ 0) (hq1 : q ≠ 1) :
    (1 - q⁻¹)⁻¹ = 1 + (q - 1)⁻¹ := by
  have h : q - 1 ≠ 0 := sub_ne_zero.mpr hq1
  have hq' : 1 - q⁻¹ = (q - 1) * q⁻¹ := by rw [sub_mul, mul_inv_cancel₀ hq0, one_mul]
  rw [hq', mul_inv, inv_inv]
  linear_combination inv_mul_cancel₀ h

/-- The cat map `RL`. -/
def catMap : Matrix (Fin 2) (Fin 2) ℤ := !![1, 1; 0, 1] * !![1, 0; 1, 1]

theorem catMap_eq : catMap = !![2, 1; 1, 1] := by
  ext i j; fin_cases i <;> fin_cases j <;> rfl

theorem catMap_trace : catMap.trace = 3 := by
  rw [catMap_eq]; simp [Matrix.trace, Fin.sum_univ_two]

theorem catMap_det : catMap.det = 1 := by
  rw [catMap_eq, Matrix.det_fin_two_of]; norm_num

/-- `RL` maps the quadrant `ℕ²` of `H₁(fibre) = ℤ²` into itself. -/
theorem catMap_maps_cone (v : Fin 2 → ℤ) (hv : ∀ i, 0 ≤ v i) :
    ∀ i, 0 ≤ (catMap.mulVec v) i := by
  rw [catMap_eq]
  intro i
  fin_cases i <;>
    simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two] <;>
    nlinarith [hv 0, hv 1]

/-- The Jackson integer `[m]_p = Σ_{i<m} pⁱ`. -/
def jacksonInt (p : ℝ) (m : ℕ) : ℝ := ∑ i ∈ range m, p ^ i

theorem jacksonInt_mono {p : ℝ} (hp : 0 ≤ p) : Monotone (jacksonInt p) := by
  refine monotone_nat_of_le_succ (fun m => ?_)
  simp only [jacksonInt, sum_range_succ]
  linarith [pow_nonneg hp m]

theorem jacksonInt_lt_inv_hbar {p : ℝ} (hp0 : 0 < p) (hp1 : p < 1) (m : ℕ) :
    jacksonInt p m < (1 - p)⁻¹ := by
  have hpos : 0 < 1 - p := by linarith
  have key : (1 - p) * jacksonInt p m = 1 - p ^ m := (one_sub_pow_eq p m).symm
  have hlt : (1 - p) * jacksonInt p m < (1 - p) * (1 - p)⁻¹ := by
    rw [key, mul_inv_cancel₀ hpos.ne']
    linarith [pow_pos hp0 m]
  exact lt_of_mul_lt_mul_left hlt hpos.le

theorem tendsto_jacksonInt {p : ℝ} (hp0 : 0 ≤ p) (hp1 : p < 1) :
    Tendsto (jacksonInt p) atTop (𝓝 (1 - p)⁻¹) :=
  (hasSum_geometric_of_lt_one hp0 hp1).tendsto_sum_nat

/-- If `F (pᴺ) → 0`, the cone sums of `Δ_p² F` over `[0,N)²` tend to `F 1`. -/
theorem tendsto_cone_sum (p : ℝ) (F : ℝ → ℝ)
    (hF : Tendsto (fun N : ℕ => F (p ^ N)) atTop (𝓝 0)) :
    Tendsto (fun N : ℕ => ∑ a ∈ range N, ∑ b ∈ range N,
        jacksonDiff p (jacksonDiff p F) (p ^ (a + b))) atTop (𝓝 (F 1)) := by
  have h2 : Tendsto (fun N : ℕ => F (p ^ (2 * N))) atTop (𝓝 0) :=
    hF.comp (tendsto_atTop_mono (f := id) (g := fun n : ℕ => 2 * n)
      (fun n => by simp only [id]; omega) tendsto_id)
  have hlim := (tendsto_const_nhds (x := F 1)).sub (hF.const_smul (2 : ℕ)) |>.add h2
  simp only [smul_zero, sub_zero, add_zero] at hlim
  refine hlim.congr (fun N => ?_)
  rw [cone_double_telescope]

/-- The rotation generator `θ_p = Δ_p / ħ_q`. -/
noncomputable def jacksonTheta (p : ℝ) (F : ℝ → ℝ) : ℝ → ℝ :=
  fun x => (1 - p)⁻¹ * jacksonDiff p F x

theorem jacksonTheta_sq (p : ℝ) (F : ℝ → ℝ) (x : ℝ) :
    jacksonTheta p (jacksonTheta p F) x = ((1 - p)⁻¹) ^ 2 * jacksonDiff p (jacksonDiff p F) x := by
  simp only [jacksonTheta, jacksonDiff]; ring

/-- If `F (pᴺ) → 0`, the cone sums of `θ_p² F` over `[0,N)²` tend to `F 1 / ħ_q²`. -/
theorem tendsto_cone_sum_theta (p : ℝ) (F : ℝ → ℝ)
    (hF : Tendsto (fun N : ℕ => F (p ^ N)) atTop (𝓝 0)) :
    Tendsto (fun N : ℕ => ∑ a ∈ range N, ∑ b ∈ range N,
        jacksonTheta p (jacksonTheta p F) (p ^ (a + b))) atTop
      (𝓝 (F 1 / (1 - p) ^ 2)) := by
  have h := (tendsto_cone_sum p F hF).const_mul (((1 - p)⁻¹) ^ 2)
  rw [show ((1 - p)⁻¹) ^ 2 * F 1 = F 1 / (1 - p) ^ 2 by rw [inv_pow]; ring] at h
  refine h.congr (fun N => ?_)
  simp only [jacksonTheta_sq, mul_sum]

theorem tendsto_F_pow_of_continuousAt {p : ℝ} (hp0 : 0 ≤ p) (hp1 : p < 1) (F : ℝ → ℝ)
    (hc : ContinuousAt F 0) (h0 : F 0 = 0) :
    Tendsto (fun N : ℕ => F (p ^ N)) atTop (𝓝 0) := by
  have := hc.tendsto.comp (tendsto_pow_atTop_nhds_zero_of_lt_one hp0 hp1)
  rwa [h0] at this

end QOU.MassTheory.ConeJacksonLimit
