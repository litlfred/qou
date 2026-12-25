import QOU.Nuclear.InterfaceScalar
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Data.Real.Sqrt

/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
-/

set_option autoImplicit false

/-!
# Archimedean `Real.log` & `Real.sqrt` Specializations for `QOU.Nuclear.InterfaceScalar`

Behind-the-boundary (`QOU/Transcendental/`) companion to `QOU.Nuclear.InterfaceScalar`
(bean `qou-dk7p`): instantiates `OrderedLogComparison ℝ` with `Real.log` and discharges
the `Real.sqrt q` specialization for the historical convention-C root parameter.

Per-theorem strangler (shard S1-nuclear): the `Real.log` readings of the generic lemmas are
their instances at `realOrderedLogComparison`, e.g. `bond_energy_floor realOrderedLogComparison`
gives `a · log 2 ≤ −a · log μ` for `0 < μ ≤ 1/2`; likewise `alpha_upper_bound`,
`logForm_extensive`, `binding_indep_of_free_trace`, `tilt_log_shift` and `singlet_binds_more`.
The named `_real` copies are in the fsh-guts bin.

Archimedean step: T2 realOrderedLogComparison
-/

namespace QOU.QBeta.InterfaceScalar

/-- Canonical `OrderedLogComparison ℝ` given by `Real.log`. -/
noncomputable def realOrderedLogComparison : OrderedLogComparison ℝ where
  log := Real.log
  log_mul hx hy := Real.log_mul (ne_of_gt hx) (ne_of_gt hy)
  log_lt_log hx hxy := Real.log_lt_log hx hxy

theorem markov_param_sqrt_eq {q : ℝ} (hq : 0 < q) :
    (Real.sqrt q + (Real.sqrt q)⁻¹)⁻¹ = Real.sqrt q / (q + 1) ∧
    (Real.sqrt q + (Real.sqrt q)⁻¹)⁻¹ ≤ 1 / 2 :=
  markov_param_root_eq (Real.sqrt_pos.mpr hq) (Real.sq_sqrt hq.le)

end QOU.QBeta.InterfaceScalar
