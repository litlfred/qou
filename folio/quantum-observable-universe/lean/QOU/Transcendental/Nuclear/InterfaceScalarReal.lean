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
-/

namespace QOU.QBeta.InterfaceScalar

/-- Canonical `OrderedLogComparison ℝ` given by `Real.log`. -/
noncomputable def realOrderedLogComparison : OrderedLogComparison ℝ where
  log := Real.log
  log_mul hx hy := Real.log_mul (ne_of_gt hx) (ne_of_gt hy)
  log_lt_log hx hxy := Real.log_lt_log hx hxy

theorem bond_energy_floor_real (a mu : ℝ) (ha : 0 < a) (hmu : 0 < mu) (h : mu ≤ 1 / 2) :
    a * Real.log 2 ≤ -a * Real.log mu :=
  bond_energy_floor realOrderedLogComparison a mu ha hmu h

theorem alpha_upper_bound_real (a mu B : ℝ) (ha : 0 < a) (hmu : 0 < mu)
    (h : mu ≤ 1 / 2) (hB : -a * Real.log mu = B) : a * Real.log 2 ≤ B :=
  alpha_upper_bound realOrderedLogComparison a mu B ha hmu h hB

theorem logForm_extensive_real (a x y : ℝ) (hx : 0 < x) (hy : 0 < y) :
    -a * Real.log (x * y) = -a * Real.log x + -a * Real.log y :=
  logForm_extensive realOrderedLogComparison a x y hx hy

theorem binding_indep_of_free_trace_real (a trf mu : ℝ) (hf : 0 < trf) (hm : 0 < mu) :
    -a * Real.log (trf * mu) - -a * Real.log trf = -a * Real.log mu :=
  binding_indep_of_free_trace realOrderedLogComparison a trf mu hf hm

theorem tilt_log_shift_real (a mu0 t : ℝ) (h0 : 0 < mu0) (ht : 0 < mu0 + t) :
    -a * Real.log (mu0 + t) - -a * Real.log mu0 = -a * Real.log (1 + t / mu0) :=
  tilt_log_shift realOrderedLogComparison a mu0 t h0 ht

theorem singlet_binds_more_real (α μp μm : ℝ) (hα : 0 < α) (hm : 0 < μm) (hlt : μm < μp) :
    -α * Real.log μp < -α * Real.log μm :=
  singlet_binds_more realOrderedLogComparison α μp μm hα hm hlt

theorem markov_param_sqrt_eq {q : ℝ} (hq : 0 < q) :
    (Real.sqrt q + (Real.sqrt q)⁻¹)⁻¹ = Real.sqrt q / (q + 1) ∧
    (Real.sqrt q + (Real.sqrt q)⁻¹)⁻¹ ≤ 1 / 2 :=
  markov_param_root_eq (Real.sqrt_pos.mpr hq) (Real.sq_sqrt hq.le)

end QOU.QBeta.InterfaceScalar
