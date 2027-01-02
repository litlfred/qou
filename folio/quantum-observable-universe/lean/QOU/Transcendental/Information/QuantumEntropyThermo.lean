import QOU.Transcendental.Information.IdealGasFreeEnergy
import QOU.Transcendental.Information.IdealGasFreeEnergy.FreeGasAnomalyIff

/-!
# Quantum entropy as the thermodynamic entropy `S_q = −∂F_q/∂T_q`

`def:quantum-entropy`, owner card 2026-12-07 (option A, "Thermodynamic entropy; flag boundary").
The partition function of `def:quantum-pressure` is the divided power `Z_q = γ_N(|U| z)`, with
traced fugacity `z = Σ_s tr_M(b_s)`. The fugacity depends on the temperature through the
Boltzmann elements, so it enters here as a function `z : ℝ → ℝ` of `T`, positive at `T` and
differentiable there with derivative `z'`. With `F_q(T) = −T log Z_q(T)` (`freeEnergy`):

* `hasDerivAt_freeEnergy_temp`: `−∂F_q/∂T = log Z_q + N T z'(T)/z(T)`. This is the quantum
  entropy `S_q`. With the mean energy `E_q = T² ∂_T log Z_q = N T² z'/z`, the identity
  `T S_q = E_q − F_q` is then ring algebra on these three expressions.

Archimedean step: T3 hasDerivAt_freeEnergy_temp (the derivative of `log` along the fugacity;
the module has no other declaration).

`T` is a free real parameter, as in `IdealGasFreeEnergy`. Nothing measured enters.

LaTeX label: `def:quantum-entropy`
-/

namespace QOU.Information.IdealGasSiteCounting

open Real

section Archimedean

variable (hI : DividedPowers (⊤ : Ideal ℝ))

/-- **The quantum entropy of the free knot gas.** `−∂F_q/∂T = log Z_q + N T z'(T)/z(T)`. -/
theorem hasDerivAt_freeEnergy_temp (T : ℝ) (N U : ℕ) (hU : 0 < U) (z : ℝ → ℝ) (z' : ℝ)
    (hzT : 0 < z T) (hz : HasDerivAt z z' T) :
    HasDerivAt (fun t => freeEnergy hI t N U (z t))
      (-(Real.log (dpPartition hI N U (z T)) + (N : ℝ) * T * z' / z T)) T := by
  have hdp : ∀ x : ℝ, hI.dpow N x = x ^ N / (N.factorial : ℝ) := fun x => by
    have h := hI.factorial_mul_dpow_eq_pow (n := N) (Submodule.mem_top (x := x))
    have hf : (N.factorial : ℝ) ≠ 0 := by exact_mod_cast (Nat.factorial_pos N).ne'
    field_simp
    linear_combination h
  have freeEnergy_temp_eq : ∀ (t z : ℝ), 0 < z → freeEnergy hI t N U z
      = -t * ((N : ℝ) * Real.log U + (N : ℝ) * Real.log z - Real.log (N.factorial : ℝ)) :=
    fun t z hz => by
      rw [freeEnergy_eq hI t N U z hU hz, hdp z,
        Real.log_div (pow_pos hz N).ne' (by exact_mod_cast (Nat.factorial_pos N).ne'),
        Real.log_pow]
      ring
  -- the closed form holds near `T`, where `z > 0`
  have hev : (fun t => freeEnergy hI t N U (z t)) =ᶠ[nhds T]
      fun t => -t * ((N : ℝ) * Real.log U + (N : ℝ) * Real.log (z t)
        - Real.log (N.factorial : ℝ)) := by
    have hpos : ∀ᶠ t in nhds T, 0 < z t :=
      hz.continuousAt.eventually (lt_mem_nhds hzT)
    filter_upwards [hpos] with t ht
    exact freeEnergy_temp_eq t (z t) ht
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
    have h := freeEnergy_temp_eq 1 (z T) hzT
    unfold freeEnergy at h
    linarith
  refine (HasDerivAt.congr_of_eventuallyEq ?_ hev)
  convert hF using 1
  all_goals try (funext t; simp only [Pi.mul_apply, Pi.neg_apply, id_eq]; done)
  rw [hval]
  simp only [id, Pi.neg_apply]
  ring

end Archimedean

end QOU.Information.IdealGasSiteCounting
