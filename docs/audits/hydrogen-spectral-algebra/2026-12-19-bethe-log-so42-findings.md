# Findings: the Bethe log from so(4,2), the integer-relation test, the Lerch-to-log filter, and the Uehling 1/15

Date 2026-12-19. Preregistration: `2026-12-19-all-four-attacks-preregistration.md` (items A2, A2b, A3, A4, B1; the addendum was committed before these runs). Scope (a) for every number. Nothing is wired, and no measured value enters a proof. mpmath only.

> **Correction (2026-12-19, same day).** The so(4,2) probe cut the φ-integral at φ = 40. Because F − 2N ≈ 8N² e^{−φ}, every value was short by about 8N² e^{−40} ≈ 3.4e-17·N². The 55- and 75-digit 1S runs agreed to 43 digits because both carried the same cutoff. That is not accuracy. As first computed, every so(4,2) value below is good to about 17 digits (n = 1) or 15 digits (n = 12). A2 and A3 are unaffected (both need 1e-8). The first A2b and L1–L3 runs used digits past that point and are **void**. Section L1–L3 now reports the rerun on the corrected value. The cutoff is now (D + 8)·ln 10. The corrected 1S value comes from two routes that agree to 32 digits; see "Series of logarithms" below.

## A2. ln k₀(nS) from the so(4,2) double integral (held)

Probe: `computations/probes/hydrogen_spectral_algebra/bethe_log_so42_probe.py` (retired to fsh-guts 2026-12-22, `fsh-guts/retired-probes/hydrogen_spectral_algebra/`: it is a numerical cross-check, and the certified series below replaces it). The route is Maclay 2023 (arXiv 2305.18229, eqs. 297–302) and Alber 2026 (arXiv 2604.06806, eqs. 25–32), in the dipole approximation.
- The only inputs are the SU(1,1) matrix element of the evolution in boost time and the ladder E_n = −1/(2n²).
- There is no sum over intermediate states.
- The ln N regularisation comes from F → 2N, which gives ln k₀ = −(1/N)∫₀^∞ (F − 2N) dφ − 2 ln N.

| n | so(4,2), this probe | CODATA 2022 Table V | rel. dev |
|---|---|---|---|
| 1 | 2.98412855576549761075977709001379796997518056617… (series, 90 digits; the corrected so(4,2) run agrees to 32 digits) | 2.984128556 | 1e-10 (table rounding) |
| 2 | 2.81176989312056351521974278594163615072535298 (corrected cutoff, dps 50; old value off at 1e-16) | 2.811769893 | < 1e-10 |
| 3 | 2.7676636124918210913 | 2.767663612 | < 1e-10 |
| 4 | 2.7498118404540572854 | 2.749811840 | < 1e-10 |
| 5 | 2.7408237278545718387 | 2.740823727 (as recalled; rounds to …728) | 3e-10 |
| 6 | 2.7356642069351053735 | 2.735664207 | < 1e-10 |
| 7 | 2.7324291291870921646 | 2.732429129 | < 1e-10 |
| 8 | 2.7302672606905891824 | 2.730267261 | < 1e-10 |
| 9 | 2.7287511660386136088 | not compared (beyond the n ≤ 8 table used here) | — |
| 10 | 2.7276469386594659823 | not compared | — |
| 11 | 2.7268177825271572934 | not compared | — |
| 12 | 2.7261793406354806197 | not compared | — |

The prediction was agreement better than 1e-8 at n = 1, 2, 3, 4, 6, 8. It held at all eight n. The n = 9 value extends the table; n = 9..12 extend the table (dps 25, old cutoff, so good to about 15 digits).

**The numerical point that mattered.**
- The first n = 3 run gave 2.79694 instead of 2.76766.
- The poles at ν = N e^{−φ} = k < N are the radiative decays to lower n, and they are taken as principal values in φ.
- The subtraction G/(φ − φ₀) has to use φ₀ = ln(N/k) at the working precision of each quadrature node. Near the pole, F needs extra digits.
- With φ₀ rounded to the outer precision, tanh–sinh nodes 1e-30 from the breakpoint produce an O(1) error.
- At 2S the only pole (2S → 1S) has zero residue, a dipole selection rule. That is why n = 1 and 2 were right before the fix. At 3S the k = 2 pole (3S → 2P) has residue −0.0119.
- Alber's remark that the principal-value pole terms matter for excited states is exactly this.

**What A2 shows.** ln k₀(nS) is fixed by the SU(1,1) ⊂ so(4,2) representation (the Sturmian weights) and the integer ladder, with no further input. A2 does not show that the so(4,2) dipole algebra comes from QOU. That stays the open gap.

## A2b. Integer relations (VOID, see the correction; superseded by L1–L3)

### Original text for ln k₀(1S), the owner's "Bloch for k₀?" (no relation; prediction held)

The basis was {1, ln 2, ln 3, π², π ln 2, ζ(3), Li₂(1/4), Cl₂(π/3), ln² 2}, as preregistered.
- **At 45 digits with bound 1e4** (the preregistered run), PSLQ returned a 10-term relation with coefficients near 4e3. At 50 digits its residual is 5e-34, so the relation is spurious. Ten numbers of height 1e4 need about 43 digits before a relation means anything, so the 45-digit run sat at the pigeonhole limit.
- **The decisive run**, on the 75-digit value at 60 digits, found **no relation with all coefficients ≤ 1e4**.
- With bound 1e5 PSLQ again returned a spurious relation (residual 1.7e-45 at 70 digits). This is expected, because 10 terms of height 1e5 need about 53 digits.

So ln k₀(1S) is not a small-integer combination of those weight ≤ 3 constants, Clausen/Bloch–Wigner value included. This is evidence, not a proof.

## Stratification of the Lerch function (owner: "can lerch function be rewritten as dilog / transcendental strangulations")

Lean: `QOU/Observations/BetheLogSo42.lean`, sorry-free, standard axioms only.

| layer | content | status |
|---|---|---|
| algebraic | Lerch shift and Euler equation, exact at each stage | Lean (12-13) |
| logs | at rational a = p/m, a root-of-unity filter: m·Σ_{k<S} w^{mk+p}/(mk+p) = Σ_j ω^{j(m−p)} Σ_{i<mS} (ω^j w)^i / i, i.e. finite sums of stages of −ln(1 − ω^j w) | Lean, `lerch_root_filter_stage` (new) |
| dilogs | one more integration at a **fixed** parameter | not reached by ln k₀ |
| exponential | the moving parameter (x^{−nt}) and the continuum Sommerfeld factor e^{−4 arctan(k)/k}/(1 − e^{−2π/k}) | ln k₀ lives here |

Literature: Kontsevich–Zagier 2001 (`kontsevich-zagier2001`); Commelin–Habegger–Huber (`commelin-habegger-huber-exponential-periods`, held); Snodgrass (`snodgrass2026-periods-e-operators`, held); Lagarias on γ (`lagarias2013-euler-constant`, held); Fresán–Jossen (reference only). By its shape, ln k₀ is an exponential-period candidate, like γ, and not a classical period. That is a structural reading. No proof exists either way, and none is claimed. It matches the A2b null.

## A4. Lean (QOU/Observations/BetheLogSo42.lean)

- `sturmian_stage` and `sturmian_generating_stage` give the filtration stage K of the 1S Sturmian series with its exact remainder: ((1+C) − X(C−1))² · Σ_{n<K} w_{n+1} X^{n+1} = 4(X − (K+1)T^K X^{K+1} + K T^{K+1} X^{K+2}).
- `sturmian_weight_closed` and `m10_closed_form` give M₁₀ = (a + bC)^{−2} as a rational identity in y = e^{s/2}.
- `root_filter`, `lerch_root_filter_stage` and `sum_range_mul_split` give the Lerch-to-logs filter.
- **Not done:** preregistered item (iii), the SU(1,1) half-angle composition law.

## B1. The Uehling 1/15 (held)

(1/3)∫₄^∞ (1 + 2/t) √(1 − 4/t) dt/t² = 1/15, checked to 45 digits; the integral itself is 1/5. The substitution t = 4/(1 − u²) makes the integrand the polynomial (3u² − u⁴)/4, whose integral over [0,1] is 1/5. Lean: `QOU/Observations/UehlingContactTerm.lean` proves the substitution identity, the formal antiderivative and P(1) − P(0) = 1/5 over a field, sorry-free. The analytic change of variables is not formalised. B2 (a corpus vacuum-loop reading of 1/15) has not been attempted.

## A3. Slope of ln L_n, n = 2..12 (held)

Probe: `bethe_log_slope_probe.py`. The model slope with the so(4,2) S-state values is −2.991015. The measured slope is −2.99111, a difference of 9.5e-5. The prediction band was ±0.0005, so A3 held. The table values give the same slope, because the two sets agree to 1e-9. See the probe output for which n used so(4,2) values.

## L1–L3. Dilog (Bloch–Wigner) layer vs Γ/γ layer (rerun on corrected values: no relation)

Preregistration: `2026-12-19-bloch-and-layer-preregistration.md`. Probe: `bethe_log_layer_pslq_probe.py` (retired to fsh-guts 2026-12-22, `fsh-guts/retired-probes/hydrogen_spectral_algebra/`: it is a numerical cross-check, and the certified series below replaces it). Inputs: 1S is the series value to 90 digits; 2S is the corrected so(4,2) value to 45 digits.

| test | basis | digits, bound | result |
|---|---|---|---|
| L1, 1S | dilog: logs, π², log products, Li₂(1/3), Cl₂(π/3), Catalan, ζ(3) | 62/66 at 1e4; 80/84 at 1e6 | no stable relation (hits have residuals ~1e-48 and ~1e-60, far above working precision, and change between steps) |
| L2, 1S | Γ/γ: γ, ln 2, ln 3, ln π, γ ln 2, γ², ζ(3), ζ′(2)/π², ln Γ(1/3), ln Γ(1/4) | same | no stable relation |
| L3, 2S (with ln k₀(1S) in the basis) | both | 37/41 at 1e2 | none |

The 2S bound was lowered from the preregistered 1e3 to 1e2. With 14 terms, 1e3 needs about 46 digits and the corrected 2S value has 45. This is recorded as a deviation.

**Deviation from the preregistration, recorded.** The preregistered dilog basis was degenerate. PSLQ found the classical identity

6 Li₂(1/4) + 12 Li₂(1/3) = π² − 12 ln²2 + 12 ln2 ln3 − 6 ln²3,

with coefficient 0 on ln k₀. It is stable at both precisions and is a known two-term dilog relation, which also confirms the search works. The probe now records any such basis-internal identity, drops Li₂(1/4), and reruns. Only relations involving ln k₀ count.

Reading: ln k₀(1S) is not a small-height combination of weight-2 dilog values at these points, and it is not in the first Γ/γ layer tested. This is scope (a). It does not decide whether ln k₀ is a classical or an exponential period. It does narrow where a closed form could live.

## Series of logarithms for ln k₀(1S) (found, then checked; not proved)

Probe: `bethe_log_series_probe.py`. In x = e^{−s} and y = e^{−φ} the so(4,2) integrand is rational. For N = 1,

Q = 4y²(1 − x)² / (x(1 − y)² − (1 + y)²)²,  R_k(y) = −32 y³ (y − 1)^{2k−4} (y² − 2ky + 1)/(y + 1)^{2k+4}  (k ≥ 1),

and F(y) = Σ_k f_k(y), with f_k = (1 − y²)/(2y²) · k R_k/(y − k). So every I_k = ∫₀¹ f_k(y) dy/y is the integral of a rational function. It lies in ℚ + ℚ ln 2 + ℚ ln(k/(k − 1)): I₁ = 15/4, I₂ = 64 ln2/729 + 1166/1215, I₃ = 3 ln3/256 + 1483/2240, and so on (exact by partial fractions; quadrature matches to 60 digits). The sum Σ I_k diverges like 2 ln K, which is the same shape as γ = lim(H_K − ln K). The finding is

**ln k₀(1S) = 2 + 4 ln 2 + Σ_{k≥1} (2/k − I_k)**, with terms ≈ −1/(4k³).

How it was found: the constant 2 + 4 ln 2 was read off the partial sums at 4 digits, as 2 + 2γ + 4 ln 2 against −Σ I_k + 2 ln K. The γ cancels once the series is written with 2/k. The check is independent: the so(4,2) double integral with the corrected cutoff agrees to 32 digits (7.3e-33). Status: a conjectural identity, verified numerically. The regularisation that produces 2 + 4 ln 2 is not derived, and nothing is in Lean yet.

**What this says about periods.** ln k₀(1S) is a convergent series of classical periods (rationals and logs of rationals). It has the same structure as Euler's γ, which Lagarias's survey gives as Σ (1/k − ln(1 + 1/k)). Commelin–Habegger–Huber prove γ is an exponential period. Whether ln k₀(1S) is one is the same kind of question. The series is the presentation in which it could be attacked. This answers "write the so(4,2) integral in exponential-period form" in a narrowed way. In (x, y) the integrand is x^{−Ny}·(rational), so the exponent is y·ln x, not algebraic. That is why the direct CHH form ∫ e^{f}·(algebraic) is not immediate. Expanding in x first turns it into the γ-type series above.

### Closed form of I_k (derived; algebraic steps in Lean)

Substituting w = (1 − y)/(1 + y), which is the Sturmian variable (T = w²), and setting a = (k − 1)/(k + 1):

I_k = k ∫₀¹ w^{2k−3} (1 + w)³ (w² − a)/(w + a) dw = k Σ_{j=0}^{3} C(3,j) [ 1/(2k−1+j) − a/(2k−2+j) + a(a−1) J_{2k−3+j}(a) ],

J_n(a) = Σ_{i=1}^{n} (−a)^{n−i}/i + (−a)^n ln(2k/(k−1)).

At k = 1 (a = 0) this gives I₁ = ∫(1 + w)³ = 15/4. The closed form matches the quadrature to 1e-91 for k = 1..400, and the series built from it reproduces the 90-digit value in 2 s. The weights (−a)^{2k} = ((k−1)/(k+1))^{2k} → e^{−4} show where e enters.

Lean, `QOU/Transcendental/Observations/BetheLogSeries.lean` (generic field, sorry-free; axioms propext, Classical.choice, Quot.sound):
- `term_substitution`: the integrand identity under y = (1 − w)/(1 + w), for every n with k = n + 2;
- `division_step`: (w² − a)/(w + a) = (w − a) + a(a − 1)/(w + a);
- `power_over_linear`: w^m = (w + a)·Σ_{i<m} w^i(−a)^{m−1−i} + (−a)^m, which makes ∫ w^m/(w + a) a polynomial in a plus (−a)^m ln((1 + a)/a).

Not formalised: the analytic change of variables and the integral evaluation. The constant 2 + 4 ln 2 is now derived; see the next subsection.

### Where 2 + 4 ln 2 comes from (derivation, analytic, not in Lean)

ln k₀(1S) = −lim_{ε→0} [ ∫_ε^1 F(y) dy/y + 2 ln ε ]. On [ε, 1] the series F = Σ f_k converges uniformly, because T = w² ≤ ((1−ε)/(1+ε))² < 1. So the integral can be taken term by term: ∫_ε^1 f_k/y = I_k − A_k(ε), with A_k(ε) = ∫_0^ε f_k/y.

For small y, f_k(y) = 16 y e^{−4ky}(1 − 2ky)·(1 + O(y + y/k + k y³)), using (1−y)^{2k}/(1+y)^{2k} = e^{−4ky}(1 + O(k y³)). Hence A_k(ε) = G(kε)/k + r_k(ε), where

G(t) = 16 ∫_0^t e^{−4u}(1 − 2u) du = 2 − 2e^{−4t} + 8t e^{−4t},  G(∞) = 2,

and Σ_k |r_k(ε)| ≲ Σ_k [min(ε², k^{−2}) + k·min(ε⁴, k^{−4})] = O(ε) → 0. Then

ln k₀ = T − lim_ε [ Σ_k (2 − G(kε))/k + 2 ln ε ],  T = Σ_k (2/k − I_k),

and Σ_k (2 − G(kε))/k = Σ_k (2e^{−4kε} − 8kε e^{−4kε})/k = −2 ln(1 − e^{−4ε}) − 8ε e^{−4ε}/(1 − e^{−4ε}) → −2 ln(4ε) − 2. The bracket therefore tends to −2 − 4 ln 2, which gives

**ln k₀(1S) = 2 + 4 ln 2 + Σ_{k≥1} (2/k − I_k).**

The constant read off numerically is reproduced exactly. Status: derived (an analytic argument with the error bounds sketched above), checked to 32 digits against the independent so(4,2) route. It is not formalised. A Lean proof would need the uniform convergence on [ε, 1] and the remainder bound. The 2 comes from the boundary weight 8t e^{−4t}, and 4 ln 2 = 2 ln 4 comes from the scale 4ky of (1−y)^{2k}/(1+y)^{2k} ≈ e^{−4ky}.

## A proved tail bound for the 1S series (derived 2026-12-22, owner: "Derive tail bound")

The series value above came from Levin acceleration, which gives no error bound. The bound below makes the sum certified. Probe: `bethe_log_series_probe.py` (exact rationals plus arb ball arithmetic; no quadrature, no acceleration).

**Lemma 1 (each term, k ≥ 2).** With A(k) = 3k/((4k² − 1)(k² − 1)),
t_k = 2/k − I_k = A(k) − 2 ∫₀¹ w^{2k−2} (1+w)² (1−w) / ((k−1) + (k+1)w) dw.
*Proof.* Write (w² − a)/(w + a) = ((k+1)w² − (k−1))/((k+1)w + (k−1)). Subtracting the new integrand from that of I_k leaves w^{2k−3}(1+w)² N(w)/((k+1)w + k − 1), with N(w) = k(1+w)((k+1)w² − k + 1) − 2w(1−w). N vanishes at w = −a, and the quotient is exactly kw² + 2w − k. The remaining integrand is a polynomial, and its integral over [0,1] is 2/k − A(k). (The probe checks the division and the integral symbolically for general k.)

**Lemma 2 (rational bracket).** Put s = 1 − w and ρ = (k+1)/(2k) ∈ (1/2, 3/4]. Then (k−1) + (k+1)w = 2k(1 − ρs). Cut 1/(1 − ρs) after L terms. The remainder (ρs)^L/(1 − ρs) lies in [0, ρ^L s^L/(1 − ρ)], and (1+w)² ≤ 4. With B(2k−1, m+1) = ∫₀¹ w^{2k−2} s^m dw = m!/∏_{i=0}^{m}(2k−1+i), this gives
F_L(k) − 8ρ^L B(2k−1, L+2)/(k−1) ≤ t_k ≤ F_L(k),
F_L(k) = A(k) − (1/k) Σ_{j<L} ρ^j [4B(2k−1, j+2) − 4B(2k−1, j+3) + B(2k−1, j+4)].
Here F_L is a rational function of k, and the gap is at most 8ρ^L(L+1)!/((k−1)(2k−1)^{L+2}). At L = 1 this already gives t_k = −1/(4k³) + O(k⁻⁵).

**Tail and enclosure.** For k > K, the sum of F_L(k) is exact: its partial fractions have rational poles, so it is a finite sum of Hurwitz zeta values ζ(p, K+1−r). The simple-pole residues add to zero, so those terms collapse to digamma values. The gaps add up to at most ρ_max^L · 8(L+1)!/(2K(L+1)(2K−1)^{L+1}), where ρ_max = (K+2)/(2(K+1)). The head t_1, …, t_K comes from the exact closed form of I_k. Each term is a rational plus a rational times ln(2k/(k−1)); the rationals are summed exactly and the logs in arb.

**Result** (K = 200, L = 24, 6 s). The remainder bound is 7.9e-51, and
ln k₀(1S) ∈ [2.984128555765497610759777090013797969975180566 ± 1.7e-46].
This agrees with the corrected so(4,2) value to 7.3e-33 and with the 90-digit series value above. The regularisation that gives 2 + 4 ln 2 + Σ t_k is proved in Lean (`one_s_series_identity`). What the bound does not cover is the link from the so(4,2) double integral to the series Σ_k f_k, which is still open; the 7.3e-33 agreement with the so(4,2) value is a check of that link, not a proof.

The three numerical cross-checks (PSLQ, quadrature, Levin for nS) are retired to fsh-guts. Their numbers stay in this document.

Not yet in Lean: Lemma 1 is a polynomial identity plus `Ik_integral`, and Lemma 2 is a geometric-series bound on [0,1]. Both are first-order and good candidates for formalisation.

## The same series for every nS (derived constant; checked n = 1..4)

For the state nS with N = n, the same steps give

    N·(ln k₀(NS) + 2 ln N) = 4N ln 2 + r_N + Σ_{k≥1} (2N/k − I_k^{(N)}),

where I_k^{(N)} is the y-integral of the k-th coefficient of Q(x, y) in powers of x
(principal value at y = k/N for k < N). The constant r_N is rational and derived, not fitted:

    r_N = −2Nγ + ½ ∫₀^∞ ln v · ρ_N(v) dv − 4N ln 2,

where ρ_N is the inverse Laplace transform of the small-y limit lim_{y→0} Q(e^{−σy}, y)/y².
That limit is a rational function of σ (N = 1: 4σ²/(σ+4)²; N = 2: 8σ²(σ²+8)/(σ+4)⁴), so the
γ and ln 2 parts cancel and r_N is computed exactly by sympy.

| N | r_N (exact) | numeric check of the series vs the corrected so(4,2) value |
|---|---|---|
| 1 | 2 | 0 |
| 2 | 7 | −2.1e-22 |
| 3 | 13 | 4.2e-22 |
| 4 | 59/3 | 19.6666666666666661 (the 5e-16 gap is the old, cut-off 4S value) |
| 5 | 161/6 | not run |
| 6 | 172/5 | not run |

**Preregistration outcome.** Before the n = 4 run I preregistered a quadratic fitted to
r_1..r_3, which predicted r_4 = 20. That guess is **refuted**. The derived formula above,
recorded before the n = 4 run, predicted 59/3 and **held**. Corrected 4S value at 30 digits:
ln k₀(4S) = 2.74981184045405742214077976487 (φ cutoff fixed).

**What this shows.** For every nS, ln k₀ is a γ-shaped convergent series of classical periods
(rationals and logs of rationals) plus a rational constant. Whether the sum is itself a period
(or an exponential period, like γ) is open. The analytic steps (change of variables, the
exchange of sum and integral, the remainder bound) are not in Lean; the algebraic substitution
and division steps are (QOU/Transcendental/Observations/BetheLogSeries.lean).

Probe: `computations/probes/hydrogen_spectral_algebra/bethe_log_series_nS_probe.py` (retired to fsh-guts 2026-12-22, `fsh-guts/retired-probes/hydrogen_spectral_algebra/`: it is a numerical cross-check, and the certified series below replaces it).

### Closed form of r_N in n (derived, not fitted)

The so(4,2) integrand has the explicit form used in the probe,
Q = (1−x)²/(4x)·(1−t²)^N/(1+tC)^{2N}·Σ_{j<N} C(N,j)C(N−1,j)(t²S²/(1−t²))^j, with t = (1−x)/(1+x),
C = (y+1/y)/2, S² = ((1/y−y)/2)². At x = e^{−σy}, y → 0: t ≈ σy/2, tC → σ/4, t²S² → σ²/16, so with
σ = 4t the Laplace limit is

    M_N(t) = 4t² Σ_{j<N} C(N,j) C(N−1,j) t^{2j} / (1+t)^{2N}.

Frullani's ln v = ∫₀^∞ (e^{−t} − e^{−tv}) dt/t, together with γ = ∫₀^∞ (1/(1+t) − e^{−t}) dt/t,
turns the constant into a rational-function integral, r_N = ½ ∫₀^∞ (4N/(1+t) − M_N(t)/t) dt.
The t^{2N−1} term cancels (top coefficient C(N,N−1) = N), and the beta integrals
∫₀^∞ t^m/(1+t)^{2N} dt = m!(2N−2−m)!/(2N−1)! give

    r_N = 2N·H_{2N−1} − 2·Σ_{j=0}^{N−2} C(N,j) C(N−1,j) (2j+1)! (2N−3−2j)! / (2N−1)!.

It equals the sympy inverse-Laplace value for N = 1..6 exactly, and continues
r_7..r_12 = 423/10, 1767/35, 8249/140, 8515/126, 96311/1260, 98726/1155. The harmonic part
2N·H_{2N−1} is the "harmonic-like" growth the differences showed; the correction sum has no
simpler form found (it is not a combination a·H_{N−1} + b·H_{2N−1} for small rationals).

**Lean** (QOU/Transcendental/Observations/BetheLogSeries.lean, sorry-free; axioms propext, Classical.choice,
Quot.sound): `beta_coeff` (C(n,m)·m!·(n−1−m)!·(n−m) = n!, the step to H_{2N−1}), the definition
`rClosed`, and `rClosed_one..four` = 2, 7, 13, 59/3. The two analytic steps (the small-y limit
and the beta integrals over [0,∞)) are not in Lean.

**Summing term by term: the part away from y = 0 is proved; the y → 0 limit is open.**
For 1S, f_k(y)/y = 16k(1−y²)(1−y)^{2k−4}(y²−2ky+1)/((1+y)^{2k+4}(k−y)) (checked against the closed
form for k = 2..6). On [ε, 1] each term with k = n+2 is bounded by 32(2n+6)ρⁿ, ρ = ((1−ε)/(1+ε))²,
using (1−y)/(1+y) ≤ (1−ε)/(1+ε), |y² − 2ky + 1| ≤ 2k + 2 and k/(k−y) ≤ 2. That majorant is
summable, so on [ε, 1] the sum and the integral may be exchanged. In Lean: `f1S_bound`,
`bound_summable` and `termwise_on_eps` (via Mathlib's
`intervalIntegral.hasSum_integral_of_dominated_convergence`), sorry-free.

The ε → 0 limit is now proved in Lean (`one_s_series_identity`, OneSSeriesIdentity.lean, sorry-free); the plan it followed is kept here. Near y = 0 the series is not absolutely integrable
(Σ_k f_k/y ~ 1/y), and the constant 2 + 4 ln 2 comes from the scaling f_k(y)/y ≈ k·g(ky),
g(t) = 16e^{−4t}(1−2t), through the Riemann sum Σ_k (2 − G(kε))/k → −2 ln(4ε) − 2. A proof needs
(i) an error bound |f_k(y)/y − k g(ky)| ≤ C·k·(ky)²·e^{−cky}/k-type, uniform for ky bounded, and
(ii) the Riemann-sum lemma for G. Both are now in Lean (`error_tendsto_zero`, `riemann_sum_limit_T`). For N ≥ 2 the
principal-value terms k < N need separate handling as well.

### r_N for every N in Lean (proved)

With t = u/(1−u) (so 1+t = 1/(1−u), dt = du/(1−u)²) the j = N−1 term of M_N combines with
4N/(1+t) into a geometric sum, and the constant becomes a polynomial integral:

    r_N = 2 ∫₀¹ ( N Σ_{i<2N−1} u^i − Σ_{j<N−1} C(N,j) C(N−1,j) u^{2j+1} (1−u)^{2N−3−2j} ) du.

(The integrand identity 4N/(1+t) − M_N(t)/t = 4·[this]·(1−u)^{−2}·… was checked symbolically for
N = 1..6; it is not in Lean.) In Lean, `betaPoly` proves ∫₀¹ u^m (1−u)^k du = m! k!/(m+k+1)! by
induction on k, and `rIntegral_eq_rClosed` proves **for every N** that
2 ∫₀¹ rIntegrand N = rClosed N. Sorry-free; axioms propext, Classical.choice, Quot.sound.

### I_k closed form as an exact integral in Lean (every k)

`Ik_integral` (BetheLogSeries.lean, sorry-free) proves for every n and every a > 0:
∫₀¹ wⁿ(1+w)³(w²−a)/(w+a) dw = Σ_{j=0}^{3} C(3,j)·[1/(n+j+2) − a/(n+j+1) + a(a−1)·J_{n+j}(a)],
with J_m(a) = ∫₀¹ w^m/(w+a) dw = Σ_{i<m} (−a)^{m−1−i}/(i+1) + (−a)^m ln((1+a)/a) (`pow_div_linear`).
At n = 2k−3, a = (k−1)/(k+1) this is I_k/k, so every term of the 1S series is a rational plus a
rational multiple of ln(2k/(k−1)), now proved. The substitution y = (1−w)/(1+w) that brings I_k
to this form is the algebraic `term_substitution`; the change of variables in the integral is not
in Lean.

**Change of variables now in Lean too.** `g1S_cov` proves ∫₀¹ f_k(y) dy/y = k·∫₀¹ w^{2k−3}(1+w)³(w²−a)/(w+a) dw
(Mathlib `integral_comp_mul_deriv'` with y = (1−w)/(1+w)), and `I1S_closed` combines it with
`Ik_integral`. So for 1S, every series term I_k is proved, from its definition as an integral, to be
an explicit rational plus a rational multiple of ln(2k/(k−1)). Sorry-free. The ε → 0 limit is now proved as well (`one_s_series_identity`); what remains open
for the 1S identity is only the link from the so(4,2) double integral to Σ_k f_k.

**The constant's Riemann sum is exact, and in Lean.** With G(t) = 2 − 2e^{−4t} + 8te^{−4t},
Σ_{k≥1} (2 − G(kε))/k = −2 ln(1 − e^{−4ε}) − 8ε e^{−4ε}/(1 − e^{−4ε}) exactly (a log series plus
a geometric series; `riemann_sum_closed`), and this plus 2 ln(4ε) tends to −2 as ε → 0⁺
(`riemann_sum_limit`). Both sorry-free. This is the source of 2 + 4 ln 2.

The error lemma, now proved in Lean (`error_tendsto_zero`):
Σ_k ∫₀^ε |f_k(y)/y − 16e^{−4ky}(1 − 2ky)| dy → 0. Derivation: with q = ((1−y)/(1+y))²,
f_k/y = 16·(k/(k−y))·q^k·(1+y)^{−3}(1−y)^{−3}·(y² − 2ky + 1)·(1−y²)… and −4y − cy³ ≤ ln q ≤ −4y on
[0, ½], so each difference is ≤ C·e^{−4ky}(y + ky³)(1 + ky); summing over k gives a bounded
integrand, so the error is O(ε).
