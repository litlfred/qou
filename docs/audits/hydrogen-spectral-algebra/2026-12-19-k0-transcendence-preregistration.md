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
