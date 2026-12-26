# Results: `e⁻V³` and the W* loop (bean `qou-sbgk`), 2026-12-26

`electron_words_probe.py`, run after `PREREGISTRATION-electron-words.md` was committed
(365b333ab2). Exact sympy. **4/5: E1, E2 and E3 hold; E4 fails.**

| Prediction | Outcome |
|---|---|
| E1 `R(e⁻V³)(1) = 3/4` | holds; the bean's `1/4` is not reproduced |
| E2 `R(W* loop)(1) = 3/4` | holds; agrees with the bean |
| E3 closed forms for clasp and loop | hold, as identities in `q` |
| E4 `R ≤ 3/4` on the grid `q ∈ {1, …, 10}` | **fails** |

Values of `R` on the grid (exact; decimals for reading only):

| `q` | `R(e⁻V³)` | `R(W* loop)` | `R(V³)` (main, ≤ 3/4) |
|---|---|---|---|
| 1 | 3/4 | 3/4 | 3/4 |
| 11/10 | ≈ 0.7616 | ≈ 1.0340 | — |
| 6/5 | ≈ 0.7619 | ≈ 1.3302 | — |
| 3/2 | ≈ 0.4393 | ≈ 1.1059 | — |
| 2 | ≈ −4.589 | ≈ −27.16 | — |

**What fails.** For `V³` alone, main proves `R(q) ≤ 3/4` for every real `q ≥ 1`
(`QBetaErrorBudget`). Once an electron strand is coupled, this no longer holds. Both words go
above `3/4` just above `q = 1`, and that includes the pin region (`q₀ ≈ 1.11`). Further out the
cell changes sign, and by `q = 2` it is large and negative. The counting bound of
`WeakVertexCountingBound` is a `q = 1` statement only, so it does not reach these values.

**Scope (a).** This holds for the ruled reading (the 2026-12-26 definitions) and main's
functional, which traces the spectator with its own `K`. It does not decide whether a coupled
electron belongs in the scored cell at all. As the title says, the bean's claim is about `R(1)`,
and at `q = 1` it holds for every word computed. Any stronger claim, that the bound holds for
`q > 1`, is false for these words.
