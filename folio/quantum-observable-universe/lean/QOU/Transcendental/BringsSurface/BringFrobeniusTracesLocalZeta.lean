import QOU.Transcendental.BringsSurface.BringHasseLocalZeta

/-!
# `prop:bring-frobenius-traces`, bundled: the local factors of Bring's curve at `7 ≤ p ≤ 41`

Split from `BringHasseLocalZeta.lean` so that each module carries one archimedean statement
(per-theorem strangler, `qou-lean-rules` §7e). The integer content (the point counts give the
traces `a_p`, and `a_p² < 4p`) is algebraic and lives in `QOU.BringsSurface.BringFrobeniusTraces`;
the local zeta datum `hasseLocalZeta` and its algebra are in `BringHasseLocalZeta.lean`. The one
statement here gathers them at the ten listed pairs; it is archimedean because it asserts that the
Frobenius root is non-real and that every eigenvalue has modulus `p^{1/2}`, which need the real
place.
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate

/-- **The proposition `prop:bring-frobenius-traces`, bundled.** At each of the ten listed pairs
`(p, a_p)`: the projective point count of 50a1 gives `a_p`; the strict Hasse inequality
`a_p² < 4p` holds; the local factor with eigenvalues `α, ᾱ` (four times each), the one the cited
isogeny `J(ℬ) ~ E⁴` and Weil rationality assign to Bring's curve, has characteristic polynomial
`(X² − a_p X + p)⁴` (the reversed form of `(1 − a_pT + pT²)⁴`); its roots are a non-real conjugate
pair; and every one of them has modulus `p^{1/2}`.

The roots are non-real because the imaginary part of `α` is `√(4p − a_p²)/2` (`hasseRoot_im`),
and the strict inequality `a_p² < 4p` makes the radicand, hence the square root, positive. -/
theorem bring_frobenius_traces :
    ∀ x ∈ bringFrobeniusTraces,
      ec50a1Trace x.1.toNat = x.2 ∧ x.2 ^ 2 < 4 * x.1 ∧
      ∃ (hp : 0 < x.1) (h : x.2 ^ 2 ≤ 4 * x.1),
        (hasseLocalZeta x.1 x.2 hp h).charPoly
            = (Polynomial.X ^ 2 - Polynomial.C (x.2 : ℂ) * Polynomial.X
                + Polynomial.C (x.1 : ℂ)) ^ 4 ∧
        (hasseRoot x.1 x.2).im ≠ 0 ∧
        ∀ i : Fin 8, ‖(hasseLocalZeta x.1 x.2 hp h).eigenvalues i‖ = (x.1 : ℝ) ^ (1 / 2 : ℝ) := by
  intro x hx
  obtain ⟨hp, hlt⟩ := bring_hasse_table x hx
  have him : (hasseRoot x.1 x.2).im ≠ 0 := by
    rw [hasseRoot_im]
    have h' : (0 : ℝ) < 4 * (x.1 : ℝ) - (x.2 : ℝ) ^ 2 := by
      have : ((x.2 ^ 2 : ℤ) : ℝ) < ((4 * x.1 : ℤ) : ℝ) := by exact_mod_cast hlt
      push_cast at this; linarith
    exact div_ne_zero (Real.sqrt_pos.mpr h').ne' two_ne_zero
  exact ⟨ec50a1Trace_table x hx, hlt, hp, hlt.le, hasseLocalZeta_charPoly _ _ hp hlt.le,
    him, hasseLocalZeta_norm _ _ hp hlt.le⟩

end QOU.AlgebraicSubstrate
