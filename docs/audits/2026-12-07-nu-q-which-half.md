# ν_q = ℏ_q/2: which part is derived and which is a choice; is the spinor q-half the same ½? (bean `qou-0nqs`)

2026-12-07. Thread "Derive the quantum pressure coefficient ν_q". Builds on, does not redo:
`docs/audits/2026-11-30-qns-nu-q-derivation-options.md` (routes M, A, B, B*, C, D),
`docs/audits/2026-11-30-qns-nu-q-route-b-star.md`, draft PR #13054 (boundary pairing, part e),
draft PR #13051 (spinor lift, audit §9: `m = q⁻¹/[2]_q`).

Literature first: the sources are those of the options memo §2 (Nelson 1966; Inoue–Funaki 1979;
Nakagomi–Yasue–Zambrini 1981; Garbaczewski–Kondrat–Olkiewicz 1997, ingested as
`library/arxiv-cond-mat-9802013v1/`; Jüngel 2010) and, for the spin lift, Beggs–Majid
arXiv 0904.0539 §6 as cited in #13051. No new source is used.

## 1. Pre-registration (written and committed before the probe was run)

Probe: `computations/probes/nu_q_which_half/probe.py`, sympy, exact, symbolic in
`q, ℏ, κ, λ`. No float, no measured value. Each check states its expected outcome; a check that
fails is reported as failed, and no check is added or changed after the run without a
"post hoc" label.

Setting. The one-dimensional jet form of `Jℏ ∂_t ψ = (−κ Δ + V) ψ` with `J² = −1`,
`ψ = a·exp(J S/ℏ)`, `a > 0`. `κ` is the kinetic coefficient, `ℏ` the coefficient of `∂_t`.
Write `m := ℏ²/(2κ)` (the mass this pair defines), `u := S'/m` (the velocity with unit
advection), `D := ℏ/(2m)` (Nelson's diffusion constant).

| # | check | expected |
|---|---|---|
| P1 | Real part of the split: `∂_t S + (κ/ℏ²)(S')² + V − κ a''/a = 0`; imaginary part: continuity `∂_t(a²) + (a² u)' = 0`. | holds identically |
| P2 | In the velocity equation `∂_t u + u u' = −(V + Q)'/m`, the coefficient of `−(a''/a)'` is `c_v = κ/m = 2D²`, for all `κ, ℏ`. So `nelson_consistency` (`ℏ_q²/2 = 2ν_q²`) is the identity `c_v = 2D²` at `c_v = ℏ_q²/2`, not a constraint. | holds identically |
| P3 | `D·m/ℏ = ½` for all `κ, ℏ` (the ½ is fixed); `D = κ/ℏ`. | holds identically |
| P4 | Corpus values of `D`: (i) `rem:schrodinger-jet-coaction` as written, `(κ, ℏ) = (ℏ_q/2, ℏ_q)`; (ii) `rem:madelung-fluid` / `rem:hamilton-jacobi-phase` as written (`½|∇S|²`, `Q_q = −(ℏ_q²/2)Δ√ρ/√ρ`), i.e. `m = 1` at `ℏ = ℏ_q`; (iii) (i) read with fluid time `t = s/ℏ_q` (one Reeb tick `s` = one Planck time `t_P = 1/ℏ_q`). | (i) `½`; (ii) `ℏ_q/2`; (iii) `ℏ_q/2` |
| P5 | Time rescaling `t ↦ λ t` maps the system with `D` to the system with `D/λ` and keeps `D m/ℏ = ½`. | holds |
| P6 | Spin q-half: in the fraction-free lift equation of #13051 §9, `a(1−q²)(1+q²)²m² − (1+q²)(a+b+gq²(1−q²))m + gq² = 0`, put `q⁴g = q²a + b`; then `m₊ = 1/(1+q²)` is a root. | holds |
| P7 | `m₊ = q⁻¹/[2]_q = 1/(1+q²)` equals the corpus Hecke coin `p₋ = 1/(q²+1)` (`prop:hecke-markov-transition`) and the route-B* R1 Poisson transport number `q⁻¹/[2]_q`; and `m₋ = q²/(1+q²)` (#13051 §9 L3) equals the right-hop share `p/(p+r)` of the forced ASEP rates `(p, r) = (1, q⁻²)`. | holds |
| P8 | Is the ½ of P3 the spin q-half? Test `ℏ_q·m₊ − ℏ_q/2 = 0` identically in `q`. | fails: they differ, at order `(q−1)²` |
| P9 | The ½ in the B* lattice diffusion: for any rates `p, r`, the master equation of one walker is `s·Δ_lattice + a·(drift)` with `s = (p+r)/2`; the ½ is the average over the two directions, for every `p/r`, hence also at `p/r = q²`. | holds identically |

Out of scope, stated before the run: no claim that `m` (or the fluid chart) cannot be fixed by
some construction not in the corpus (scope (a)).
