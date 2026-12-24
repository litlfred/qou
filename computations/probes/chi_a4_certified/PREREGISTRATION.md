# Pre-registration: χ_λ of the A = 4 atom word, exact and certified

Bean `qou-fmoi`. Written on 2026-12-07 before any number of this probe was computed. The
only numbers known in advance are the ten 85-dps values of the existing engine
`mass_at_3A_proper.chi_lambda_of_word_sparse_exact`, measured on arrival to time it
(75 s for all ten irreps, 33 s for dim 4158); they are the comparison in P3 and are not
inputs.

## Object

`W = atom_braid_word_3A(2, 2)`, the 47-letter ⁴He word in `H_12(q)`, each letter
`σ_g + d_k·1` with `d_k ∈ {0, −h, −h/2, −h(1/2 − δ/4)}`, `h = q − q⁻¹`,
`δ = (q − 1)²(1 − q⁻⁴)/3` (`flavor_split_leading`). For each of the ten partitions
λ ⊢ 12 carried by `e_4[h_3]`, compute `χ_λ(W) = tr_λ(W)`.

Every `d_k` is a Laurent polynomial in `q` over ℚ. A `−h` letter is `σ⁻¹`; a `−h/2`
letter is `(σ + σ⁻¹)/2`; the δ letter is `(1/2 + δ/4)σ + (1/2 − δ/4)σ⁻¹`. So `W` is a
ℚ[q^±]-combination of 2⁹ = 512 braid words, and `χ_λ(W) ∈ ℚ[q^{±1/2}]` exactly.

## Two routes, independent in their arithmetic

- **E (exact).** For each of the 512 signed braid words, the integer Laurent polynomial
  `χ_λ(T_β)` from the Rust Geck–Pfeiffer kernel `pyhecke_native.chi_lambdas_via_gp`
  (one reduction per word for all ten λ). Combine with the exact ℚ[q^±] weights in
  `Fraction` arithmetic. No floating point anywhere.
- **C (certified).** Arb balls: `q` is `qou_substrate.exact.q0_ball(prec)` (the proton
  pin as a certified ball), every Hoefsmit entry `a(ρ) = h/(1 − q^{−2ρ})`,
  `b = √(1 + a(ρ)a(−ρ))` and every letter `d_k` is evaluated in Arb from that ball, and
  the product is propagated column by column (`dim²·|W|` work). No input enters
  rounded with radius zero, so the output radius covers every rounding and the
  width of the q₀ ball.

E evaluated at `q0_ball` gives a third ball, used to compare E and C.

## Predictions

- **P1 (agreement).** For all ten λ the C ball and the E ball at `q0_ball` overlap.
  A failure means a convention or code error in one route; it is reported, not tuned.
- **P2 (radius).** At 400 bits the C ball has relative radius below 1e-60 for all ten λ.
- **P3 (old engine).** The 85-dps values of `chi_lambda_of_word_sparse_exact` lie within
  1e-75 relative of the C midpoints (they use an 85-digit q and mpf-rounded inputs).
- **P4 (float64, no prediction).** The float64 kernel's relative error against C is
  reported for all ten λ. Prior recorded in the bean: 14–16 digits up to dim 891,
  about 13 extrapolated to dim 4158 and never measured. No threshold is set.
- **P5 (cost).** C runs all ten λ in under 10 min; E in under 1 h on 4 cores.

## What this probe does not do

It does not compute `y_λ` or any binding, mass or ratio, and it changes no producer.
No fitted or measured value enters: the only physical input is the q₀ pin, which is
the CAL proton anchor, carried as its certified ball.
