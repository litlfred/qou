# The compound-shift linear program has no minimum (2026-12-22)

Bean `qou-dglp`. Owner card tap 20:13:55Z, option verbatim *"Retire to the bin"*.

## Result

`computations/compound_shift_nf.py` solved, for each nucleus, the linear program

- minimise `Σ_b t_b x_b` with `t_b = c_b(Z,N) · tr_M(b)`,
- subject to `Σ_b x_b = Σ_b t_b` and `G x ≥ 0`,

where `b` runs over the six normal-form words `1, σ₀, σ₁, σ₀σ₁, σ₁σ₀, σ₀σ₁σ₀` of `H₃(q)`, `c_b` are the
normal-form coefficients of the nucleus, and `G` is the Gram matrix of the Markov trace.

**The program is unbounded below for D, ³He, ⁴He, ⁵Li and ⁶Li.** For triton it is not unbounded in this
way. The minima, dual prices, active sets and duality gaps recorded for the five are therefore not optima.

## Proof

One integer vector works for all five:

```
r = (−14, 10, 10, −7, −12, 13)
```

Its entries sum to 0, `G r ≥ 0` in every coordinate, and `t · r < 0`. If `x` is feasible then so is
`x + s·r` for every `s ≥ 0`, and the cost falls without limit. In exact rational arithmetic at `q = 111/100`:

| | value (rounded) |
|---|---|
| `G r` | 0.1071, 0.0837, 0.0837, 3.8196, 0.0561, 4.2422 |
| `t · r`, D | −3.6934 |
| `t · r`, ³He | −1.2022 |
| `t · r`, ⁴He | −11.3466 |
| `t · r`, ⁵Li | −9.0718 |
| `t · r`, ⁶Li | −0.0992 |

The same signs hold at `q = 11099/10000` and at the 50-digit value of `q₀`. For D, ³He, ⁴He and ⁵Li the
shorter vector `(−1, 1, 1, −1, −1, 1)`, the alternating sum over the six words, already does it.

For triton no such vector exists: the exact program "`Σ r_b = 0`, `G r ≥ s`, `t · r ≤ −s/20`, largest `s`"
has the optimum `s = 0` at `q = 111/100`.

## Why the script reported a minimum

A floating-point solver with the box `x_b ≥ −10⁶` chose the active set, so it stopped at the box. The
script then solved for the dual prices by least squares and never tested the dual constraints. The recorded
prices miss them by 0.003 to 0.22. The primal and dual values agreed to 50 digits only because both came
from the same linear system.

## What does not change

- `prop:operator-selection-lp` uses a different cost, which does not depend on the nucleus. It is not
  affected.
- The rest of `compound_shift_nf.py` is unchanged: the re-run gives the same normal-form coefficients,
  shifts and trace pairings, digit for digit.
- No paper block and no accuracy-table row read the retired numbers.

## Where the old section is

Recycle Bin (`fsh-guts`), `retired-producers/2026-12-22-compound-shift-lp/`: the full script and the full
result file as they stood before this change.
