import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.LinearCombination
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

/-- Generalized energy read off from weight `y`: `E = -logMap y / β`, with `1 / β` read as
`Ring.inverse β` (equal to `β⁻¹` over a division ring, `energyOfWith_eq_div`). -/
noncomputable def energyOfWith {K : Type*} [Ring K] (logMap : K → K) (β y : K) : K :=
  -logMap y * Ring.inverse β

/-- Over a division ring the read-off is the quotient `-logMap y / β`. -/
theorem energyOfWith_eq_div {K : Type*} [DivisionRing K] (logMap : K → K) (β y : K) :
    energyOfWith logMap β y = -logMap y / β := by
  rw [energyOfWith, Ring.inverse_eq_inv', div_eq_mul_inv]

/-- **Read-off is correct**: `energyOfWith logMap β y = -logMap y / β` reproduces the
Boltzmann weight `y` for a unit `β` whenever `expMap (logMap y) = y`. -/
theorem boltzmann_energyOf {K : Type*} [CommRing K]
    {expMap logMap : K → K} {β y : K}
    (hβ : IsUnit β) (hexp_log : expMap (logMap y) = y) :
    boltzmannWith expMap β (energyOfWith logMap β y) = y := by
  unfold boltzmannWith energyOfWith
  have hcancel : -β * (-logMap y * Ring.inverse β) = logMap y := by
    linear_combination logMap y * Ring.mul_inverse_cancel β hβ
  rw [hcancel, hexp_log]

/-- **Uniqueness**: any energy `E` whose Boltzmann weight is `y` equals `energyOfWith logMap β y`
whenever `β` is a unit and `logMap (expMap x) = x`. -/
theorem energyOf_unique {K : Type*} [CommRing K]
    {expMap logMap : K → K} {β y E : K}
    (hβ : IsUnit β) (hlog_exp : ∀ x : K, logMap (expMap x) = x)
    (h : boltzmannWith expMap β E = y) :
    E = energyOfWith logMap β y := by
  unfold boltzmannWith at h
  have hlog : -β * E = logMap y := by
    rw [← h, hlog_exp]
  unfold energyOfWith
  linear_combination (-Ring.inverse β) * hlog - E * Ring.mul_inverse_cancel β hβ

/-- **Order-reversing**: over an ordered field at `0 < β`, an order-reflecting/preserving `logMap`
makes a larger Frobenius weight correspond to a lower energy. -/
theorem energyOf_le_iff {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {logMap : K → K} {β y₁ y₂ : K}
    (hβ : 0 < β) (hu : IsUnit β) (hmono : logMap y₂ ≤ logMap y₁ ↔ y₂ ≤ y₁) :
    energyOfWith logMap β y₁ ≤ energyOfWith logMap β y₂ ↔ y₂ ≤ y₁ := by
  have hi : 0 < Ring.inverse β :=
    (pos_iff_pos_of_mul_pos (by rw [Ring.mul_inverse_cancel β hu]; exact one_pos)).mp hβ
  rw [energyOfWith, energyOfWith, mul_le_mul_iff_left₀ hi, neg_le_neg_iff, hmono]

/-- **Partition function = Frobenius sum**: summing Boltzmann weights of read-off energies over
blocks `s` recovers the Frobenius weighted sum `∑ d_λ y_λ`. -/
theorem partition_sum_eq {K : Type*} [CommRing K] {ι : Type*}
    (s : Finset ι) {expMap logMap : K → K} (β : K) (hβ : IsUnit β)
    (d y : ι → K) (hy : ∀ i ∈ s, expMap (logMap (y i)) = y i) :
    ∑ i ∈ s, d i * boltzmannWith expMap β (energyOfWith logMap β (y i)) =
      ∑ i ∈ s, d i * y i := by
  refine Finset.sum_congr rfl fun i hi => ?_
  rw [boltzmann_energyOf hβ (hy i hi)]

end QOU.Thermo
