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
