import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Analysis.Complex.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring

/-!
# QOU.TopologicalMass.cat_eigenspace_decomposition — orthogonal decomposition of the mass integrand

**Lemma** ([`lem:topological-mass-cat-eigenspace`](../../../mass-endomorphism/topological-mass-cat-eigenspace.md)).

`E` is `End_C(A_{n+1})` with its Frobenius inner product (a complex inner
product space), `F` the descended level, `ℓ : F → E` the ascent embedding and
`𝔡 : E → F` the descent map with `𝔡 ∘ ℓ = id`, so `τ̂ = ℓ ∘ 𝔡` is idempotent.
Under

* (S) `τ̂` is self-adjoint, `⟪τ̂ x, y⟫ = ⟪x, τ̂ y⟫`,

`α = τ̂α + (α − τ̂α)` is an orthogonal decomposition and
`‖α‖² = ‖τ̂α‖² + ‖α − τ̂α‖²` (`cat_eigenspace_decomposition`).  For a linear
trace `tr : E → ℂ`, if in addition
`Re(tr(τ̂α) · conj(tr(α − τ̂α))) = 0` then
`‖tr α‖² = ‖tr(τ̂α)‖² + ‖tr(α − τ̂α)‖²` (`cat_eigenspace_trace_sq`). The number `tr α` is
the categorical trace of the integrand, in general not the mass.
Orthogonality in `E` alone does not give the second identity
(`trace_orthogonality_needed`).

**Base ring (§7c).** `ℂ` / `ℝ`: norms are archimedean.

-- Ref: [leitner2026] quantum-observable-universe/mass-endomorphism/topological-mass-cat-eigenspace.md
-/

namespace QOU.TopologicalMass

/-- **The algebraic split is a tautology**, and is recorded as one.

`α = τ̂(α) + (α − τ̂(α))` holds for every function `τ̂` whatever — no descent,
no involution, no pairing. It is stated here because an earlier version of
this file presented exactly this identity, routed through a fictitious
`intermediate_sum`, as the lemma's content. Naming it as trivial is what
keeps it from being mistaken for the claim again. -/
theorem split_eq (tau_hat : ℝ → ℝ) (α : ℝ) :
    α = tau_hat α + (α - tau_hat α) := by
  ring

/-- **The transient component of an involution is anti-invariant.** The lemma
does not use this: its `τ̂` is idempotent, and the transient part is its kernel.

If the descent map is additive on differences and involutive, then
`τ̂(α − τ̂α) = −(α − τ̂α)`: the transient part lies in the `−1` eigenspace of
`τ̂`. Sorry-free, and independent of any norm or pairing. -/
-- Ref: [leitner2026] quantum-observable-universe/mass-endomorphism/topological-mass-cat-eigenspace.md
theorem transient_antiInvariant {tau_hat : ℝ → ℝ}
    (hsub : ∀ x y, tau_hat (x - y) = tau_hat x - tau_hat y)
    (hinv : ∀ x, tau_hat (tau_hat x) = x) (α : ℝ) :
    tau_hat (α - tau_hat α) = -(α - tau_hat α) := by
  rw [hsub, hinv]; ring

section Orthogonal

open ComplexConjugate

variable {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [AddCommGroup F]
  [Module ℂ F]

/-- The descent projection `τ̂ = ℓ ∘ 𝔡` is idempotent when `𝔡 ∘ ℓ = id`. -/
theorem descent_proj_idem (ℓ : F →ₗ[ℂ] E) (𝔡 : E →ₗ[ℂ] F)
    (hdl : ∀ y, 𝔡 (ℓ y) = y) (x : E) :
    ℓ (𝔡 (ℓ (𝔡 x))) = ℓ (𝔡 x) := by
  rw [hdl]

/-- **Orthogonal decomposition** ([`lem:topological-mass-cat-eigenspace`],
first identity).  Under (S), `τ̂α ⟂ α − τ̂α` and
`‖α‖² = ‖τ̂α‖² + ‖α − τ̂α‖²`. -/
-- Ref: [leitner2026] quantum-observable-universe/mass-endomorphism/topological-mass-cat-eigenspace.md
theorem cat_eigenspace_decomposition (ℓ : F →ₗ[ℂ] E) (𝔡 : E →ₗ[ℂ] F)
    (hdl : ∀ y, 𝔡 (ℓ y) = y)
    (hS : ∀ x y : E, inner ℂ (ℓ (𝔡 x)) y = inner ℂ x (ℓ (𝔡 y))) (α : E) :
    inner ℂ (ℓ (𝔡 α)) (α - ℓ (𝔡 α)) = 0 ∧
      ‖α‖ ^ 2 = ‖ℓ (𝔡 α)‖ ^ 2 + ‖α - ℓ (𝔡 α)‖ ^ 2 := by
  have horth : inner ℂ (ℓ (𝔡 α)) (α - ℓ (𝔡 α)) = (0 : ℂ) := by
    rw [hS, map_sub, map_sub, hdl, sub_self, inner_zero_right]
  refine ⟨horth, ?_⟩
  have h := norm_add_sq_eq_norm_sq_add_norm_sq_of_inner_eq_zero
    (ℓ (𝔡 α)) (α - ℓ (𝔡 α)) horth
  rw [add_sub_cancel] at h
  rw [sq, sq, sq]
  exact h

/-- **The trace in quadrature** (second identity).  For a linear `tr` with
`Re(tr(τ̂α) · conj tr(α − τ̂α)) = 0`,
`‖tr α‖² = ‖tr(τ̂α)‖² + ‖tr(α − τ̂α)‖²`. -/
-- Ref: [leitner2026] quantum-observable-universe/mass-endomorphism/topological-mass-cat-eigenspace.md
theorem cat_eigenspace_trace_sq (ℓ : F →ₗ[ℂ] E) (𝔡 : E →ₗ[ℂ] F) (tr : E →ₗ[ℂ] ℂ)
    (α : E)
    (hre : (tr (ℓ (𝔡 α)) * conj (tr (α - ℓ (𝔡 α)))).re = 0) :
    ‖tr α‖ ^ 2 = ‖tr (ℓ (𝔡 α))‖ ^ 2 + ‖tr (α - ℓ (𝔡 α))‖ ^ 2 := by
  have hsplit : tr α = tr (ℓ (𝔡 α)) + tr (α - ℓ (𝔡 α)) := by
    rw [← map_add, add_sub_cancel]
  rw [hsplit, Complex.sq_norm, Complex.sq_norm, Complex.sq_norm,
    Complex.normSq_add, hre]
  ring

end Orthogonal

/-- **The trace condition is needed.**  Scalars add in quadrature only when
`Re(a · conj b) = 0`: for `a = b = 1` (the traces, under `tr(z, w) = z + w`,
of the orthogonal vectors `(1, 0)`, `(0, 1)` of `ℂ²`),
`‖a + b‖² = 4 ≠ 2 = ‖a‖² + ‖b‖²`. -/
theorem trace_orthogonality_needed :
    ‖(1 : ℂ) + 1‖ ^ 2 ≠ ‖(1 : ℂ)‖ ^ 2 + ‖(1 : ℂ)‖ ^ 2 := by
  rw [Complex.sq_norm, Complex.sq_norm, Complex.normSq_add]
  norm_num

end QOU.TopologicalMass
