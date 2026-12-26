/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import QOU.Transcendental.MathlibExt.QBorel.Defs

/-!
# Absolute convergence of `₁φ₁(0; b; p, z)`

Archimedean step: T2 summable_phiTerm
-/

set_option autoImplicit false

namespace MathlibExt.QBorel

open Filter Topology Finset MathlibExt.QEulerSeries QOU.Core.QGammaTower QOU.Core.QRothe
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm)

theorem summable_phiTerm {p b : ℂ} (hp : ‖p‖ < 1) (hb : ‖b‖ < 1) (z : ℂ) :
    Summable fun m => ‖phiTerm p b z m‖ := by
  have h1 : Tendsto (fun m => ‖(cPoch p b m)⁻¹‖) atTop (𝓝 ‖(pochInf p b)⁻¹‖) :=
    ((tendsto_cPoch hp b).inv₀ (pochInf_ne_zero hp hb)).norm
  obtain ⟨C, hC⟩ := h1.bddAbove_range
  refine Summable.of_nonneg_of_le (fun _ => norm_nonneg _) (fun m => ?_)
    ((summable_eulerTerm hp z).mul_left C)
  have h2 : phiTerm p b z m = (cPoch p b m)⁻¹ * eulerTerm p z m := by
    rw [phiTerm, eulerTerm, Ring.inverse_eq_inv', div_eq_mul_inv, mul_inv]
    ring
  rw [h2, norm_mul]
  exact mul_le_mul_of_nonneg_right (hC ⟨m, rfl⟩) (norm_nonneg _)

end MathlibExt.QBorel
