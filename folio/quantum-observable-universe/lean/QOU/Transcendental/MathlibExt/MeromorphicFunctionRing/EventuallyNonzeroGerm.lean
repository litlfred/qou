/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Analysis.Analytic.Uniqueness
import Mathlib.Analysis.Analytic.Constructions
import Mathlib.Analysis.Complex.Basic
import Mathlib.RingTheory.Ideal.Quotient.Operations
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Tactic

set_option autoImplicit false

/-!
# Germs of meromorphic functions: `eventually_nonzeroGerm`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `eventually_nonzeroGerm`
-/

open Filter Topology

namespace MeroRing

variable {E E' : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup E'] [NormedSpace ℂ E']

/-- `h` is analytic at `p` and does not vanish identically near `p`. -/
def NonzeroGerm (h : E → ℂ) (p : E) : Prop := AnalyticAt ℂ h p ∧ ¬ h =ᶠ[𝓝 p] 0

/-- `P` holds near `p` off the zeros of an analytic function that does not vanish identically. -/
def Generically (p : E) (P : E → Prop) : Prop := ∃ h, NonzeroGerm h p ∧ ∀ᶠ x in 𝓝 p, h x ≠ 0 → P x

/-- `f` is meromorphic at `p`: a quotient of two analytic functions near `p`, off the zeros of the denominator. -/
def MeroAt (f : E → ℂ) (p : E) : Prop := ∃ g h, AnalyticAt ℂ g p ∧ NonzeroGerm h p ∧ ∀ᶠ x in 𝓝 p, h x ≠ 0 → f x * h x = g x

/-- An analytic function that vanishes near one point close to `p` vanishes near `p`. -/
theorem eventually_nonzeroGerm {h : E → ℂ} {p : E} (hh : NonzeroGerm h p) : ∀ᶠ q in 𝓝 p, NonzeroGerm h q := by
  obtain ⟨r, hr, hb⟩ := Metric.eventually_nhds_iff_ball.1 hh.1.eventually_analyticAt
  filter_upwards [Metric.ball_mem_nhds p hr] with q hq
  refine ⟨hb q hq, fun h0 => hh.2 ?_⟩
  have := AnalyticOnNhd.eqOn_zero_of_preconnected_of_eventuallyEq_zero (U := Metric.ball p r) hb (convex_ball p r).isPreconnected hq h0
  exact this.eventuallyEq_of_mem (Metric.ball_mem_nhds p hr)

end MeroRing
