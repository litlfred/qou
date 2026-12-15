# S1 result: the exact V(2)³ channel ratios (preregistration in this directory)

`s1_exact_channel_ratios.py` ports `edge_isospin_channels` to exact arithmetic over ℚ(q) (sympy DomainMatrix,
no float). Output in `s1-channel-ratios.result.json`; `s1_check.py` reproduces the checks.

- r₀(q), r₁(q) are explicit elements of ℚ(q) (degree-30 and degree-36 numerators over
  Φ₃Φ₆Φ₁₂²(q⁸ − 2q⁶ − 2q² + 1)² denominators), both = 1 at q = 1.
- **Check 1:** at the witness's q₀ both agree with the witness to 3.8e-31, the witness's own stored precision
  (30 digits); the 40-digit form of the check is limited by the witness, not the computation.
- **Check 2 (pass, exact):** with h = q − 1,
  Δw = ln(r₀/r₁) = (16/9) h³ + (136/9) h⁴ − (668/27) h⁵ + (12842/81) h⁶ + O(h⁷): no h⁰, h¹, h² term.
  1 − r₀ = (8/3) h³ + …, 1 − r₁ = (40/9) h³ + ….
- Δw(q₀) = 0.0044909001064932 (exact form evaluated at q₀). S1 does not change the 122× (prediction held).
- Check 3 (a proved bound on (1, q₀]) and S2, S3 are not yet done.

Comparison only (never an input): with E₀ = 4.2275 MeV the ¹⁴N gap is 0.018985 MeV against 2.313 MeV.
