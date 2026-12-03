/-
Copyright (c) 2026 litlfred. All rights reserved.

# The electron and the positive pion sit on one trace class

The Coulomb energy unit is `α·ħc/(c·λ̄)`. On main `λ̄ = ħc/m_π` (CAL-3). The only
argument on record for the pion scale (audit 2026-07-13, GAP 1(a)) says CAL-3 is the
unique calibration with support on the Vol = 0 Hopf bond class. Under the 2026-11-28
lepton ruling the electron word is `Δ = σ₀σ₁σ₀`, also a Vol = 0 Hopf closure.

This file proves the word-level fact behind the correction: in any monoid, `a·b·a`
and `a·a·b` take the same value under every trace-like function
(`f (x*y) = f (y*x)`), and in a group they are conjugate. With `a = σ₀`, `b = σ₁`,
`a·a·b = σ₀²σ₁` is the positive Markov stabilisation of the π⁺ word `σ₀²`. So no
Markov trace separates the electron word from the stabilised π⁺ word, and a choice
between `m_e` and `m_π` as the length unit is not made by the word.

Generic monoid / group; no ordering, no reals, no measured value.
-/
import Mathlib.Algebra.Group.Conj
import Mathlib.Tactic.Group

namespace QOU.Nuclear.EMUnitScaleClass

/-- Any trace-like function takes the same value on `a·b·a` and `a·a·b`. -/
theorem trace_aba_eq_aab {M R : Type*} [Monoid M] (f : M → R)
    (hf : ∀ x y : M, f (x * y) = f (y * x)) (a b : M) :
    f (a * b * a) = f (a * a * b) := by
  calc f (a * b * a) = f (a * (b * a)) := by rw [mul_assoc]
    _ = f (b * a * a) := hf _ _
    _ = f (b * (a * a)) := by rw [mul_assoc]
    _ = f (a * a * b) := hf _ _

/-- In a group, `a·b·a` is conjugate to `a·a·b` (conjugator `(a·b)⁻¹`). -/
theorem aba_isConj_aab {G : Type*} [Group G] (a b : G) :
    IsConj (a * b * a) (a * a * b) := by
  refine isConj_iff.mpr ⟨(a * b)⁻¹, ?_⟩
  group

end QOU.Nuclear.EMUnitScaleClass
