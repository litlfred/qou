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
