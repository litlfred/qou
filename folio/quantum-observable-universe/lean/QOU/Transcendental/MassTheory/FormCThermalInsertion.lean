import QOU.Transcendental.MassTheory.FormCThermalInsertion.HaarSunsetBridge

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

The steps are a chain of modules under `FormCThermalInsertion/`, one archimedean step each
(issue #12834). No declaration lives in this file.
-/
