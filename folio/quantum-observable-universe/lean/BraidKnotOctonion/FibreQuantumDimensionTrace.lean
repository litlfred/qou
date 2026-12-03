/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.FibreCategoricalTraceForcesJones

/-!
# The categorical trace of a two-dimensional fibre satisfies the mass-trace premise

`markovWeights_eq_jones_of_fibre_categorical` (`FibreCategoricalTraceForcesJones.lean`)
derives convention D from one named premise, the class `MassTraceIsFibreCategorical`:
the mass-channel weights are those of the categorical trace of the fibre action on
`V^{⊗3}`. This file builds that trace and shows it is an instance.

**The construction.** In a ribbon category the closure of `β ∈ B₃` on `V^{⊗3}` is the
categorical (quantum) trace. On the minimal idempotent of a Schur–Weyl channel `λ` it
returns the quantum dimension of the channel module `V_λ`. For the two-dimensional fibre
of `U_q(sl₂)` the module of classical dimension `d` has quantum dimension `[d]_q`, and a
channel with no module (`d = 0`) has quantum dimension `[0]_q = 0`. Normalised by
`qdim(V)³ = [2]_q³`, the weights are

  `y_λ = [dim V_λ]_q / [2]_q³`,   with `dim V_λ` the Weyl dimension at `N = 2`.

So the row cap holds because `[0]_q = 0`, and faithfulness holds because `[2]_q ≠ 0`.

**What is proved here.** `fibreQuantumDimensionTrace` is an instance of the premise;
`fibreQuantumDimensionTrace_markov` checks that its weights satisfy the three Markov
equations at `z = q³/(q²+1)`; `fibreQuantumDimensionTrace_forces_D` composes it with the
forcing theorem. **What is cited, not formalised:** that the closure of a braid in the
ribbon category is this quantum trace (Reshetikhin–Turaev; Turaev, *Quantum invariants
of knots and 3-manifolds*, I.1–I.2). The identification of the mass readout with the
closure is the canonical closed-diagram readout of `def:quantum-observable-universe`.

Base ring: a field with `q ≠ 0` and `q² + 1 ≠ 0` (the inverse of `[2]_q` is needed for
the normalisation). Ref: [leitner2026] `prop:markov-trace-frobenius-selection`.
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.FibreQuantumDimension

open QOU.Eightfold.RowCapObstruction

variable {R : Type*} [Field R]

/-- The quantum integer `[d]_q = ∑_{i<d} q^{d-1-2i}`, so `[0]_q = 0`, `[2]_q = q + q⁻¹`. -/
def qInt (q : R) (d : ℕ) : R := ∑ i ∈ Finset.range d, q ^ (d - 1 - i) * q⁻¹ ^ i

theorem qInt_zero (q : R) : qInt q 0 = 0 := by simp [qInt]

theorem qInt_two (q : R) : qInt q 2 = q + q⁻¹ := by
  simp [qInt, Finset.sum_range_succ]

theorem qInt_four (q : R) : qInt q 4 = q ^ 3 + q ^ 2 * q⁻¹ + q * q⁻¹ ^ 2 + q⁻¹ ^ 3 := by
  simp [qInt, Finset.sum_range_succ]

/-- `[2]_q ≠ 0` when `q ≠ 0` and `q² + 1 ≠ 0`. -/
theorem qInt_two_ne_zero {q : R} (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) : qInt q 2 ≠ 0 := by
  rw [qInt_two]
  intro h
  apply h2
  have : q * (q + q⁻¹) = q ^ 2 + 1 := by field_simp
  rw [← this, h, mul_zero]

/-- **The categorical trace of the two-dimensional fibre, as an instance of the
mass-trace premise.** Weight of a channel = quantum dimension of its module over
`qdim(V)³`. -/
noncomputable def fibreQuantumDimensionTrace {q : R} (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) :
    MassTraceIsFibreCategorical R 2 where
  weightSym := qInt q (weylDimSym 2) / qInt q 2 ^ 3
  weightMixed := qInt q (weylDimMixed 2) / qInt q 2 ^ 3
  weightAlt := qInt q (weylDimAlt 2) / qInt q 2 ^ 3
  weightSym_eq_zero_of_dim_eq_zero h := by rw [h, qInt_zero, zero_div]
  weightMixed_eq_zero_of_dim_eq_zero h := by rw [h, qInt_zero, zero_div]
  weightAlt_eq_zero_of_dim_eq_zero h := by rw [h, qInt_zero, zero_div]
  weightMixed_ne_zero_of_dim_ne_zero _ := by
    have hm : weylDimMixed 2 = 2 := by decide
    rw [hm]
    exact div_ne_zero (qInt_two_ne_zero hq h2) (pow_ne_zero 3 (qInt_two_ne_zero hq h2))

/-- **Its weights satisfy the Markov equations** against the `H₃(q)` character table,
with `z = q³/(q²+1)`: `tr 1 = 1`, `tr σ₀ = z`, `tr σ₀σ₁ = z²`. -/
theorem fibreQuantumDimensionTrace_markov {q : R} (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) :
    let ctx := fibreQuantumDimensionTrace hq h2
    let z : R := q ^ 3 / (q ^ 2 + 1)
    ctx.weightSym + 2 * ctx.weightMixed + ctx.weightAlt = 1
      ∧ q * ctx.weightSym + (q - q⁻¹) * ctx.weightMixed + (-q⁻¹) * ctx.weightAlt = z
      ∧ q ^ 2 * ctx.weightSym + (-1) * ctx.weightMixed + q⁻¹ ^ 2 * ctx.weightAlt = z ^ 2 := by
  intro ctx z
  have hs : weylDimSym 2 = 4 := by decide
  have hm : weylDimMixed 2 = 2 := by decide
  have ha : weylDimAlt 2 = 0 := by decide
  simp only [ctx, z, fibreQuantumDimensionTrace, hs, hm, ha, qInt_zero, qInt_two, qInt_four]
  have hq2 : q + q⁻¹ ≠ 0 := by rw [← qInt_two]; exact qInt_two_ne_zero hq h2
  refine ⟨?_, ?_, ?_⟩ <;> field_simp <;> ring

/-- **Convention D from the categorical trace.** Composing the instance with the
forcing theorem: the Ocneanu parameter of the fibre's categorical trace satisfies
`z · [2]_q = q²`. -/
theorem fibreQuantumDimensionTrace_forces_D {q : R} (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) :
    (q ^ 3 / (q ^ 2 + 1)) * (q + q⁻¹) = q ^ 2 := by
  obtain ⟨hn, hs, hss⟩ := fibreQuantumDimensionTrace_markov hq h2
  exact (markovWeights_eq_jones_of_fibre_categorical (fibreQuantumDimensionTrace hq h2) rfl
    q q⁻¹ _ (mul_inv_cancel₀ hq) hn hs hss).2.2

end QOU.BraidsAndKnots.FibreQuantumDimension
