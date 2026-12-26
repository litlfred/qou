import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Defs
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousDot
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousSq
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.FreqNeg
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.Complex.Trigonometric

/-!
# `latticeSym_eq_cos`

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 latticeSym_eq_cos
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open Real

variable {ι : Type*} [Fintype ι]

theorem latticeSym_eq_cos {S : Finset (ι → ℤ)} {w : (ι → ℤ) → ℝ}
    (hS : ∀ e ∈ S, -e ∈ S ∧ w (-e) = w e) (k η : ι → ℝ) :
    latticeSym S w k η = ∑ e ∈ S, (w e : ℂ) * (1 - Complex.cos (freq e k η)) := by
  have h : latticeSym S w k η
      = ∑ e ∈ S, (w e : ℂ) * (1 - Complex.exp (-freq e k η * Complex.I)) := by
    rw [latticeSym, ← sum_symm fun e he => (hS e he).1]
    exact Finset.sum_congr rfl fun e he => by rw [(hS e he).2, freq_neg]
  have h2 : latticeSym S w k η + latticeSym S w k η
      = 2 * ∑ e ∈ S, (w e : ℂ) * (1 - Complex.cos (freq e k η)) := by
    conv_lhs => rw [h]; arg 1; rw [← h, latticeSym]
    rw [← Finset.sum_add_distrib, Finset.mul_sum]
    exact Finset.sum_congr rfl fun e _ => by rw [Complex.cos]; ring
  linear_combination h2 / 2

end LatticeGreenDecay
