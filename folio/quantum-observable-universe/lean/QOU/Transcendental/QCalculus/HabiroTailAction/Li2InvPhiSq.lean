import QOU.Transcendental.QCalculus.HabiroTailAction.LogInvPhi

/-!
# `HabiroTailAction`, step 10 of 12: `li2_inv_phi_sq`

Split from `QOU.Transcendental.QCalculus.HabiroTailAction` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HabiroTailAction.lean`.

Archimedean step: T1 li2_inv_phi_sq
-/

namespace QOU.QBeta.HabiroTailAction
open Real

/-! ## Bar-evenness (sorry-free, pure algebra)

`habiroFactor` and `habiroFactor_bar_even` now live in
`QCalculus.HabiroTailFactor` over any commutative ring with `q : Rˣ`; at a
real `q ≠ 0` they instantiate with `R := ℝ`, `q := Units.mk0 q hq`. -/

/-! ## Classical dilogarithm functional equations -/

/-- The three standard real-dilogarithm functional equations, packaged as a
    class (Lewin; Zagier, *The dilogarithm function* Ch. I §2; recalled in
    [hakimoglu-brown2025] §1.1). They are proved, not assumed: the instance is
    `classicalDilog` in `ClassicalDilogInstance.lean`.  `Li2` is the real dilogarithm on `(-∞, 1]`;
    each field is stated only on the domain where the classical identity holds
    (every argument in `(-∞, 1]` and every logarithm taken of a positive number),
    and is used only at the golden point `x = φ⁻¹ ∈ (0, 1)`. -/
class ClassicalDilog where
  /-- The real dilogarithm. -/
  Li2 : ℝ → ℝ
  /-- **Euler reflection** (`0 < x < 1`): `Li₂(x) + Li₂(1-x) = π²/6 − ln x · ln(1-x)`. -/
  reflection : ∀ x, 0 < x → x < 1 →
    Li2 x + Li2 (1 - x) = π ^ 2 / 6 - Real.log x * Real.log (1 - x)
  /-- **Duplication** (`-1 < x < 1`): `Li₂(x) + Li₂(-x) = ½ Li₂(x²)`. -/
  duplication : ∀ x, -1 < x → x < 1 → Li2 x + Li2 (-x) = Li2 (x ^ 2) / 2
  /-- **Landen** (`-1 < x`): `Li₂(-x) = − Li₂(x/(1+x)) − ½ ln²(1+x)`. -/
  landen : ∀ x, -1 < x → Li2 (-x) = - Li2 (x / (1 + x)) - (Real.log (1 + x)) ^ 2 / 2

/-- **Classically intricate value — DERIVED, not axiomatized.**

    `Li₂(φ⁻²) = π²/15 − ln²φ`, obtained from the three functional equations
    at `x = ψ = φ⁻¹` by linear elimination, using
    `1 − ψ = ψ²`, `1 + ψ = φ`, `ψ/(1+ψ) = ψ²`, `log ψ = − log φ`, and
    `log(ψ²) = 2 log ψ`.

    Derivation (with `a = Li₂ ψ`, `b = Li₂ ψ²`, `c = Li₂(−ψ)`):
    * reflection: `a + b = π²/6 − 2 ln²φ`
    * duplication: `a + c = b/2`
    * landen: `c = −b − ½ ln²φ`
    ⇒ `a = (3/2) b + ½ ln²φ` ⇒ `(5/2) b = π²/6 − (5/2) ln²φ`
    ⇒ `b = π²/15 − ln²φ`. -/
theorem li2_inv_phi_sq [d : ClassicalDilog] :
    d.Li2 ((phi⁻¹) ^ 2) = π ^ 2 / 15 - (Real.log phi) ^ 2 := by
  have hlog : Real.log (phi⁻¹) = - Real.log phi := log_inv_phi
  -- the golden point `ψ = φ⁻¹` lies in `(0, 1)`, inside every identity's domain
  have hphi1 : 1 < phi := by nlinarith [phi_sq, phi_pos]
  have hψ0 : 0 < phi⁻¹ := inv_pos.mpr phi_pos
  have hψ1 : phi⁻¹ < 1 := inv_lt_one_of_one_lt₀ hphi1
  have hψm : (-1 : ℝ) < phi⁻¹ := by linarith
  -- reflection at x = ψ:  Li2 ψ + Li2 ψ² = π²/6 − log ψ · log ψ²
  have hR := d.reflection (phi⁻¹) hψ0 hψ1
  rw [one_sub_inv] at hR
  -- log(ψ²) = 2 log ψ = −2 log φ
  have hlog2 : Real.log ((phi⁻¹) ^ 2) = 2 * Real.log (phi⁻¹) := by
    rw [Real.log_pow]; push_cast; ring
  rw [hlog2, hlog] at hR
  -- hR : Li2 ψ + Li2 ψ² = π²/6 − (−log φ)·(2·(−log φ)) = π²/6 − 2 log²φ
  -- duplication at x = ψ:  Li2 ψ + Li2(−ψ) = Li2 ψ² / 2
  have hC := d.duplication (phi⁻¹) hψm hψ1
  -- landen at x = ψ:  Li2(−ψ) = − Li2(ψ/(1+ψ)) − ½ log²(1+ψ)
  have hL := d.landen (phi⁻¹) hψm
  rw [inv_div_one_add, one_add_inv] at hL
  -- eliminate.  Set a,b,c and solve linearly.
  set a := d.Li2 (phi⁻¹)
  set b := d.Li2 ((phi⁻¹) ^ 2)
  set c := d.Li2 (-phi⁻¹)
  -- hR : a + b = π²/6 − (−log φ)*(2*(−log φ))
  -- hC : a + c = b/2
  -- hL : c = −b − (log φ)²/2
  nlinarith [hR, hC, hL, sq_nonneg (Real.log phi)]

end QOU.QBeta.HabiroTailAction
