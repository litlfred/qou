# Bar-odd release premise for `WeylBalancedFiniteQDilogScale` (bean `qou-c8oh`)

Issue #10846. Lean: `QOU/Nuclear/WeylBalancedReleaseParity.lean` (lean-direct exit 0 with
`-DautoImplicit=false -s 65536`; `#print axioms` = `propext, Classical.choice, Quot.sound`).

## Result: the premise does not follow, and would not select the scale if it did

1. **The premise is a statement about `Λ` alone.** The 9-strand release is `2·Λ·L(q)`
   (`nine_strand_release`). A unit logarithm is bar-odd, `L(q⁻¹) = −L(q)`. So the release is
   bar-odd iff `Λ(q⁻¹) = Λ(q)` (`release_barOdd_iff_scale_barEven`). Nothing in the release
   formula forces it; the corpus does not derive it. Measured 2026-11-15
   (`2026-11-15-one-sided-weak-vertex.md` §4): no `Q_β` functional on record has a definite
   bar parity.
2. **Bar parity does not select `2 sinh(τ/2)`.** With the bar-odd Weyl mode sum `Σ`, every
   bar-odd normaliser `N` gives a bar-even `Λ = 8·N·Σ·m_e` and a bar-odd release
   (`scale_barEven_of_barOdd_normaliser`). `s − s⁻¹`, `s² − s⁻²` and `ln q` are all bar-odd
   (`three_barOdd_normalisers`), and `sinh τ ≠ 2 sinh(τ/2)` at `s > 1`
   (`fullSinh_ne_two_twoSinhHalf`).
3. **What does select it is an extra restriction.** Inside `s^k·(s − s⁻¹)`, only `k = 0` is
   bar-odd (`monomial_barOdd_iff`). The restated carrier `WeylBalancedHermitianScale` has two
   fields, bar-invariance of `Λ` and this monomial form; `scale_eq_of_hermitian` then derives
   `Λ = 8·(s − s⁻¹)·Σ·m_e`. The monomial form is underived; `sinh τ` is bar-odd and outside it.
4. **A Hermitian (unit-circle) argument is blocked.** `Σ` has poles at every root of unity
   (`s^m − s^{−m} = 0`), so `|q| = 1` is a natural boundary; "real on the unit circle ⇒
   bar-even" cannot be stated for this function.

## Diagnostic only (not scored; accuracy is not evidence here)

Proton-pinned `q₀`, mpmath 60 dps, `Q_β = 16·N·Σ·m_e·ln q₀` per bar-odd normaliser `N`:

| normaliser `N` | bar-odd | `Q_β` (MeV) |
|---|---|---|
| `s − s⁻¹` (`2 sinh τ/2`) | yes | 0.7815601 |
| `ln q` | yes | 0.7812057 |
| `(q − q⁻¹)/2` (`sinh τ`) | yes | 0.7826240 |
| `2 tanh(τ/2)` | yes | 0.7804977 |
| `1 − q⁻¹` | no | 0.7418312 |
| `q − 1` | no | 0.8234167 |

The bar-odd premise leaves at least four arms open, spread over 0.18 %.

## Status

Bean `qou-c8oh` stays open: the premise is unproved and, by item 1, equivalent to the
bar-invariance of `Λ`, which is C9-Λ territory. The old class still carries its conclusion as
its field; replacing it with `WeylBalancedHermitianScale` is an owner decision.
