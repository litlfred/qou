/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.LinearAlgebra.Matrix.Trace

/-!
# QOU.MassTheory.AssociatorChargeReflection — the reversal identity for associator-carried charges

In the Drinfeld–Kohno picture of `(C²)^{⊗3}` in the bracketing `(12)3`, the second generator is
`σ₂ = Φ⁻¹ σ₂^{loc} Φ`, and the pair charge `Q₂₃` reaches `(12)3` as `Φ⁻¹ Q₂₃ Φ`. Let `J` be the
reversal of tensor factors. It swaps `σ₁` with `σ₂^{loc}` and `Q₁₂` with `Q₂₃`; the KZ duality
`Φ(B, A) = Φ(A, B)⁻¹` (Drinfeld) says `J Φ J = Φ⁻¹`. This file proves, from these hypotheses
alone and over any commutative ring, that

  `tr(Φ⁻¹ Q₂₃ Φ · (σ₁σ₂⁻¹)³) = tr(Q₁₂ · (σ₂σ₁⁻¹)³)`.

So the associator-carried adjacent insertion equals the `Q₁₂` insertion against the inverse word.
The KZ duality itself is a cited hypothesis here, not proved. No numerical value enters.
-/

namespace QOU.MassTheory.AssociatorChargeReflection

open Matrix

variable {n : Type*} [Fintype n] [DecidableEq n] {R : Type*} [CommRing R]

/-- Trace is invariant under conjugation by an involution. -/
theorem trace_conj_invol (J X : Matrix n n R) (hJ : J * J = 1) :
    trace (J * X * J) = trace X := by
  rw [Matrix.trace_mul_comm, ← Matrix.mul_assoc, hJ, Matrix.one_mul]

/-- The reversal identity. Hypotheses: `J² = 1`; `Φi Φ = 1`, `s1i s1 = 1`, `s2l s2li = 1`;
`J s1 J = s2l`, `J Φ J = Φi` (KZ duality), `J q12 J = q23`. -/
theorem trace_associator_reflection (J Φ Φi s1 s1i s2l s2li q12 q23 : Matrix n n R)
    (hJ : J * J = 1) (hΦ' : Φi * Φ = 1) (h1' : s1i * s1 = 1) (h2 : s2l * s2li = 1)
    (hs : J * s1 * J = s2l) (hP : J * Φ * J = Φi) (hq : J * q12 * J = q23) :
    trace ((Φi * q23 * Φ) * ((s1 * (Φi * s2li * Φ)) * (s1 * (Φi * s2li * Φ)) *
        (s1 * (Φi * s2li * Φ)))) =
      trace (q12 * (((Φi * s2l * Φ) * s1i) * ((Φi * s2l * Φ) * s1i) * ((Φi * s2l * Φ) * s1i))) := by
  -- conjugation by J is multiplicative
  have cm : ∀ X Y : Matrix n n R, J * (X * Y) * J = (J * X * J) * (J * Y * J) := by
    intro X Y
    calc J * (X * Y) * J = J * X * 1 * Y * J := by simp only [Matrix.mul_one, Matrix.mul_assoc]
      _ = (J * X * J) * (J * Y * J) := by rw [← hJ]; simp only [Matrix.mul_assoc]
  have back : ∀ X Y : Matrix n n R, J * X * J = Y → J * Y * J = X := by
    intro X Y h; rw [← h]; simp only [← Matrix.mul_assoc, hJ, Matrix.one_mul]
    rw [Matrix.mul_assoc, hJ, Matrix.mul_one]
  have hsJ : J * s2l * J = s1 := back _ _ hs
  have hq' : J * q23 * J = q12 := back _ _ hq
  have hPi : J * Φi * J = Φ := by
    have e : (J * Φi * J) * Φi = 1 :=
      calc (J * Φi * J) * Φi = (J * Φi * J) * (J * Φ * J) := by rw [hP]
        _ = J * (Φi * Φ) * J := (cm _ _).symm
        _ = 1 := by rw [hΦ', Matrix.mul_one, hJ]
    calc J * Φi * J = (J * Φi * J) * (Φi * Φ) := by rw [hΦ', Matrix.mul_one]
      _ = ((J * Φi * J) * Φi) * Φ := by simp only [Matrix.mul_assoc]
      _ = Φ := by rw [e, Matrix.one_mul]
  have hs2li : J * s2li * J = s1i := by
    have e : s1 * (J * s2li * J) = 1 :=
      calc s1 * (J * s2li * J) = (J * s2l * J) * (J * s2li * J) := by rw [hsJ]
        _ = J * (s2l * s2li) * J := (cm _ _).symm
        _ = 1 := by rw [h2, Matrix.mul_one, hJ]
    calc J * s2li * J = (s1i * s1) * (J * s2li * J) := by rw [h1', Matrix.one_mul]
      _ = s1i * (s1 * (J * s2li * J)) := by simp only [Matrix.mul_assoc]
      _ = s1i := by rw [e, Matrix.mul_one]
  have e : ∀ M : Matrix n n R, trace (Φ * M * Φi) = trace M := by
    intro M; rw [Matrix.trace_mul_comm, ← Matrix.mul_assoc, hΦ', Matrix.one_mul]
  rw [← trace_conj_invol J _ hJ]
  simp only [cm, hq', hPi, hP, hs, hs2li]
  calc _ = trace (Φ * (q12 * (((Φi * s2l * Φ) * s1i) * ((Φi * s2l * Φ) * s1i) *
        ((Φi * s2l * Φ) * s1i))) * Φi) := by
        congr 1; simp only [Matrix.mul_assoc]
    _ = _ := e _

end QOU.MassTheory.AssociatorChargeReflection
