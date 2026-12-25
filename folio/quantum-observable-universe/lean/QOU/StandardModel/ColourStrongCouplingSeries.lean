import Mathlib.RingTheory.PowerSeries.Order
import QOU.StandardModel.ColourPlaquetteWeightBridge

set_option autoImplicit false

/-!
# The full strong-coupling series, not a truncation (S6, epic `qou-f2xg`)

`character_expansion_order` treats a finite family of coloured surfaces. The real strong-coupling
expansion sums over **all** coloured spanning surfaces, an infinite family. It is a formal power
series in `s = q⁻¹` once only finitely many surfaces share each exponent.

This file states and proves the order theorem for that series. The index type `ι` is arbitrary
(possibly infinite). The only finiteness used is that each exponent fibre is a finite set,
`fib n`. That is the usual condition for the expansion to define an element of `K⟦s⟧`. Here
`W = ∑ₙ (∑_{i ∈ fib n} w i) sⁿ`, and its order is exactly `m · Rt · Rx` for any channel exponent
`κ ≥ m` off the singlet (`8` for the twist, `2` for the dimension degree), given that the leading
coefficient is nonzero.

Over any commutative ring of coefficients for the surfaces, any coefficient ring `K` for the
weights. No measured value enters.
-/

namespace QOU.StandardModel.ColourStrongCouplingSeries

open PowerSeries Finset
open QOU.StandardModel.CubicalMinimalSurface
open QOU.StandardModel.ColourPlaquetteWeightBridge

variable {T D R : Type*} [AddCommGroup T] [DecidableEq T] [DecidableEq D] [CommRing R]
  [Nontrivial R] (ε : D → T)

/-- The strong-coupling series of a family of coloured surfaces with finite exponent fibres:
`W = ∑ₙ (∑_{i ∈ fib n} w i) sⁿ`. -/
noncomputable def series {K ι : Type*} [CommRing K] (fib : ℕ → Finset ι) (w : ι → K) : K⟦X⟧ :=
  PowerSeries.mk fun n => ∑ i ∈ fib n, w i

omit [DecidableEq T] [DecidableEq D] in
/-- **Order of the full strong-coupling series.** Let `ι` index all coloured spanning surfaces
(any cardinality). Every plaquette is in a non-singlet channel, the channel exponent `κ` is at
least `m` off the singlet, and `fib n` is the finite set of surfaces of exponent `n`. If the
exponent-`m · Rt · Rx` coefficient is nonzero, the series has order exactly `m · Rt · Rx`. -/
theorem order_series {K ι : Type*} [CommRing K] (κ : ℕ × ℕ → ℕ) (m : ℕ)
    (hκ : ∀ c, c ≠ (0, 0) → m ≤ κ c) {Rt Rx : ℕ}
    (S : ι → Plaq T D →₀ R) (col : ι → Plaq T D → ℕ × ℕ) (w : ι → K) (fib : ℕ → Finset ι)
    (hfib : ∀ n i, i ∈ fib n ↔ expOf κ (S i).support (col i) = n)
    (hspan : ∀ i, Spans ε Rt Rx (S i))
    (hns : ∀ i, ∀ p ∈ (S i).support, col i p ≠ (0, 0))
    (hlead : ∑ i ∈ fib (m * (Rt * Rx)), w i ≠ 0) :
    order (series fib w) = (m * (Rt * Rx) : ℕ) := by
  rw [order_eq_nat]
  refine ⟨by simpa [series] using hlead, fun n hn => ?_⟩
  simp only [series, coeff_mk]
  refine Finset.sum_eq_zero fun i hi => absurd ((hfib n i).mp hi) ?_
  have := (Nat.mul_le_mul_left m (flat_le_card ε (hspan i)).2).trans
    (mul_card_le_expOf κ m hκ _ _ (hns i))
  omega

end QOU.StandardModel.ColourStrongCouplingSeries
