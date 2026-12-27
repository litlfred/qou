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

## C3 results: certified Born–Oppenheimer levels (2026-12-15)
Runner [`certify_c3.py`](../../../computations/probes/h2plus/certify_c3.py) (upper bounds in `certify_c3_levels.py`, lower bounds in `certify_c3_lower.py`); witness `h2plus-certified-c3.witness.json`, per-N proofs in `c3-levels.json`. Exact rationals throughout; the nonexact-compute ratchet reports none of these files. mpmath is used only to pick trial vectors (inverse iteration), which never affects validity.

How each bound is proved:
- **Upper:** λ_k(T + U) ≤ λ_k(T + U_hi) ≤ λ_k with Dirichlet on [3/5, 61/10]. The trial space is χ = R²φ, with φ a C¹ piecewise polynomial (elements of 1/4 a₀, degree 10, 196 dofs). Since R⁴U_hi = R²(A + BR) + R³ on each envelope cell, every matrix element is rational. The bound λ_k ≤ E holds when H − ES has at least k+1 negative pivots in an exact LDLᵀ (Sylvester).
- **Lower:** Kato–Temple on T + Ũ, where Ũ is built from three pieces:
  - U_lo on the certified range [0.4, 29];
  - 1/R − 2 below it, from E_el ≥ −2 by splitting the kinetic energy between the two hydrogen problems;
  - E_el,lo(29) above it, using the monotonicity of E_el(R) proved by [Lieb and Simon, J. Phys. B 11 (1978) L537](https://collaborate.princeton.edu/en/publications/monotonicity-of-the-electronic-contribution-to-the-born-oppenheim), cited.
  
  The bound on the next level comes from a Morse potential c + D(1 − e^{−a(R−R_e)})² with R_e = 99/50, a = 9/10, L = 25/2 (so D = L²a²/2μ) and c = −1207/2000. It lies below Ũ, checked cell by cell with rational bounds on exp, with a smallest margin of 1.3 × 10⁻⁵ E_h. Its levels c + (a²/2μ)(2L(k+½) − (k+½)²) are exact rationals. The rotational term is ≥ 0, so the same comparison serves N = 1 and 2.
- **Temple variances** are 4 × 10⁻¹⁶ to 3 × 10⁻¹⁴, so the lower bounds are limited by the C2 envelope, not by the trial functions. A first window of [1, 9/2] gave variances near 10⁻⁷, because the clamped boundary at R = 1 sits where the v = 0 function is still 4 × 10⁻⁴ of its peak.

Proved intervals (E_h); every level is about 4.8 × 10⁻⁸ wide:

| | v = 0 | v = 1 | v = 2 |
|---|---|---|---|
| N = 0 | [−0.597395921353, −0.597395872419] | [−0.587408336796, −0.587408289614] | [−0.578000922856, −0.578000877442] |
| N = 1 | [−0.597130445448, −0.597130396676] | [−0.587156841511, −0.587156794488] | [−0.577762929545, −0.577762884286] |
| N = 2 | [−0.596601610891, −0.596601562440] | [−0.586655879759, −0.586655833051] | [−0.577288888501, −0.577288843551] |

Observables in cm⁻¹. These are proved Born–Oppenheimer values; the dissociation limit is −1/2 exactly, and the conversion uses 2R∞.

| | interval | width |
|---|---|---|
| D₀ | [21375.92320, 21375.93394] | 0.011 |
| ΔG₁/₂ | [2192.01070, 2192.03179] | 0.021 |
| G₂ − G₀ | [4256.69941, 4256.72011] | 0.021 |
| N = 1 rotational | [58.25449, 58.27593] | 0.021 |
| N = 2 rotational | [174.32026, 174.34163] | 0.021 |

All nine exploratory DVR levels from the Born–Oppenheimer probe lie inside these intervals. Born–Oppenheimer is therefore proved to be off from the measured fundamental 2191.126614(17) by between 0.884 and 0.905 cm⁻¹. That is the gap the adiabatic, nonadiabatic and α² steps close, but those steps are still exploratory.

**Next (C4):**
- Narrow the widths by making the grid finer where the C2 gap is largest, near R ≈ 1.5 and in [4, 8].
- Certify the corrections themselves. The adiabatic integrals are polynomial-exponential once the eigenfunction bounds are in hand.
- Then retire the exploratory Born–Oppenheimer probe and two_centre.py to fsh-guts, and repoint the correction probes at the certified curve.

## Lean: the algebra under the certificates (2026-12-15)
Owner, 17:30Z: "keep going", "len prove what you can". Five Core modules have been added. Each one is sorry-free and axiom-free, is checked with `scripts/lean-verify.sh`, is stated over an ordered commutative ring with no fractions and no `Matrix`, and is clean under the strangler ratchets.

| Module | What it proves | Where the certificate uses it |
|---|---|---|
| [`Core/SpectralGapVarianceBounds.lean`](../../../folio/quantum-observable-universe/lean/QOU/Core/SpectralGapVarianceBounds.lean) | Variance identity. **Kato–Temple** in product form, (β − η)(η − l) ≤ q₂ − η² when no spectral point lies in (l, β). **Weinstein**: some point lies within the standard deviation. `kato_temple_window`: a window [η − t, η + t] ⊂ (α, β) finds the one allowed eigenvalue, and Temple bounds it. | C3 lower bounds |
| [`Core/ConcaveChordEnvelope.lean`](../../../folio/quantum-observable-universe/lean/QOU/Core/ConcaveChordEnvelope.lean) | A minimum of affine functions is concave (the dilation argument for h = R²E_el). The chord through lower bounds lies below a concave function; the neighbouring chords, extended into a cell from either side, lie above it. | C2 envelopes |
| [`Core/LDLNegativePivotSubspace.lean`](../../../folio/quantum-observable-universe/lean/QOU/Core/LDLNegativePivotSubspace.lean) | The negative pivots of a diagonalised form span a subspace on which the form is negative definite. | C3 upper bounds (Sylvester count) |
| [`Core/MorseLevelLadder.lean`](../../../folio/quantum-observable-universe/lean/QOU/Core/MorseLevelLadder.lean) | The Morse ladder ε_k = (2k+1)(2ℓ − (2k+1)), its step 4(ℓ − 2k − 2), and its strict rise while 2k < ℓ. | C3 gap bound β |
| [`Core/TwoBodyRecoilMass.lean`](../../../folio/quantum-observable-universe/lean/QOU/Core/TwoBodyRecoilMass.lean) | (2M+1)M − (2M−1)(M+1) = 1: the H + p reduced mass and the large-R nonadiabatic mass agree to order M⁻³. | nonadiabatic NA0 limit |

What is **cited, not formalised**:
- the spectral theorem (passing from an operator to its spectral measure);
- the min–max principle (Reed–Simon IV, Thm XIII.1);
- the exact Morse spectrum (Morse 1929);
- the dilation identity for the two-centre Hamiltonian;
- E_el ≥ −2;
- the Lieb–Simon monotonicity.

The numerical side of each certificate is the exact-rational Python, which the nonexact-compute ratchet now reports clean. The C3 lower bounds pick their trial vectors by exact inverse iteration, with no mpmath precision setting.

## C4, step 1: finer grid (2026-12-15)
I halved the C2 spacing on [6/5, 4] to 1/2000 and set it to 1/400 on [4, 6]. That gives 6963 proved points; the certificate still fails at R = 40. The largest envelope gap in the well [3/2, 7/2] fell from 2.1 × 10⁻⁷ to 5.3 × 10⁻⁸ E_h. The second-order scaling predicts a factor of 4, and that is what we got. I then reran C3 on the finer grid. All assertions still pass, and every level is now 1.1–1.2 × 10⁻⁸ E_h wide, down from 4.8 × 10⁻⁸. The previous coarse-grid proofs are superseded; the current witness and `c3-levels.json` hold the fine-grid ones.

| Observable (BO, proved) | interval (cm⁻¹) | width |
|---|---|---|
| D₀ | [21375.92856, 21375.93125] | 0.0027 |
| ΔG₁/₂ | [2192.01866, 2192.02393] | 0.0053 |
| G₂ − G₀ | [4256.70726, 4256.71245] | 0.0052 |
| N = 1 rotational | [58.26253, 58.26789] | 0.0054 |
| N = 2 rotational | [174.32828, 174.33363] | 0.0053 |

Born–Oppenheimer is now proved to be off from the measured fundamental by between 0.8920 and 0.8973 cm⁻¹.

## C5 design: certifying the corrections (not started)
The adiabatic, nonadiabatic and α² terms are expectation values and resolvent norms of the **exact** electronic eigenfunction, so an eigenvalue bound is not enough. They need eigenfunction bounds. The route:

1. **3D residual of the Ritz electronic state.** For the Ritz ψ̃ at each R, compute the variance ⟨(H_el − η)²⟩. The integrands carry 1/(ξ² − η²). As in the relativistic probe, the η-integral is done in closed form as a log. Each 1D log integral must then get a rational enclosure (a Taylor model of the log with remainder), not quadrature.
2. **Closeness.** `weight_far_le_variance` (now in Lean, `Core/SpectralGapVarianceBounds.lean`) gives ‖ψ̃ − Pψ̃‖² ≤ var/(β − η)², with β the C1 lower bound on the next Σ_g level.
3. **Expectation bounds.** For an operator A that is bounded relative to H_el (p⁴, ∇², ∂_R through the dilation generator), |⟨A⟩_ψ − ⟨A⟩_ψ̃| is controlled by the closeness and the energy-norm residual. The constants come from H_el ≥ −2 and the hydrogen form bounds.
4. **Darwin term.** ψ(nucleus)² is not form-bounded. Use the Drachman-type global identity ⟨δ(r_i)⟩ = (1/2π)⟨ψ|∂_{r_i}V|ψ⟩-style regularisation, which expresses it as a form-bounded expectation.
5. **Second order (nonadiabatic W).** W is a resolvent expectation ⟨φ|(H − E)⁻¹|φ⟩ on the orthogonal complement. Bound it from both sides with a Ritz value of the response, plus a Temple-type bound for the inverse, using the gap β − E.

Each step has an exact-rational certificate and a small Lean lemma, like C1–C3. Step 1 is the next piece of work.

## C5.1 results: the Ritz electronic state is proved close to the exact one (2026-12-15)
Owner, relayed 19:05Z: keep going on every open lead. Script [`certify_c5_residual.py`](../../../computations/probes/h2plus/certify_c5_residual.py) does the certificate, with the log integral enclosed by [`certified_logint.py`](../../../computations/probes/h2plus/certified_logint.py). The witness is `h2plus-certified-c5-residual.witness.json`. Everything is exact rationals, and nonexact-compute reports both files clean.

The certificate has three steps.
- **Residual.** For a rational trial ψ (basis ξ^i η^{2j} e^{−aξ}, i ≤ 13, j ≤ 6, 98 terms; its coefficients come from inverse iteration on rationals) the residual norm ‖(H_el − e)ψ‖² is enclosed rigorously.
  - The η-integral of 1/(ξ² − η²) is done in closed form and leaves L(ξ)/ξ with L = ln((ξ+1)/(ξ−1)).
  - The resulting one-dimensional integral is enclosed with validated Taylor models: rational interval coefficients and Cauchy remainders. The ln u singularity is integrated exactly, and e^y and ln y get series enclosures with remainders. A test against a 45-digit reference gives a width of about 10⁻²⁷.
- **Gap.** No excited Σ_g level lies below β. A Σ_g level is a zero of f_ij(p) = μ_ξ^(i) + μ_η^(j). Each f_ij is non-increasing in p, by min–max with ξ² ≥ 1 ≥ η². So it is enough to prove f₁₀(p_β) < 0 and f₀₁(p_β) < 0, using the Schur-complement upper bounds with at most one positive pivot.
- **Closeness.** The weight of ψ off the ground state is at most var/(β − η)². In Lean this is `weight_far_le_variance`.

| R (a₀) | Rayleigh quotient (E_h) | proved variance ≤ | β | excited-state weight ≤ |
|---|---|---|---|---|
| 3/2 | −1.248989872121 | 1.23 × 10⁻¹¹ | −3/5 | 2.9 × 10⁻¹¹ |
| 2 | −1.102634214495 | 7.95 × 10⁻¹³ | −2/5 | 1.6 × 10⁻¹² |
| 3 | −0.910896197382 | 4.52 × 10⁻¹⁵ | −1/2 | 2.7 × 10⁻¹⁴ |

So the trial state is within about 10⁻⁶ (in norm) of the exact electronic ground state at these R. This is the input that C5.2 needs: certified expectation values for the ∇² part of the adiabatic correction and for the α² terms. Next after that is C5.3, the response terms ∂_Rψ and W.

## C5.2 results: certified expectations of the exact electronic state (2026-12-15)
Script [`certify_c5_expect.py`](../../../computations/probes/h2plus/certify_c5_expect.py); witness `h2plus-certified-c5-expect.witness.json`. Exact rationals; nonexact-compute reports the file clean.

How it works. Write the trial state as ψ̃ = cψ + δ, with ψ the exact ground state and ‖δ‖² bounded by the C5.1 excited-state weight. An expectation ⟨A⟩_ψ then differs from ⟨A⟩_ψ̃ by terms in ‖δ‖ times ‖A^{1/2}ψ̃‖-type norms. Three cited facts bound those norms:
- the Hardy inequality ∫|f|²/r² ≤ 4∫|∇f|², applied at each nucleus, so V² ≤ 32T as forms;
- the hydrogen lower bound, which gives T ≤ 2(H_el + 4) as forms;
- the Temple inequality, which encloses the exact eigenvalue λ₀ from below by η − var/(β − η).

These give the exact-state values of ⟨T⟩, ⟨V⟩ and ⟨V²⟩, and from them two correction terms. Both are products of a certified expectation and a prefactor: μ = M/2 (CAL-2) and α (CODATA 2022, a labelled measured input that enters only as a prefactor, never as a premise of a proof).
- The ∇² part of the adiabatic correction, (1/4μ)⟨T⟩.
- The mass–velocity term, −(α²/2)⟨(E − V)²⟩.

| R (a₀) | λ₀ (E_h) | ⟨T⟩ | (1/4μ)⟨T⟩ (E_h) | mass–velocity (E_h) |
|---|---|---|---|---|
| 3/2 | [−1.2489898721229, −1.2489898721214] | [0.736796, 0.737143] | [2.006359e-4, 2.007302e-4] | [−5.70769e-5, −5.68948e-5] |
| 2 | [−1.1026342144952, −1.1026342144949] | [0.602018, 0.602099] | [1.6393453e-4, 1.6395664e-4] | [−4.246398e-5, −4.242171e-5] |
| 3 | [−0.91089619738232, −0.91089619738231] | [0.474880, 0.474890] | [1.2931383e-4, 1.2931669e-4] | [−3.1621762e-5, −3.1616570e-5] |

The interval widths are 10⁻⁷ to 10⁻⁹ E_h, which is 0.02 to 0.0006 cm⁻¹. That is already finer than the 0.89 cm⁻¹ gap between the Born–Oppenheimer fundamental and experiment. The Hardy route is crude where δ is largest (R = 3/2). A tighter route would compute ‖∇δ‖ directly from the residual instead of through the form bounds.

Not yet certified: the ∂_R part of the adiabatic correction, the nonadiabatic W terms and the Darwin term. These are C5.3. Then C5.4 applies all of them over the full R grid and gives certified corrected levels.

## C5.3a results: the full adiabatic correction is certified (2026-12-15)
Script [`certify_c5_dboc.py`](../../../computations/probes/h2plus/certify_c5_dboc.py); witness `h2plus-certified-c5-dboc.witness.json`. Exact rationals; nonexact-compute reports the file clean.

The adiabatic correction is E_ad = (1/2μ)[‖∂_Rψ‖² + ‖∂_θψ‖²/R²] + (1/4μ)⟨T⟩. C5.2 certified the last term. This step certifies the two derivative norms of the **exact** state.

- **The derivative.** In scaled coordinates x = r/R the potential does not depend on R. Differentiating there and mapping back gives
  ∂_Rψ = −(1/R)[Dψ + (H − λ₀)⁻¹ Q Vψ], where D = r·∇ + 3/2 and Q projects off ψ.
  - The first term carries the nuclear cusps along with the nuclei.
  - The second term is a resolvent applied to an L² source. In prolate coordinates r·∇ = [ξ(ξ²−1)∂_ξ + η(1−η²)∂_η]/(ξ² − η²), so every integral is a C5.1 log integral or an exact moment.
- **The response.** A Galerkin solution g̃ is chosen by a grid-rounded solve, which does not need to be exact. Its strong residual is enclosed exactly. The gap β then bounds the response error by the residual divided by (β − η).
- **Weighted closeness (new).** D and ∂_θ carry the weight |r|, so the error needs ‖|r|∇δ‖ and not just ‖∇δ‖. The function ζ = |r|δ satisfies (H − λ₀)ζ = |r|(H − λ₀)ψ̃ + [T, |r|]δ.
  - The commutator is at most 3‖∇δ‖ (Hardy).
  - The source |r|(H − λ₀)ψ̃ is an exact log integral.
  - The gap and T ≤ 2(H + 4) bound ∇ζ.
  - The ψ-component of ζ is controlled self-consistently through ‖|r|ψ‖.

| R (a₀) | ‖∂_Rψ‖² | ‖∂_θψ‖² | derivative terms (E_h) | + (1/4μ)⟨T⟩ from C5.2 = E_ad (E_h) |
|---|---|---|---|---|
| 3/2 | [0.115006, 0.115669] | [0.138140, 0.138945] | [9.6071e-5, 9.6627e-5] | [2.9671e-4, 2.9736e-4] |
| 2 | [0.1029968, 0.1031028] | [0.2868243, 0.2870882] | [9.51462e-5, 9.52398e-5] | [2.59081e-4, 2.59196e-4] |
| 3 | [0.09294879, 0.09296213] | [0.8133404, 0.8134288] | [9.98392e-5, 9.98518e-5] | [2.291530e-4, 2.291685e-4] |

The exploratory probe values (R = 2: ‖∂_Rψ‖² = 0.1030497, ‖∂_θψ‖² = 0.2869564, E_ad = 2.59139 × 10⁻⁴) lie inside. The widths are 0.14, 0.025 and 0.003 cm⁻¹. They are dominated by the weighted term ‖|r|∇δ‖, so a larger trial basis tightens them directly.

Still open in C5.3: the nonadiabatic second-order terms (W_∥ along Σ_g, which reuses this response machinery, and W_⊥ through Π_g, which needs a Π_g gap) and the Darwin term (which needs a regularised identity).

## C5.3c results: the Darwin term is certified (2026-12-15)
Script [`certify_c5_darwin.py`](../../../computations/probes/h2plus/certify_c5_darwin.py); witness `h2plus-certified-c5-darwin.witness.json`. Exact rationals.

The Darwin term is E_D = (πα²/2)(ψ(A)² + ψ(B)²). A point value is not controlled by the energy, so it is first rewritten as a global expectation. For an eigenfunction, using r̂/r² = −∇(1/r) and integrating by parts twice (the boundary terms vanish because ψ and ∇ψ are bounded at the nucleus):

4π ψ(K)² = ∫ (1/r_K) [4(λ₀ − V)ψ² − 2|∇ψ|²].

Hydrogen check: this gives 4π ψ(0)² = 4. Summed over both nuclei, U = 1/r_A + 1/r_B = 4ξ/(Rw), so the three integrals of the trial are an exact moment and two C5.1 log integrals. The step from trial to exact state uses Hardy's inequality on ∇δ, which gives ‖|∇δ|/r‖ ≤ 2‖Δδ‖. It also uses ‖Δδ‖ = 2‖Tδ‖, which is bounded by the residual, the Temple ε and ‖Vδ‖.

| R (a₀) | ψ(nucleus)² (each) | E_D (E_h) |
|---|---|---|
| 3/2 | [0.2787488, 0.2791129] | [4.66330e-5, 4.66939e-5] |
| 2 | [0.2096321, 0.2097064] | [3.507021e-5, 3.508264e-5] |
| 3 | [0.1562327, 0.1562404] | [2.613680e-5, 2.613809e-5] |

The relativistic probe's ψ(nucleus)² at R = 2 is 0.2096697, which lies inside. Together with C5.2 this certifies the whole one-electron α² Breit–Pauli shift for a Σ state, mass–velocity plus Darwin, since spin–orbit vanishes for Σ.

## C5.3b results: the nonadiabatic mass corrections are certified (2026-12-15)
Script [`certify_c5_nonad.py`](../../../computations/probes/h2plus/certify_c5_nonad.py); witness `h2plus-certified-c5-nonadiabatic.witness.json`. Exact rationals.

Both corrections are resolvent forms ⟨f, (H − λ₀)⁻¹ f⟩.
- **W_∥** uses f = ∂_Rψ on Σ_g, from C5.3a.
- **W_⊥** uses f = L_xψ on Π_g.

For any trial response y, 2⟨y, f⟩ − ⟨y, (H − λ₀)y⟩ is a lower bound. Adding ‖f − (H − λ₀)y‖²/gap gives an upper bound, so the error is quadratic in the residual.
- **Π_g gap.** On m = 1 functions H ≥ −1/2. Split H = (T/2 − 1/r_A) + (T/2 − 1/r_B). Each bracket is a hydrogen operator with mass 1/2 about a point on the axis, and its m = 1 states have n ≥ 2, so each bracket is ≥ −1/4. The gap is therefore −1/2 − λ₀.
- **m = 1 basis.** The trial basis is s ξ^i η^{2j+1} e^{−aξ} with s = √((ξ²−1)(1−η²)), on which the centrifugal terms cancel exactly.
- **From trial to exact.** C5.3a's E_tot and ‖|r|∇δ‖ carry the bounds over to the exact state.

| R (a₀) | W_∥ | W_⊥/R² | Δ(1/2μ_∥) (a.u.) | Δ(1/2μ_⊥) (a.u.) |
|---|---|---|---|---|
| 3/2 | [0.080324, 0.081346] | [0.011982, 0.012221] | [−9.651e-8, −9.530e-8] | [−1.450e-8, −1.422e-8] |
| 2 | [0.0866019, 0.0867527] | [0.0188694, 0.0189241] | [−1.02926e-7, −1.02747e-7] | [−2.2452e-8, −2.2387e-8] |
| 3 | [0.1063277, 0.1063601] | [0.0358833, 0.0358952] | [−1.26189e-7, −1.26150e-7] | [−4.2587e-8, −4.2573e-8] |

The exploratory probe values at R = 2 (W_∥ = 0.0866773, W_⊥/R² = 0.0188967) lie inside.

**C5.3 is now complete at the three points.** Every correction term (adiabatic, nonadiabatic ∥ and ⊥, mass–velocity, Darwin) is proved for the exact electronic state. C5.4 is next: run these certificates on a grid in R, and turn them into certified bounds on the corrected rovibrational levels. That needs either many more points or a certified interpolation, such as Lipschitz bounds in R from the same resolvent estimates.

## C5.4 design: corrections bounded on whole cells of R (owner card 2026-12-15: "Prove R-Lipschitz bounds, sparse grid")
The owner chose derivative bounds and a sparse grid over a dense brute-force grid. The plan below is a sharper form of the same idea. On each cell [R₀, R₁], the trial state is a polynomial in s = R − R_c, Chebyshev-interpolated from about 8 node trials with one exponent a per cell. Every certificate of C5.1–C5.3 is then rerun with s as a variable, so each bound holds for every R in the cell at once. A separate Lipschitz constant is not needed, because the s-dependence is explicit.

- **Residual.** N(s) = Σ s^k N_k. By the triangle inequality in L², ‖N(s)‖ ≤ Σ (h/2)^k ‖N_k‖, and each ‖N_k‖ is one log integral.
- **Gap.** f_ij is non-increasing in p and non-decreasing in R (the radial form has +2Rξ). For fixed β, p(R) = R√(−β/2) grows with R, so f(p(R), R) ≤ f(p(R₀), R₁). One separation certificate at (p(R₀), R₁) covers the whole cell.
- **Expectations and responses** become polynomials in s with interval coefficients. Responses are Chebyshev-interpolated in the same way.
- **Levels.** On each C3 cell, ΔU = E_ad + E_MV + E_D gets an enclosure. The nonadiabatic masses enter as cell-wise bounds on the coefficient of the kinetic form, which is monotone in that coefficient. Then the C3 Ritz upper bounds and Temple lower bounds are rerun for the corrected radial operator. Cells are fine where the v ≤ 2 states live (R ∈ [1.2, 3.5]) and coarse elsewhere, where only valid bounds are needed.

**C5.4a (done): closed-form log moments.** This makes the above affordable: a C5.1 log integral took about 2 minutes, and there will be thousands. [`certified_logmoments.py`](../../../computations/probes/h2plus/certified_logmoments.py) shows that m_n(b) = ∫₁^∞ xⁿ e^{−b(x−1)} ln((x+1)/(x−1)) dx is an exact rational combination of ln 2, Ê = e^{2b}E₁(2b) and γ + ln b.
- The two pieces come from Γ′(j+1) = j!(H_j − γ) and a recurrence for ∫₂^∞ u^j e^{−bu} ln u.
- Ê is enclosed by consecutive convergents of its Stieltjes continued fraction (cited: Abramowitz–Stegun 5.1.22). γ + ln b = Ein(2b) − E₁(2b) − ln 2, with Ein enclosed by its alternating series.
- Only m₋₁ = ∫ e^{−b(x−1)}L/x is left as a special integral. It is enclosed once per b by the C5.1 Taylor models.

All cancellation now happens in exact rationals. Enclosure widths fall from about 10⁻²⁷ to about 10⁻⁴⁹, and each integral after the per-b constants is a dot product. At b = 14/5 the new routine agrees with the old one on every test polynomial.

**C5.4b step 1 (done): residual and gap uniform over a cell.** [`certified_cell.py`](../../../computations/probes/h2plus/certified_cell.py) works on the cell [19/10, 21/10]:
- **Trial.** The trial family is interpolated exactly in t from 8 node trials.
- **Variance.** R²(H − e)ψ is a polynomial in t. In the Chebyshev basis its coefficients' norms are 5.4e-6, 6.7e-7, 1.7e-8, 3.2e-10, …, then below 1e-11. Hence v ≤ 1.44 × 10⁻¹² for **every** R in the cell, against 7.95 × 10⁻¹³ at the single point R = 2.
- **Gap.** The one-shot gap certificate at (p(R₀), R₁) proves, in 0.2 s, that no excited Σ_g level lies below β = −1/2 anywhere in the cell. β = −2/5 is too close to the 2sσ_g level for a cell this wide.

Next, step 2: the correction terms over a cell.

## C5.4 results: certified corrected levels close the Born–Oppenheimer gap (2026-12-16)
Scripts: [`certify_c54_cell.py`](../../../computations/probes/h2plus/certify_c54_cell.py) and [`certify_c54_run.py`](../../../computations/probes/h2plus/certify_c54_run.py) for the cells, then [`certify_c54_levels.py`](../../../computations/probes/h2plus/certify_c54_levels.py) and [`certify_c54.py`](../../../computations/probes/h2plus/certify_c54.py) for the levels. The cell data is in `c54/cell-*.jsonl` (6,000+ C2 grid cells) and the witness is `h2plus-certified-c54.witness.json`. Everything is exact rationals.

**Cells.** 22 cells cover the whole C3 window R ∈ [0.6, 6.1]: 0.2 wide up to R = 4, then 0.4 to 0.5. On every C2 grid cell inside them, each correction term (E_ad, E_MV, E_D, W_∥, W_⊥/R²) is enclosed for every R in that grid cell. Near equilibrium the ΔU widths are 4–9 × 10⁻⁷ E_h. Until 2026-12-20 the cells started at R = 1, because the cell gap certificate failed on [0.6, 1]. The cause was the radial weight of the separated bound: e^{−bt} with b tied to p₀, which decays too slowly when R is small. With b allowed up to 2 (b = 1 works), the certificate closes on [0.6, 0.8] and [0.8, 1.0] at β = −4/5, and both cells certify (`certified_cell.gap_cell`).

**Levels.** The effective Hamiltonian is H = −(d/dR)c(R)(d/dR) + U + ΔU + N(N+1)c_⊥(R)/R², with c = 1/(2μ) − W_∥/μ² and c_⊥ = 1/(2μ) − W_⊥/(μ²R²). It is the probes' preregistered model.
- **Upper bounds.** C3 Ritz with each coefficient bounded above cell by cell, plus exact inertia.
- **Lower bounds.** Kato–Temple for H′ ≤ H, where H′ uses a smooth polynomial minorant c̃ of c so that H′χ ∈ L². The gap comes from the C3 Morse potential rescaled to mass 1/(2c_min), and the Morse margin is still 2.6 × 10⁻⁵ E_h. Temple variances are 6 × 10⁻¹⁵ to 9 × 10⁻¹⁴.
- **Sanity test.** With every correction set to zero, the code reproduces the C3 Born–Oppenheimer bounds.

| observable (cm⁻¹) | Born–Oppenheimer (C3) | corrected (C5.4) | measured / exploratory |
|---|---|---|---|
| ΔG₁/₂ | [2192.0187, 2192.0239] | **[2190.9692, 2191.2716]** | 2191.126614(17) measured; 2191.1362 probe |
| G₂ − G₀ | [4256.7073, 4256.7125] | [4254.8637, 4255.1950] | 4255.0592 probe |
| N = 1 | [58.2625, 58.2679] | [58.0995, 58.3687] | 58.2341 probe |
| N = 2 | [174.3283, 174.3336] | [174.1039, 174.3721] | 174.2380 probe |

**What exactly is proved (owner rule: no unproved or empirical step inside a proof).**
- **Theorem C5.4.** Bounds are proved for the eigenvalues of the operator H_w. In H_w the corrections are *defined* to act on the C3 window R ∈ [3/5, 61/10] and to vanish outside it. This is a definition of the model, not an approximation inside the proof. Since 2026-12-20 the window is the whole C3 window; before, it was [1, 61/10].
- **H_cut (proved 2026-12-22, issue 16411).** Switching the corrections on outside the C3 window, for R < 3/5 and R > 61/10, keeps every v ≤ 2 level in its certified interval. So Theorem C5.4 is a statement about the full effective Hamiltonian. The proof is IMS localisation in R (below) plus H_pos on both sides of the window.
- **Measured value.** The measured fundamental is a comparison made after the theorem. It enters no step of any proof.

**Result.** The certified Born–Oppenheimer fundamental lies 0.892 to 0.897 cm⁻¹ above the measured value. The certified corrected fundamental contains the measured value, within [−0.157, +0.145] cm⁻¹ of it. All exploratory corrected values lie inside their intervals.
- The measured value enters only this comparison, never a proof.
- QED (α³), relativistic recoil and the second-order nonadiabatic potential are outside the model. The probes estimate them at about 0.01 cm⁻¹, below the present width.
- The width (about 0.30 cm⁻¹) comes almost entirely from the ΔU enclosures, mainly the weighted ‖|r|∇δ‖ term of the adiabatic derivative. A larger electronic basis is the direct way to tighten it.

## Exploratory probes retired (2026-12-20)

The six preregistered float probes (`h2plus_bo_probe.py`, `h2plus_adiabatic_probe.py`,
`h2plus_adiabatic_levels.py`, `h2plus_nonadiabatic_probe.py`, `h2plus_relativistic_probe.py`,
`two_centre.py`) were moved to the Recycle Bin, `fsh-guts/retired-probes/h2plus/` on branch
`cat/cat-harness/fsh-guts`, with `scripts/retire-to-fsh-guts.sh`. The certified chain C1–C5.4
replaces them. The one helper the certified scripts used, `exponent(R)` (a basis choice, valid
for any a > 0), now lives in `certified_exponent.py`. Their witness JSON stays here as
comparison data only: `certify_c3.py` and `certify_c54.py` check that the old exploratory
values fall inside the certified intervals.

## Outside the C3 window: what a proof of H_cut needs (2026-12-20)

The lower bounds use H_w ≥ c_min(−d²/dR²) + M′ on the whole half-line, so switching the corrections on outside [3/5, 61/10] needs two facts there:

1. **Potential corrections.** ΔU = E_ad + E_MV + E_D ≥ −δ, with M′ ≤ U~ − δ. E_ad ≥ 0 and E_D ≥ 0. For E_MV = −(α²/2)⟨(E−V)²⟩, the following bounds are proved for every R:
   - sT + V ≥ −2/s (each Coulomb centre with half of sT is a hydrogen problem), and E_el ≤ −1/2, so T ≤ 7 at s = 1/2.
   - Hardy gives ⟨r_K⁻²⟩ ≤ 8T, so ⟨V²⟩ ≤ 224.
   - E⟨V⟩ > 0, so ⟨(E−V)²⟩ ≤ E² + ⟨V²⟩ ≤ 228.

   Together these give E_MV ≥ −114α² ≈ −6.07 × 10⁻³ E_h. The margin U~ − M is 0.405 E_h below R = 0.4 and 0.0268 E_h on the C2 envelope cells outside the window, so δ = 6.07 × 10⁻³ fits for R ≤ 29. Beyond R = 29 the margin E_el,lo(29) − (c + D) is only 8.6 × 10⁻⁵ E_h. This would need ⟨(E−V)²⟩ ≤ 3.2 uniformly for R ≥ 29, against the hydrogen value 1.25. The crude chain above loses a factor of about 180.
2. **Mass correction.** c(R) ≥ c_min, that is W_∥(R) ≤ μ²(1/(2μ) − c_min). Inside the window W_∥ is at most about 0.083, at R = 0.6. As R → ∞, W_∥ tends to the atomic value (reduced mass M/2 → M(M+1)/(2M+1)), which exceeds it. So c_min must be lowered by a proved global bound on W_∥, and the Kato–Temple gap re-checked. No such global bound is in hand.

Item 2, and item 1 for R > 29, are research steps. Until they are done, H_cut stays a named hypothesis outside every proof.

### Potential part of H_cut: proved for every R (2026-12-20, issue 16411)

Script: [`certify_hcut_potential.py`](../../../computations/probes/h2plus/certify_hcut_potential.py); witness: `h2plus-hcut-potential.witness.json`. Everything is exact rationals.

The crude bound ΔU ≥ −114α² (about −6.07 × 10⁻³ E_h) now holds against a Morse comparison shifted down by DC = 61/10000 E_h. Shifting Morse down keeps M_s ≤ M ≤ U~, so every C3 and C5.4c comparison stays valid. With the shift, U~ − M_s exceeds 114α² everywhere outside the window:

| Region | Margin (E_h) |
|---|---|
| C2 cells outside the window | 0.0329 |
| [1/5, 2/5] | 0.411 |
| below 1/5 | 1.93 |
| R > 29 | 0.00619 |

The shift lowers the Kato–Temple gap bound, but the shifted Morse level E_{v+1} still lies above every certified level λ_{N,v} (N, v ≤ 2) by at least 6.4 × 10⁻⁴ E_h.

**What is left of H_cut: the mass correction.** The lower bounds need c(R) ≥ c_min on the whole half-line, that is W_∥(R) ≤ W_glob. Lowering c_min to 1/(2μ) − W_glob/μ² rescales the Morse level offsets, about 0.03 E_h, by 2W_glob/μ. This is an estimate, still to be proved: against the 6.4 × 10⁻⁴ gap margin, even a crude W_glob of about 8 would do. The proposed route is W_∥ ≤ ‖Q∂_Rψ‖²/g, with a proved R-uniform Σ_g gap g and a proved bound on ‖∂_Rψ‖. Neither is in hand yet.

### Localising the gap step: the mass correction is only needed as c ≥ 0 (2026-12-22, issue 16411)

Script: [`certify_hcut_ims.py`](../../../computations/probes/h2plus/certify_hcut_ims.py); witness: `h2plus-hcut-ims.witness.json`. Everything is exact rationals.

The lower bounds need only one fact about the operator H_full, which has the corrections switched on for every R: it has at most k + 1 eigenvalues below β_k = E_{k+1}(M′). The C5.4c route proves this from H ≥ c_min(−d²/dR²) + M′ on the whole half-line, and that is what forced a global bound on W_∥. An IMS localisation in R gives the same count while using W_∥ only inside the window.

**Partition.** Take J_in = sin θ and J_out = cos θ. θ rises linearly from 0 to π/2 on T_lo = [3/5, 9/10], equals π/2 up to R = 4, and falls back to 0 on T_hi = [4, 61/10]. So J_in lives in the window and J_in² + J_out² = 1. For the kinetic term −(d/dR)c(d/dR), the IMS formula gives

H_full = J_in H_full J_in + J_out H_full J_out − e,  with e = c θ′².

Since W_∥ ≥ 0, c ≤ 1/(2μ). With π/2 < 11/7, this gives e ≤ 0.0149 E_h on T_lo and e ≤ 3.05 × 10⁻⁴ E_h on T_hi.

**Inside.** J_in f lives in the window, where H_full = H_cut, c ≥ c_min and c_⊥ ≥ 0. So the comparison with h = c_min(−d²) + M′ goes through as in C5.4c, provided the potential margin U_lo + ΔU_lo − M′ also covers e on the transitions. It does, cell by cell: the smallest margin is 0.0099 E_h on T_lo and 0.0089 E_h on T_hi.

**Outside.** J_out f lives in [0, 9/10] ∪ [4, ∞). If c ≥ 0 and c_⊥ ≥ 0 there, then the kinetic and rotational terms are non-negative and can be dropped. What is left is the potential, which beats the largest β (−0.5703 E_h) everywhere J_out lives:
- by 0.024 E_h on T_hi;
- by 0.165 E_h on T_lo;
- by 0.053 E_h on the C2 cells off the window;
- by 0.030 E_h beyond the C2 range.

These use ΔU ≥ −114α² from the potential part above. The Morse shift DC is no longer needed, though it does no harm.

**Count.** Since f ↦ (J_in f, J_out f) is an isometry, q_full(f) ≥ q_h(J_in f) + β‖J_out f‖². By min-max, H_full then has no more eigenvalues below β than h has. That is the Kato–Temple gap fact for every v ≤ 2 and N ≤ 2.

The C5.4c upper bounds are unchanged, because their trial functions vanish outside the window.

**What is left of H_cut.** One qualitative hypothesis remains, H_pos: c ≥ 0 and c_⊥ ≥ 0 outside the window. That is, W_∥(R) ≤ μ/2 ≈ 459 and W_⊥(R)/R² ≤ μ/2 for R < 3/5 and R > 61/10. The probe values are about 0.1. Without H_pos, the effective Hamiltonian is not bounded below, so H_pos is also the condition for the model to make sense.

The earlier requirement was much stronger: W_∥ ≤ about 8 everywhere, together with a Morse shift. A proof of H_pos still needs an R-uniform gap in the Σ_g and Π_g sectors outside the window, together with a bound on ‖∂_Rψ‖. The literature search found no rigorous R-uniform bound for H2+ of this kind (2026-12-22). Two results are near but neither gives one: Gherghe, [arXiv:2407.04640](https://arxiv.org/abs/2407.04640), proves a spectral gap for bosonic neutral molecules; Mátyus, [arXiv:1811.01186](https://arxiv.org/abs/1811.01186), computes the mass correction numerically.

### H_pos above the window: proved (2026-12-22, issue 16411)

Script: [`certify_hpos_large.py`](../../../computations/probes/h2plus/certify_hpos_large.py); witness: `h2plus-hpos-large.witness.json`. Everything is exact rationals. Result: for every R ≥ 61/10, W_∥ ≤ 54.6 and W_⊥/R² ≤ 7.5. The limit H_pos asks for is μ/2 ≈ 459.

**The identity.** Coulomb homogeneity, V(λr; λR) = V(r; R)/λ, gives r·∇V + R ∂_R V = −V. With D = r·∇ and [D, −Δ/2] = Δ, this becomes R ∂_R V = −H − T − [D, H]. Put this into first-order perturbation theory and write 𝓡 = (H − E)⁻¹Q on Σ_g. Then

∂_R ψ = (1/R) [ 𝓡 Q T ψ − Q D ψ ].

This is the decomposition C5.3a already uses. Since D = −([H, r²] + 3)/2, the IMS identity turns the D term into a pure expectation, with no gap in it: ⟨QDψ, 𝓡 QDψ⟩ = ⟨r²⟩/2. Hence

W_∥ ≤ ( √(⟨r²⟩/2) + √(Var V / g³) )² / R².

**The inputs.** All of them are proved:
- Var V ≤ 32T − E_hi², by Hardy.
- T ≤ (E_hi − E_lo/s)/(1 − s). This uses scaling and the monotonicity of the electronic energy in R (Lieb–Simon, as cited in C3).
- √⟨r²⟩ ≤ (1 + √(1 + |E|(1/2 + c)))/|E|, with c = R + R²(T + |E|)/4. This comes from the IMS identity with F = min(r, n).
- W_⊥ ≤ ⟨L²⟩/(2g_Π), with ⟨L²⟩ ≤ 1 + 2(2√⟨r²⟩ + c), because L²/r² ≤ −Δ.

**The gaps.**
- Σ_g: the cell certificate `certified_cell.gap_cell` on 46 cells from 6.1 to 29.
- Beyond 29, for Σ_g, and for Π_g everywhere: an IMS split of electron space at the midplane, against hydrogen at each nucleus. It gives a second gerade level, and a lowest m = 1 level, of at least −1/8 − 4/R − π²/(2R²).

Every tail bound is monotone in R, so its value at R = 29 covers the whole tail.

**H_pos below the window, R < 3/5 (the obstacle, as first met).** There the 1/R² in the identity hurts. The Hardy-route bound W ≤ 32T/(κg²) needs a Σ_g gap of about 1.4 E_h, close to the true value. The cell gap certificate fails below R ≈ 0.3, because its radial constant grows like (R/p)², with p = R√(−β/2). The united-atom comparison H(R) ≥ (1 − 8R)T − 2/r gives a gap only for R ≲ 0.08.

**Diagnosis below R ≈ 0.3 (2026-12-22).** At R = 0.2 and β = −1, the Ritz values of the separated problems already show the gap with room to spare. The radial top Ritz value is 0.75, against an angular second of −5.99, and the radial second is −0.86, against an angular top of 0.0067. What fails is the rigorous upper bound on the radial side: the residual term K/(μ − c) adds positive pivots, for every weight b in [1/16, 2] and every basis size N ≤ 40. The radial solution behaves like ξ^σ e^{−pξ} with σ = R/p − 1 = √(2/(−β)) − 1. For β ≠ −1/2 this σ is not an integer, so the polynomial × e^{−bt} basis converges only algebraically. Two consequences follow:
- The monotonicity of Lieb–Simon (J. Phys. B 11, 1978) and of Lieb (J. Phys. B 15, 1982) covers the ground state only, so it gives no lower bound on the second Σ_g level.
- Three routes remain open. One is a radial basis carrying the factor ξ^σ; at β = −1/2, σ = 1 and the basis stays polynomial. Another is a united-atom (spherical) Temple bound for the second gerade level. The last is exploiting that u = 𝓡QTψ − QDψ vanishes at R = 0 (the He⁺ virial), so W stays bounded as R → 0.

**Route chosen for R < 0.3: repair the radial bound (2026-12-22).** The angular half of the separated certificate works at small R, and the Ritz margins are wide, so the failure is local to one inequality.

*Direction of the inequalities.* The radial operator M_ξ is bounded above. `gap_cell` proves the gap by showing that its top eigenvalues lie below thresholds, `top_below` and `second_below`, and those are upper bounds. Any change that enlarges the form domain can only raise the top eigenvalues of a form bounded above, by min-max. That covers a Neumann cut, or an IMS partition X ↦ (χX, ηX), whose localisation error a·θ′² is added to the potential. So these changes give valid upper bounds. A Dirichlet cut would give lower bounds, the wrong direction, and is not used. Restricting the interior piece to functions that vanish at L is not a Dirichlet cut, because that is exactly the space χX lives in.

*What was tried, and why it fails.*
1. **Neumann cut at L, polynomial basis with v′(L) = 0.** The Ritz values are right, but the residual K is dominated by the one direction in P_{N+1} orthogonal to the basis. That direction is a boundary layer at L, and every Mv overlaps it.
2. **IMS cut with interior X = (L − t)Y, in L²((L − t)² dt).** Here the tail operator is Jacobi P^{(2,0)}, whose eigenvalues are −(2/L)n(n+3), so the tail bound c grows quadratically. The Ritz values are 0.753 and −0.860 at R = 0.21, matching the full-line values. But M_ξ X_v / (L − t) has a pole at L, because M_ξ X_v(L) ≠ 0. Its polynomial residual grows like N⁶, against diagonal terms of order N³.
3. **The Laguerre basis on [0, ∞).** M_ξ is pentadiagonal there and the residual grows like N⁴. The diagonal grows like −1.5N², but the proved tail bound c grows only like −4pN.

*Next.* Prove a quadratic tail bound for route 3 directly. In the Laguerre basis the tail of M_ξ is an explicit banded matrix whose entries are quadratic in n. A bound on its symbol, with explicit corrections for the slowly varying coefficients, would give c ≈ −κN² and close the certificate.

**Route 3 (the Laguerre tail) cannot close (2026-12-22).** At R = 0.21 and b = p, Galerkin on Laguerre indices N+1 … 60 gives lower bounds on the supremum of the form over the tail W = span{ψ_n : n > N}:

| N | sup over W ≥ | proved bound c = −2p(2N+3) + k |
|---|---|---|
| 10 | −15.8 | −6.5 |
| 20 | −27.4 | −12.2 |
| 30 | −43.7 | −17.8 |

The true supremum therefore grows only linearly in N. Functions in W concentrated near t = 0 keep it linear, because there the kinetic term t·X′² is weak. So no quadratic tail bound exists. The single-scalar Schur certificate needs K_NN ≤ (μ − c)(μ − M_NN). Here K_NN ~ N⁴, from the t-multiplication leakage, while (μ − c)(μ − M_NN) ~ (pN)·N². That fails for every N once p is small, which is a limit of the method, not of the basis size.

**United-atom Temple: also out.** It needs a lower bound on the third gerade level, about −0.4, for R ≤ 0.3. The only proved comparison, H(R) ≥ (1 − s)T − 2/r with s ≥ 8R, requires R < 1/8.

**Next route: validated Sturm–Liouville shooting.** Both separated equations are 1D. Their eigenvalue counts above μ follow from the oscillation theorem by counting zeros, through the Prüfer angle, of the solution regular at ξ = 1 (respectively η = ±1). This needs:
- rigorous integration of a linear ODE, with exact-rational Taylor models and remainder bounds;
- a Frobenius series at the regular singular point ξ = 1;
- an asymptotic bound for large ξ, where the potential −p²ξ² dominates.

This is standard validated numerics. It avoids basis-truncation leakage entirely.

### H_pos below the window: proved (2026-12-22, issue 16411)

With this, H_pos holds for every R outside the window, and H_cut is proved.

**Gap.** `validated_radial.py` is a validated Sturm–Liouville integrator for the radial separated equation. It uses a Frobenius start at ξ = 1, exact-rational Taylor steps with majorant tail bounds, and the oscillation theorem (Weidmann, LNM 1258, Thm 14.10). It counts radial eigenvalues above μ exactly. It was tested first on two radial problems with known spectra (R = 4/3, p = 2/3 and R = p = 1/2): all six counts are correct. `gap_small.py` replaces the radial Schur certificate in `gap_cell` by this count. It proves a lower bound β on the second Σ_g level on 72 cells covering [1/50, 3/5] (β between −3/5 and −11/20, 499 s). Below R = 1/50 it uses the united-atom bound −1/(2(1 − 8R)) ≥ −25/42. Witness `h2plus-gap-small.witness.json`.

**Energy.** `energy_small.py` proves E(R) ≥ −2p²/R² by showing f(p) < 0 for the separated eigenvalue sum. The angular side uses the Schur certificate and the radial side uses the validated count. The upper bound is a 1s trial function; E ≥ −2 is used throughout (He⁺, monotonicity).

**Kinetic energy.** Taking the dilation identity's expectation, with Hellmann–Feynman, gives the virial relation T = −E − R·E′(R). Since E′ ≥ 0 (Lieb–Simon), T ≤ −E ≤ −E_lo. This replaces the scaling bound and removes about 25% from every W bound.

**W bounds.** `certify_hpos_small.py`:
- W_∥: the smaller of the Hardy route, 32T/(κg²), and the dilation route.
- W_⊥/R²: rotating the nuclei gives L_xψ = i R_Π wψ, with |w| ≤ Σ_K (R/2)/r_K². The same Hardy chain gives W_⊥/R² ≤ 32T/(κ_Π g_Π²), with g_Π = −1/2 − E_hi from C5.3b. The ⟨L²⟩ route is used where it is smaller.

The results over 0 < R ≤ 3/5, in exact rationals: max W_∥ = 364.4 and max W_⊥/R² = 270.2, both below μ/2 = 459.04. Witness `h2plus-hpos-small.witness.json`.
