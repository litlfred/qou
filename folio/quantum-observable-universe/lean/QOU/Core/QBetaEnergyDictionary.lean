import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# QOU.Thermo — Algebraic Skeleton of the `β = ln q` Boltzmann–Frobenius Dictionary

Formulates the Boltzmann–Frobenius partition-function dictionary (`prop:beta-eq-ln-q-dictionary`)
over any field / ordered field `K` equipped with mutually inverse weight/energy maps
`expMap, logMap : K → K`:

* `boltzmann_energyOf` — the read-off energy `energyOfWith logMap β y = -logMap y / β`
  reproduces the weight `y` whenever `β ≠ 0` and `expMap (logMap y) = y`.
* `energyOf_unique` — the read-off energy is the unique solution when `logMap ∘ expMap = id`.
* `energyOf_le_iff` — at positive inverse temperature `0 < β`, any order-preserving `logMap`
  makes `energyOfWith` strictly order-reversing (`energyOfWith β y₁ ≤ energyOfWith β y₂ ↔ y₂ ≤ y₁`).
* `partition_sum_eq` — summing Boltzmann weights of read-off energies recovers the Frobenius
  weighted sum `∑ d_λ y_λ`.

The concrete `ℝ` specialization (`Real.exp`, `Real.log`, `boltzmann`, `energyOf`) lives in
`QOU.Transcendental.Core.QBetaEnergyDictionaryReal`.

LaTeX label: `prop:beta-eq-ln-q-dictionary`
-/

set_option autoImplicit false

namespace QOU.Thermo

open scoped BigOperators

/-- Generalized Boltzmann weight `expMap (-β * E)` at inverse temperature `β`. -/
def boltzmannWith {K : Type*} [Mul K] [Neg K] (expMap : K → K) (β E : K) : K :=
  expMap (-β * E)

/-- Generalized energy read off from weight `y`: `E = -logMap y / β`. -/
def energyOfWith {K : Type*} [DivisionRing K] (logMap : K → K) (β y : K) : K :=
  -logMap y / β

/-- **Read-off is correct**: `energyOfWith logMap β y = -logMap y / β` reproduces the
Boltzmann weight `y` for `β ≠ 0` whenever `expMap (logMap y) = y`. -/
theorem boltzmann_energyOf {K : Type*} [Field K]
    {expMap logMap : K → K} {β y : K}
    (hβ : β ≠ 0) (hexp_log : expMap (logMap y) = y) :
    boltzmannWith expMap β (energyOfWith logMap β y) = y := by
  unfold boltzmannWith energyOfWith
  have hcancel : -β * (-logMap y / β) = logMap y := by
    field_simp [hβ]
  rw [hcancel, hexp_log]

/-- **Uniqueness**: any energy `E` whose Boltzmann weight is `y` equals `energyOfWith logMap β y`
whenever `β ≠ 0` and `logMap (expMap x) = x`. -/
theorem energyOf_unique {K : Type*} [Field K]
    {expMap logMap : K → K} {β y E : K}
    (hβ : β ≠ 0) (hlog_exp : ∀ x : K, logMap (expMap x) = x)
    (h : boltzmannWith expMap β E = y) :
    E = energyOfWith logMap β y := by
  unfold boltzmannWith at h
  have hlog : -β * E = logMap y := by
    rw [← h, hlog_exp]
  unfold energyOfWith
  rw [eq_div_iff hβ]
  calc E * β = -(-β * E) := by ring
    _ = -logMap y := by rw [hlog]

/-- **Order-reversing**: over an ordered field at `0 < β`, an order-reflecting/preserving `logMap`
makes a larger Frobenius weight correspond to a lower energy. -/
theorem energyOf_le_iff {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {logMap : K → K} {β y₁ y₂ : K}
    (hβ : 0 < β) (hmono : logMap y₂ ≤ logMap y₁ ↔ y₂ ≤ y₁) :
    energyOfWith logMap β y₁ ≤ energyOfWith logMap β y₂ ↔ y₂ ≤ y₁ := by
  unfold energyOfWith
  rw [div_le_div_iff_of_pos_right hβ, neg_le_neg_iff, hmono]

/-- **Partition function = Frobenius sum**: summing Boltzmann weights of read-off energies over
blocks `s` recovers the Frobenius weighted sum `∑ d_λ y_λ`. -/
theorem partition_sum_eq {K : Type*} [Field K] {ι : Type*}
    (s : Finset ι) {expMap logMap : K → K} (β : K) (hβ : β ≠ 0)
    (d y : ι → K) (hy : ∀ i ∈ s, expMap (logMap (y i)) = y i) :
    ∑ i ∈ s, d i * boltzmannWith expMap β (energyOfWith logMap β (y i)) =
      ∑ i ∈ s, d i * y i := by
  refine Finset.sum_congr rfl fun i hi => ?_
  rw [boltzmann_energyOf hβ (hy i hi)]

end QOU.Thermo
