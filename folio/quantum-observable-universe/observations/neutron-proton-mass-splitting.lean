import Mathlib.Data.Real.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic
import QOU.BraidsAndKnots.NucleonWeightSpaceTraces


/-!
# Model neutron-proton mass splitting on the fibre weights

The flavour of a quark is its weight on the fibre `V = C²`: the down line `d` is `e₁`, on
which `K = diag(q, q⁻¹)` acts by `q`, and the up line `u` is `e₂` (owner ruling 2026-12-05,
"d, e⁻ on K = q"). So the neutron `udd` is the weight space `(2,1)` of `V^{⊗3}` and the
proton `uud` is the weight space `(1,2)`. On both, `K^{⊗3}` acts by a scalar: `q` on the
neutron and `q⁻¹` on the proton.

For a braid word `w` in `σ₁, σ₂`, the per-state traced volume is `Φ_w = log|qtr_w|`, where
`qtr_w` is the quantum trace `Tr(K^{⊗3} · w)` restricted to that weight space. The two plain
traces are equal for every word (`NucleonWeightSpaceTraces.trace_word_eq`), so the quantum
traces differ by exactly `q²` and `ΔΦ_w = 2 log q`, independent of the word.

The model splitting is `Δm = α · |ΔΦ_w|`, converted to energy by the binding scale `α`
under hypothesis (H_α). No value of `q`, of `α`, or of the measured splitting enters this
file: the evaluation at `q₀` and the comparison with measurement are in
`rem:neutron-proton-mass-splitting-comparison`.

-- Ref: [leitner2026] def:neutron-proton-mass-splitting
-/

namespace QOU.NeutronProtonSplitting

open Matrix QOU.BraidsAndKnots.NucleonWeightSpaceTraces

/-- Quantum trace of the word `w` on the neutron weight space `(2,1)`: `K^{⊗3}` acts by `q`. -/
noncomputable def qtrNeutron (q : ℝ) (w : List Bool) : ℝ :=
  q * trace (word (A₁ q) (A₂ q) w)

/-- Quantum trace of the word `w` on the proton weight space `(1,2)`: `K^{⊗3}` acts by `q⁻¹`. -/
noncomputable def qtrProton (q : ℝ) (w : List Bool) : ℝ :=
  q⁻¹ * trace (word (B₁ q) (B₂ q) w)

/-- Change of the per-state traced volume from proton to neutron, `Φ_w(n) − Φ_w(p)`. -/
noncomputable def deltaPhi (q : ℝ) (w : List Bool) : ℝ :=
  Real.log |qtrNeutron q w| - Real.log |qtrProton q w|

/-- The two quantum traces differ by the factor `q²`, for every word. -/
theorem qtrNeutron_eq (q : ℝ) (hq : q ≠ 0) (w : List Bool) :
    qtrNeutron q w = q ^ 2 * qtrProton q w := by
  have hu : IsUnit q := hq.isUnit
  have hu2 : IsUnit (q ^ 2 + 1) := (by positivity : (q ^ 2 + 1) ≠ 0).isUnit
  have h := quantumTrace_ratio q hu hu2 w
  rw [Ring.inverse_eq_inv'] at h
  simpa [qtrNeutron, qtrProton] using h

/-- **The change of the traced volume is `2 log q` for every word** whose plain trace on the
weight spaces is non-zero. -/
theorem deltaPhi_eq (q : ℝ) (hq : q ≠ 0) (w : List Bool) (hw : qtrProton q w ≠ 0) :
    deltaPhi q w = 2 * Real.log q := by
  unfold deltaPhi
  rw [qtrNeutron_eq q hq w, abs_mul, abs_pow, Real.log_mul (by positivity) (abs_ne_zero.2 hw),
    Real.log_pow, Real.log_abs]
  push_cast; ring

/-- **The model neutron–proton mass splitting** `Δm = α · |ΔΦ_w|`, as a function of the
binding scale `α`, the parameter `q` and the braid word `w`. -/
noncomputable def massSplitting (α q : ℝ) (w : List Bool) : ℝ :=
  α * |deltaPhi q w|

/-- For `q ≥ 1` the model splitting is `2 α log q`, the same for every word with non-zero
trace. -/
theorem massSplitting_eq (α q : ℝ) (hq : 1 ≤ q) (w : List Bool) (hw : qtrProton q w ≠ 0) :
    massSplitting α q w = α * (2 * Real.log q) := by
  unfold massSplitting
  rw [deltaPhi_eq q (by linarith) w hw,
    abs_of_nonneg (mul_nonneg (by norm_num) (Real.log_nonneg hq))]

/-- The model splitting is non-negative for a non-negative binding scale. -/
theorem massSplitting_nonneg {α : ℝ} (hα : 0 ≤ α) (q : ℝ) (w : List Bool) :
    0 ≤ massSplitting α q w :=
  mul_nonneg hα (abs_nonneg _)

/-- The model splitting is linear in the binding scale. -/
theorem massSplitting_smul (c α q : ℝ) (w : List Bool) :
    massSplitting (c * α) q w = c * massSplitting α q w := by
  unfold massSplitting; ring

/-- **Hypothesis (H_α), not derived.** A mass difference `Δm` arises from the change of the
    per-state traced volume converted to energy by the binding scale `α`. A content-bearing
    class with **no instance**: nothing in the corpus derives it (owner ruling 2026-11-15:
    state it as a named hypothesis). -/
class ScaleHypothesis (α q Δm : ℝ) (w : List Bool) : Prop where
  conversion : Δm = massSplitting α q w

/-- Under (H_α), a non-negative binding scale gives a non-negative mass difference. -/
theorem nonneg_of_scaleHypothesis {α q Δm : ℝ} {w : List Bool} [h : ScaleHypothesis α q Δm w]
    (hα : 0 ≤ α) : 0 ≤ Δm := by
  rw [h.conversion]; exact massSplitting_nonneg hα q w

end QOU.NeutronProtonSplitting
