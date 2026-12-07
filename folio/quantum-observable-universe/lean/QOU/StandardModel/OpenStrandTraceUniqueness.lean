import QOU.StandardModel.KoideIdempotentRankProtectionAndWhiteheadBridge
import Mathlib.Data.Matrix.Basis
import Mathlib.LinearAlgebra.Matrix.Trace

/-!
# The open-strand Hilbert trace is forced by traciality (F3e, τ lepton)

Front F3e (epic `qou-mfx2`). Owner, 2026-12-01: *"can we prove open strand hilbeert trace?"*

`UntwistedYukawaProjectorBridge` (`KoideIdempotentRankProtectionAndWhiteheadBridge.lean`) weights the lepton
root-mass vector's S₃-singlet and S₃-doublet norms by the **untwisted** projector traces on `V₁^⊗3 = R⁸`, rather
than the **K^⊗3-twisted** (ribbon, Markov) traces. This file proves why the untwisted trace is the only possible
choice once the weight is required to be a trace on the **whole** open-strand operator algebra
`End(V₁^⊗3) = M₈(R)`:

* `tracial_eq_smul_trace`: over any commutative ring `R`, a linear functional `f` on `n × n` matrices with
  `f (A * B) = f (B * A)` for all `A, B` is `f(E₀₀) · trace`. The trace on a full matrix algebra is unique up
  to scale.
* `diag_twisted_tracial_forces_scalar`: a twisted functional `A ↦ trace (diagonal d * A)` is tracial on all
  matrices only if `d` is constant. So the ribbon element `K₈(q) = diag(q⁶, q⁴, q⁴, q⁴, q², q², q², 1)` gives a
  trace on `M₈` only when its entries agree (`pivotalK_tracial_forces`: `q⁶ = 1` and `q² = 1`).
* `tracial_weight_balance`: every tracial weight gives `Π_sym` and `Π_mixed` the same value, for every `q`,
  because their ordinary traces agree (`untwisted_vs_ribbon_trace_on_V3_eight_dim`). This is the balance the
  bridge assumes; with it, Koide's `Q = 2/3` follows by the corpus theorem.

**What this does and does not prove.** It replaces the bridge's choice of trace by one structural premise: the
generation weight is tracial on all open-strand operators, not only on the braid-commuting (centraliser)
subalgebra where the Markov trace lives. That premise is not proved here and is not implied by the closed-link
mass identity (which uses the Markov trace). No `sorry`, no axiom.
-/

namespace QOU.StandardModel.OpenStrandTraceUniqueness

open Matrix QOU.StandardModel.KoideIdempotentRankProtectionAndWhiteheadBridge

variable {n R : Type*} [Fintype n] [DecidableEq n] [CommRing R]

/-- Off-diagonal matrix units are commutators of diagonal and off-diagonal units, so a tracial functional kills
them. -/
theorem tracial_single_offdiag (f : Matrix n n R →ₗ[R] R) (hf : ∀ A B, f (A * B) = f (B * A))
    {i j : n} (h : i ≠ j) (c : R) : f (single i j c) = 0 := by
  have e : single i j c = single i i 1 * single i j c := by simp
  rw [e, hf]
  simp [Ne.symm h]

/-- A tracial functional takes the same value on all diagonal matrix units. -/
theorem tracial_single_diag (f : Matrix n n R →ₗ[R] R) (hf : ∀ A B, f (A * B) = f (B * A))
    (i j : n) (c : R) : f (single i i c) = f (single j j c) := by
  have e : single i i c = single i j c * single j i 1 := by simp
  rw [e, hf]
  simp

/-- **Uniqueness of the trace on a full matrix algebra.** A tracial linear functional on `n × n` matrices over a
commutative ring is `f(E_{i₀ i₀}) · trace`. -/
theorem tracial_eq_smul_trace (f : Matrix n n R →ₗ[R] R) (hf : ∀ A B, f (A * B) = f (B * A))
    (i₀ : n) (A : Matrix n n R) : f A = f (single i₀ i₀ 1) * A.trace := by
  conv_lhs => rw [matrix_eq_sum_single A]
  simp only [map_sum]
  have hdiag : ∀ i, f (single i i (A i i)) = A i i * f (single i₀ i₀ 1) := by
    intro i
    have : single i i (A i i) = A i i • single i i (1 : R) := by
      rw [smul_single, smul_eq_mul, mul_one]
    rw [this, map_smul, smul_eq_mul, tracial_single_diag f hf i i₀ 1]
  have hrow : ∀ i, ∑ j : n, f (single i j (A i j)) = f (single i i (A i i)) := by
    intro i
    rw [Finset.sum_eq_single i]
    · intro j _ hj
      exact tracial_single_offdiag f hf (Ne.symm hj) _
    · intro hi
      exact absurd (Finset.mem_univ i) hi
  simp only [hrow, hdiag, Matrix.trace, Matrix.diag]
  rw [← Finset.sum_mul, mul_comm]

/-- **A diagonal twist breaks traciality.** If `A ↦ trace (diagonal d * A)` is tracial on all matrices, then
`d` is constant. -/
theorem diag_twisted_tracial_forces_scalar (d : n → R)
    (hf : ∀ A B : Matrix n n R, (diagonal d * (A * B)).trace = (diagonal d * (B * A)).trace)
    (i j : n) : d i = d j := by
  have h := hf (single i j 1) (single j i 1)
  simp only [single_mul_single_same, mul_one] at h
  simpa [Matrix.trace, Matrix.diagonal_mul, single, Matrix.diag] using h

/-- The ribbon pivotal element `K₈(q)` is diagonal with entries `q⁶, q⁴ (×3), q² (×3), 1`. -/
theorem pivotalK_8_eq_diagonal (q : R) :
    pivotalK_8 q = diagonal (fun x : V3Idx => match x with
      | Sum.inl (Sum.inl _) => q ^ 6
      | Sum.inl (Sum.inr _) => q ^ 4
      | Sum.inr (Sum.inl _) => q ^ 2
      | Sum.inr (Sum.inr _) => 1) := by
  ext i j
  rcases i with (⟨⟩ | i) | (i | ⟨⟩) <;> rcases j with (⟨⟩ | j) | (j | ⟨⟩) <;>
    simp [pivotalK_8, blockDiag1331, Matrix.diagonal, Matrix.one_apply, Matrix.smul_apply]

/-- **The Markov (ribbon-twisted) functional is not a trace on `End(V₁^⊗3)`** unless `q⁶ = 1` and `q² = 1`. -/
theorem pivotalK_tracial_forces (q : R)
    (hf : ∀ A B : Matrix V3Idx V3Idx R,
      (pivotalK_8 q * (A * B)).trace = (pivotalK_8 q * (B * A)).trace) :
    q ^ 6 = 1 ∧ q ^ 2 = 1 := by
  rw [pivotalK_8_eq_diagonal] at hf
  have h1 := diag_twisted_tracial_forces_scalar _ hf (Sum.inl (Sum.inl ())) (Sum.inr (Sum.inr ()))
  have h2 := diag_twisted_tracial_forces_scalar _ hf (Sum.inr (Sum.inl 0)) (Sum.inr (Sum.inr ()))
  exact ⟨by simpa using h1, by simpa using h2⟩

/-- **Every tracial weight on the open-strand algebra balances the two Schur–Weyl sectors**, at every `q`:
`f(Π_sym) = f(Π_mixed)`. This is the equipartition `UntwistedYukawaProjectorBridge` assumes. -/
theorem tracial_weight_balance (f : Matrix V3Idx V3Idx R →ₗ[R] R)
    (hf : ∀ A B, f (A * B) = f (B * A)) (q : R) :
    f (projSym_8 q) = f (projMixed_8 q) := by
  rw [tracial_eq_smul_trace f hf (Sum.inl (Sum.inl ())) (projSym_8 q),
    tracial_eq_smul_trace f hf (Sum.inl (Sum.inl ())) (projMixed_8 q),
    (untwisted_vs_ribbon_trace_on_V3_eight_dim q).2.2.2.2.2.2.2.2.1]

end QOU.StandardModel.OpenStrandTraceUniqueness
