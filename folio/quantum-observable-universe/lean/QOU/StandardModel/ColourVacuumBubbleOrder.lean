import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.Order

set_option autoImplicit false

/-!
# Vacuum bubbles do not touch the leading order of ⟨W⟩ (S6, epic `qou-f2xg`)

On a finite lattice the Wilson-loop expectation is `⟨W⟩ = Z_W / Z`. Here `Z_W` sums over all
coloured surfaces bounded by the loop, vacuum bubbles included, and `Z` sums over closed coloured
surfaces. Both are formal power series in the strong-coupling parameter `s`. `Z` has constant term
`1` (the empty surface), so it is invertible in `K⟦s⟧` over any commutative ring `K`, with no
cluster expansion.

Let `m` be the order of `Z_W` (the minimal-surface order, `8 · Rt · Rx` in twist units by
`ColourStrongCouplingSeries.order_series`). Let `b ≥ 1` be the order of `Z − 1` (the cheapest
closed surface). Then:

* `coeff_div_eq_low`: every coefficient of `⟨W⟩` below order `m + b` equals the coefficient of
  `Z_W`. In particular, **the lowest-order term of ⟨W⟩ is the minimal-surface term, with no bubble
  correction**;
* `order_div`: `⟨W⟩` has the same order `m` as `Z_W`, and the same leading coefficient.

Purely algebraic: no measured value, no field, no convergence.

## What still needs the cited cluster expansion

These are not proved here (Osterwalder–Seiler, Ann. Phys. 110 (1978) 440; Drouffe–Zuber, Phys. Rep.
102 (1983) §3):
* **Uniformity in the volume.** Above order `m + b`, `Z_W / Z` contains bubbles that touch the
  spanning surface. The statement that the disconnected bubbles cancel to every order, leaving
  coefficients independent of the lattice size, is the polymer (cluster) expansion.
* **A nonzero radius of convergence**, uniform in the volume. The statement here is about formal
  power series only, and says nothing about evaluating at a value of `s`.
-/

namespace QOU.StandardModel.ColourVacuumBubbleOrder

open PowerSeries Finset

variable {K : Type*} [CommRing K]

/-- Low coefficients of a product vanish when those of the factors do. -/
theorem coeff_mul_eq_zero_of_lt {f g : K⟦X⟧} {a b : ℕ} (hf : ∀ i < a, coeff i f = 0)
    (hg : ∀ j < b, coeff j g = 0) : ∀ n < a + b, coeff n (f * g) = 0 := by
  intro n hn
  rw [coeff_mul]
  refine Finset.sum_eq_zero fun p hp => ?_
  have hp' := Finset.mem_antidiagonal.mp hp
  by_cases h1 : p.1 < a
  · rw [hf _ h1, zero_mul]
  · rw [hg _ (by omega), mul_zero]

/-- The inverse of `Z = 1 + (terms of order ≥ b)` is `1 + (terms of order ≥ b)`. -/
theorem coeff_inv_sub_one {Z : K⟦X⟧} {b : ℕ} (h0 : constantCoeff Z = (1 : Kˣ))
    (hZ : ∀ i < b, coeff i (Z - 1) = 0) : ∀ j < b, coeff j (invOfUnit Z 1 - 1) = 0 := by
  have hinv : Z * invOfUnit Z 1 = 1 := mul_invOfUnit Z 1 h0
  -- `Zinv − 1 = −(Z − 1) · Zinv`
  have e : invOfUnit Z 1 - 1 = -((Z - 1) * invOfUnit Z 1) := by
    rw [sub_mul, hinv, one_mul]; ring
  intro j hj
  rw [e, map_neg, coeff_mul_eq_zero_of_lt hZ (b := 0) (fun _ h => absurd h (Nat.not_lt_zero _)) j
    (by omega), neg_zero]

/-- **No bubble correction below order `m + b`.** -/
theorem coeff_div_eq_low {ZW Z : K⟦X⟧} {m b : ℕ} (h0 : constantCoeff Z = (1 : Kˣ))
    (hW : ∀ i < m, coeff i ZW = 0) (hZ : ∀ i < b, coeff i (Z - 1) = 0) :
    ∀ n < m + b, coeff n (ZW * invOfUnit Z 1) = coeff n ZW := by
  intro n hn
  have hsplit : ZW * invOfUnit Z 1 = ZW + ZW * (invOfUnit Z 1 - 1) := by ring
  rw [hsplit, map_add, coeff_mul_eq_zero_of_lt hW (coeff_inv_sub_one h0 hZ) n hn, add_zero]

/-- **⟨W⟩ has the minimal-surface order and leading coefficient.** -/
theorem order_div {ZW Z : K⟦X⟧} {m b : ℕ} (hb : 1 ≤ b) (h0 : constantCoeff Z = (1 : Kˣ))
    (hW : ∀ i < m, coeff i ZW = 0) (hlead : coeff m ZW ≠ 0)
    (hZ : ∀ i < b, coeff i (Z - 1) = 0) :
    order (ZW * invOfUnit Z 1) = m ∧ coeff m (ZW * invOfUnit Z 1) = coeff m ZW := by
  have key := coeff_div_eq_low h0 hW hZ
  have hm : coeff m (ZW * invOfUnit Z 1) = coeff m ZW := key m (by omega)
  refine ⟨?_, hm⟩
  rw [order_eq_nat]
  exact ⟨by rw [hm]; exact hlead, fun i hi => by rw [key i (by omega)]; exact hW i hi⟩

end QOU.StandardModel.ColourVacuumBubbleOrder
