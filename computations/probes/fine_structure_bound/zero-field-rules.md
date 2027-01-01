# Rules for zero_field.py (written before the first run, 2026-12-29)

Claims under test: `docs/audits/2026-12-29-fine-structure-spin-half-zero-field.md`.

- **Z1, one loop grows at `m = 0`.** Four dimensions, infinite space, zero space momentum, a field along axis 1 that varies in time with frequency `k`. `X(k)` at `m = 0` for `k = 2^-1 … 2^-7`. Passes if every increment is positive and the last one is within 10% of `log 2/(6π²)`. Fails otherwise.
- **Z2, the variational floor.** One space dimension, continuous time, exact many-body matrices, sides 3, 4, 5, 6, `m` = 0.5, 0.2, -0.3, -0.7, `t` = 0.05, 0.2, 1, `a` a wave of the lowest momentum and a random potential. Two inequalities: `P ≥ O`, `O` the local expectation value of section 3; and `O = X` at `t = 0`. One violation beyond 1e-9 refutes.
- **Z3, size of the error.** Same cases: `(X - P)/√t` and `(X - O)/√t`. Reported. The claim allows any bounded value in three dimensions only, so this is no test of uniformity.
- **Z4, stability of the filled sea.** Three dimensions, sides 3 and 4, `m` = 0.5, -0.5, -0.9, random and smooth fields: `(Tr|h(A)| - Tr|h(0)|) / 2ΣF²`. The claim needs an upper bound independent of the side. Reported; a value that doubles from side 3 to 4 counts as a warning.
