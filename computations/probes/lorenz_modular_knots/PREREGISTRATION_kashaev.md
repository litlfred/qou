# Preregistration 3: Kashaev invariant growth of the hyperbolic Lorenz knots (bean qou-lz7k)

Written 2026-12-29, before any Kashaev code exists. Committed alone.

## Question

The four hyperbolic Lorenz knots found for words of length ≤ 11 (preregistration 1) are

| SnapPy | knot | word | Vol(S³ ∖ K) | braid used here |
|---|---|---|---|---|
| m016 | 12n242 = (−2,3,7) pretzel | LLRLRLLRR | 2.828122088 | 3 strands, positive, length 12: 1 2 2 1 2 1 2 2 1 2 2 1 |
| m211 | K5_10 | LLRLRLRLLRR | 4.082091386 | 4 strands, positive, length 21 (Vogel braid of the Lorenz diagram) |
| m223 | 14n6022 | LLLRLRLLLRR | 4.124903252 | 3 strands, positive, length 14: 1 1 1 2 1 2 1 2 2 2 2 1 2 1 |
| v2642 | 12n725 | LLRLLRRLRR | 5.916745735 | 3 strands, positive, length 12: 1 2 2 2 1 1 1 1 2 1 1 2 |

Does the Kashaev invariant ⟨K⟩_N = J_N(K; e^{2πi/N}) grow like exp(N·Vol/2π), as the Kashaev–Murakami–Murakami volume conjecture says?

## Literature (read first)

- Garoufalidis–Zagier, *Knots, perturbative series and quantum modularity* (arXiv 2111.06645, SIGMA 20 (2024) 055) treat the (−2,3,7) pretzel knot in detail. Its Kashaev invariant "can only be computed via the recursion of the colored Jones polynomial", which Garoufalidis–Koutschan guessed (arXiv 1101.2844). Their numerical asymptotics agree with the volume conjecture, and the knot has level 2 (its α-periodicity is 2). So for 12n242 this probe is a **cross-check of a known numerical result**, not new evidence. There is no positive state-sum formula on record, so the squeeze proof used in the corpus for 4₁ and the Borromean rings has no known analogue here.
- No Kashaev computation for K5_10, 14n6022 or 12n725 was found. The search was not exhaustive.

## Method

- Colored Jones invariant from the U_q(sl₂) R-matrix (Kirby–Melvin normalisation) on the N-dimensional module, applied braid letter by braid letter.
- Closure as a (1,1)-tangle: open strand 1, take the quantum trace over the other strands, and read the scalar. This avoids dividing by [N] = 0 at the root of unity.
- Arithmetic is python-flint `acb` ball arithmetic, at least 256 bits, with certified error radii. **No float64.** The matrix is split into total-weight sectors.

## Validation gates (all must pass before any prediction is scored)

- **K0 (N = 2):** the invariant equals the Jones polynomial of each of the four knots. The reference is the exact TL Markov-trace Jones from preregistration 1, evaluated at three generic complex q, up to q ↔ q⁻¹ and an overall framing unit. The conventions (μ = K^{±1}, framing sign) are fixed here and then frozen.
- **K1:** for 4₁ (braid σ₁σ₂⁻¹σ₁σ₂⁻¹), ⟨4₁⟩_N = Σ_{k=0}^{N−1} |(q;q)_k|² for N = 2 … 12.
- **K2:** for the trefoil (σ₁³ on 2 strands), |⟨3₁⟩_N| = |Σ_{k=0}^{N−1} (q;q)_k| for N = 2 … 12.
- **K3:** the open-strand operator is scalar: diagonal entries 0 and 1 agree within their balls, for every knot and N.

## Predictions

Let v_N = 2π·log|⟨K⟩_N|/N. Fit v_N = V + a·(log N)/N + b/N + c/N² by least squares over the computed range. That range is N = 10 … N_max, with N_max as large as runs in under 20 minutes per knot. Separate parities are fitted too, because of the level-2 behaviour.

- **P1:** for each of the four knots, |V − Vol|/Vol < 2 %.
- **P2:** the fitted a is within 25 % of 3/2, the predicted log coefficient (generic Ohtsuki-type expansion: ⟨K⟩_N ~ N^{3/2} e^{N·Vol/2π}).
- **P3:** |⟨K⟩_N| is increasing in N from N = 6 on.
- **P4 (12n242 only):** agreement with Garoufalidis–Zagier is qualitative only. Their Kashaev values are not tabulated in a form we can compare digit by digit.

## Scope

Numerical evidence only, scope (a): these four knots, this range of N. Nothing here proves a volume conjecture. No value from this probe enters Lean, a proof or a content block.
