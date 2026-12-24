import QOU.Transcendental.MassTheory.ElectronCategoricalEnergy.DerivedUnitEqMulE0

/-!

The earlier steps of this file are a chain of modules under `ElectronCategoricalEnergy/`, one
archimedean step each (issue #12834).

Archimedean step: T2 derived_unit_classical_limit
-/

set_option autoImplicit false

/-!
# The electron's categorical energy is `−log_q τ_e`, and CAL-1 then fixes the unit

Thread "Derive the electron's categorical weight" (2026-11-27). Algebraic half:
`QOU.Observations.ElectronWeightAdditivity`. Audit:
`docs/audits/2026-11-27-electron-categorical-weight.md`. Behind the transcendental boundary
because it uses `Real.log` and a limit.

**Premise (corpus, not new).** Energy is additive over non-interacting parts, and the
convention-D trace is multiplicative on disjoint strand sets (`SpectatorEnergyMap.trace_kron`).
The corpus already uses this premise to derive spectator invariance (`spectator_of_additive`).

**What follows.**

1. `additive_eq_log`: a continuous map `Φ` on positive trace values with `Φ(xy) = Φ x + Φ y`
   is `c·log`, with no additive constant (`Φ 1 = 0`: the empty diagram has energy `0`).
2. `cal1_unique`: if also `Φ(τ_e) = m_e` with `τ_e ≠ 1`, then `Φ x = m_e·log x / log τ_e` for every
   `x > 0`. `derived_map_additive` and `derived_map_cal1` show this map exists. So once additivity
   and CAL-1 are imposed there is no free unit and no "multiple of `E₀`" to choose.
3. `derived_dictionary_form`: in the `β = ln q` dictionary (`QOU.Thermo.energyOf`),
   `Φ y = m_e · 𝔈(y)/𝔈_e` with `𝔈(y) = −log_q y` and `𝔈_e = −log_q τ_e`. The `ln q` cancels.
   This is audit 2026-11-22 §2's `calMap` with the electron's categorical energy
   `𝔈_e = −log_q τ_e`, the dictionary's own rule applied to the electron.
4. `electron_energy_split`: `𝔈_e = −3 + 𝔈(y₍₃₎)`: the writhe, with the dictionary's sign, plus
   the energy of the one-row block.
5. `derived_unit_neg` and `derived_cell_pos`: on `1 < q ≤ 6/5` the derived per-nat unit is
   negative, so the n–p log cell puts the neutron above the proton (`log_cell_pos_iff`). The
   sign is a consequence, not an input.
6. `derived_unit_eq_mul_e0`: as a multiple of the quantum temperature `E₀ = m_e/(q(q−1))`, the
   per-nat unit is `q(q−1)/(−ln τ_e)`.
7. `derived_unit_classical_limit`: `1/(−ln τ_e) → 1/ln 2` as `q → 1`. Classically the electron's
   mass is `|c|·ln 2`, one bit at the derived temperature. `E₀` instead has a pole at `q = 1`.

No measured value enters. Numbers at `q₀` are in
`computations/probes/electron_weight/electron_log_weight_probe.py`.
-/

namespace QOU.Transcendental.MassTheory.ElectronCategoricalEnergy

open QOU.Observations.ElectronWeightAdditivity QOU.QBeta.SpectatorEnergyMap
open Filter Topology

/-- **Classical limit: `1/(−ln τ_e) → 1/ln 2` as `q → 1`.** -/
theorem derived_unit_classical_limit :
    Tendsto (fun q : ℝ => 1 / (-Real.log (tauE q))) (𝓝 1) (𝓝 (1 / Real.log 2)) := by
  have hcont : ContinuousAt (fun q : ℝ => tauE q) 1 := by
    unfold tauE
    simp only [Ring.inverse_eq_inv]
    refine ContinuousAt.div (by fun_prop) (by fun_prop) (by norm_num)
  have hτ : Tendsto (fun q : ℝ => tauE q) (𝓝 1) (𝓝 (1 / 2)) := by
    have := hcont.tendsto
    rwa [tauE_one_div] at this
  have hlog : Tendsto (fun q : ℝ => Real.log (tauE q)) (𝓝 1) (𝓝 (Real.log (1 / 2))) :=
    (Real.continuousAt_log (by norm_num)).tendsto.comp hτ
  have h2 : Real.log (1 / 2 : ℝ) = -Real.log 2 := by
    rw [one_div, Real.log_inv]
  rw [h2] at hlog
  have hne : (-(-Real.log 2)) ≠ 0 := by
    rw [neg_neg]; exact (Real.log_pos (by norm_num)).ne'
  have := (hlog.neg).inv₀ hne
  simpa [one_div, neg_neg] using this

end QOU.Transcendental.MassTheory.ElectronCategoricalEnergy
