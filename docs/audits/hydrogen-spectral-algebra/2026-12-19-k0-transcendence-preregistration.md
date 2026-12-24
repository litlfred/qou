# Preregistration: is the log part of each 1S truncation nonzero? (2026-12-19)

Written before the probe first runs.

**Object.** `truncation_transcendental` (Lean, `QOU/Transcendental/Observations/BetheLogSeries/TruncationTranscendental.lean`)
makes the level-`N` truncation `Σ_{n<N} (2/(n+2) − I_{n+2})` transcendental under `BakerRationalLogs`,
provided its log part `Λ_N = Σ_{n<N} bLog n · ln r_n` is nonzero, with `r_n = (2n+4)/(n+1)`.

**Test.** Exact, no floats. Compute `bLog n` as a `Fraction` from its definition. Write
`ln r_n = Σ_p (v_p(2n+4) − v_p(n+1)) ln p` and collect the coefficient `c_p(N)` of each prime.
Logs of distinct primes are linearly independent over ℚ (unique factorisation), so
`Λ_N ≠ 0` exactly when some `c_p(N) ≠ 0`.

**Range.** `N = 1 .. 200`.

**Prediction.** `Λ_N ≠ 0` for every `N` in range. A level with all `c_p(N) = 0` would be a
cancellation, reported as found.

**Scope.** (a) only. A finite check says nothing about `N → ∞` or about `k₀`.

## Result (2026-12-19, after the run)

**Probe.** `computations/probes/hydrogen_spectral_algebra/bethe_log_truncation_log_part_probe.py`
(exact, `Fraction` and `sympy.factorint`). `Λ_N ≠ 0` for every `N = 1 .. 200`; no level has all
`c_p(N) = 0`. First level: `bLog 0 = 32/729`, `c_2(1) = 64/729`. Prediction held.

**Superseded by a proof for all `N`.** The probe was preregistered before the closed form below
was found. `bLog n = (n+2)·α^(2n+2)·(1−α)^4` with `α = (n+1)/(n+3)`, so `bLog n > 0`; and
`r_n = (2n+4)/(n+1) > 1`, so `ln r_n > 0`. Hence `Λ_N > 0` for every `N ≥ 1`, with no
hypothesis. Lean: `truncation_log_part_pos` (sorry-free; axioms `propext`, `Classical.choice`,
`Quot.sound`).

**What is proved, and what is conditional.**

| statement | Lean | status |
|---|---|---|
| `I_{n+2} = aRat n + bLog n · ln r_n`, `aRat n, bLog n ∈ ℚ` | `I1S_log_form` | proved |
| `Σ_{n<N} bLog n · ln r_n > 0` for `N ≥ 1` | `truncation_log_part_pos` | proved |
| level-`N` truncation is transcendental | `truncation_transcendental` | conditional on `BakerRationalLogs` (Baker 1966; no instance) |

For positive rational arguments the rational combination of logs collapses to `(1/D)·ln R`
with `R ∈ ℚ_{>0}`, `R ≠ 1`, so Hermite–Lindemann already suffices; the class is stated in
Baker's form because that is the citable shape.

**`k₀` itself is open.** The limit `S = Σ_k (2/k − I_k)` is not a finite combination, so
nothing above reaches it. Two further findings, both scope (a):

- **PSLQ negative.** No integer relation was found between `S` and bases built from
  `1, ln 2, ln 3, π², ζ(3), Li₂(1/2), Li₂(1/3)` and products up to weight 3, at 60 digits.
  `S = −1.788460166474283626909151395818908302326819971…` (agreement to 1e−62 across two
  precisions).
- **Lerch shape.** Summing the integrands before integrating gives
  `Σ_k g_k(y) = 16/(1−y²)³ · [geometric in q + y(1−y²)·q·Φ(q, 1, 1−y)]`, with `Φ` the Lerch
  transcendent (checked at `y = 0.3` to 1e−40). Writing `Φ(q,1,1−y) = ∫₀¹ t^(−y)/(1−qt) dt`
  turns `S` into a double integral of an algebraic function times `t^(−y)`, an exponential
  period, not a polylogarithm at algebraic arguments. Whether it is transcendental is bean
  `qou-k0tr`.

## Follow-up (2026-12-19, 17:30 UTC, bean `qou-k0tr`)

**Correction to the "Lerch shape" bullet above.** That bullet called `S` an exponential
period. That claim is not established, and it is withdrawn. In
`∫∫ R(s)·t^(−y(s))/(1 − s²t) ds dt` (with `y = (1−s)/(1+s)`, `q = s²`) the exponent of `t`
depends on the other integration variable, so the integrand is `exp(−y(s)·ln t)` times an
algebraic function. `ln t` is not algebraic, so this is not of the Kontsevich–Zagier form
`∫ exp(−f)·g` with `f`, `g` algebraic. Substituting `t = e^(−u)` moves the problem to
`1/(1 − s²e^(−u))`, which is not algebraic either. What the computation does show is
narrower. Expanding the geometric factor makes `S`, up to the regularising `2/k` terms, a
convergent series of exponential periods `∫∫ R(s) e^(−(j+1−y(s))u) du ds`. Whether `S` is
itself a period or an exponential period is part of the open question. Nothing in the Lean or
the probe used the withdrawn claim. It also appeared in the PR 14119 body and in bean
`qou-k0tr`; both now carry this correction.

**Literature (search only, not read in full).** Every hydrogen Bethe-log reference found
computes `ln k₀` numerically, for example arXiv quant-ph/0504001 (all `n ≤ 200`). None
states a closed form or a transcendence result. A transcendence result for `ln k₀(1S)` was
not found, which is weaker than "none exists". The continuum part of the standard spectral
representation carries `e^(−4ν·arccot ν)/(1 − e^(−2πν))`. The discrete-sum form used here
avoids that factor, but the Lerch sum is its counterpart.

**Extended PSLQ (scope a).** `S` was computed to 85 digits:
`−1.788460166474283626909151395818908302326819971271001011666793898732916825572023533737`.
At 80 digits, `L = ln k₀ = 2 + 4 ln 2 + S` was tested against three bases:
- A: `1, ln2, ln3, γ, π, π ln2, π², G, ψ'(1/3), ψ'(1/4), ζ(3)`. The only relation found was
  `ψ'(1/4) = π² + 8G`, which does not involve `L` (a sanity check).
- B: `1, ln2, ln π, γ, ln²2, π², ζ(3), π² ln2, ln³2, G, πG`. PSLQ returned a relation with
  coefficients up to `3.5·10⁵`. At 85 digits its residual is `1.6·10⁻⁶⁰`, not below `10⁻⁸⁰`,
  so the relation is **spurious** and is rejected.
- C: `1, ln2, e^(−1), e^(−2), e^(−4), π, γ`. No relation found.

So no small integer relation exists with these bases. This bounds relation height only. It
does not prove irreducibility.
