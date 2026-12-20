# Preregistration: weight-0 constants of the 4₁ Habiro data at q = 1 against the proton's 12 (plan item C)

Committed before the first run. Plan: docs/audits/2026-12-15-proton-law-plan-of-attack.md §3 item 3.
Weight filter (docs/audits/2026-12-15-proton-chart-cone-constant.md): the −12 must be a weight-0 (rational, Vol-free)
constant of its own; the first term cannot supply it.

## Literature (read before the run)
- Garoufalidis–Scholze–Wheeler–Zagier, The Habiro ring of a number field, arXiv 2412.04241, §1.2 eqs (1)–(2):
  Φ(h) = (−3)^{−1/4}(1 + 11h/(72√−3) + 697h²/(2(72√−3)²) + …) and
  Φ(h)Φ(−h) = (1/√−3)(1 − (q−1)²/3³ + (q−1)³/3³ − 4(q−1)⁴/3⁵ − (q−1)⁵/3⁵ + O((q−1)⁶)).
- Habiro 2004 / the corpus block appendix-surreals/habiro-tail-archimedean-action: S(q) = Σₙ Π_{j≤n}(1−qʲ)(1−q⁻ʲ).
- Only 4₁ is tested: the law's Vol is Vol(4₁) and 2·Vol(4₁) = Vol(m203). Habiro data for m203 and the Borromean
  rings (field ℚ(i)) are not in the literature read; not tested.

## Candidates (declared; 3 families × 4 orders = 12 trials)
(a) Taylor coefficients s₁..s₄ of S(q) in (q−1), computed exactly by sympy.
(b) Coefficients of log(√−3·Φ(h)Φ(−h)) in (q−1), orders 2..5 (order 1 is 0), from the cited series; order-2 value is
    cross-checked against the unsymmetrised coefficients 11/72√−3, 697/(2(72√−3)²).
(c) The same four coefficients multiplied by F_Bor(1) = 6 (the only normalisation the law supplies at q = 1).

## Pass
A candidate equals ±12 exactly (rational), or ±12 up to a power of √−3 that the law could absorb (declared: none).
Prior: negative (the 4₁ coefficients have 3-power denominators).
