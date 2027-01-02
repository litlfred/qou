/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.SinhLeMulCosh

/-!
# `cosh_mul_le_one`

Part of the proof of Johansson's Lemma 3.9: sinh on the ray of angle π/3. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `cosh_mul_le_one`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry



/-- `cosh a · (1 − a²/2)` decreases on `a ≥ 0`, because `sinh a ≤ a cosh a`. -/
theorem cosh_mul_le_one {a : ℝ} (ha : 0 ≤ a) : Real.cosh a * (1 - a ^ 2 / 2) ≤ 1 := by
  have hd : ∀ x : ℝ, HasDerivAt (fun x => Real.cosh x * (1 - x ^ 2 / 2))
      (Real.sinh x * (1 - x ^ 2 / 2) - Real.cosh x * x) x := fun x => by
    have h := (Real.hasDerivAt_cosh x).fun_mul ((((hasDerivAt_id x).fun_pow 2).div_const 2).const_sub 1)
    convert h using 1 <;> simp only [id, Pi.pow_apply]
    ring
  have h := antitoneOn_of_deriv_nonpos (convex_Ici 0)
    (fun x _ => (hd x).continuousAt.continuousWithinAt)
    (fun x _ => (hd x).differentiableAt.differentiableWithinAt) (fun x hx => by
      rw [interior_Ici] at hx
      have hx0 : (0 : ℝ) < x := hx
      rw [(hd x).deriv]
      have h1 := sinh_le_mul_cosh hx0.le
      have h2 : 0 ≤ Real.sinh x := Real.sinh_nonneg_iff.2 hx0.le
      nlinarith [mul_nonneg h2 (sq_nonneg x)]) (Set.mem_Ici.2 le_rfl) (Set.mem_Ici.2 ha) ha
  simpa using h

end MathlibExt.BesselAiry
