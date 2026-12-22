/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.QCalculus.HahnExtonConnection.PochInfNeZero

/-!
# `HahnExtonConnection`, step 4 of 21: `exists_inv_bound`

One step of the proof of Morita's connection formula for the Hahn–Exton `q`-Bessel function. The
overview is in `QOU.Transcendental.QCalculus.HahnExtonConnection`.

Archimedean step: T2 `exists_inv_bound`
-/

set_option autoImplicit false

namespace QOU.HahnExtonConnection

open Finset Filter Topology QOU.Core.QPochhammerThetaTerm QOU.Core.QPochhammerPartialFractions
open QOU.Core.HahnExtonExponents MathlibExt.QPochhammerTheta

variable {p c : ℂ}

theorem exists_inv_bound (hp1 : ‖p‖ < 1) {x : ℂ} (h : ∀ n : ℕ, IsUnit (1 - x * p ^ n)) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ N, ‖(qPochFinRing x p N)⁻¹‖ ≤ C := by
  obtain ⟨C, hC⟩ := ((tendsto_poch hp1 x).inv₀ (pochInf_ne_zero hp1 h)).norm.bddAbove_range
  exact ⟨C, (norm_nonneg _).trans (hC ⟨0, rfl⟩), fun N => hC ⟨N, rfl⟩⟩

end QOU.HahnExtonConnection
