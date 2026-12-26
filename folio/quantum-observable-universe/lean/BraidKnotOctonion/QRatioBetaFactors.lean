import BraidKnotOctonion.SchurPrincipalBetaForm

/-!
# QOU.SchurWeyl.QRatioBetaFactors — the `q`-ratio factor at a β-pair

`schurPrincipal_mul_const` reduces branching to comparing `P(β') / P(β)` against the `q`-ratio,
where `P(β) = ∏_{i<j<r}(1 − Q^{β_i−β_j})` and `β' = β + e_a`.  Only pairs involving `a` differ, so
the comparison is per-pair, and this file does those two cases.

| | |
|---|---|
| `betaR_addCell` | `β_i(μ + □ at row `a`) = β_i(μ) + [i = a]` |
| `qratio_factor_lower` | pairs `j > a` — an **exact** match, no leftover factor |
| `qratio_factor_upper` | pairs `j < a` — the same match, times one `Q` |

Both are the same cancellation seen from the two sides: writing `x_i = Q^{β_i}`, divide numerator and
denominator by whichever of `Q^{β_a}`, `Q^{β_j}` is the smaller power.  The asymmetry is entirely in
*which* is smaller, and it is what produces the `Q^{#\{j < a\}} = Q^a` that `nPart_addCell` supplies
from the other side.

**No hypothesis on the denominators.**  Both statements are equalities of products with
`Ring.inverse`, and where a denominator is not a unit both sides are `0`.  That `Q` is a unit is
only needed to cancel the common power (`mul_mul_inverse_mul_left`).

## Base ring (§7c)

Any commutative ring, with `Ring.inverse` for the quotients.  No ordering, no `ℝ`.

LaTeX label: `lem:qratio-beta-factors`
-/

namespace QOU.SchurWeyl

open YoungDiagram QOU.Mathlib QOU.Mathlib.SYTBeta

/-- **Adding a box at row `a` raises exactly one β-number.** -/
theorem betaR_addCell {r : ℕ} {μ : YoungDiagram} {s : ℕ × ℕ} (hs : IsAddableCell μ s) (i : ℕ) :
    betaR r (addCell μ s hs) i = betaR r μ i + (if i = s.1 then 1 else 0) := by
  rw [betaR, betaR, rowLen_addCell hs i]
  omega

variable {R : Type*} [CommRing R]

/-- A common unit factor cancels in a quotient, whether or not the denominator is a unit. -/
theorem mul_mul_inverse_mul_left {u : R} (hu : IsUnit u) (x y : R) :
    (u * x) * Ring.inverse (u * y) = x * Ring.inverse y := by
  rw [Ring.mul_inverse_rev]
  linear_combination x * Ring.inverse y * Ring.mul_inverse_cancel u hu

/-- **The `q`-ratio factor at a pair below `a`** (`j > a`, so `β_j ≤ β_a`).

`(Q·Q^{β_a} − Q^{β_j})/(Q^{β_a} − Q^{β_j}) = (1 − Q^{β_a+1−β_j})/(1 − Q^{β_a−β_j})`

— the right-hand side is exactly the `P(β')`-factor over the `P(β)`-factor, with **no** leftover
power of `Q`. -/
theorem qratio_factor_lower (Q : R) (hQ : IsUnit Q) (b c : ℕ) (h : c ≤ b) :
    (Q * Q ^ b - Q ^ c) * Ring.inverse (Q ^ b - Q ^ c)
      = (1 - Q ^ (b + 1 - c)) * Ring.inverse (1 - Q ^ (b - c)) := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
  rw [show c + d + 1 - c = d + 1 by omega, Nat.add_sub_cancel_left,
    show Q * Q ^ (c + d) - Q ^ c = -Q ^ c * (1 - Q ^ (d + 1)) by ring,
    show Q ^ (c + d) - Q ^ c = -Q ^ c * (1 - Q ^ d) by ring,
    mul_mul_inverse_mul_left (hQ.pow c).neg]

/-- **The `q`-ratio factor at a pair above `a`** (`j < a`, so `β_a < β_j`).

`(Q·Q^{β_a} − Q^{β_j})/(Q^{β_a} − Q^{β_j}) = Q · (1 − Q^{β_j−β_a−1})/(1 − Q^{β_j−β_a})`

— the same `P(β')`-over-`P(β)` factor, times **one** `Q`.  Summed over the `a` rows above, those
`Q`s are the `Q^a` that `nPart_addCell` accounts for. -/
theorem qratio_factor_upper (Q : R) (hQ : IsUnit Q) (b c : ℕ) (h : b + 1 ≤ c) :
    (Q * Q ^ b - Q ^ c) * Ring.inverse (Q ^ b - Q ^ c)
      = Q * ((1 - Q ^ (c - b - 1)) * Ring.inverse (1 - Q ^ (c - b))) := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
  rw [show b + 1 + d - b - 1 = d by omega, show b + 1 + d - b = d + 1 by omega,
    show Q * Q ^ b - Q ^ (b + 1 + d) = Q ^ b * (Q * (1 - Q ^ d)) by ring,
    show Q ^ b - Q ^ (b + 1 + d) = Q ^ b * (1 - Q ^ (d + 1)) by ring,
    mul_mul_inverse_mul_left (hQ.pow b), mul_assoc]

end QOU.SchurWeyl
