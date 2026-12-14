import QOU.Transcendental.ToricConicOpt.EDMultiplierReal.PeakMultiplierSelectsFree

/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/

/-!
# Spin-Coherent Overlap & Reproducing-Kernel Specialization of `EDMultiplier` (`ℝ` Companion)

Trigonometric and asymptotic specialization of `ToricConicOpt.EDMultiplier` to the spin-`n/2`
coherent-state overlap `p_n(γ) = cos^{2n}(γ/2)` (`MathlibExt.EDCoherentLocality`) and reproducing
kernel `K_n(γ) = (n + 1) p_n(γ)` (`epic qou-dk7p`).

The earlier steps of this file are a chain of modules under `EDMultiplierReal/`, one
archimedean step each (issue #12834).

Archimedean step: T3 peak_dual_antitoneOn
-/

set_option autoImplicit false
set_option linter.dupNamespace false
namespace QOU.Optimization.EDMultiplier
open Real Filter Topology Matrix
open EDCoherentLocality QOU.Optimization.LagrangianCollisionFlow
variable {ι : Type*} [Fintype ι] [Nonempty ι] {m : ℕ}

/-- Along the peak-normalised approach the dual value is a monotone function of
the angle: it decreases as `γ` grows on `[0, π]`, and equals `g(μ★)` at `γ = 0`. -/
theorem peak_dual_antitoneOn {c : ι → ℝ} {x : ι → Fin m → ℝ} {μs : Fin m → ℝ}
    (hmax : ∀ ν, dual c x ν ≤ dual c x μs) (n : ℕ) :
    AntitoneOn (fun γ => dual c x (peakMultiplier μs n γ)) (Set.Icc 0 π) := by
  intro γ₁ h₁ γ₂ h₂ h12
  exact dual_monotoneOn_ray hmax ⟨overlap_nonneg n γ₂, overlap_le_one n γ₂⟩
    ⟨overlap_nonneg n γ₁, overlap_le_one n γ₁⟩ (overlap_antitoneOn n h₁ h₂ h12)

end QOU.Optimization.EDMultiplier
