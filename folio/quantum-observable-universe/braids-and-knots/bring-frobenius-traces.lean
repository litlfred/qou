import QOU.Transcendental.BringsSurface.BringHasseLocalZeta

/-!
# `prop:bring-frobenius-traces` — the three parts in one statement

The proposition makes three claims about `E : y² + xy + y = x³ − x − 2`
(Cremona 50a1) at the ten good primes `7 ≤ p ≤ 41`:

1. the projective point counts give the listed `a_p = p + 1 − #E(𝔽_p)`
   (`ec50a1Trace_table`, a kernel-checked count over `{0, …, p − 1}²`);
2. `a_p² < 4p` at each listed prime (`bring_hasse_table`);
3. the polynomial `(X² − a_p X + p)⁴`, the reversed form of
   `(1 − a_p T + p T²)⁴`, has its eight roots in reciprocal pairs
   `α ↦ p/α` and of modulus `p^{1/2}` (`hasseLocalZeta_charPoly`,
   the `IsWeilZeta` instance, `hasseLocalZeta_norm`).

`bring_frobenius_traces` bundles them, feeding the inequality of part 2 into
part 3.  The Jacobian isogeny `J(ℬ) ~ E⁴`, which makes this polynomial the local
zeta numerator of Bring's curve, is cited, not formalised.
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate

/-- **`prop:bring-frobenius-traces`.** Point counts, the strict Hasse inequality,
and the reciprocal-pair, modulus-`p^{1/2}` roots of `(X² − a_p X + p)⁴`, at every
listed prime. -/
theorem bring_frobenius_traces :
    (∀ x ∈ bringFrobeniusTraces, ec50a1Trace x.1.toNat = x.2) ∧
    (∀ x ∈ bringFrobeniusTraces, 0 < x.1 ∧ x.2 ^ 2 < 4 * x.1) ∧
    (∀ x (hx : x ∈ bringFrobeniusTraces),
      (hasseLocalZeta x.1 x.2 (bring_hasse_table x hx).1
          (le_of_lt (bring_hasse_table x hx).2)).charPoly
        = (Polynomial.X ^ 2 - Polynomial.C (x.2 : ℂ) * Polynomial.X
            + Polynomial.C (x.1 : ℂ)) ^ 4 ∧
      IsWeilZeta (hasseLocalZeta x.1 x.2 (bring_hasse_table x hx).1
          (le_of_lt (bring_hasse_table x hx).2)) ∧
      ∀ i : Fin 8, ‖(hasseLocalZeta x.1 x.2 (bring_hasse_table x hx).1
          (le_of_lt (bring_hasse_table x hx).2)).eigenvalues i‖
        = (x.1 : ℝ) ^ (1 / 2 : ℝ)) :=
  ⟨ec50a1Trace_table, bring_hasse_table, fun _ _ =>
    ⟨hasseLocalZeta_charPoly _ _ _ _, inferInstance, hasseLocalZeta_norm _ _ _ _⟩⟩

end QOU.AlgebraicSubstrate
