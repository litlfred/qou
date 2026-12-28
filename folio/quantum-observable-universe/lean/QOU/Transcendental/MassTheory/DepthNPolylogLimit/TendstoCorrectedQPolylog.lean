import QOU.Transcendental.MassTheory.DepthNPolylogLimit.TendstoQPolylog
import QOU.Transcendental.MathlibExt.Polylog.SingleValued.ReflectedPolylogInv

/-!
# `DepthNPolylogLimit`, `tendsto_correctedQPolylog`

One archimedean step of the identification of the `q → 1` limit of the `q`-polylogarithms; the overview is in `DepthNPolylogLimit.lean`.

Archimedean step: T2 tendsto_correctedQPolylog
-/

set_option autoImplicit false

namespace QOU.Transcendental.MassTheory.DepthNPolylogLimit
open Polylog Complex Filter Topology Asymptotics SymQIntReciprocalBound FigureEightTraceEvaluation

/-- The corrected `q`-polylogarithm: the term of index `r` has `b r` factors `[k]_q` and `n - r - b r` factors `k` in its denominators. -/
noncomputable def correctedQPolylog (n : ℕ) (c : ℕ → ℝ) (b : ℕ → ℕ) (q : ℝ) (z : ℂ) : ℝ :=
  svPart n (∑ r ∈ Finset.range n, ((c r * Real.log ‖z‖ ^ r : ℝ) : ℂ) * qPolylog (n - r - b r) (b r) q z + ((c n * Real.log ‖z‖ ^ n : ℝ) : ℂ))

/-- The corrected `q`-polylogarithm tends to the corrected polylogarithm on the closed disc. -/
theorem tendsto_correctedQPolylog {n : ℕ} (hn : 2 ≤ n) (c : ℕ → ℝ) {b : ℕ → ℕ} (hb : ∀ r < n, b r ≤ n - r) {z : ℂ} (hz : ‖z‖ ≤ 1) :
    Tendsto (fun q : ℝ => correctedQPolylog n c b q z) (𝓝 1) (𝓝 (correctedPolylog n c z)) := by
  have hcont : Continuous (svPart n) := (svPart n).continuous_of_finiteDimensional
  refine (hcont.tendsto _).comp (Tendsto.add_const _ (tendsto_finset_sum _ fun r hr => ?_))
  have hr := Finset.mem_range.1 hr
  by_cases h : ‖z‖ < 1 ∨ ‖z‖ ≤ 1 ∧ 2 ≤ n - r - b r + b r
  · have := (tendsto_qPolylog h).const_mul (((c r * Real.log ‖z‖ ^ r : ℝ)) : ℂ)
    rwa [Nat.sub_add_cancel (hb r hr)] at this
  · rw [Nat.sub_add_cancel (hb r hr)] at h
    push_neg at h
    have h1 : ‖z‖ = 1 := le_antisymm hz h.1
    have h2 := h.2 hz
    rw [h1, Real.log_one, zero_pow (by omega), mul_zero, ofReal_zero]
    simp

end QOU.Transcendental.MassTheory.DepthNPolylogLimit
