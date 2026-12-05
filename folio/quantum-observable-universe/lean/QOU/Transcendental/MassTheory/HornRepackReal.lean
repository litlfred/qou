/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Chebyshev
import Mathlib.NumberTheory.Niven
import Mathlib.Data.Nat.Factorial.BigOperators
import QOU.Core.HornAlgebraicRepack
import QOU.Transcendental.MassTheory.SlotCoeffBounds

/-!
# The algebraic horn at a root of unity and at real `q`

Real readings of `QOU.Core.HornAlgebraicRepack.prod_sub_inv_pow_eq`
(`∏ (q^j − q^{−j}) = (q − q⁻¹)ᵏ ∏ ⟨j⟩`, `⟨j⟩ = S_{j−1}(q + q⁻¹)`).

* **Root of unity** (`q = e^{ih}`): `∏_{j≤k} 2 sin(jh) = (2 sin h)ᵏ · ∏_{j≤k} S_{j−1}(2 cos h)`
  (`prod_two_sin_eq`). For `h = rπ`, `r ∈ ℚ`, every volume factor `S_{j−1}(2 cos h)` is an
  algebraic integer (`isIntegral_volume_factor`, from Niven's `2 cos(rπ)` integrality), and so is
  the area base `2 sin h = 2 cos(π/2 − h)`.
  So at every finite level `N` both horn pieces of the 4₁ tower term are algebraic integers:
  `π` is not in either of them. It appears only when the area is renormalised to the circle
  constant `2h = 2π/N` (the transcendental split `2 sin x = 2x · sinc x` of `KashaevEndpointSplit`).
* **Real `q = e^s`** (the mass-tower slot): `∏_{j≤k} 2 sinh(js) = (2 sinh s)ᵏ · ∏ S_{j−1}(2 cosh s)`
  (`prod_two_sinh_eq`); `2 sinh s = q − q⁻¹ = h`, `2 cosh s = q + q⁻¹ = δ`.

The volume per level in the `h`-variable: `log(sin(jh)/(j sin h)) = Σ_{n≥1} cₙ (j^{2n} − 1) h^{2n}`
with `cₙ = −ζ(2n)/(n π^{2n}) ∈ ℚ` (`−1/6, −1/180, −1/2835, …`) — rational at every order
(classical; checked numerically in the audit, not formalised here).

Archimedean step: T2 QOU.Transcendental.HornRepackReal.prod_two_sin_eq

Archimedean (`ℝ`); lives under `QOU/Transcendental/`.

-- Ref: [niven1956] I. Niven, *Irrational Numbers*, Cor. 3.12 (via Mathlib `Mathlib.NumberTheory.Niven`).
-/

set_option autoImplicit false

namespace QOU.Transcendental.HornRepackReal

open Real Finset Polynomial Polynomial.Chebyshev

/-- **Algebraic horn, circle reading.** `∏_{j=1}^{k} 2 sin(jh) = (2 sin h)ᵏ ∏_{j=1}^{k} S_{j−1}(2 cos h)`. -/
theorem prod_two_sin_eq (h : ℝ) (k : ℕ) :
    ∏ i ∈ range k, (2 * Real.sin ((i + 1 : ℕ) * h)) =
      (2 * Real.sin h) ^ k * ∏ i ∈ range k, (S ℝ (i : ℤ)).eval (2 * Real.cos h) := by
  have hc : (2 * Real.sin h) ^ k = ∏ _i ∈ range k, (2 * Real.sin h) := by simp
  rw [hc, ← prod_mul_distrib]
  refine prod_congr rfl fun i _ => ?_
  have := S_two_mul_real_cos h (i : ℤ)
  push_cast at this ⊢
  rw [← this]
  ring

/-- **Algebraic horn, hyperbolic reading.**
`∏_{j=1}^{k} 2 sinh(js) = (2 sinh s)ᵏ ∏_{j=1}^{k} S_{j−1}(2 cosh s)`. -/
theorem prod_two_sinh_eq (s : ℝ) (k : ℕ) :
    ∏ i ∈ range k, (2 * Real.sinh ((i + 1 : ℕ) * s)) =
      (2 * Real.sinh s) ^ k * ∏ i ∈ range k, (S ℝ (i : ℤ)).eval (2 * Real.cosh s) := by
  have hc : (2 * Real.sinh s) ^ k = ∏ _i ∈ range k, (2 * Real.sinh s) := by simp
  rw [hc, ← prod_mul_distrib]
  refine prod_congr rfl fun i _ => ?_
  have := S_two_mul_real_cosh s (i : ℤ)
  push_cast at this ⊢
  rw [← this]
  ring

/-- `S_n(x)` is an algebraic integer whenever `x` is: `S` has integer coefficients. -/
theorem isIntegral_S_eval {x : ℝ} (hx : IsIntegral ℤ x) (n : ℤ) :
    IsIntegral ℤ ((S ℝ n).eval x) := by
  rw [← map_S (Int.castRingHom ℝ), eval_map]
  have : eval₂ (Int.castRingHom ℝ) x (S ℤ n) = aeval x (S ℤ n) := rfl
  rw [this]
  exact adjoin_le_integralClosure hx (Polynomial.aeval_mem_adjoin_singleton ℤ x)

/-- **The volume is packed by algebraic integers.** At `h = rπ`, `r ∈ ℚ`, every volume factor
`S_{j−1}(2 cos h) = sin(jh)/sin h` is an algebraic integer. -/
theorem isIntegral_volume_factor (r : ℚ) (n : ℤ) :
    IsIntegral ℤ ((S ℝ n).eval (2 * Real.cos (r * π))) :=
  isIntegral_S_eval (isIntegral_two_mul_cos_rat_mul_pi r) n

/-- The area base `2 sin(rπ)` is an algebraic integer too (`= 2 cos((1/2 − r)π)`). -/
theorem isIntegral_area_base (r : ℚ) : IsIntegral ℤ (2 * Real.sin (r * π)) := by
  have h := isIntegral_two_mul_cos_rat_mul_pi (1 / 2 - r)
  have e : Real.cos (((1 / 2 - r : ℚ) : ℝ) * π) = Real.sin (r * π) := by
    rw [← Real.cos_pi_div_two_sub]
    congr 1
    push_cast
    ring
  rwa [e] at h

/-- **Classical limit of the volume.** At `δ = 2` (`h → 0`, `s → 0`) the volume is `k!`. -/
theorem volume_classical (k : ℕ) :
    ∏ i ∈ range k, (S ℝ (i : ℤ)).eval 2 = (k.factorial : ℝ) :=
  QOU.Core.HornAlgebraicRepack.volume_at_classical k

/-! ### Quotient forms (moved from `QOU.Core.HornAlgebraicRepack`: they divide) -/

section Quotient

open QOU.Core.HornAlgebraicRepack

/-- **Area × volume in a `ℚ`-algebra.** `∏ (q^j − q'^j) = ((q − q')ᵏ k!) · ∏ (⟨j⟩ / j)`;
the volume factor is `1` at `δ = 2`. -/
theorem prod_sub_inv_pow_eq_area_mul_volume {K : Type*} [Field K] [CharZero K]
    (q q' : K) (hq : q * q' = 1) (k : ℕ) :
    ∏ i ∈ range k, (q ^ (i + 1) - q' ^ (i + 1)) =
      ((q - q') ^ k * (k.factorial : K)) * ∏ i ∈ range k, (qsym q q' i / ((i + 1 : ℕ) : K)) := by
  rw [QOU.Core.HornAlgebraicRepack.prod_sub_inv_pow_eq q q' hq, prod_div_distrib, ← Nat.cast_prod,
    prod_range_add_one_eq_factorial]
  have : (k.factorial : K) ≠ 0 := by exact_mod_cast Nat.factorial_ne_zero k
  field_simp

/-- **Slot coefficient = area × volume.** In a field, with `p = q⁻¹`, `h = q − p`:
`e_n = p^{n²} / (p²;p²)_n = p^{n² − Σ_{j≤n} j} / (hⁿ ∏_{j≤n} ⟨j⟩)`. -/
theorem slotCoeff_eq_area_volume {K : Type*} [Field K] (q p : K) (hq : q * p = 1) (n : ℕ) :
    QOU.Core.QPochhammerHornSplit.slotCoeff p n =
      p ^ (n ^ 2) / (p ^ (∑ i ∈ range n, (i + 1)) * ((q - p) ^ n * ∏ i ∈ range n, qsym q p i)) := by
  unfold QOU.Core.QPochhammerHornSplit.slotCoeff
  rw [QOU.Core.HornAlgebraicRepack.qPochSelf_sq_eq q p hq]

end Quotient

end QOU.Transcendental.HornRepackReal
