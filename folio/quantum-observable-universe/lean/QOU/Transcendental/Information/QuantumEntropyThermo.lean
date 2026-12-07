import QOU.Transcendental.Information.IdealGasFreeEnergy

/-!
# Quantum entropy as the thermodynamic entropy `S_q = −∂F_q/∂T_q`

`def:quantum-entropy`, owner card 2026-12-07 (option A, "Thermodynamic entropy; flag boundary").
The partition function of `def:quantum-pressure` is the divided power `Z_q = γ_N(|U| z)`, with
traced fugacity `z = Σ_s tr_M(b_s)`. The fugacity depends on the temperature through the
Boltzmann elements, so it enters here as a function `z : ℝ → ℝ` of `T`, positive at `T` and
differentiable there with derivative `z'`. With `F_q(T) = −T log Z_q(T)` (`freeEnergy`):

* `freeEnergy_temp_eq`: `F_q(t) = −t (N log|U| + N log z(t) − log N!)` wherever `z(t) > 0`.
* `hasDerivAt_freeEnergy_temp`: `−∂F_q/∂T = log Z_q + N T z'(T)/z(T)`. This is the quantum
  entropy `S_q`.
* `entropy_eq_energy_sub_free`: `T S_q = E_q − F_q`, with `E_q = N T² z'/z` the mean energy
  `T² ∂_T log Z_q`.

`T` is a free real parameter, as in `IdealGasFreeEnergy`. Nothing measured enters.

LaTeX label: `def:quantum-entropy`
-/

namespace QOU.Information.IdealGasSiteCounting

open Real

section Archimedean

variable (hI : DividedPowers (⊤ : Ideal ℝ))

/-- On `ℝ`, `γ_N(x) = x^N / N!`. -/
theorem dpow_eq_pow_div (N : ℕ) (x : ℝ) : hI.dpow N x = x ^ N / (N.factorial : ℝ) := by
  have h := hI.factorial_mul_dpow_eq_pow (n := N) (Submodule.mem_top (x := x))
  have hf : (N.factorial : ℝ) ≠ 0 := by exact_mod_cast (Nat.factorial_pos N).ne'
  field_simp
  linear_combination h

/-- The free energy as a function of the temperature, through the fugacity `z(t)`. -/
theorem freeEnergy_temp_eq (t : ℝ) (N U : ℕ) (z : ℝ) (hU : 0 < U) (hz : 0 < z) :
    freeEnergy hI t N U z
      = -t * ((N : ℝ) * Real.log U + (N : ℝ) * Real.log z - Real.log (N.factorial : ℝ)) := by
  rw [freeEnergy_eq hI t N U z hU hz, dpow_eq_pow_div hI N z,
    Real.log_div (pow_pos hz N).ne' (by exact_mod_cast (Nat.factorial_pos N).ne'),
    Real.log_pow]
  ring

/-- **The quantum entropy of the free knot gas.** `−∂F_q/∂T = log Z_q + N T z'(T)/z(T)`. -/
theorem hasDerivAt_freeEnergy_temp (T : ℝ) (N U : ℕ) (hU : 0 < U) (z : ℝ → ℝ) (z' : ℝ)
    (hzT : 0 < z T) (hz : HasDerivAt z z' T) :
    HasDerivAt (fun t => freeEnergy hI t N U (z t))
      (-(Real.log (dpPartition hI N U (z T)) + (N : ℝ) * T * z' / z T)) T := by
  have hUr : (0 : ℝ) < U := by exact_mod_cast hU
  -- the closed form holds near `T`, where `z > 0`
  have hev : (fun t => freeEnergy hI t N U (z t)) =ᶠ[nhds T]
      fun t => -t * ((N : ℝ) * Real.log U + (N : ℝ) * Real.log (z t)
        - Real.log (N.factorial : ℝ)) := by
    have hpos : ∀ᶠ t in nhds T, 0 < z t :=
      hz.continuousAt.eventually (lt_mem_nhds hzT)
    filter_upwards [hpos] with t ht
    exact freeEnergy_temp_eq hI t N U (z t) hU ht
  have hlog : HasDerivAt (fun t => Real.log (z t)) (z' / z T) T :=
    hz.log hzT.ne'
  have hin : HasDerivAt (fun t => (N : ℝ) * Real.log U + (N : ℝ) * Real.log (z t)
      - Real.log (N.factorial : ℝ)) ((N : ℝ) * (z' / z T)) T := by
    have := ((hlog.const_mul (N : ℝ)).const_add ((N : ℝ) * Real.log U)).sub_const
      (Real.log (N.factorial : ℝ))
    simpa using this
  have hF := (hasDerivAt_id T).neg.mul hin
  have hval : Real.log (dpPartition hI N U (z T))
      = (N : ℝ) * Real.log U + (N : ℝ) * Real.log (z T) - Real.log (N.factorial : ℝ) := by
    have h := freeEnergy_temp_eq hI 1 N U (z T) hU hzT
    unfold freeEnergy at h
    linarith
  refine (HasDerivAt.congr_of_eventuallyEq ?_ hev)
  convert hF using 1
  rw [hval]
  simp only [id, Pi.neg_apply]
  ring

/-- **`T S_q = E_q − F_q`**, with `S_q = log Z_q + N T z'/z` and `E_q = N T² z'/z`. -/
theorem entropy_eq_energy_sub_free (T : ℝ) (N U : ℕ) (z z' : ℝ) :
    T * (Real.log (dpPartition hI N U z) + (N : ℝ) * T * z' / z)
      = (N : ℝ) * T ^ 2 * z' / z - freeEnergy hI T N U z := by
  unfold freeEnergy
  ring

end Archimedean

end QOU.Information.IdealGasSiteCounting
