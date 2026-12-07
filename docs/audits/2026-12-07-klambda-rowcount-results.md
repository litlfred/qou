# Results: per-block shape depths `k_λ = ℓ(λ)`, `λ₁` (qou-9f4h)

Preregistration: [`2026-12-07-klambda-rowcount-prereg.md`](2026-12-07-klambda-rowcount-prereg.md),
pushed in `02d8524dd` before this ran. Probe
[`computations/probes/klambda_rowcount_probe.py`](../../computations/probes/klambda_rowcount_probe.py),
witness `computations/probes/klambda-rowcount.witness.json` (ball arithmetic, 256 bits, no
float64, no AME input).

## Outcome: both fail, as predicted

| atom | k = 1 | k = 2 | R-ℓ `k_λ = ℓ(λ)` | R-λ₁ `k_λ = λ₁` |
|---|---:|---:|---:|---:|
| D | 0.4506 | −181.20 | −182.56 | 42 628 |
| T | 3.6886 | 161.44 | 161.20 | 367 372 |
| ³He | 1.5054 | 24.761 | 24.721 | 97 691 |

Under convention D the weighted blocks are the one-row `(n)` and the two-row shapes, so R-ℓ is
uniform `k = 2` except `k = 1` on `(n)`; it tracks the uniform `k = 2` tower to within 1 %.
The uniform `k = 2` column reproduces the bean's relayed current-word values (181.2, 161.4,
24.76), including D's sign, which the relay did not give. Scope (a): these two rules only.

## What this adds

Moving the one-row block `(n)` from `k = 2` to `k = 1` changes the tower by under 1 %; the
two-row blocks carry it. Every two-row block has `ℓ(λ) = 2`, so any rule that depends on `ℓ(λ)`
alone gives them one common `k`, and on this spectrum only `k = 1` there keeps the tower O(1):
such a rule is then uniform `k = 1` in effect.

Bean `qou-9f4h` stays open.
