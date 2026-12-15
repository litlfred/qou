# Results: Hecke mirror probe (recorded after the run; PREREGISTRATION.md unchanged)

`python3 -I hecke_mirror_probe.py` (exit 0, about 30 s), witness `hecke-mirror.witness.json`.

| A | dim | L0 | L1 | L2 | C | N fails as predicted |
|---|---|---|---|---|---|---|
| 2 | 4 | yes | yes | yes | yes | yes |
| 3 | 8 | yes | yes | yes | yes | yes |
| 4 | 16 | yes | yes | yes | yes | yes |
| 5 | 32 | yes | yes | yes | yes | yes |
| 6 | 64 | yes | yes | yes | yes | yes |

Every expectation was met. The flip-and-reverse map sends `g_i` to `g_{A−i}` (L1), the half twist does
the same by conjugation and keeps every weight space (L2), so every weight-space trace of every Hecke
element is the same at `m` and `−m` (C). The pivotal weight-space trace is not (N).

**One deviation from the preregistration.** It said `A ≤ 4` would be checked symbolically with sympy.
All `A` were instead checked by evaluation over `F_p` for two primes at 60 distinct points each, which
is more points than a nonzero Laurent polynomial of the degree span involved (at most 2·12 + 2) can
vanish at. A polynomial whose every coefficient is divisible by both primes would escape; the integer
coefficients here are far smaller than `p`.

**Reading.** C is a proof sketch whose three lemmas are elementary and ring-first. It removes the one
numerical step of the 2026-12-13 audit (Schur's lemma, block form `1 ⊗ M`): for strong parts that are
weight-space traces of Hecke words (every bond letter, including the cup-cap `e = q − g`), charge
symmetry holds over `ℤ[q, q⁻¹]` with no semisimplicity. What it does not reach is unchanged: the
production strong part is a classical placement, not such a trace.

## Addendum (same day): Lean, and overlap with main

`QOU/Nuclear/HeckeWeightTraceMirror.lean` proves C ring-first: the Garside identity for the half
twist (`delta_mul`), the abstract trace mirror (`trace_weight_mirror`), L0 and L1 for the local
Jimbo matrices (`wproj_commute_gen`, `flipRevMat_mul_gen`, `flipRevMat_mul_wproj`), and
`jimbo_weight_trace_mirror`. The braid relation and invertibility of the local matrices are the
cited input `JimboHecke`. `lean -DautoImplicit=false` exits 0; axioms `propext`,
`Classical.choice`, `Quot.sound`.

Found after the run: main already removes the Schur step another way
(`LoweringBijectiveEveryN.weightTrace_rev_adjoin`, bean `qou-i9et`, lowering `F^m` inverted on
Casimir blocks), under `Generic q`. This route is a second proof that needs no genericity (roots of
unity included) but takes the Jimbo relations as a cited input.
