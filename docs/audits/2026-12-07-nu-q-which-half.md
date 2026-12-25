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

## 2. Results (probe run after the commit above; 18/18 checks as registered)

Output: `computations/probes/nu_q_which_half/probe.out`. One implementation fix before the
recorded run, not a change of any check: sympy's `re`/`im` do not resolve on undefined functions,
so P1 now splits the residual by the coefficient of `J` (first run: P1 reported FAIL for that
reason; the printed residual shows the split holds).

| # | result |
|---|---|
| P1 | holds: real part is the Hamilton–Jacobi equation `∂_tS + (κ/ℏ²)S'² + V − κa''/a = 0`, imaginary part is continuity for `u = S'/m` |
| P2 | holds: `c_v = κ/m = 2D²` for every `κ, ℏ`. `nelson_consistency` is this identity at `c_v = ℏ_q²/2`, so it constrains nothing by itself |
| P3 | holds: `D = κ/ℏ`, `D·m/ℏ = ½` for every `κ, ℏ` |
| P4 | (i) `½`; (ii) `ℏ_q/2`; (iii) `ℏ_q/2`, as registered |
| P5 | holds: `t ↦ λt` sends `D ↦ D/λ`, keeps `D·m/ℏ = ½` |
| P6 | holds: `m₊ = 1/(1+q²)` solves the #13051 §9 quadratic on `q⁴g₀₀ = q²g₊₊ + g₋₋` |
| P7 | holds: `m₊ = q⁻¹/[2]_q = p₋ = r/(p+r)` and `m₋ = q²/(1+q²) = p/(p+r)` |
| P8 | as expected, not equal: `ℏ_q m₊ − ℏ_q/2 = −(q−1)²(q+1)/(2q(q²+1)) = −ε²/2 + O(ε³)`, `ε = q − 1` |
| P9 | holds: one walker's master equation is `s·Δ + a·drift` with `s = (p+r)/2` |

## 3. What is derived and what is a choice

Write `c` for the fluid time that one unit of the Reeb parameter `s` of
`rem:schrodinger-jet-coaction` lasts (`t = c·s`). Then `Jℏ_q∂_s = J(cℏ_q)∂_t`, and by P3 with
`κ = ℏ_q/2`:

**`ν_q = D = κ/(cℏ_q) = 1/(2c)`.**

1. **Derived (given ν = D): the ½.** `D·m/ℏ = ½` holds for every normalisation (P3, P5). It is
   Nelson's ½, the same as the ½ of `Ĥ_q = −½ℏ_qΔ_q` and, on a lattice, the ½ of the symmetric
   part `s = (p+r)/2` of a walk (P9, route B*). It does not depend on `q`.
2. **Derived (given ν = D and the chart): the ℏ_q.** `ν_q = ℏ_q/2` exactly when `c = 1/ℏ_q = t_P`,
   i.e. when `s` counts Planck steps and each step lasts the Planck time `t_P` of
   `information-theory/discrete-planck-step.md` (P4 (iii)). With `ℓ_P = ℏ_q t_P = 1` this reads
   `ν_q = ℓ_P²/(2t_P)`: one Planck length per Planck time, Einstein–Smoluchowski in one direction.
3. **The choice is the chart `c`.** The corpus gives no single reading of `s`: taking `t = s`
   gives `ν_q = ½` (P4 (i), the value route B* found), and other readings of "one Reeb circuit is one
   unit of time" give other values. ν has units of length²/time, so no pure number for it is
   chart-free (P5). That is the precise sense in which `ν_q = ℏ_q/2` is a choice: one named
   reading, `t = t_P·s`, not an extra constant.
4. **No m = 1 is needed** (owner's rule *"it m=1 is result---- warn me"*). The m = 1 form of
   `rem:madelung-fluid` (`ψ = √ρ e^{JS/ℏ_q}`, `½|∇S|²`) and the chart reading (iii)
   (`ℏ = 1`, `m = 1/ℏ_q`) differ only by rescaling the phase `S`. They give the same velocity
   equation (`c_v = 2D² = ℏ_q²/2`, P2) and the same circulation quantum `2πℏ/m = 2πℏ_q`. The
   option-M conflict of 2026-11-30 is therefore a chart mismatch, not two masses.
5. **The identification ν = D stays a modelling step.** It is exact in the Euclidean reading
   (route C, `EuclideanColeHopf.lean`) or with the forward stochastic derivative (route D); in real
   time the Bohm term is conservative and ν is independent of it (options memo §3, route C).

## 4. Is the spinor q-half the same ½?

No. The lift factor of #13051 §9, `m₊ = q⁻¹/[2]_q`, is the q-dimension share of one weight of
the 2-dimensional representation. It equals the corpus Hecke coin `p₋` and the left-hop share of
the forced ASEP rates, and `m₋` the right-hop share (P7): the spin lift's chirality split and the
crossing's hop split are one split, `1 = q⁻¹/[2]_q + q/[2]_q`. The ½ of ν is the symmetric
average `(p+r)/2` (P9), which stays exactly ½ for every `p/r`. Using the q-half instead would give
`ν = ℏ_q/(1+q²)`, which differs from `ℏ_q/2` at order `(q−1)²` (P8); nothing in the corpus selects it.

The ½ of #13054 part (e) is a third object: with each edge counted once the identity reads
`Σ K_s²Q_s = Σ_edges κ(dK)²`, coefficient 1. The ½ appears only after the bulk Madelung
normalisation `κ = ℏ²/2m`, which is item 1 above.

## 5. Owner-gated follow-ups (no content edited)

- `def:q-navier-stokes` says ν_q "stems exclusively from the aether parameter; it is an induced
  parameter". On this memo, it would read: `ν_q = 1/(2c)`, equal to `ℏ_q/2` under the reading
  `t = t_P·s`, given ν = D.
- `rem:madelung-fluid` / `rem:hamilton-jacobi-phase` could state the chart in which
  `Q_q = −(ℏ_q²/2)Δ_q√ρ/√ρ` follows from `rem:schrodinger-jet-coaction`.
- `def:q-heat-equation` (`t` in Planck steps) should be checked against the same chart.

## 6. Lean (owner, 19:21Z: *"Also derive what you can lean proof"*)

`QOU/FluidDynamics/NuQWhichHalf.lean`. It is sorry-free and fraction-free over a commutative ring: no `½`, `1/m` or `1/ℏ` is formed. `#print axioms` gives only `propext`, `Classical.choice` and `Quot.sound`. It was checked with `scripts/lean-verify.sh` (exit 0).

| check | Lean |
|---|---|
| P2 | `cv_eq`, `cv_eq_two_D_sq` (cancelling `2m²` needs a regularity hypothesis) |
| P3 | `hbar_mul_D` |
| P4, P5 | `chart_D`, `chart_tP` (`c·ℏ_q = 1 ⇒ 2D = ℏ_q`), `chart_one` (`c = 1 ⇒ 2D = 1`) |
| P6 | `spinLift_root` |
| P7 | `spinLift_eq_coin`, `spinLift_hop_share`, `spinLift_minus` |
| P8 | `qhalf_sub_half` (ring), `qhalf_ne_half` (ordered commutative ring, `q > 1`) |
| P9 | `walker_split` |

P1, the Madelung split itself, is not formalised here: it is the standard computation, and the jet-level form of route C is already in `EuclideanColeHopf.lean`.

## 7. Does the corpus fix the chart? Pre-registration (owner, 20:58Z: *"keep going"*)

Written and committed before the probe `computations/probes/nu_q_which_half/charts.py` ran. The expected values
below were worked out by hand while reading the blocks. The probe checks them; it does not choose them.

**Setting.** `rem:schrodinger-jet-coaction` is read on a lattice: one Reeb step `s ↦ s + 1`, one edge `x ↦ x + 1`,
`Ĥ_q = −½ℏ_qΔ`. In lattice units, §3 gives `D = ½`. A **chart** gives each edge a length `a` and each step a duration `c`.
Then `ν = a²/(2c)` and the light speed of one edge per step is `a/c`. Rescaling length by `L` and time by `T` maps
`ν ↦ ν T/L²`.

Corpus statements that set `a` or `c`:

| chart | source | a | c | ν expected |
|---|---|---|---|---|
| K1 | lattice units | 1 | 1 | ½ |
| K2 | `rem:discrete-planck-step`: the Reeb phase advances `ℏ_q` per step and one circuit (`t_P = 1/ℏ_q` steps) is one unit of time | 1 | ℏ_q | 1/(2ℏ_q) |
| K3 | `rem:speed-of-light-regimes-lieb-robinson` / `def:information-speed-of-light`: each step advances the Reeb phase by `ℏ_q` and reaches the adjacent fibre with weight `q⁻¹`, so `a/c = c_q` | q⁻¹ | ℏ_q | `q⁻²/(2ℏ_q) = ℏ_q c_q²/2` |
| K4 | K3 in units with `c_q = 1` (length divided by `c_q`) | ℏ_q | ℏ_q | ℏ_q/2 |
| K5 | §3 (iii): one step lasts `t_P` | 1 | 1/ℏ_q | ℏ_q/2 |

Checks:

| # | check | expected |
|---|---|---|
| R1 | the five `ν` values above | as tabulated |
| R2 | light speed `a/c` per chart: K3 gives `c_q`, K4 gives 1, K1, K2 and K5 do not give `c_q` | as stated |
| R3 | `ν/c_q²` (ν in units with `c_q = 1`) is the same for K3 and K4, equal to `ℏ_q/2` | holds |
| R4 | `rem:planck-reynolds` writes `Re_q = c_q ℏ_q/ν_q` with velocity `c_q`, length `ℏ_q`, `ν_q = ℏ_q/2`. With all three taken in one chart: K4 (velocity 1, length `ℏ_q`) gives `Re = 2`; K3 (velocity `c_q`, length `ℏ_q c_q`, `ν = ℏ_q c_q²/2`) gives `Re = 2`. The block's `2/(q−1)` needs velocity from K3 and `ν` from K4. | `Re = 2` in both single charts; the block mixes charts |
| R5 | the horizontal weight is the same `q⁻¹` as in PR #13054 (a): `|d_qK|² = q⁻²|dK|²` on horizontal edges, so K3's `a = q⁻¹` is the edge weight of `Δ_q` and must not be applied twice | `a² = q⁻²` = horizontal conductance scaling |

Out of scope, stated before the run: K3 reads the speed-of-light block's "temporal weight `ℏ_q`" as the duration of a
step. `def:categorical-q-ext-deriv` gives vertical edges weight `q⁻¹ + ℏ_q = 1`. That second reading is
`c = 1`, a = q⁻¹, `ν = q⁻²/2`, and it is reported as K3′.

## 8. Chart results (probe `charts.py`, 15/15 checks as registered)

| chart | ν | light speed a/c |
|---|---|---|
| K1 lattice units | ½ | 1 |
| K2 time in Reeb circuits | 1/(2ℏ_q) | ℏ_q |
| K3 the q-connection's own weights | ℏ_q c_q²/2 | **c_q** |
| K3′ vertical weight 1 (`def:categorical-q-ext-deriv`) | q⁻²/2 | q⁻¹ |
| K4 K3 in units with c_q = 1 | **ℏ_q/2** | 1 |
| K5 one step lasts t_P | ℏ_q/2 | ℏ_q |

1. **The q-connection chart (K3) is the only one in which the corpus's speed of light comes out as one edge
   per step.** In that chart `ν = ℏ_q c_q²/2`. Measured in units where `c_q = 1`, this is
   **`ν_q = ℏ_q/2` exactly** (R3; Lean `natural_units`). So `ν_q = ℏ_q/2` is not a free constant. It is the
   viscosity of the q-connection chart, written in natural units. K5, the §3 reading, gives the same
   number, but no block supports it, and `rem:discrete-planck-step` reads the other way (K2).
2. **What is still a choice.** K3 reads the "temporal weight ℏ_q" of `rem:speed-of-light-regimes-lieb-robinson`
   as the duration of one step. `def:categorical-q-ext-deriv` gives vertical edges weight 1 (K3′,
   `ν = q⁻²/2`). The two blocks disagree on the vertical weight. Choosing K3 is what fixes `ν_q`.
3. **`rem:planck-reynolds` mixes charts.** Its velocity `c_q` is a K3 quantity and its `ν_q = ℏ_q/2` is a K4 quantity.
   With velocity, length and viscosity all in one chart, `Re = 2` for every `q`, in K3 and in K4 alike
   (R4; Lean `reynolds_single_chart`). The block's `Re_q = 2/(q−1)`, and the q-dependent turbulence dial
   built on it, come from the mixing. This is a corpus inconsistency, owner-gated, and no edit has been made.
4. **No m = 1.** In K3, `ν = ℏ_q/(2m)` with `m c_q² = 1`, i.e. rest energy 1. K4 states the same thing in
   units where `c_q = 1`. Under the owner's rule this is flagged: m = 1 appears here only as "rest energy 1 in
   natural units", and that is a consequence of the chart, not an input.
5. The horizontal weight `a = q⁻¹` is the conductance scaling `q⁻²` of #13054 (a) (R5). It must be counted
   once: either in Δ_q or as a length, not both.

## 9. Applied on the owner's choice (21:39Z, *"q-connection: Reeb step weight ħ_q"*)

These are drafts on PR #13091, for the owner's block-by-block review.

- `def:q-navier-stokes`: the viscosity sentence now says what fixes `ν_q`: Nelson's `D` of the q-Schrödinger
  equation, read in the q-connection chart, in units with `c_q = 1`. The vertical weight 1 of `Δ_q`
  (`def:categorical-q-ext-deriv`) is unchanged. It is the weight in the Laplacian; the chart choice is the
  duration of a step.
- `rem:planck-reynolds`: rewritten to work in a single chart, giving `Re(N) = 2N` for a flow across `N`
  grains, with no dependence on `q`. The old text is in the bin at
  `fsh-guts/retired-blocks/fluid-dynamics/2026-12-07-planck-reynolds/` (fsh-guts 73a9b8f19).

**Dependants still using `Re_q = 2/(q−1)`, not edited.** Each needs its own owner decision. The cutoff
`N_eff = ⌊log_q Re_q^{3/4}⌋` needs a flow scale `N` once `Re` is q-free.
- `prop` in `fluid-dynamics/q-turbulence-spectrum.md` (statement and Lean class `q^N_modes ≤ Re_q^{3/4}`)
- `fluid-dynamics/p2-critical-exponent.md` (`Re_q = 2/ε`)
- `fluid-dynamics/q-ns-proof-strategy.md`
- `fluid-dynamics/p4-universality-argument.md`
- `fluid-dynamics/root-of-unity-truncation.md` (`[k]_q > Re_q^{1/2}`)
- `fluid-dynamics/vortex-intensity-modes-table-data.md`, and the two author notes of `rem:planck-reynolds` (four modes at q ≈ 1.110)
- `notation/notation-collisions.md` (cascade depth)

## 10. The dependants, fixed (owner, 22:09Z: *"Fix them"*; bean `qou-jwjg`)

Each block replaces `Re_q = 2/(q−1)` by `Re(N) = 2N` for a flow that spans `N` grains. The old text and Lean
are in fsh-guts at 809a877a5e.

| block | change |
|---|---|
| `conj:q-turbulence-spectrum` | hypothesis "flow spanning `N` grains"; depth `⌊¾ ln(2N)/ln q⌋`; the `q ≈ 1.110 → 21 modes` and `k_max ≈ 4` sentences are removed |
| Lean `QTurbulenceSpectrumContext` | new fields `N_flow`, `N_flow_pos`; `Re_q_eq : Re_q = 2·N_flow`. The witness is `q = 9/8`, `N_flow = 8` (Re = 16 as before); `lean-verify` exits 0, sorry-free |
| `p2-critical-exponent` | `N_eff ≈ ¾ ln(2N)/ε`. The cascade closure still gives `α = 4/3`; the factor `ln(1/ε)^{4/3}` becomes `(ln 2N)^{4/3}` |
| `q-ns-proof-strategy` | step 2 uses `Re(N)` |
| `p4-universality-argument` | the mode count depends on `N`, and on `q` only through `log_q` |
| `root-of-unity-truncation` | the damping threshold is `[k]_q > Re(N)^{1/2}` |
| `vortex-intensity-modes-table-data`, `notation-collisions` | `Re(N) = 2N` |
| `rem:planck-reynolds` (`.ts`) | title "at the grain scale". The two author notes (transitional at q ≈ 1.110, four modes) are binned, and the foreshadows of the old turbulence dial are dropped |

## 11. Madelung, Hamilton–Jacobi and q-heat against the chart: pre-registration (owner card 2026-12-14, *"Both"*)

Written and committed before `computations/probes/nu_q_which_half/heat_chart.py` runs. The expected values were
worked out by hand from the blocks; the probe checks them and does not choose them.

**Setting.** As in §7: `rem:schrodinger-jet-coaction` on a lattice, `Jℏ_q ∂_s ψ = Ĥ_q ψ`, kinetic part
`½ℏ_q Δ_q` with `Δ_q ≥ 0` (sign as in `obs:brane-tower-q-laplacian-decay`), one Reeb step `s ↦ s + 1`. A chart
gives an edge length `a` and a step duration `c`; `Δ_q ↦ Δ_q/a²`, `∂_s ↦ c ∂_t`.

| # | check | expected |
|---|---|---|
| H1 | In K4 (`a = c = ℏ_q`) the equation reads `Jℏ_q ∂_t ψ = (ℏ_q²/2) Δ_q ψ`, so `κ = ℏ_q²/2`, `m = ℏ_q²/(2κ) = 1`, Bohm coefficient `ℏ_q²/(2m) = ℏ_q²/2`, velocity `∇S/m = ∇S` | matches `rem:madelung-fluid` and `rem:hamilton-jacobi-phase` exactly (both write `Q_q = −(ℏ_q²/2)Δ_q√ρ/√ρ`, `v = ∇_A S`, `½‖∇_A S‖²`) |
| H2 | In K4, Nelson's `D = κ/ℏ_q = ℏ_q/2 = ν_q` | holds |
| H3 | In K1 (lattice units) the same blocks would need `m = ℏ_q`, `v = ∇S/ℏ_q`, Bohm coefficient `ℏ_q/2` | so the Madelung blocks are written in K4, not K1 |
| H4 | The Euclidean (Nelson) flow of the equation, `∂_t ρ = −D Δ_q ρ`, has coefficient `D` per chart: K1 `½`, K2 `1/(2ℏ_q)`, K4 `ℏ_q/2`, K5 `ℏ_q/2` | as tabulated |
| H5 | `def:q-heat-equation` writes `∂_t u = −Δ_q u` (coefficient 1) with `t` in units of `t_P = 1/ℏ_q`. Coefficient 1 needs a time unit of `1/D` chart units. Reading "units of t_P" as K2 (one unit = `t_P` steps) gives coefficient `1/(2ℏ_q)`; as K5 (one step lasts `t_P`) gives `ℏ_q/2` | neither equals 1 for generic `q`; K2 gives 1 only at `ℏ_q = ½` (`q = 2`), K5 never for `q > 1` |

Out of scope: whether `def:q-heat-equation` is meant to be the Nelson flow at all. It may be an independent
definition, in which case only its time-unit clause is a chart statement. Any wording change is owner-gated.

## 12. Results of §11 (probe `heat_chart.py`, 14/14 checks)

One implementation fix after the first run, disclosed: sympy could not decide `Ne(...)` with `q` only
positive, so the probe writes `q = 1 + ε` with `ε > 0`. This matches the registered "generic `q > 1`"; no
expected value changed.

1. **The Madelung and Hamilton–Jacobi blocks are written in K4** (H1–H3). In K4 the kinetic coefficient is
   `ℏ_q²/2`, so `m = 1` (rest energy `m c_q² = 1`), `v = ∇_A S` and `Q_q = −(ℏ_q²/2)Δ_q√ρ/√ρ`, exactly as the
   blocks write them. In lattice units (K1) they would need `m = ℏ_q`. Nelson's `D = ℏ_q/2 = ν_q` (H2).
   Applied on this branch: one "The chart" paragraph in `rem:madelung-fluid` and one sentence in
   `rem:hamilton-jacobi-phase`. No equation changed.
2. **`def:q-heat-equation` is not the Nelson flow in any chart** (H4–H5). The Nelson (Euclidean) flow has
   coefficient `D`: `½` (K1), `1/(2ℏ_q)` (K2), `ℏ_q/2` (K4, K5). The block's coefficient 1 with "t in units
   of `t_P`" matches K2 only at `q = 2` and K4/K5 never. Either the block is an independent definition (then
   its `t_P` clause is the only chart statement in it), or it is meant to be the Nelson flow (then it reads
   `∂_t u = −ν_q Δ_q u` in the q-connection chart). Owner-gated; not edited. Downstream:
   `obs:brane-tower-q-laplacian-decay` evaluates the resolvent at `s = ℏ_q^{-2}`, which depends on the
   normalisation.
3. Side observation, not edited: `rem:schrodinger-jet-coaction` writes `Ĥ_q = −½ℏ_q Δ_q + V_q`, while
   `obs:brane-tower-q-laplacian-decay` takes `Δ_q ≥ 0`. With a non-negative `Δ_q`, the kinetic term needs a
   plus sign.

**Applied (owner card 17:11Z, *"Drop the t_P clause"*).** `def:q-heat-equation` keeps `∂_t u = −Δ_q u` as an
independent definition with a formal time parameter; only the clause "`t` … in units of the Planck step
`t_P(q) = q/(q − 1)`" is removed. The old text is in fsh-guts at 407cd7237a. The Lean `QOU.QHeatEquation` never
used `t_P`, so nothing downstream moves.

## 13. Can the Dirichlet form fix the chart? Pre-registration (coordinator relay of the owner's "Work all open gaps", 2026-12-14 17:15Z)

Written and committed before `computations/probes/nu_q_which_half/dirichlet_chart.py` runs. The expected values
were worked out by hand; the probe checks them and does not choose them.

**Setting.** The Dirichlet form of `prop:quantum-pressure-boundary-pairing` (a) is
`E_q(K) = Σ κ_e w_e² (dK)_e²`, with `w = 1` on vertical (Reeb) edges and `w = q⁻¹` on horizontal ones. The chart
question (§7) is to fix an edge length `a` and a step duration `c`. Two ways to ask the Dirichlet form for them:

- **(i) Spatial form only.** `E_q` restricted to one time slice, as in the kinetic term `½ℏ_q Δ_q` of
  `rem:schrodinger-jet-coaction`.
- **(ii) Space–time form.** `E_q` on the whole jet lattice (horizontal and Reeb edges), read as a Euclidean
  action. Its isotropic chart is the one in which every edge has the same conductance per unit length², so
  `a/c = w_horizontal / w_vertical`.

| # | check | expected |
|---|---|---|
| G1 | (i) Rescaling time `s ↦ λ s` leaves the spatial `E_q` unchanged | holds for every `λ`: the spatial form cannot fix `c`; it fixes only `a² = q⁻²` (the R5 conductance) |
| G2 | (ii) The isotropic chart of the space–time form has `a/c = q⁻¹` | this is K3′ (`a = q⁻¹`, `c = 1`), `ν = q⁻²/2` |
| G3 | K3′ in units where its own light speed `q⁻¹` is 1 | `ν = ½`, the lattice value K1 |
| G4 | ν(K3) / ν(K3′) | `1/ℏ_q = t_P`: the owner's chart and the Dirichlet chart differ by exactly one Planck step per Reeb step |
| G5 | The light speed of K3′ equals `c_q = 1/(q−1)` for some `q > 1` | no (`q⁻¹ = 1/(q−1)` has no solution) |

Expected verdict, stated before the run: the Dirichlet form does not derive the q-connection chart K3. It fixes the
spatial weight. Read as a space–time action, it picks K3′, which contradicts the owner's 2026-12-07 choice by the
factor `t_P`. Whatever the run shows, the choice goes to the owner as a ruling card.

## 14. Results of §13 (probe `dirichlet_chart.py`, 8/8 checks as registered)

1. **The spatial Dirichlet form cannot fix the step duration** (G1). It has no time derivative, so it is unchanged
   under any rescaling of time. It fixes only the horizontal conductance `q⁻²`, which is the edge weight already
   counted in `Δ_q` (R5).
2. **Read as a space–time action, it picks K3′, not K3** (G2–G5). Its waves travel `q⁻¹` edges per Reeb step,
   which is the light speed of K3′ (`a = q⁻¹`, `c = 1`), giving `ν = q⁻²/2`. In its own light units that is `ν = ½`.
   The q-connection chart chosen on 2026-12-07 gives a viscosity larger by exactly `t_P = 1/ℏ_q`, and the K3′
   light speed is never `c_q`.
3. **Verdict.** The Dirichlet form does not derive `ν_q = ℏ_q/2`. The extra `ℏ_q` comes only from reading the
   "temporal weight `ℏ_q`" of `rem:speed-of-light-regimes-lieb-robinson` as the duration of a step. The
   Dirichlet form's vertical weight is 1 (`def:categorical-q-ext-deriv`). The two readings remain a choice,
   and it goes back to the owner as a ruling card. No content changed.
