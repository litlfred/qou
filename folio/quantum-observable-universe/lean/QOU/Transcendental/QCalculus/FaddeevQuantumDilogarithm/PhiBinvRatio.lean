import QOU.Transcendental.QCalculus.FaddeevQuantumDilogarithm.PhiBZero

/-!
# `FaddeevQuantumDilogarithm`, step 2 of 4: `phi_binv_ratio`

Split from `QOU.Transcendental.QCalculus.FaddeevQuantumDilogarithm` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FaddeevQuantumDilogarithm.lean`.

Archimedean step: T3 phi_binv_ratio
-/

namespace QOU.MathlibExt.FaddeevQuantumDilogarithm

open Complex

variable {b : ℂ} {Φ : ℂ → ℂ}
/-- **Ratio form of the `1/b`-shift** (the modular-dual companion of
`phi_b_ratio`), valid off the dual pole lattice.

**Removed lemma note (2026-07-11).** The earlier `phi_binv_zero` — "wherever
`e^{2πz/b} = −1`, `Φ(z − i/(2b)) = 0`" — was derived from the *unguarded*
`shift_binv` and states a **false** property of the intended `Φ_b`: at those
points the true `Φ_b(z − i/(2b))` is finite and non-zero, and the singular
behavior is a **pole** of `Φ_b` at `z + i/(2b)` (dual lattice), not a zero at
`z − i/(2b)`.  Measured at the substrate anchor: `|Φ_b(z − i/(2b))| ≈ 1.11e−6`
with the `k = 0` dual product factor at `z + i/(2b)` vanishing (see the class
docstring).  The asymmetry with `phi_b_zero` is structural: zeros of `Φ_b`
come from the compact (numerator) half, poles from the dual (denominator)
half; only the zero side is expressible for total functions. -/
theorem phi_binv_ratio [h : FaddeevPhi b Φ] (z : ℂ)
    (hpre : 1 + Complex.exp (2 * (Real.pi : ℂ) * z / b) ≠ 0)
    (hne : Φ (z + I / (2 * b)) ≠ 0) :
    Φ (z - I / (2 * b)) / Φ (z + I / (2 * b))
      = 1 + Complex.exp (2 * (Real.pi : ℂ) * z / b) := by
  rw [h.shift_binv z hpre, mul_div_assoc, div_self hne, mul_one]

end QOU.MathlibExt.FaddeevQuantumDilogarithm
