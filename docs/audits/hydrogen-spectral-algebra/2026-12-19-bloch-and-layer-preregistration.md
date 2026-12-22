# Preregistration: does ln k₀ sit in the dilog (Bloch–Wigner) layer or the Γ/γ layer? (2026-12-19)

Written and committed before the runs. Scope (a) for every outcome: a failed integer-relation search says only that no relation exists of the stated height in the stated basis.

## Why these two layers

- **Dilog layer.** At a rational fibre the inner integral is a log combination (Lean: `lerch_root_filter_stage`). If the outer φ-integrand were rational in t = e^{−φ} times those logs, ln k₀ would be a weight-2 dilog combination. Here "dilog" means Li₂ and Bloch–Wigner D values at algebraic points.
- **Γ/γ layer.** The Lerch parameter moves (−N t), so the outer integrand carries ψ(N t)-type terms. ∫ψ·rational gives γ, ln Γ values and ζ′ values, which are the simplest exponential periods (Commelin–Habegger–Huber). This is the layer we expect.

## Tests

Input: ln k₀(1S) to 68 digits and ln k₀(2S) to 48 digits, from `bethe_log_so42_probe.py` (findings doc 2026-12-19). PSLQ uses mpmath `pslq`, with maxcoeff H. The pigeonhole floor is n·log10(2H) digits.

- **L1 (dilog basis, 1S).** {x, 1, ln2, ln3, π², ln²2, ln2·ln3, ln²3, Li₂(1/3), Li₂(1/4), Cl₂(π/3), Catalan G, ζ(3)}. 13 terms, H = 1e4, floor 56 digits, run at 66. **Prediction: no relation.**
- **L2 (Γ/γ basis, 1S).** {x, 1, γ, ln2, ln3, lnπ, γ ln2, γ², ζ(3), ζ′(2)/π², lnΓ(1/3), lnΓ(1/4)}. 12 terms, H = 1e4, floor 52 digits, run at 66. **Prediction: no relation.** A hit would place ln k₀ in the first Γ layer, and would be a new result.
- **L3 (2S, both bases, plus ln k₀(1S) as a basis element).** H = 1e3, so the floor is about 44 digits, run at 47. **Prediction: no relation.**

A reported relation counts only if it survives at the next precision step: its residual must fall by the full gain in digits.

## Addendum (04:58Z, before the n = 4 run): the rational constant of the nS series

Write N·(ln k₀(NS) + 2 ln N) = 4N ln 2 + r_N + Σ_k (2N/k − I_k^{(N)}). Measured so far: r_1 = 2, r_2 = 7, and r_3 = 13 (to 15 digits; the residual 3e-16 is exactly the error of the old 3S value). The guess r_N = (N² + 7N − 4)/2 fits three points, so by itself it says nothing.
**Prediction for N = 4: r_4 = 20.** Any other value, including a non-integer such as one involving a harmonic number, refutes the guess.

## Addendum 2 (before the n = 4 result is read): a derived prediction

The small-y scaling of the series gives r_N in closed form: r_N = const_N − 4N ln 2, where const_N = −2Nγ + ½ ∫₀^∞ ln v ρ_N(v) dv, and ρ_N is the inverse Laplace transform of lim_{y→0} Q(e^{−σy}, y)/y² (sympy, `rN.py` in the findings). This reproduces r_1 = 2, r_2 = 7 and r_3 = 13, and **predicts r_4 = 59/3**, r_5 = 161/6 and r_6 = 172/5. So the fitted quadratic guess (r_4 = 20) and the derivation now disagree. The n = 4 run decides between them.
