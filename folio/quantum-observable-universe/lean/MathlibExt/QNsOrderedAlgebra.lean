/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Ordered-ring inequalities behind the `q`-Navier–Stokes Part A paths

Over any strictly ordered commutative ring, with no field and no division:

* `initial_level_stable`: if `(q₀ − 1)² Ω ≤ L` with `Ω ≥ 0`, the same holds for every `1 ≤ q ≤ q₀`;
* `sub_inv_pos`: for a unit `q > 1` with inverse `qi`, `0 < q − qi`;
* `helicity_enstrophy_floor`: on a finite set of modes with signs `s_k² = 1`,
  `(Σ s_k w_k a_k²)² ≤ (Σ a_k²)(Σ w_k² a_k²)` (Cauchy–Schwarz), so helicity bounds the enstrophy from
  below.

The physical reading is in `QOU.Transcendental.FluidDynamics.q_ns_part_a_paths`.
-/

set_option autoImplicit false

namespace MathlibExt.QNsOrderedAlgebra

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- If `(q₀ − 1)² Ω ≤ L`, `Ω ≥ 0` and `1 ≤ q ≤ q₀`, then `(q − 1)² Ω ≤ L`. -/
theorem initial_level_stable {Ωs₀ L q q₀ : K} (hΩ : 0 ≤ Ωs₀) (hq : 1 ≤ q)
    (hqq₀ : q ≤ q₀) (h : (q₀ - 1) ^ 2 * Ωs₀ ≤ L) :
    (q - 1) ^ 2 * Ωs₀ ≤ L := by
  have h1 : 0 ≤ q - 1 := sub_nonneg.mpr hq
  have h2 : (q - 1) ^ 2 ≤ (q₀ - 1) ^ 2 := by
    apply pow_le_pow_left₀ h1; linarith
  exact le_trans (mul_le_mul_of_nonneg_right h2 hΩ) h

/-- For a unit `q > 1` with inverse `qi`, `q − qi > 0`. -/
theorem sub_inv_pos {q qi : K} (h : q * qi = 1) (hq : 1 < q) : 0 < q - qi := by
  have hq0 : 0 < q := lt_trans one_pos hq
  have hqi : qi < 1 := by
    by_contra hn
    push_neg at hn
    nlinarith [mul_le_mul_of_nonneg_left hn hq0.le]
  linarith

/-- **Helicity gives a floor, not a ceiling** (Cauchy–Schwarz on modal sums). -/
theorem helicity_enstrophy_floor {ι : Type*} (S : Finset ι) (a w s : ι → K)
    (hs : ∀ i ∈ S, s i ^ 2 = 1) :
    (∑ i ∈ S, s i * w i * a i ^ 2) ^ 2
      ≤ (∑ i ∈ S, a i ^ 2) * (∑ i ∈ S, w i ^ 2 * a i ^ 2) := by
  have hcs := Finset.sum_mul_sq_le_sq_mul_sq S a (fun i => s i * w i * a i)
  have h1 : ∑ i ∈ S, a i * (s i * w i * a i) = ∑ i ∈ S, s i * w i * a i ^ 2 :=
    Finset.sum_congr rfl (fun i _ => by ring)
  have h2 : ∑ i ∈ S, (s i * w i * a i) ^ 2 = ∑ i ∈ S, w i ^ 2 * a i ^ 2 :=
    Finset.sum_congr rfl (fun i hi => by
      have := hs i hi
      calc (s i * w i * a i) ^ 2 = s i ^ 2 * (w i ^ 2 * a i ^ 2) := by ring
        _ = w i ^ 2 * a i ^ 2 := by rw [this, one_mul])
  rw [h1, h2] at hcs
  exact hcs

end MathlibExt.QNsOrderedAlgebra
