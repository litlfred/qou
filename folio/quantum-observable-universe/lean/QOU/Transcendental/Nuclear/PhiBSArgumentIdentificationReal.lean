/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.

Archimedean step: T3 `fibreB_pos`. The remaining 9 statement(s) of this file are one per module in the `PhiBSArgumentIdentificationReal/` chain; import `QOU.Transcendental.Nuclear.PhiBSArgumentIdentificationReal.ExistsCsVanishing` for all of them.
-/
import QOU.Nuclear.PhiBSArgumentIdentification
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QOU.Transcendental.QCalculus.FaddeevPhiBRealIntegral
import QOU.Transcendental.QCalculus.FaddeevPhiBRealIntegral.PhiBMulConj

/-!
# Archimedean Fibre `b`-Map and Faddeev `Φ_b` Phase Readout (`PhiBSArgumentIdentificationReal`)

Transcendental / analytic companion to `QOU.Nuclear.PhiBSArgumentIdentification`
(owner ruling 2026-11-27, bean `qou-dk7p`, Strangulation Batch `W2b`), isolating the
`Real.sqrt`, `Real.log`, `Real.pi`, `Complex.exp`, `ContinuousOn`, and Faddeev integral
`phiB` constructions inside `QOU/Transcendental/` while keeping the same namespace and
declaration names:

* `fibreB`, `fibreB_pos`, `fibreB_sq`, `fibreQParam_fibreB` — real fibre branch
  `b(q₀) = √(ln q₀ / 2π)` and unimodular modular parameter `q_b = e^{i · ln q₀ / 2}`;
* `SArgumentIdentification`, `readout_phiB` — Faddeev `Φ_b` phase readout on `q₀ > 1`;
* `exists_zero_crossing`, `exists_pure_bar_even`, `phase_eq_im_deformed_volume`,
  `phiB_eq_cs_phase`, `exists_cs_vanishing` — intermediate-value sign-flip consequences
  and composition with `SDeformedVolumeChannel`.

-- Ref: [leitner2026] conj:algebraic-geometric-dilog-equivalence; conj:binding-qbeta-complex-volume
-- Ref: [faddeev1995] L. D. Faddeev, Lett. Math. Phys. 34 (1995), 249–254.
-/

set_option autoImplicit false

namespace QOU.QBeta.PhiBSArgumentIdentification

open QOU.MathlibExt.FaddeevPhiBRealIntegral

/-- The **fibre `b`-map** `b(q₀) = √(ln q₀ / 2π)` on the real-`b` unimodular branch. -/
noncomputable def fibreB (q₀ : ℝ) : ℝ :=
  Real.sqrt (Real.log q₀ / (2 * Real.pi))

/-- The fibre `b`-map is positive on `q₀ > 1`. -/
theorem fibreB_pos {q₀ : ℝ} (h : 1 < q₀) : 0 < fibreB q₀ :=
  Real.sqrt_pos.mpr (div_pos (Real.log_pos h) (by positivity))

end QOU.QBeta.PhiBSArgumentIdentification
