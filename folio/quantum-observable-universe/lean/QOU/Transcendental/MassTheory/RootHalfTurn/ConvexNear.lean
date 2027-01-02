import QOU.Transcendental.MathlibExt.KZHolonomy.KZForm.IsOpenConfSet
import QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry.GenPathOne
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv

/-!
# `convex_near`

A step towards `QOU.Transcendental.MassTheory.RootHalfTurn.Homotopy`,
where the overview is.

Archimedean step: T1 convex_near
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open Set Complex _root_.KZHolonomy

/-- The parameters `(m, v, u)` with `Re u < log 2`. -/
def Near : Set (ℂ × ℂ × ℂ) := {p | p.2.2.re < Real.log 2}

lemma convex_near : Convex ℝ Near := by
  intro p hp q hq a b ha hb hab
  simp only [Near, mem_ofPred_eq, Prod.snd_add, Prod.smul_snd, add_re, smul_re, smul_eq_mul] at *
  have h1 : a * p.2.2.re ≤ a * Real.log 2 := mul_le_mul_of_nonneg_left hp.le ha
  have h2 : b * q.2.2.re ≤ b * Real.log 2 := mul_le_mul_of_nonneg_left hq.le hb
  have h3 : a * Real.log 2 + b * Real.log 2 = Real.log 2 := by rw [← add_mul, hab, one_mul]
  rcases eq_or_lt_of_le ha with h | h
  · subst h
    have : b = 1 := by linarith
    subst this; linarith
  · have := mul_lt_mul_of_pos_left hp h
    linarith

end QOU.Mass.RootHalfTurn
