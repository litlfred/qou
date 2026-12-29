# Preregistration: Higgs carrier criterion probe (bean qou-4tee)

Written 2026-12-26 **before the first run** of `higgs_carrier_criterion_probe.py`. Exact integer
arithmetic only (braid words, integer Laurent polynomials); SnapPy only for link identification and
component knot types. No measured values. Criteria and expected verdicts:
`docs/audits/2026-12-26-higgs-carrier-criterion.md` §Preregistered criteria.

Expected outputs:
- P1 exponent sums: 4₁ 0, T(2,8) 8 (σ₀⁸σ₁: 9), L10n36 0. Components 1, 2, 2.
- P2 Jones (Kauffman bracket, t = A⁻⁴): control 4₁ V = t² − t + 1 − t⁻¹ + t⁻²; control trefoil σ₀³
  V = −t⁻⁴ + t⁻³ + t⁻¹ (or its mirror per convention); 4₁ and L10n36 bar-symmetric V(t) = V(t⁻¹)
  (up to the overall t^{1/2} of two-component links), T(2,8) not.
- P3 −χ: braid Seifert surface 4₁ ≤ 1, T(2,8) ≤ 6; Conway-degree lower bounds 4₁ ≥ 1, T(2,8) ≥ 6
  (tight). L10n36 4 (witness).
- P4 T(2,8): both components unknots; conjugation by σ₀ swaps strands, fixes the word. L10n36:
  components non-isotopic (one with nontrivial Alexander polynomial, one unknot).
- P5 corpus grep: no identification of the custodial swap with mirror or component exchange.

Falsifier: a control (4₁ Jones, trefoil Jones, T(2,8) −χ) failing invalidates the code.
