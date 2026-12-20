# Proton law: the 4₁ Habiro data at q = 1 give no 12 (plan item C)

Preregistration: `computations/probes/proton_habiro_q1/PREREGISTRATION.md` (2c401c5cf, before the first run).
Probe: `probe.py` (exact sympy); result: `result.json`. 12 declared trials.

## Literature first
Garoufalidis–Scholze–Wheeler–Zagier, *The Habiro ring of a number field*, arXiv 2412.04241, §1.2 eqs (1)–(2), for the
4₁ series Φ(h) and its symmetrisation Φ(h)Φ(−h); the Kashaev–Habiro tail S(q) as in the corpus block
`appendix-surreals/habiro-tail-archimedean-action`. The order-2 coefficient of the cited symmetrised series was
re-derived from the unsymmetrised coefficients 11/(72√−3) and 697/(2(72√−3)²): 2b₂ − b₁² = −1/27 (exact match).

## Result (negative, as the prior expected)
| family | coefficients (orders as declared) |
|---|---|
| (a) S(q) in (q−1), orders 1–4 | 0, −1, 1, 3 |
| (b) log(√−3·Φ(h)Φ(−h)) in (q−1), orders 2–5 | −1/27, 1/27, −25/1458, −2/729 |
| (c) 6 × (b) | −2/9, 2/9, −25/243, −4/243 |

No candidate equals ±12. The weight-0 constants of the 4₁ Habiro data at q = 1 are small integers (the value 1 and the
tail coefficients) or carry 3-power denominators from ℚ(√−3); the 12 is not among them at low order.

## Scope and what remains
Only 4₁ was tested. The Habiro data of m203 and of the Borromean rings (trace field ℚ(i)) were not found in the
literature read; they remain the one untested part of item C. Ruled out so far: 1-loop torsion (PR 14723), chart
re-expansion and cone truncation (PR 14842), 4₁ Habiro q = 1 constants (this note). Still open: L5 (sign Plancherel
weight, derives the normaliser, not the 12), abelian invariants (high look-elsewhere risk), Option B (record 12 as fitted).
