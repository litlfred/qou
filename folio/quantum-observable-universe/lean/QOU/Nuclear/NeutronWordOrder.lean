/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under CC BY 4.0.

# Neutron pass 14: word order cannot order the closed trace

Probe `computations/probes/neutron_word_order/`. A braid word built from the
Jimbo R-matrix commutes with the pivot `K⊗K⊗K` (prediction W1). A
weight-changing leg `A` (such as `F⊗1⊗1`) satisfies `Kp * A = c • (A * Kp)`
with `c = q⁻²`. This file proves that then both pivotal traces
`tr(Kp X A)` and `tr(Kp A X)` vanish whenever `c - 1` is not a zero divisor:
the closed trace carries no ordering information, so the word order of
`N · β` cannot decide which side the `q⁻²` is read on.

Generic `CommRing` with `NoZeroDivisors`; no measured value enters.
-/
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.LinearCombination

namespace QOU.Nuclear.NeutronWordOrder

open Matrix

variable {n : Type*} [Fintype n] {R : Type*} [CommRing R]

/-- Twisted cyclicity: `tr(Kp X A) = c · tr(Kp X A)` for an equivariant `X`. -/
theorem trace_twist_fixed (Kp X A : Matrix n n R) (c : R)
    (hX : X * Kp = Kp * X) (hA : Kp * A = c • (A * Kp)) :
    trace (Kp * X * A) = c * trace (Kp * X * A) := by
  have h1 : trace (Kp * X * A) = trace (X * (Kp * A)) := by
    rw [← hX, Matrix.mul_assoc]
  have h2 : trace (X * (A * Kp)) = trace (Kp * X * A) := by
    rw [← Matrix.mul_assoc, Matrix.trace_mul_comm, Matrix.mul_assoc]
  calc trace (Kp * X * A) = trace (X * (Kp * A)) := h1
    _ = c * trace (X * (A * Kp)) := by
        rw [hA, Matrix.mul_smul, Matrix.trace_smul, smul_eq_mul]
    _ = c * trace (Kp * X * A) := by rw [h2]

/-- W1: the pivotal trace of an equivariant word times a weight-changing leg
is zero when `c - 1` is not a zero divisor. -/
theorem trace_equivariant_leg_zero [NoZeroDivisors R] (Kp X A : Matrix n n R) (c : R)
    (hc : c - 1 ≠ 0)
    (hX : X * Kp = Kp * X) (hA : Kp * A = c • (A * Kp)) :
    trace (Kp * X * A) = 0 := by
  have h := trace_twist_fixed Kp X A c hX hA
  have h' : (c - 1) * trace (Kp * X * A) = 0 := by linear_combination -h
  rcases mul_eq_zero.mp h' with h0 | h0
  · exact absurd h0 hc
  · exact h0

/-- The other order: `tr(Kp A X) = c · tr(Kp X A)`, hence also zero. -/
theorem trace_leg_first (Kp X A : Matrix n n R) (c : R)
    (hA : Kp * A = c • (A * Kp)) :
    trace (Kp * A * X) = c * trace (Kp * X * A) := by
  have h : trace (A * Kp * X) = trace (Kp * X * A) := by
    rw [Matrix.mul_assoc, Matrix.trace_mul_comm]
  rw [hA, Matrix.smul_mul, Matrix.trace_smul, h, smul_eq_mul]

theorem trace_leg_first_zero [NoZeroDivisors R] (Kp X A : Matrix n n R) (c : R)
    (hc : c - 1 ≠ 0)
    (hX : X * Kp = Kp * X) (hA : Kp * A = c • (A * Kp)) :
    trace (Kp * A * X) = 0 := by
  rw [trace_leg_first Kp X A c hA, trace_equivariant_leg_zero Kp X A c hc hX hA,
    mul_zero]

end QOU.Nuclear.NeutronWordOrder
