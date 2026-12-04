/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.EDCoherentLocalityReal
import ToricConicOpt.EDMultiplier
import QOU.Transcendental.ToricConicOpt.LagrangianCollisionFlowReal
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.FieldSimp

/-!
# Spin-Coherent Overlap & Reproducing-Kernel Specialization of `EDMultiplier` (`ℝ` Companion)

**Algebraic part, moved out of `QOU.Transcendental.ToricConicOpt.EDMultiplierReal`** (per-theorem strangler,
`skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and namespace.

Trigonometric and asymptotic specialization of `ToricConicOpt.EDMultiplier` to the spin-`n/2`
coherent-state overlap `p_n(γ) = cos^{2n}(γ/2)` (`MathlibExt.EDCoherentLocality`) and reproducing
kernel `K_n(γ) = (n + 1) p_n(γ)` (`epic qou-dk7p`).
-/

set_option autoImplicit false
set_option linter.dupNamespace false

namespace QOU.Optimization.EDMultiplier

open QOU.Archimedean.EDCoherentLocality QOU.Optimization.LagrangianCollisionFlow

/-! ### The overlap and the kernel on the divisor -/

/-! ### The multiplier and the dual cells along the ray of `μ★` -/

variable {ι : Type*} [Fintype ι] [Nonempty ι] {m : ℕ}

/-- Peak-normalised multiplier: `μ(γ) = p_n(γ) • μ★`. -/
noncomputable def peakMultiplier (μs : Fin m → ℝ) (n : ℕ) (γ : ℝ) : Fin m → ℝ :=
  overlap n γ • μs

theorem peakMultiplier_zero (μs : Fin m → ℝ) (n : ℕ) : peakMultiplier μs n 0 = μs := by
  simp [peakMultiplier, overlap_zero]

end QOU.Optimization.EDMultiplier
