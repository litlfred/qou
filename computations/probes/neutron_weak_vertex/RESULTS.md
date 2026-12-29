# Results: weak-vertex word recompute (bean `qou-sbgk`), 2026-12-26

Run after `PREREGISTRATION.md` was committed (7d8c1d9241). Probe:
`neutron_weak_vertex_probe.py`, exact sympy, **6/6 pass**. No functional was changed after the run.

| Word | `R(1)` | Preregistered | Bean value |
|---|---|---|---|
| `V³` (control) | `3/4`, and `ε_flavour`, `R(q)` equal `main`'s `fV3`, `rClosed` exactly | `3/4` | — |
| `T(3,5)·V³` | `0` | `0` | `0` (agrees) |
| `V³ ⊗ 1` (nucleon ⊔ electron) | `3/4`, identical to `V³` as a function of `q` | `3/4` | `3/32` (**not reproduced**) |
| `e⁻V³`, `W*` loop | not computed | not computed | `1/4`, `3/4` (no definition on `main`) |

All computed values are `≤ 3/4`, as `QOU.Nuclear.WeakVertexCountingBound` requires.

**Reading.** Under the convention-D trace extended by tracing a spectator strand with its own
`K`, a disjoint electron changes nothing, so the bean's `3/32` belongs to some other
functional (a factor `1/8` suggests a per-strand `1/2` normalisation not used on `main`). That
is scope (a): it says what `main`'s functional gives, not that `3/32` is wrong under its own
definition. `e⁻V³` and the `W*` loop stay open until their words are defined on `main`.
