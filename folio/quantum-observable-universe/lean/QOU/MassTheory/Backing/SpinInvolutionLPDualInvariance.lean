import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic

/-!
# Spin-involution invariance of the LP dual variable
(`prop:spin-involution-lp-dual-invariance`)

`A` is an algebra over a commutative ring `K` carrying a partial order (the LP needs
`≥`), with a symmetric trace `τ` (`τ (a b) = τ (b a)`), an involution `*` (here `st`),
and a spin involution `σ`: `K`-linear, anti-multiplicative, `σ ∘ σ = id`, `τ ∘ σ = τ`,
commuting with `*`.  The cost `c` is `σ`-invariant, and the constraint family
`π : ι → A` (finite) is `σ`-stable: `σ (π i) = π (e i)` for a permutation `e`.

For input `β` the operator-selection LP is
`min τ (c x)` s.t. `τ (β* β x) = n β`, `τ (π_λ x) ≥ 0`.
Its LP dual is `max y₀ · n β` over `(y₀, y)` with `y ≥ 0` and
`τ (c x) = y₀ τ (β* β x) + Σ_λ y_λ τ (π_λ x)` for all `x`.
An optimal dual variable `y₀*` is the `y₀` of a dual-optimal point.

The theorem: if `n (σ(β)*) = n β`, then `y₀` is an optimal dual variable for
`LP(σ(β)*)` iff it is one for `LP(β)`; the primal feasible sets correspond under `σ`
with equal cost.  No strong-duality hypothesis is needed for the dual statement.

-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/spin-involution-lp-dual-invariance.md
-/

set_option linter.unusedSectionVars false

namespace QOU.MassTheory.Backing.SpinInvolutionLPDualInvariance

open Finset

variable {K A ι : Type*} [CommRing K] [PartialOrder K] [Ring A] [Algebra K A] [Fintype ι]

/-- Data of the LP family: trace, involution `*`, spin involution `σ`, cost, constraint
family with its `σ`-permutation, and the target function. -/
structure LPData (K A ι : Type*) [CommRing K] [Ring A] [Algebra K A] where
  τ : A →ₗ[K] K
  st : A → A
  σ : A →ₗ[K] A
  c : A
  π : ι → A
  e : ι ≃ ι
  n : A → K

namespace LPData

variable (D : LPData K A ι)

/-- The net-constraint element `β* β`. -/
def net (β : A) : A := D.st β * β

/-- Primal feasibility of `x` for `LP(β)`. -/
def PFeas (β x : A) : Prop :=
  D.τ (D.net β * x) = D.n β ∧ ∀ i, 0 ≤ D.τ (D.π i * x)

/-- Dual feasibility of `(y₀, y)` for `LP(β)`. -/
def DFeas (β : A) (y₀ : K) (y : ι → K) : Prop :=
  (∀ i, 0 ≤ y i) ∧
    ∀ x, D.τ (D.c * x) = y₀ * D.τ (D.net β * x) + ∑ i, y i * D.τ (D.π i * x)

/-- `y₀` is an optimal dual variable of `LP(β)`. -/
def DOptVar (β : A) (y₀ : K) : Prop :=
  (∃ y, D.DFeas β y₀ y) ∧ ∀ z₀ z, D.DFeas β z₀ z → z₀ * D.n β ≤ y₀ * D.n β

/-- The hypotheses of the proposition. -/
structure Hyp : Prop where
  tr_symm : ∀ a b, D.τ (a * b) = D.τ (b * a)
  st_invol : ∀ a, D.st (D.st a) = a
  σ_anti : ∀ a b, D.σ (a * b) = D.σ b * D.σ a
  σ_invol : ∀ a, D.σ (D.σ a) = a
  τ_σ : ∀ a, D.τ (D.σ a) = D.τ a
  σ_st : ∀ a, D.σ (D.st a) = D.st (D.σ a)
  σ_c : D.σ D.c = D.c
  σ_π : ∀ i, D.σ (D.π i) = D.π (D.e i)

variable {D}

/-- Step 1: `σ` moves across the Frobenius pairing. -/
lemma pair_σ (h : D.Hyp) (a x : A) : D.τ (a * D.σ x) = D.τ (D.σ a * x) := by
  calc D.τ (a * D.σ x) = D.τ (D.σ (D.σ a) * D.σ x) := by rw [h.σ_invol]
    _ = D.τ (D.σ (x * D.σ a)) := by rw [h.σ_anti]
    _ = D.τ (x * D.σ a) := h.τ_σ _
    _ = D.τ (D.σ a * x) := h.tr_symm _ _

/-- Step 4: `σ (β* β) = β'* β'` with `β' = σ(β)*`. -/
lemma σ_net (h : D.Hyp) (β : A) : D.σ (D.net β) = D.net (D.st (D.σ β)) := by
  simp only [net, h.σ_anti, h.st_invol, h.σ_st]

/-- Dual feasible points of `LP(β)` go to dual feasible points of `LP(σ(β)*)` with the
same `y₀` (the multipliers reindexed by `e`). -/
lemma dfeas_transfer (h : D.Hyp) {β : A} {y₀ : K} {y : ι → K} (hd : D.DFeas β y₀ y) :
    D.DFeas (D.st (D.σ β)) y₀ (fun j => y (D.e.symm j)) := by
  refine ⟨fun j => hd.1 _, fun x => ?_⟩
  have := hd.2 (D.σ x)
  simp only [pair_σ h, h.σ_c, σ_net h, h.σ_π] at this
  rw [this]
  congr 1
  rw [← Equiv.sum_comp D.e (fun j => y (D.e.symm j) * D.τ (D.π j * x))]
  simp

/-- Primal feasible points of `LP(β)` go to primal feasible points of `LP(σ(β)*)`
under `x ↦ σ x`, with the same cost (Steps 2–4). -/
theorem primal_transfer (h : D.Hyp) {β x : A} (hn : D.n (D.st (D.σ β)) = D.n β)
    (hx : D.PFeas β x) :
    D.PFeas (D.st (D.σ β)) (D.σ x) ∧ D.τ (D.c * D.σ x) = D.τ (D.c * x) := by
  refine ⟨⟨?_, fun i => ?_⟩, ?_⟩
  · rw [hn, pair_σ h, ← σ_net h, h.σ_invol]
    exact hx.1
  · rw [pair_σ h, h.σ_π]
    exact hx.2 _
  · rw [pair_σ h, h.σ_c]

/-- **Proposition (`prop:spin-involution-lp-dual-invariance`).**  If
`n (σ(β)*) = n β`, then `y₀` is an optimal dual variable of `LP(σ(β)*)` iff it is an
optimal dual variable of `LP(β)`; i.e. `y₀*(σ(β)*) = y₀*(β)`. -/
theorem dual_var_invariant (h : D.Hyp) (β : A) (hn : D.n (D.st (D.σ β)) = D.n β)
    (y₀ : K) : D.DOptVar (D.st (D.σ β)) y₀ ↔ D.DOptVar β y₀ := by
  have hββ : D.st (D.σ (D.st (D.σ β))) = β := by
    rw [h.σ_st, h.σ_invol, h.st_invol]
  -- the sets of dual-feasible `y₀` coincide
  have hset : ∀ z₀, (∃ z, D.DFeas (D.st (D.σ β)) z₀ z) ↔ ∃ z, D.DFeas β z₀ z := by
    intro z₀
    constructor
    · rintro ⟨z, hz⟩
      have := dfeas_transfer h hz
      rw [hββ] at this
      exact ⟨_, this⟩
    · rintro ⟨z, hz⟩
      exact ⟨_, dfeas_transfer h hz⟩
  unfold DOptVar
  rw [hn, hset]
  constructor
  · rintro ⟨hf, hmax⟩
    refine ⟨hf, fun z₀ z hz => ?_⟩
    obtain ⟨z', hz'⟩ := (hset z₀).mpr ⟨z, hz⟩
    exact hmax z₀ z' hz'
  · rintro ⟨hf, hmax⟩
    refine ⟨hf, fun z₀ z hz => ?_⟩
    obtain ⟨z', hz'⟩ := (hset z₀).mp ⟨z, hz⟩
    exact hmax z₀ z' hz'

end LPData

end QOU.MassTheory.Backing.SpinInvolutionLPDualInvariance
