# Preregistration: does the Kazhdan–Lusztig basis lose fewer digits than the T basis? (2026-12-20)

Bean `qou-3y4s` (issue #10379). Precision engineering only: no result, formula or paper block depends on the outcome, and no measured value enters anything. Ground truth is exact `Fraction` arithmetic.

Question. Kazhdan–Lusztig structure constants are positive (Elias–Williamson 2014), so products in the C′ basis at real q > 0 involve no cancellation. Does evaluating braid words in H_n(q) at the muon pin lose fewer decimal digits in the C′ basis than in the T basis?

Literature first (read before the run): Kazhdan–Lusztig 1979 (C′_w, μ(y,w)); Lusztig, *Hecke algebras with unequal parameters* §6 (C′_s C′_w = (v+v⁻¹)C′_w if sw < w, else C′_{sw} + Σ μ(z,w) C′_z); Elias–Williamson 2014 (positivity of the structure constants). Corpus: `crates/hecke-engine/src/kazhdan_lusztig.rs` (KL polynomials only; no C′-basis product exists in the engine).

Set-up. H_n(q), n = 3, 4, quadratic relation T_s² = (q−1)T_s + q, q = v². σ_i = T_i and σ_i⁻¹ = q⁻¹T_i − (1 − q⁻¹). C′_w built from KL polynomials; C′_s = v⁻¹(T_s + 1), so σ_i = vC′_i − 1 and σ_i⁻¹ = v⁻¹C′_i − 1. v is the 40-digit truncation of √q₀ (muon pin), held as an exact Fraction. A word is evaluated left to right as an element; error is the largest coefficient error relative to the largest coefficient, against the exact run in the same basis, at mpmath working precision P = 15 and P = 30 with v and all constants rounded to P digits.

Words: the Borromean (σ₀σ₁⁻¹)³; σ₀σ₁σ₀ and (σ₀σ₁)⁶ (positive); in H₄, (σ₀σ₁σ₂)⁴, (σ₀σ₁⁻¹σ₂)⁴, and (σ₀⁻¹σ₁σ₂⁻¹)⁴.

Predictions (each can fail):
- P1: for q > 1 every T-basis structure constant of left multiplication by T_s is ≥ 0 (from the quadratic relation). Checked exhaustively for n = 3, 4.
- P2: every C′-basis structure constant of left multiplication by C′_s is ≥ 0 (μ ≥ 0, v + v⁻¹ > 0). Checked exhaustively for n = 3, 4. Failure means the C′ construction is wrong, not that positivity fails.
- P3: on positive words the T basis loses at most 1 digit (its products are cancellation-free at q > 1); the C′ basis loses at least as many digits as T on every positive word, because σ_i = vC′_i − 1 carries a negative term.
- P4: on words with inverse letters, the C′ basis does not lose fewer digits than the T basis by more than 1 digit on any word. If it does on some word, the bean's hypothesis holds there and the word is reported.
- P5: no word in the list loses more than 3 digits in either basis at P = 15 or P = 30: conditioning is not a precision problem at these sizes.

Refutation of the bean's hypothesis for braid-word evaluation = P3 and P4 hold. Not tested: trace functionals, larger n, the Rust MPFR paths themselves (the probe models their arithmetic with mpmath at the same working precision).
