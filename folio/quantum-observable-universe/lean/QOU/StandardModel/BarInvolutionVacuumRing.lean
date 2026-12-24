import QOU.StandardModel.VacuumRingDescent

/-!
# What the bar involution fixes, over the vacuum ring

Setting of `QOU.StandardModel.VacuumRingDescent`: `k` a commutative ring (the vacuum ring),
`δ ∈ k`, `K` a commutative `k`-algebra, `q, q' ∈ K` with `q q' = 1` and `q + q' = δ`. The bar
involution exchanges `q` and `q' = q⁻¹` and fixes `δ`.

* `bar_fixed_coeff` — if `a + b q` (with `a, b ∈ k`) equals its bar image `a + b q'`, then
  `b (δ² − 4)` maps to `0` in `K`. So when `δ² − 4` is a non-zero-divisor in `k` and `k → K` is
  injective, the bar-fixed elements of `k ⊕ k q` are exactly `k`: a bar-invariant readout
  depends on `δ` only.
* `bar_symmetric_power` — `qⁿ + q⁻ⁿ` is the image of `s_n(δ) ∈ k`
  (`VacuumRingDescent.pow_add_pow_eq`).

No division, no field.

-- Ref: [leitner2026] particles-defined/bar-involution-geometric-kac-sunada
-/

namespace QOU.BarInvolutionVacuumRing

open QOU.StandardModel.VacuumRingDescent

variable {k K : Type*} [CommRing k] [CommRing K] [Algebra k K] {δ : k} {q q' : K}

/-- A bar-fixed element `a + b q` has `b (δ² − 4) = 0` in `K`. -/
theorem bar_fixed_coeff (hq : q * q' = 1) (hδ : q + q' = algebraMap k K δ) (a b : k)
    (hfix : algebraMap k K a + algebraMap k K b * q = algebraMap k K a + algebraMap k K b * q') :
    algebraMap k K (b * (δ ^ 2 - 4)) = 0 := by
  have h1 : algebraMap k K b * (q - q') = 0 := by linear_combination hfix
  have h2 : algebraMap k K b * (q - q') ^ 2 = 0 := by
    linear_combination (q - q') * h1
  rw [h_sq_eq hq hδ] at h2
  rw [map_mul]
  exact h2

/-- `qⁿ + q⁻ⁿ` lies in the image of `k`. -/
theorem bar_symmetric_power (hq : q * q' = 1) (hδ : q + q' = algebraMap k K δ) (n : ℕ) :
    q ^ n + q' ^ n = algebraMap k K (chebS δ n) :=
  pow_add_pow_eq hq hδ n

end QOU.BarInvolutionVacuumRing
