import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Per-edge isospin channels: charge independence, zero strong mirror shift, and where `T(T+1)` comes from

Thread "Compute edge braid algebras for binding" (2026-12-03). Preregistration and probe:
`computations/probes/edge_isospin_channels/` (preregistration committed first, `0a7dec9dd`).
Audit: `docs/audits/2026-12-03-edge-isospin-channels.md`.

## Setting

One bond is two nucleon blocks on six strands with the bond letter `X` on the interface
generator. In the Jimbo representation on `(ℂ²)^{⊗6}` every element of `H₆(q)` commutes with
`U_q(sl₂)`. By Schur's lemma, on the isotypic part of pair isospin `T` such an operator has the
form `1 ⊗ M` on `V_T ⊗ W_T`, where `V_T` carries the `T_z` weights and `W_T` is the multiplicity
space. The probe checks this numerically (commutators below `10⁻⁴⁵`). This file proves what follows
from the block form; it does not formalise Schur's lemma or the Jimbo representation.

## What is proved (generic commutative ring, no `ℝ`, no `sorry`)

1. `weightTrace_oneKron`: the trace of `1 ⊗ M` restricted to one weight `m` is `tr M`, for every `m`.
2. `channel_ratio_weight_independent`: hence the channel readout `tr(G X)/tr(G)` is the same on
   every weight of the multiplet. For pair isospin `1` the weights are `pp`, `np` (triplet part)
   and `nn`: **charge symmetry and charge independence of the edge are theorems**, not hypotheses.
3. `weightSpaceTrace_mirror`, `mirror_ratio_eq`: a weight-space trace of an equivariant operator is
   a sum over the isotypic blocks with `|m| ≤ T` and `T − m` even, which is invariant under
   `m ↦ −m`. So the strong readout of a nucleus is the same for `T_z` and `−T_z`; in particular the
   strong part of `B(³H) − B(³He)` is `0` for every bond letter and every graph.
4. `complete_graph_binding`, `isobar_split_complete`: if every pair bonds with channel weights
   `w₀`, `w₁` (complete graph), then `8B = 2·n_pairs·(w₀ + 3w₁) + (w₁ − w₀)·(T₂(T₂ + 2) − 3A)` with
   `T₂ = 2T`, so two isobars differ by `(w₁ − w₀)·Δ[T₂(T₂+2)]/8`. The `T(T+1)` term exists only in
   this form; on a graph that is not complete, `Σ_edges t_a·t_b` is not a function of `T`.

## What is not proved, and is named

* Schur's lemma for the Jimbo representation (the block form `1 ⊗ M`): numerical in the probe.
* The counting identity `8 Σ_{a<b} t_a·t_b = T₂(T₂+2) − 3A` is the classical Casimir expansion; it
  enters (4) as the hypothesis `hS`.
* That the nucleus graph is complete: it is not ruled, and coordination saturation
  (`QOU.Mass.CoordinationSaturation`) excludes it for bounded binding per nucleon.
* The values of `w₀`, `w₁`: computed in the probe, not here. For the ruled letter `V(2)³` the probe
  gives `w₁ > w₀`, i.e. the wrong sign for the isobar term.

No measured value enters this file.

-- Ref: [leitner2026] docs/audits/2026-12-03-edge-isospin-channels.md
-/

namespace QOU.Nuclear.EdgeIsospinChannelSymmetry

open Matrix

section Block

variable {R : Type*} [CommRing R] {μ κ : Type*} [Fintype μ] [DecidableEq μ] [Fintype κ]

/-- The trace of an operator on `V ⊗ W` restricted to the weight `m` of the first factor. -/
def weightTrace (A : Matrix (μ × κ) (μ × κ) R) (m : μ) : R :=
  ∑ k, A (m, k) (m, k)

/-- The block operator `1 ⊗ M` on `V ⊗ W`, written entrywise. -/
def oneKron (M : Matrix κ κ R) : Matrix (μ × κ) (μ × κ) R :=
  Matrix.of fun a b => if a.1 = b.1 then M a.2 b.2 else 0

/-- Blocks multiply blockwise: `(1 ⊗ M)(1 ⊗ Y) = 1 ⊗ (M Y)`. -/
theorem oneKron_mul (M Y : Matrix κ κ R) :
    (oneKron M : Matrix (μ × κ) (μ × κ) R) * oneKron Y = oneKron (M * Y) := by
  ext a b
  simp only [oneKron, Matrix.mul_apply, Matrix.of_apply, Fintype.sum_prod_type]
  by_cases h : a.1 = b.1
  · rw [Finset.sum_eq_single a.1]
    · simp [h]
    · intro m _ hm
      simp [Ne.symm hm]
    · simp
  · simp only [h, if_false]
    refine Finset.sum_eq_zero fun m _ => Finset.sum_eq_zero fun k _ => ?_
    by_cases h1 : a.1 = m
    · subst h1; simp [h]
    · simp [h1]

omit [Fintype μ] in
/-- On a block `1 ⊗ M`, every weight sees the full multiplicity trace `tr M`. -/
theorem weightTrace_oneKron (M : Matrix κ κ R) (m : μ) :
    weightTrace (oneKron M : Matrix (μ × κ) (μ × κ) R) m = M.trace := by
  simp [weightTrace, oneKron, Matrix.trace]

/-- **Charge independence of one edge.** For an equivariant core `1 ⊗ M` and bond `1 ⊗ Y` on the
isotypic part of one pair isospin, the readout `tr(G X)/tr(G)` agrees on any two weights `m`, `m'`
(stated division-free). -/
theorem channel_ratio_weight_independent (M Y : Matrix κ κ R) (m m' : μ) :
    weightTrace ((oneKron M : Matrix (μ × κ) (μ × κ) R) * oneKron Y) m *
        weightTrace (oneKron M : Matrix (μ × κ) (μ × κ) R) m' =
      weightTrace ((oneKron M : Matrix (μ × κ) (μ × κ) R) * oneKron Y) m' *
        weightTrace (oneKron M : Matrix (μ × κ) (μ × κ) R) m := by
  simp only [oneKron_mul, weightTrace_oneKron]

end Block

section Mirror

variable {R : Type*} [CommRing R]

/-- Weight-space trace of an equivariant operator, written through its isotypic blocks: block
`T₂ = 2T` contributes its multiplicity trace `t T₂` to the weight `m₂ = 2T_z` exactly when
`|m₂| ≤ T₂` and `T₂ − m₂` is even. -/
def weightSpaceTrace (t : ℕ → R) (s : Finset ℕ) (m₂ : ℤ) : R :=
  ∑ T₂ ∈ s, if |m₂| ≤ (T₂ : ℤ) ∧ ((T₂ : ℤ) - m₂) % 2 = 0 then t T₂ else 0

theorem weightSpaceTrace_mirror (t : ℕ → R) (s : Finset ℕ) (m₂ : ℤ) :
    weightSpaceTrace t s (-m₂) = weightSpaceTrace t s m₂ := by
  unfold weightSpaceTrace
  refine Finset.sum_congr rfl fun T₂ _ => ?_
  have hc : (|(-m₂)| ≤ (T₂ : ℤ) ∧ ((T₂ : ℤ) - -m₂) % 2 = 0) ↔
      (|m₂| ≤ (T₂ : ℤ) ∧ ((T₂ : ℤ) - m₂) % 2 = 0) := by
    rw [abs_neg]
    constructor <;> rintro ⟨h₁, h₂⟩ <;> exact ⟨h₁, by omega⟩
  exact if_congr hc rfl rfl

/-- **Zero strong mirror shift.** For numerator and denominator blocks `tN`, `tD` (bonded and free
word), the strong readout at `T_z = −½` (³H, `m₂ = −1`) equals the one at `T_z = +½` (³He,
`m₂ = 1`), stated division-free. -/
theorem mirror_ratio_eq (tN tD : ℕ → R) (s : Finset ℕ) :
    weightSpaceTrace tN s (-1) * weightSpaceTrace tD s 1 =
      weightSpaceTrace tN s 1 * weightSpaceTrace tD s (-1) := by
  rw [weightSpaceTrace_mirror, weightSpaceTrace_mirror]

end Mirror

section CompleteGraph

variable {R : Type*} [CommRing R]

/-- Binding on the complete graph from pair-channel weights. `B` is the sum over pairs of
`w₀ P₀ + w₁ P₁` with `P₁ = 3/4 + x`, `P₀ = 1/4 − x`, cleared as `4B = n·(w₀ + 3w₁) + 4(w₁ − w₀)S`,
`S = Σ x`; `hS` is the Casimir count `8S = T₂(T₂+2) − 3A`. -/
theorem complete_graph_binding (B S w₀ w₁ n T₂ A : R)
    (h4 : 4 * B = n * (w₀ + 3 * w₁) + 4 * (w₁ - w₀) * S)
    (hS : 8 * S = T₂ * (T₂ + 2) - 3 * A) :
    8 * B = 2 * n * (w₀ + 3 * w₁) + (w₁ - w₀) * (T₂ * (T₂ + 2) - 3 * A) := by
  linear_combination 2 * h4 + (w₁ - w₀) * hS

/-- Two isobars (same `A`, same pair count) on the complete graph differ only by the
`T(T+1)` term, with coefficient `(w₁ − w₀)/8` per unit of `T₂(T₂+2) = 4T(T+1)`. -/
theorem isobar_split_complete (B B' S S' w₀ w₁ n T₂ T₂' A : R)
    (h4 : 4 * B = n * (w₀ + 3 * w₁) + 4 * (w₁ - w₀) * S)
    (hS : 8 * S = T₂ * (T₂ + 2) - 3 * A)
    (h4' : 4 * B' = n * (w₀ + 3 * w₁) + 4 * (w₁ - w₀) * S')
    (hS' : 8 * S' = T₂' * (T₂' + 2) - 3 * A) :
    8 * (B - B') = (w₁ - w₀) * (T₂ * (T₂ + 2) - T₂' * (T₂' + 2)) := by
  linear_combination 2 * h4 + (w₁ - w₀) * hS - 2 * h4' - (w₁ - w₀) * hS'

end CompleteGraph

end QOU.Nuclear.EdgeIsospinChannelSymmetry
