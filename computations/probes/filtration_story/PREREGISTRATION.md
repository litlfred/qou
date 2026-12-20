# Preregistration: filtration-story probe (2026-12-17)

Owner, 2026-12-17: "work filtration story. keep chipping away"; the idea: "we may have
disconnected graphs that come together at higher filtration."

**Disclosure.** Tests T1–T4 below were first run as scratch arithmetic in the session (not in the
repository) before this file was written, so their "expected" entries are observations, not
predictions. Tests T5–T9 had not been run when this file was committed.

## Fixed inputs

- Three-strand braid words in `σ₀^{±1}, σ₁^{±1}`, freely reduced, length `L ≤ 6` (census of
  1,457 words, PR #15372/#15383), and zero-linking pure words up to `L = 10`.
- Hecke algebra `H_n` over `ℤ[h]`, `T² = 1 + hT` (`h = q − q⁻¹`), basis `T_w`; Ocneanu trace over
  `ℤ[h, z]` (`tr 1 = 1`, `tr T_i = z`). No floating point; `sympy` integers/rationals only.
- For T6 only: `q₀` and the CODATA 2022 ratio `m_p/m_e`, at 50 digits with `mpmath`.

## Tests, expected outcome, and what refutes it

| # | Statement | Expected | Refuted by |
|---|---|---|---|
| T1 | `β_Bor − 1` has `h`-valuation exactly 2, degree-2 symbol `±(T₀T₁ − T₁T₀)` | observed | any other valuation or symbol |
| T2 | `tr β_Bor = 1 + h⁴(z² − hz − 1)` for every `z` | observed | any other polynomial |
| T3 | Component counts of the crossing graph and the linking graph on pure words by length; first zero-linking non-trivial pure word at `L = 6` | observed: `b₀` = 3 (L=0), 2 (L=2), 1 (L=4); 4 Brunnian + 12 trivial at L=6 | different counts |
| T4 | Canonical (Seifert) genus `2g = 2b₀ + L − n − μ`; claim under test "L = 6 is the first jump to genus ≥ 1" | observed: false for all 3-braids (genus 1 at L = 3, 4), true for pure words with connected crossing graph | — |
| T5 | A four-strand Brunnian braid `[[σ₁²,σ₂²],σ₃²]` has `β − 1` of `h`-valuation exactly 3 in `H₄` | valuation 3 (Stanford: Brunnian ⊂ Γ₃P₄) | valuation < 3 refutes the general-`n` statement; > 3 is recorded |
| T6 | Replacing the constant `−12` in `m_p/m_e = 2μF_Bor(q₀) − 12` by a `q₀`-evaluated background (`−2c_sign(q₀)`, `−2F_Bor(q₀)`) misses by > 100 ppm | falsified backgrounds | a `q`-dependent background within 1 ppm |
| T7 | Degree-1 symbol of every pure word (`L ≤ 8`) is `Σ lk_ij · t_ij` | holds | any pure word violating it |
| T8 | For zero-linking pure words up to `L = 10`: symbol `m(T₀T₁ − T₁T₀)`, `m` given by the three-term Gauss-diagram count, and `tr − 1 = m²(z² − 1)h⁴ + O(h⁵)` | holds | any word violating it |
| T9 | `TL₂ ⊗ TL₃ ⊂ TL₅`: number of arcs crossing the wall between positions 2 and 3 is even, sub-additive under products; level 0 has `C₂·C₃ = 10` of the 42 diagrams; first merging level is 2 | holds | odd level, super-additive product, or level-0 count ≠ 10 |

Negative results are reported with their scope: (a) what the test rules out, (b) what it does not.

## Literature

- J. Milnor, *Link groups*, Ann. of Math. 59 (1954): `μ̄(123)` of the Borromean rings.
- T. Stanford, *Brunnian braids and some of their generalizations* (1999): an `n`-strand Brunnian
  braid lies in the `(n−1)`-st lower central series term of the pure braid group.
- T. Kohno, *Série de Poincaré–Koszul associée aux groupes de tresses pures*, Invent. Math. 82
  (1985): lower central series of `P_n` and the augmentation filtration of `ℤP_n`.
- N. Habegger, X.-S. Lin, *The classification of links up to link-homotopy*, JAMS 3 (1990).
- M. Polyak, *On Milnor's triple linking number*, C. R. Acad. Sci. 325 (1997): Gauss-diagram formula.
- V. Jones, *Hecke algebra representations of braid groups and link polynomials*, Ann. of Math. 126 (1987).
- J. Stallings, *Constructions of fibred knots and links* (1978): homogeneous braids, Seifert genus.
- J. Graham, G. Lehrer, *Cellular algebras*, Invent. Math. 123 (1996).
