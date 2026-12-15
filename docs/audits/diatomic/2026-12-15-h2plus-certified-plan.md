# H₂⁺ levels as proved rational intervals: design and stage C1 (2026-12-15, issue 14736)

Owner card 2026-12-15 13:55Z, option chosen verbatim: "Build a certified interval version" (question: "How should the H2+ probe get past the non-exact compute check?"). Goal: every number of [the findings](2026-12-15-h2plus-born-oppenheimer-findings.md) replaced by a rational interval with a proof, using exact rational arithmetic only (no floating point, no root finder, no eigen-solver), so the probe passes the `nonexact-compute` ratchet as exact output. The iterative probe (`h2plus_bo_probe.py`, `two_centre.py`) is retired to the Recycle Bin once C4 lands.

## Stage C1 (done): the electronic energy at a point

Code: [`certified_separated.py`](../../../computations/probes/h2plus/certified_separated.py), cross-check [`certified_ritz.py`](../../../computations/probes/h2plus/certified_ritz.py), runner [`certify_c1.py`](../../../computations/probes/h2plus/certify_c1.py), witness `h2plus-certified-c1.witness.json`.

**Reduction.** In prolate spheroidal coordinates the 1sσ_g state separates. Write p² = −E_el R²/2 and let μ_ξ(p), μ_η(p) be the top eigenvalues of
M_ξ X = ((ξ²−1)X′)′ + (2Rξ − p²ξ²)X on [1, ∞) and M_η Y = ((1−η²)Y′)′ + p²η²Y on [−1, 1] (Y even).
The ground state is the unique p* with f(p*) = μ_ξ(p*) + μ_η(p*) = 0, and f is strictly decreasing: by min–max with the top eigenfunctions at q > p, μ_ξ(q) − μ_ξ(p) ≤ −(q²−p²)⟨ξ²⟩ and μ_η(q) − μ_η(p) ≤ (q²−p²)⟨η²⟩, with ⟨ξ²⟩ > 1 > ⟨η²⟩. So a proof of f(p₁) > 0 and f(p₂) < 0 gives p₁ < p* < p₂, hence a rational interval for U(R) = −2p*²/R² + 1/R.

**Lower bounds on a top eigenvalue** (Rayleigh–Ritz): if the exact LDLᵀ of M_N − m G_N has a positive pivot, μ > m (Sylvester inertia).

**Upper bounds** (Schur complement of an exactly diagonal tail): with W = V_N^⊥ and Q ≤ c on W,
⟨(M−μ)u, u⟩ ≤ ⟨(M_N − μG_N)v, v⟩ + ‖P_W M v‖²/(μ − c) for μ > c, so negative definiteness of M_N − μG_N + K/(μ−c) proves μ_top < μ.
- Angular: Legendre basis; the Legendre operator is diagonal, η² ≤ 1, so c = −(2N+2)(2N+3) + p²; only P_{2N} couples to W.
- Radial: basis e^{−bt}tⁿ, t = ξ − 1, whose span is that of the Laguerre functions ψ_n = e^{−bt}L_n(2bt). Using ξ² − 1 = t² + 2t ≥ 2t, Q(X) ≤ 2⟨DX, X⟩ + k‖X‖² with D = (tX′)′ − b²tX, for which ψ_n is an eigenfunction with eigenvalue −b(2n+1); k is the (rational) maximum over t ≥ 0 of 2R(1+t) − p²(1+t)² + 2b²t. So c = −2b(2N+3) + k. K = A − H G⁻¹ H, exact because Mφ lies in V_{N+2}.

Every inequality is checked on exact rationals. Facts used and cited, not proved here: the separation and its completeness (Jaffé 1934; Bates, Ledsham and Stewart 1953), that 1sσ_g is the ground state and corresponds to the nodeless (top) eigenfunctions, completeness of Legendre and Laguerre bases.

**Result** (all widths proved):

| R (a₀) | U(R) lies in (E_h) | width |
|---|---|---|
| 1 | [−0.451786313397, −0.451786313363] | 3.4 × 10⁻¹¹ |
| 3/2 | [−0.5823232054551, −0.5823232054548] | 3.3 × 10⁻¹³ |
| 2 | [−0.6026342144949471, −0.6026342144949461] | 9.1 × 10⁻¹⁶ |
| 5/2 | [−0.5938235109904683, −0.5938235109904676] | 6.9 × 10⁻¹⁶ |
| 3 | [−0.5775628640489737, −0.5775628640489735] | 1.4 × 10⁻¹⁶ |
| 4 | [−0.5460848837129383, −0.5460848837129382] | 9.6 × 10⁻¹⁷ |
| 5 | [−0.5244202951676077, −0.5244202951676076] | 7.3 × 10⁻¹⁷ |

At R = 2 the interval contains the Bates–Ledsham–Stewart value −0.6026342144949 and the iterative probe's −0.60263421449494646. The independent 3D Rayleigh–Ritz bound (`certified_ritz.py`, 45 functions, exact) gives U(2) < −0.6026342144845, consistent. Cost: about 2 s per point.

## Remaining stages

- **C2, the curve between points.** Dilation: U_s⁻¹H(sR)U_s = s⁻²T + s⁻¹V_R, so h(s) = s²E_el(sR) = min_ψ(⟨T⟩ + s⟨V_R⟩) is **concave** in s. Proved point intervals on a grid then give a lower envelope (chords) and an upper envelope (extended neighbouring chords), with error of second order in the spacing. A spacing near 10⁻³ a₀ over the classically relevant range gives envelopes of about 10⁻⁸ E_h; the grid is a few thousand points (about 2 s each).
- **C3, the nuclear levels.** Min–max monotonicity: the levels of −d²/(2μdR²) + U_lo ≤ the Born–Oppenheimer levels ≤ those with U_hi. Upper bounds: exact Rayleigh–Ritz with a Dirichlet polynomial basis on [R_min, R_max] (domain restriction only raises levels) and piecewise-polynomial envelopes, so the integrals stay rational. Lower bounds: Temple's inequality with the same trial functions (⟨H²⟩ is rational for piecewise-polynomial potentials), with the required lower bound on the next level from Neumann decoupling into constant-potential pieces (eigenvalues c_i + (kπ/L_i)²/(2μ), π bounded by rationals).
- **C4.** Rational intervals for ΔG_{1/2}, G(2) − G(0), the N = 1, 2 intervals and D₀; the verdicts of the preregistration re-stated as proved inequalities; the iterative probe retired to the bin; `strangler-ratchet-diff.py` clean.

## C2 results (2026-12-15)
Proved point intervals for U(R) at 3563 of the 3585 grid points (`c2-points.jsonl`, `certify_c2_points.py`), each with p-bracket width ≤ 10⁻¹². The exact certificate fails at the 22 points beyond R ≈ 31 a₀ (the radial basis is too small there); that region is left to the cited large-R bounds in C3. Trial points are short dyadic rationals (denominator 2⁴⁶), which makes the exact LDLᵀ about 100 times faster and does not change what is proved.

Envelopes (`certify_c2_envelope.py`, witness `h2plus-certified-c2.witness.json`; the envelope file is regenerated, not committed): largest gap h_hi − h_lo divided by R², in E_h:

| R band (a₀) | gap |
|---|---|
| [3/2, 7/2] (the well, where v ≤ 2 live) | 2.1 × 10⁻⁷ at the inner edge, 4 × 10⁻⁸ to 1.4 × 10⁻⁷ from R_e outward |
| [1, 4] | 9.9 × 10⁻⁷ |
| [4, 8] | 2.6 × 10⁻⁶ |
| [8, 31] | 1.7 × 10⁻³ |

The plan's estimate of 10⁻⁸ E_h was optimistic by a factor of 4 to 20 inside the well; the gap is second order in the spacing, so a 2× finer grid there gains 4×. 10⁻⁷ E_h is 0.02 cm⁻¹, well below the 0.9 cm⁻¹ Born–Oppenheimer error, so C3 can go ahead on this grid.
