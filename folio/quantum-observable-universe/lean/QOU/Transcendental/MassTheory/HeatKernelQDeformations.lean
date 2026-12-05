import QOU.Transcendental.MassTheory.HeatKernelLeadingCoeffGaussian

/-!
# Two q-deformations of the heat kernel and their leading coefficients

Bean `qou-l4t2`. Owner card (2026-12-04 ~19:30Z): *"Explore both, decide later"*. Nothing here
is wired; Clause A stays the flat `a₀ = 1/(4π)`.

Both kernels on `ℝ²` are Gaussians, so their mass is the flat mass `M(s) = 4πs`
(`gaussMass_eq`) at a rescaled time:

* **Corpus q-heat** (`prop:q-gaussian-solves-q-heat`, `∂ₜ = q⁻²Δ`): kernel
  `exp(−q²|z|²/(4t))`, mass `M(t/q²) = 4πt/q²`, leading coefficient
  `t / M(t/q²) = q²/(4π)` (`qHeat_leadingCoeff_eq`).
* **q-walk** (step weights `q`, `q⁻¹`, variance rate `[2]_q` per coordinate,
  `QOU.Core.QWalkHeatFactor`): kernel `exp(−|z|²/(2[2]_q t))`, mass `M([2]_q t/2) = 2π[2]_q t`,
  leading coefficient `1/(2π[2]_q)` (`qWalk_leadingCoeff_eq`). This is the **CLT-variance
  reading** only. The exact walk (`QOU.Core.QWalkDoobTransform.doob_transform`) is the flat
  walk conjugated by `q^{−n}` plus a mass `[2]_q − 2`. Its diagonal leading coefficient is the
  flat one, and `[2]_q − 2` enters at the next order. So the exact q-walk does not support
  this value.

Comparison:
* `q = 1`: both are `1/(4π)` (`qHeat_at_one`, `qWalk_at_one`).
* Inversion `q ↦ q⁻¹`: the q-walk coefficient is invariant (`qWalk_inv`); the corpus q-heat
  coefficient is not (`qHeat_inv` gives `q⁻²/(4π)`, which differs from `q²/(4π)` unless `q² = 1`).
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace HeatKernelQDeformations

open Real HeatKernelLeadingCoeffGaussian

/-- `[2]_q = q + q⁻¹` over `ℝ`. -/
noncomputable def qTwo (q : ℝ) : ℝ := q + q⁻¹

theorem qTwo_pos {q : ℝ} (hq : 0 < q) : 0 < qTwo q := by
  unfold qTwo; positivity

/-- Leading coefficient of the corpus q-heat kernel: `t / M(t/q²)`. -/
noncomputable def qHeatLeadingCoeff (q t : ℝ) : ℝ := t / gaussMass (t / q ^ 2)

/-- Leading coefficient of the q-walk kernel: `t / M([2]_q t / 2)`. -/
noncomputable def qWalkLeadingCoeff (q t : ℝ) : ℝ := t / gaussMass (qTwo q * t / 2)

/-- **Corpus q-heat: `a₀ = q²/(4π)`** for every `t > 0`. -/
theorem qHeat_leadingCoeff_eq {q t : ℝ} (hq : q ≠ 0) (ht : 0 < t) :
    qHeatLeadingCoeff q t = q ^ 2 / (4 * π) := by
  unfold qHeatLeadingCoeff
  rw [gaussMass_eq _ (by positivity)]
  have : π ≠ 0 := pi_ne_zero
  field_simp

/-- **q-walk: `a₀ = 1/(2π[2]_q)`** for every `t > 0`. -/
theorem qWalk_leadingCoeff_eq {q t : ℝ} (hq : 0 < q) (ht : 0 < t) :
    qWalkLeadingCoeff q t = 1 / (2 * π * qTwo q) := by
  have h2 := qTwo_pos hq
  unfold qWalkLeadingCoeff
  rw [gaussMass_eq _ (by positivity)]
  have : π ≠ 0 := pi_ne_zero
  field_simp
  ring

theorem qHeat_at_one {t : ℝ} (ht : 0 < t) : qHeatLeadingCoeff 1 t = 1 / (4 * π) := by
  rw [qHeat_leadingCoeff_eq one_ne_zero ht]; norm_num

theorem qWalk_at_one {t : ℝ} (ht : 0 < t) : qWalkLeadingCoeff 1 t = 1 / (4 * π) := by
  rw [qWalk_leadingCoeff_eq one_pos ht, qTwo]; norm_num; ring

/-- **The q-walk coefficient is bar-invariant.** -/
theorem qWalk_inv {q t : ℝ} (hq : 0 < q) (ht : 0 < t) :
    qWalkLeadingCoeff q⁻¹ t = qWalkLeadingCoeff q t := by
  rw [qWalk_leadingCoeff_eq (inv_pos.mpr hq) ht, qWalk_leadingCoeff_eq hq ht, qTwo, qTwo,
    inv_inv, add_comm]

/-- **The corpus q-heat coefficient is not bar-invariant**: at `q⁻¹` it is `q⁻²/(4π)`, and it
agrees with the value at `q` only when `q² = 1`. -/
theorem qHeat_inv {q t : ℝ} (hq : 0 < q) (ht : 0 < t) :
    qHeatLeadingCoeff q⁻¹ t = (q ^ 2)⁻¹ / (4 * π) ∧
      (qHeatLeadingCoeff q⁻¹ t = qHeatLeadingCoeff q t ↔ q ^ 2 = 1) := by
  have hq0 : q ≠ 0 := hq.ne'
  rw [qHeat_leadingCoeff_eq (inv_ne_zero hq0) ht, qHeat_leadingCoeff_eq hq0 ht, inv_pow]
  refine ⟨rfl, ?_⟩
  have hpi : 0 < 4 * π := by positivity
  rw [div_left_inj' hpi.ne']
  have hq2 : 0 < q ^ 2 := by positivity
  constructor
  · intro h
    have : (q ^ 2) ^ 2 = 1 := by
      field_simp at h; nlinarith
    nlinarith [sq_nonneg (q ^ 2 - 1), sq_nonneg (q ^ 2 + 1)]
  · intro h; rw [h]; norm_num

end HeatKernelQDeformations
end QOU.Archimedean
