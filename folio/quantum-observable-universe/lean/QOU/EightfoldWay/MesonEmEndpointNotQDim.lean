/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.StandardModel.AlphaEmParabolicCosetDim

/-!
# The meson EM endpoint `1 + ℏ_q` is not a ratio of quantum dimensions

The kaon/pion row carries the EM addend `(α/π)·(1 + log(1 + ℏ_q))`, `ℏ_q = 1 − q⁻¹`, whose
UV endpoint `1 + ℏ_q = 2 − q⁻¹` is a selected premise (bean `qou-mkem`). One way to derive a
logarithm in this corpus is as `log` of a ratio of quantum dimensions, since mass is valued in
the ring and `log` enters only at comparison. This file closes that route.

`endpoint_ne_monomial_qdim_ratio` : in any strictly ordered commutative ring with a positive
unit `q` satisfying `q⁻¹ = 2`, for all lists of positive integers `ns`, `ds` and all `a b : ℕ`,

  `(2 − q⁻¹) · ∏_{d ∈ ds} [d]_q ≠ q^a (q⁻¹)^b · ∏_{n ∈ ns} [n]_q`.

The left side is `0` and the right side is positive. So no identity in `q` writes `1 + ℏ_q`
as a monomial times a ratio of products of balanced quantum integers: the root `q = 1/2` of
`2q − 1` is not a root of unity, and every `[n]_q` has only roots of unity as roots.
`endpoint_ne_monomial_qdim_ratio_rat` is the case `R = ℚ`, `q = 1/2`.

## Scope

Scope (a). Excluded: reading `1 + ℏ_q` as `q^k · (∏[n]_q)/(∏[d]_q)`, i.e. as a ratio of
`U_q(sl₂)` quantum dimensions. **Not excluded:** `1 + ℏ_q` as a value of another object (a
series, a cut, a non-`sl₂` character), and readings of the scale `α/π`. The label stays
Selected. No measured value appears.

-- Ref: [leitner2026] prop:meson-qcg-fusion-identity
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.MesonEmEndpointNotQDim

open QOU.StandardModel.AlphaEmParabolicCosetDim

/-- **No quantum-dimension ratio equals the endpoint `2 − q⁻¹`.** -/
theorem endpoint_ne_monomial_qdim_ratio {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {q : Rˣ} (hq : (0 : R) < q) (hhalf : ((q⁻¹ : Rˣ) : R) = 2)
    (ns ds : List ℕ) (hns : ∀ n ∈ ns, 0 < n) (a b : ℕ) :
    (2 - ((q⁻¹ : Rˣ) : R)) * (ds.map (qIntU q)).prod ≠
      (q : R) ^ a * ((q⁻¹ : Rˣ) : R) ^ b * (ns.map (qIntU q)).prod := by
  have hqi : (0 : R) < ((q⁻¹ : Rˣ) : R) := by rw [hhalf]; norm_num
  have hprod : ∀ l : List ℕ, (∀ n ∈ l, 0 < n) → (0 : R) < (l.map (qIntU q)).prod := by
    intro l
    induction l with
    | nil => intro _; simp
    | cons x t ih =>
      intro hl
      rw [List.map_cons, List.prod_cons]
      exact mul_pos (qIntU_pos_ordered hq (hl x (by simp)))
        (ih fun n hn => hl n (by simp [hn]))
  have hpos : (0 : R) < (q : R) ^ a * ((q⁻¹ : Rˣ) : R) ^ b * (ns.map (qIntU q)).prod := by
    have := hprod ns hns
    positivity
  intro h
  rw [hhalf, sub_self, zero_mul] at h
  rw [hhalf] at hpos
  rw [← h] at hpos
  exact lt_irrefl _ hpos

/-- The concrete case `R = ℚ`, `q = 1/2`. -/
theorem endpoint_ne_monomial_qdim_ratio_rat (ns ds : List ℕ) (hns : ∀ n ∈ ns, 0 < n)
    (a b : ℕ) :
    let q : ℚˣ := Units.mk0 (1 / 2) (by norm_num)
    (2 - ((q⁻¹ : ℚˣ) : ℚ)) * (ds.map (qIntU q)).prod ≠
      (q : ℚ) ^ a * ((q⁻¹ : ℚˣ) : ℚ) ^ b * (ns.map (qIntU q)).prod := by
  intro q
  refine endpoint_ne_monomial_qdim_ratio (q := q) (by simp [q]) ?_ ns ds hns a b
  simp [q]

end QOU.EightfoldWay.MesonEmEndpointNotQDim
