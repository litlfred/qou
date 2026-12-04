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

Base ring: a commutative ring with `q : Rˣ` and `q² + 1` a unit (so `[2]_q` is a unit and
its inverse normalises the weights); a domain for the forcing step. Ref: [leitner2026] `prop:markov-trace-frobenius-selection`.
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.FibreQuantumDimension

open QOU.Eightfold.RowCapObstruction

variable {R : Type*} [CommRing R]

/-- The quantum integer `[d]_q = ∑_{i<d} q^{d-1-2i}` for a unit `q : Rˣ`, so `[0]_q = 0`,
`[2]_q = q + q⁻¹`. -/
def qInt (q : Rˣ) (d : ℕ) : R :=
  ∑ i ∈ Finset.range d, (q : R) ^ (d - 1 - i) * ((q⁻¹ : Rˣ) : R) ^ i

theorem qInt_zero (q : Rˣ) : qInt q 0 = (0 : R) := by simp [qInt]

theorem qInt_two (q : Rˣ) : qInt q 2 = (q : R) + ((q⁻¹ : Rˣ) : R) := by
  simp [qInt, Finset.sum_range_succ]

theorem qInt_four (q : Rˣ) :
    qInt q 4 = (q : R) ^ 3 + (q : R) ^ 2 * ((q⁻¹ : Rˣ) : R) + (q : R) * ((q⁻¹ : Rˣ) : R) ^ 2
      + ((q⁻¹ : Rˣ) : R) ^ 3 := by
  simp [qInt, Finset.sum_range_succ]

/-- `[2]_q = (q² + 1) q⁻¹` is a unit when `q² + 1 = e` is. -/
theorem qInt_two_eq_unit (q e : Rˣ) (he : (e : R) = (q : R) ^ 2 + 1) :
    qInt q 2 = ((e * q⁻¹ : Rˣ) : R) := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  rw [qInt_two, Units.val_mul, he]
  linear_combination (-(q : R)) * hq

/-- `[2]_q⁻¹ = q (q² + 1)⁻¹`. -/
theorem inverse_qInt_two (q e : Rˣ) (he : (e : R) = (q : R) ^ 2 + 1) :
    Ring.inverse (qInt q 2) = (q : R) * ((e⁻¹ : Rˣ) : R) := by
  rw [qInt_two_eq_unit q e he, Ring.inverse_unit, mul_inv_rev, inv_inv, Units.val_mul]

/-- **The categorical trace of the two-dimensional fibre, as an instance of the
mass-trace premise.** Weight of a channel = quantum dimension of its module over
`qdim(V)³`. Here `q : Rˣ` and `e = q² + 1 : Rˣ`, so `[2]_q` is a unit. -/
noncomputable def fibreQuantumDimensionTrace [Nontrivial R] (q e : Rˣ)
    (he : (e : R) = (q : R) ^ 2 + 1) : MassTraceIsFibreCategorical R 2 where
  weightSym := qInt q (weylDimSym 2) * Ring.inverse (qInt q 2) ^ 3
  weightMixed := qInt q (weylDimMixed 2) * Ring.inverse (qInt q 2) ^ 3
  weightAlt := qInt q (weylDimAlt 2) * Ring.inverse (qInt q 2) ^ 3
  weightSym_eq_zero_of_dim_eq_zero h := by rw [h, qInt_zero, zero_mul]
  weightMixed_eq_zero_of_dim_eq_zero h := by rw [h, qInt_zero, zero_mul]
  weightAlt_eq_zero_of_dim_eq_zero h := by rw [h, qInt_zero, zero_mul]
  weightMixed_ne_zero_of_dim_ne_zero _ := by
    have hm : weylDimMixed 2 = 2 := by decide
    rw [hm, qInt_two_eq_unit q e he, Ring.inverse_unit, ← Units.val_pow_eq_pow_val,
      ← Units.val_mul]
    exact Units.ne_zero _

/-- **Its weights satisfy the Markov equations** against the `H₃(q)` character table,
with `z = q³/(q²+1)`: `tr 1 = 1`, `tr σ₀ = z`, `tr σ₀σ₁ = z²`. -/
theorem fibreQuantumDimensionTrace_markov [Nontrivial R] (q e : Rˣ)
    (he : (e : R) = (q : R) ^ 2 + 1) :
    let ctx := fibreQuantumDimensionTrace q e he
    let z : R := (q : R) ^ 3 * ((e⁻¹ : Rˣ) : R)
    let qi : R := ((q⁻¹ : Rˣ) : R)
    ctx.weightSym + 2 * ctx.weightMixed + ctx.weightAlt = 1
      ∧ (q : R) * ctx.weightSym + ((q : R) - qi) * ctx.weightMixed + (-qi) * ctx.weightAlt = z
      ∧ (q : R) ^ 2 * ctx.weightSym + (-1) * ctx.weightMixed + qi ^ 2 * ctx.weightAlt
        = z ^ 2 := by
  intro ctx z qi
  have hs : weylDimSym 2 = 4 := by decide
  have hm : weylDimMixed 2 = 2 := by decide
  have ha : weylDimAlt 2 = 0 := by decide
  have hinv : Ring.inverse ((q : R) + ((q⁻¹ : Rˣ) : R)) = (q : R) * ((e⁻¹ : Rˣ) : R) := by
    rw [← qInt_two]; exact inverse_qInt_two q e he
  simp only [ctx, z, qi, fibreQuantumDimensionTrace, hs, hm, ha, qInt_zero, qInt_two,
    qInt_four, hinv]
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hei : (e : R) * ((e⁻¹ : Rˣ) : R) = 1 := e.mul_inv
  refine ⟨?_, ?_, ?_⟩
  · linear_combination (-(q : R)^3*(↑e⁻¹ : R)^3*(↑q⁻¹ : R)^3*((e : R)^2 + (e : R)*(q : R)^2
      + (e : R) + (q : R)^4 + 2*(q : R)^2 + 1)) * he
      + (-(q : R)^8*(↑e⁻¹ : R)^3*(↑q⁻¹ : R)^2 - (q : R)^7*(↑e⁻¹ : R)^3*(↑q⁻¹ : R)
      - 3*(q : R)^6*(↑e⁻¹ : R)^3*(↑q⁻¹ : R)^2 - (q : R)^6*(↑e⁻¹ : R)^3
      - 3*(q : R)^5*(↑e⁻¹ : R)^3*(↑q⁻¹ : R) - 3*(q : R)^4*(↑e⁻¹ : R)^3*(↑q⁻¹ : R)^2
      - 2*(q : R)^4*(↑e⁻¹ : R)^3 - 2*(q : R)^3*(↑e⁻¹ : R)^3*(↑q⁻¹ : R) + (q : R)^2*(↑q⁻¹ : R)^2
      + (q : R)*(↑q⁻¹ : R) + 1) * hq + ((q : R)^3*(↑q⁻¹ : R)^3*((e : R)^2*(↑e⁻¹ : R)^2
      + (e : R)*(↑e⁻¹ : R) + 1)) * hei
  · linear_combination (-(q : R)^6*(↑e⁻¹ : R)^3*(↑q⁻¹ : R)^3*((e : R) + (q : R)^2 + 1)) * he
      + (-(q : R)^3*(↑e⁻¹ : R)*((q : R)^6*(↑e⁻¹ : R)^2*(↑q⁻¹ : R)^2
      + (q : R)^5*(↑e⁻¹ : R)^2*(↑q⁻¹ : R) + 2*(q : R)^4*(↑e⁻¹ : R)^2*(↑q⁻¹ : R)^2
      + (q : R)^4*(↑e⁻¹ : R)^2 + 2*(q : R)^3*(↑e⁻¹ : R)^2*(↑q⁻¹ : R)
      + (q : R)^2*(↑e⁻¹ : R)^2*(↑q⁻¹ : R)^2
      + (q : R)^2*(↑e⁻¹ : R)^2 - (q : R)^2*(↑q⁻¹ : R)^2 - (q : R)*(↑q⁻¹ : R)
      - (↑e⁻¹ : R)^2*(↑q⁻¹ : R)^2 - 1)) * hq
      + ((q : R)^6*(↑e⁻¹ : R)*(↑q⁻¹ : R)^3*((e : R)*(↑e⁻¹ : R) + 1)) * hei
  · linear_combination (-(q : R)^9*(↑e⁻¹ : R)^3*(↑q⁻¹ : R)^3) * he
      + (-(q : R)^3*(↑e⁻¹ : R)^2*((q : R)^7*(↑e⁻¹ : R)*(↑q⁻¹ : R)^2
      + (q : R)^6*(↑e⁻¹ : R)*(↑q⁻¹ : R) + (q : R)^5*(↑e⁻¹ : R)*(↑q⁻¹ : R)^2
      + (q : R)^5*(↑e⁻¹ : R) - (q : R)^5*(↑q⁻¹ : R)^2
      + (q : R)^4*(↑e⁻¹ : R)*(↑q⁻¹ : R) - (q : R)^4*(↑q⁻¹ : R) - (q : R)^3
      - (q : R)^2*(↑e⁻¹ : R)*(↑q⁻¹ : R) - (q : R)*(↑e⁻¹ : R)*(↑q⁻¹ : R)^2 - (q : R)*(↑e⁻¹ : R)
      - (↑e⁻¹ : R)*(↑q⁻¹ : R))) * hq + ((q : R)^9*(↑e⁻¹ : R)^2*(↑q⁻¹ : R)^3) * hei

/-- **Convention D from the categorical trace.** Composing the instance with the
forcing theorem: the Ocneanu parameter of the fibre's categorical trace satisfies
`z · [2]_q = q²`. -/
theorem fibreQuantumDimensionTrace_forces_D [IsDomain R] (q e : Rˣ)
    (he : (e : R) = (q : R) ^ 2 + 1) :
    ((q : R) ^ 3 * ((e⁻¹ : Rˣ) : R)) * ((q : R) + ((q⁻¹ : Rˣ) : R)) = (q : R) ^ 2 := by
  obtain ⟨hn, hs, hss⟩ := fibreQuantumDimensionTrace_markov q e he
  exact (markovWeights_eq_jones_of_fibre_categorical (fibreQuantumDimensionTrace q e he) rfl
    (q : R) ((q⁻¹ : Rˣ) : R) _ q.mul_inv hn hs hss).2.2

end QOU.BraidsAndKnots.FibreQuantumDimension
