import QOU.Transcendental.MathlibExt.TwoLevelSummation.Poles.SummablePhiTerm

/-!
# Poles and growth of the `q`-Borel transform of the square: `phi_eq_add`

A step of `Poles`.

Archimedean step: T2 phi_eq_add
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open Finset Filter Topology
open QOU.Core.QPochhammerThetaTerm (tri two_mul_tri)

variable {q : ℂ}

/-- `φ` without its `m`-th term. -/
noncomputable def phiRest (q : ℂ) (m : ℕ) (ξ : ℂ) : ℂ := ∑' n, Set.indicator {m}ᶜ (phiTerm q ξ) n

theorem phi_eq_add (hq : 1 < ‖q‖) (m : ℕ) (ξ : ℂ) : phi q ξ = phiTerm q ξ m + phiRest q m ξ := by
  have h := (summable_phiTerm hq ξ).tsum_eq_add_tsum_ite m
  rw [phi, h, phiRest]
  congr 1
  refine tsum_congr fun n => ?_
  by_cases hn : n = m <;> simp [hn, Set.indicator]

end MathlibExt.TwoLevel
