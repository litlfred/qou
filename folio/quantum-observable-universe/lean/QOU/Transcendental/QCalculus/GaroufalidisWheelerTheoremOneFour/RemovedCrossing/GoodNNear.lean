/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RemovedCrossing.DiffRegularEventually

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `goodN_near`

The product extends across the positive real axis.

Archimedean step: T3 `goodN_near`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

/-- a neighbourhood on which the poles in `z` are bounded -/
theorem goodN_near {N : ℕ} {R : ℝ} {x : LineParam ι} {τ₀ : ℂ} (hs : τ₀ ∈ slitPlane) (h : DiffRegular ((x, τ₀) : StateParam ι))
    (hN : ∀ᶠ τ in 𝓝 τ₀, ∀ y : ℂ, ‖y‖ ≤ R → ∀ m n : ℕ, y = m + n * τ → m ≤ N ∧ n ≤ N) (h1 : ‖x.1‖ < R) (h2 : ‖secondArg ((x, τ₀) : StateParam ι)‖ < R) :
    ∀ᶠ q in 𝓝 ((x, τ₀) : StateParam ι), OffTruePolesN N q := by
  have c1 : ContinuousAt (fun q : StateParam ι => ‖q.1.1‖) (x, τ₀) := by fun_prop
  have c2 : ContinuousAt (fun q : StateParam ι => ‖secondArg q‖) (x, τ₀) := (an_secondArg _).continuousAt.norm
  have c3 : ContinuousAt (fun q : StateParam ι => q.2) (x, τ₀) := by fun_prop
  filter_upwards [h.eventually hs, c3.eventually hN, c1.eventually (gt_mem_nhds h1), c2.eventually (gt_mem_nhds h2)] with q q1 q2 q3 q4
  exact ⟨fun m n hm => q2 _ (by rw [norm_neg]; exact q3.le) m n hm, fun m n hm => q2 _ q4.le m n hm, q1⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
