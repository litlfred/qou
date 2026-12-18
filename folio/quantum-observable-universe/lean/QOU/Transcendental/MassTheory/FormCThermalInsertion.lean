import QOU.Transcendental.MassTheory.FormCThermalInsertion.PlaneFreeEnergyShift
import QOU.StandardModel.AlphaEmHaarModularSunsetBlochDefect

/-!
# Form C: the second-loop insertion is a massless plane field's free-energy shift

Bean `qou-l4t2`. Audit `docs/audits/2026-12-11-formc-thermal-insertion.md`. Follows
`FormCTwoLoopStructure`, `FormCTwoLoopNormalisation` and `FormCMellinOrder`. Form C, the core
definitions, the axioms and `q₀` are unchanged. No instance, no axiom, nothing wired into compute,
no measured value.

## Results

* `planeFreeEnergyShift_eq`: in the per-loop measure `d²p/(2π)²`, the KMS free-energy shift of a
  plane mode with energy `|p|` (fugacity `1 → q⁻²`, modular `β = 1`) is `Δ_{B₃}(q)/(2π)`.
* `perLoop_measure_angle`: `(2π)^{−2} · 2π = g · μ₁` with `g = 4`.
* `insertion_eq_mu1_deltaB3`: the shift shared over `g = 4` cycles is `μ₁ · Δ_{B₃}(q)`, exactly
  the second-loop insertion of Form C; `formCc2_eq_rate_mu1_insertion`:
  `c₂ = [2]_q · μ₁ · (that insertion)`.
* `matsubara_winding_D3`: the Clause-A heat kernel on `S¹ × ℝ²` (`D = 3`, `β = 1`) has winding-`n`
  term `1/(2π n³)`; `matsubara_eq_plane_linear`: it equals the plane term with linear energy,
  `(2π)^{−2} · n⁻¹ · ∫ e^{−n|p|}`. So candidates (a) and (b1) of `FormCMellinOrder` are one
  statement, and the operator stays second order: the linear energy is an output.

## Bridge to the Haar modular sunset (FSC-4, #15387)

`insertion_matches_haarSunset_connected`: `μ₁ ·` (this insertion) is the connected part
`κ = μ₁² Δ_{B₃}` of `haarKmsSunsetLoopMeasure μ₁ Δ_{B₃}`. So the plane-field reading here and the
flat-torus KMS sunset of `AlphaEmHaarModularSunsetBlochDefect` give the same slot. The fugacity
`q⁻²` on positive windings is FSC-4's `two_sided_haar_modular_eigenvalue_factorization`, which
answers T2's one-sidedness. T1 and `HaarModularSunsetIdentificationPremise` are two readings of
the one remaining identification step.

## What stays open

`ThermalInsertionIsModularField` (named, no instance): the second-loop insertion is the modular
free-energy shift of a massless plane field (T1) with fugacity `q⁻²` on the occupation number only
(T2). H-fact-1 (per-loop channel share) and H-rate are unchanged.

Archimedean step: T3 matsubara_winding_D3
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace FormCThermalInsertion

open Real MeasureTheory Set
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open QOU.Archimedean.FormCMellinOrder (planeNorm plane_linear thermalWinding_power)
open QOU.Archimedean.FormCTwoLoopStructure (mu1 formCc2)

/-- `Γ(3/2) = √π / 2`. -/
theorem gamma_three_halves : Real.Gamma (3 / 2) = √π / 2 := by
  rw [show (3 / 2 : ℝ) = 1 / 2 + 1 by norm_num, Real.Gamma_add_one (by norm_num),
    Real.Gamma_one_half_eq]
  ring

/-- `π^{3/2} = π · √π`. -/
theorem pi_rpow_three_halves : π ^ ((3 : ℝ) / 2) = π * √π := by
  rw [show (3 : ℝ) / 2 = 1 + 1 / 2 by norm_num, Real.rpow_add pi_pos, Real.rpow_one,
    Real.sqrt_eq_rpow]

/-- **Matsubara winding term in `D = 3`, `β = 1`.** For `n > 0`,
`∫₀^∞ (4πs)^{−3/2} e^{−n²/(4s)} ds/s = 1/(2π n³)`. -/
theorem matsubara_winding_D3 {n : ℝ} (hn : 0 < n) :
    ∫ s in Ioi (0 : ℝ), (4 * π * s) ^ (-((3 : ℝ) / 2)) * exp (-((n * 1) ^ 2 / (4 * s))) / s =
      1 / (2 * π * n ^ 3) := by
  rw [thermalWinding_power (by norm_num) one_pos hn, gamma_three_halves]
  rw [show π * (1 : ℝ) ^ 2 = π by ring, pi_rpow_three_halves,
    show n ^ (3 : ℝ) = n ^ (3 : ℕ) by exact_mod_cast Real.rpow_natCast n 3]
  have hs : √π ≠ 0 := (Real.sqrt_pos.mpr pi_pos).ne'
  have hπ : π ≠ 0 := pi_pos.ne'
  have hn' : n ≠ 0 := hn.ne'
  field_simp

/-- **(a) = (b1): the `D = 3` winding term is the plane term with linear energy.** For `n > 0`,
the winding-`n` term of the Clause-A heat kernel on `S¹ × ℝ²` equals
`(2π)^{−2} · n⁻¹ · ∫_{ℝ²} e^{−n|p|} dp`. -/
theorem matsubara_eq_plane_linear {n : ℝ} (hn : 0 < n) :
    ∫ s in Ioi (0 : ℝ), (4 * π * s) ^ (-((3 : ℝ) / 2)) * exp (-((n * 1) ^ 2 / (4 * s))) / s =
      (1 / (2 * π) ^ 2) * (1 / n) * ∫ p : ℝ × ℝ, exp (-(n * planeNorm p)) := by
  rw [matsubara_winding_D3 hn, plane_linear hn]
  have hπ : π ≠ 0 := pi_pos.ne'
  have hn' : n ≠ 0 := hn.ne'
  field_simp

/-- **Named open step (T1 + T2), no instance.** The Form C second-loop insertion at `q` is the
modular (`β = 1`) free-energy shift of a massless plane field with fugacity `q⁻²` on the occupation
number, shared over the `g` cycles. -/
class ThermalInsertionIsModularField (insertion : ℝ → ℝ) : Prop where
  eq_plane : ∀ q : ℝ, 0 < q → insertion q = planeFreeEnergyShift q / (cycleCount : ℝ)

/-- Under the named step, the insertion is `μ₁ · Δ_{B₃}`. -/
theorem insertion_of_modularField (insertion : ℝ → ℝ) [h : ThermalInsertionIsModularField insertion]
    {q : ℝ} (hq : 0 < q) : insertion q = mu1 * deltaB3 q := by
  rw [h.eq_plane q hq, insertion_eq_mu1_deltaB3 hq]

open QOU.MassTheory.EmTwoLoopMeasureConnected (connected) in
open QOU.StandardModel.AlphaEmHaarModularSunsetBlochDefect (haarKmsSunsetLoopMeasure) in
/-- **Bridge to FSC-4.** For `q > 0`, `μ₁` times the plane-field insertion is the connected part
`μ₁² Δ_{B₃}(q)` of the Haar modular KMS sunset loop measure. -/
theorem insertion_matches_haarSunset_connected {q : ℝ} (hq : 0 < q) :
    mu1 * (planeFreeEnergyShift q / (cycleCount : ℝ)) =
      connected (haarKmsSunsetLoopMeasure mu1 (deltaB3 q)) := by
  rw [insertion_eq_mu1_deltaB3 hq]
  unfold connected haarKmsSunsetLoopMeasure
  ring

end FormCThermalInsertion
end QOU.Archimedean
