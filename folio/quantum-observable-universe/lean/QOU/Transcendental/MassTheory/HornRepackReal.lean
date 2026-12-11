import QOU.Transcendental.MassTheory.HornRepackReal.IsIntegralVolumeFactor

/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.

The earlier steps of this file are a chain of modules under `HornRepackReal/`, one
archimedean step each (issue #12834).

Archimedean step: T1 isIntegral_area_base
-/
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

Archimedean (`ℝ`); lives under `QOU/Transcendental/`.

-- Ref: [niven1956] I. Niven, *Irrational Numbers*, Cor. 3.12 (via Mathlib `Mathlib.NumberTheory.Niven`).
-/

set_option autoImplicit false

namespace QOU.Transcendental.HornRepackReal

open Real Finset Polynomial Polynomial.Chebyshev

/-- The area base `2 sin(rπ)` is an algebraic integer too (`= 2 cos((1/2 − r)π)`). -/
theorem isIntegral_area_base (r : ℚ) : IsIntegral ℤ (2 * Real.sin (r * π)) := by
  have h := isIntegral_two_mul_cos_rat_mul_pi (1 / 2 - r)
  have e : Real.cos (((1 / 2 - r : ℚ) : ℝ) * π) = Real.sin (r * π) := by
    rw [← Real.cos_pi_div_two_sub]
    congr 1
    push_cast
    ring
  rwa [e] at h

end QOU.Transcendental.HornRepackReal
