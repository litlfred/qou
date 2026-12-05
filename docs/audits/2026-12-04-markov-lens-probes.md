# Markov-lens probes: E₀ via currents, flavour C1 via two-species exclusion (2026-12-04)

Beans `qou-8pt8` (E₀, parent `qou-b7w0`) and `qou-jm0v` (C1, parent `qou-1j51`); issue #11249.
Requested by ofri, who chose "Both exact probes" and then asked to "work rederivation".
Survey that motivated both: `/mnt/project-files/markov-integrability-lens/survey.md` (R1, R3).

Preregistration (committed before the run, `af83088d8`):
[`computations/probes/markov_lens/PREREGISTRATION.md`](../../computations/probes/markov_lens/PREREGISTRATION.md).
Probe: [`markov_lens_probe.py`](../../computations/probes/markov_lens/markov_lens_probe.py), exact
sympy, result in `markov_lens_probe.result.json`. Lean:
[`QOU/Nuclear/MarkovLensBernoulliTwist.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/MarkovLensBernoulliTwist.lean).
No fitted parameter; no empirical value in any statement. Photon:
`γ = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·σ₀σ₁⁻¹`.

## Literature first

Stationary ASEP current `ρ(1−ρ)(p−r)` (Derrida, Phys. Rep. 301 (1998) 65) and the Hecke/ASEP
dictionary are already in the corpus (`docs/audits/2026-11-30-asep-hecke-exploration.md`).
Multi-species stationary measures: Borodin–Bufetov, Ann. Probab. 49 (2021), arXiv:1905.04692. No
source found identifying a nucleon flavour functional with an exclusion-process observable.

## Results

| Check | Verdict | Tier |
|---|---|---|
| E1 flux of `σ₀σ₁σ₀` under Bernoulli(`ρ_D`), gauge `σ/q` | `J_e = (q²−1)(3q²+1)/(q²(q²+1)²)` | exact (sympy) |
| E2 order of vanishing at `q = 1` | 1, as the E₀ obstruction requires | exact |
| E3 `J_e/(q(q−1))` constant (prereg positive iff true) | **no**: `(q+1)(3q²+1)/(q³(q²+1)²)` | scope (a) negative |
| C0 gauge map reproduces `tr V³ = −P(q)/q⁶` and `tr_p = tr_n` on pair words | yes | exact |
| C1a `2T₃`-weighted Bernoulli(`ρ_D`) return amplitude = `ε_flavour` | **yes, k = 1, as an identity** | Derived (Lean) |
| C1b fugacity susceptibility = `k·ε` (prereg) | **no** (k depends on q; 0 on the identity pair) | scope (a) negative |
| C1c `2T₃`-weighted flux = `k·ε` (prereg) | **no** | scope (a) negative |

### The positive result (C1a), derived

`ρ_D(1−ρ_D)² = q⁻¹/[2]³` and `ρ_D²(1−ρ_D) = q/[2]³`
(`bernoulli_neutron_weight`, `bernoulli_proton_weight`). Hence for any weight-space operators

`ε_n(M_n) − ε_p(M_p) = Σ_η 2T₃(η)·μ_{ρ_D}(η)·⟨η|M|η⟩`

(`epsN_sub_epsP_eq_bernoulli`, and `epsFlavourV3_eq_bernoulli` for `V³`). The `K^{⊗3}/[2]³`
twist in the C1 functional is the stationary law of the exclusion process the Hecke crossing
already is; the `p ↔ n`-odd insertion is the isospin sign. This removes one of C1's three
ingredients as a free choice. It does **not** close C1: the open sentence in
`gg-gap-flavour-c1.md` is why the weak vertex enters as `[E,F]`, and the identity says nothing
about that.

### The negatives

* **E₀.** The dynamical class passes the necessary condition (order-1 vanishing), as the survey
  predicted, but the electron word's own current is not `q(q−1)` times a constant. At `q = 1`
  the ratio is 2; at the proton pin it is `1.4543…` (reading only). Scope (a): this current,
  alone, in this gauge. The gauge is not free (the ASEP audit's R1 makes `σ/q` the unique
  stochastic gauge), so trying other gauges to hit the target would be selection.
* **C1b, C1c.** Neither the response to the isospin chemical potential nor the isospin-weighted
  flux is proportional to `ε`. Both vanish on the identity pair, where `ε` does not
  (`ε(1) = −3q²(q²−1)/(q²+1)³ = −h·3/[2]³`, consistent with the corpus formula).

## Lean status

`MarkovLensBernoulliTwist.lean`: generic `[Field R]` for items 1–4, `ℝ` only for
`fluxElectron_not_multiple` (needs evaluation at `q = 2, 3`). Not claimed in Lean: that
`fluxElectron` is the flux of `σ₀σ₁σ₀` (that step is the sympy check E1).

## Round 2 (owner: "try all")

### Probe D: `[E,F]` as the exclusion process's own `U_q(sl₂)` symmetry

Literature: the ASEP generator commutes with a `U_q(sl₂)` action (Sandow–Schütz, Europhys.
Lett. 26 (1994) 7); self-duality is built from it (Schütz, J. Stat. Phys. 86 (1997) 1265).
Preregistered in `PREREGISTRATION.md` Round 2 (`a943969e4`); probe
`markov_lens_symmetry_probe.py`.

| Check | Verdict |
|---|---|
| D0 `μ_{ρ_D}(N) = q^{2N−3}/[2]³` on all four sectors | yes: Bernoulli(`ρ_D`) is the `K`-twist on the whole space |
| D1 `tr_{N=0} = tr_{N=3} = χ_(3)`, `tr_{N=1} = tr_{N=2}` | yes (Schur–Weyl) |
| D2 full functional `F = Tr(K^{⊗3}Δ³[E,F]·)/[2]³` is `k·ε` (prereg) | **no**, scope (a) negative |
| D3 `F = −ε + (q³−q⁻³)[3]_q·χ_(3)/[2]³` | **yes**, exact; Lean `fullEF_eq_neg_eps_add_extreme` |
| D4 `ε = −h(χ_(3) + χ_(2,1))/[2]³` | yes (restates the corpus formula) |

Reading of D3: on the nucleon weight spaces `Δ³[E,F] = [2T₃]_q = ±1`, so in `ε` the commutator
is exactly the isospin sign and carries no `q`. The only place `[E,F]` would add `q`-dependence is
the extreme weights `|T₃| = 3/2`, which the nucleon restriction discards. So the open C1 sentence
sharpens from "why `[E,F]`" to "why restrict the `U_q`-symmetric trace to `|T₃| = ½`". That is a
real reduction, not a closure.

### R2: superdiffusivity and `ν_q`

Balázs–Seppäläinen, *Order of current variance and diffusivity in the asymmetric simple
exclusion process*, Ann. Math. 171 (2010) 1237–1265, arXiv:math/0608400: current variance of
order `t^{2/3}`, so no finite Green–Kubo viscosity for 1-D ASEP at fixed asymmetry.

Wording check, by grep over `folio/quantum-observable-universe/**/*.md` for viscosity, `ν_q`,
Green–Kubo and transport coefficient near ASEP / exclusion / Markov / hydrodynamic: **no block
calls `ν_q` a transport coefficient of the Hecke chain.** `ν_q = ħ_q/2 = (q−1)/(2q)` is defined
microscopically (`planck-reynolds.md`, `qns-unit-layers.md`), and the intro says only that the
Markov trace "induces a discrete quantum diffusion process" (`intro-key-results.md`). So the
corpus is already consistent with the theorem. No content change proposed; the citation is
recorded here and on bean `qou-wtgy` for whoever next writes about the chain's hydrodynamics.

### R4: already on main

The `(r−1)!` removal the survey proposed is done: `QCltMarkovTreeGraph.abs_kap_mom_le_fmn`
(`970d06ba8`), re-verified here with `lean-direct-cone.sh` + `lean-verify.sh`, sorry-free. The
survey read only `QCltMarkovCumulantBound.lean` and missed it; corrected there. No new work.

## Round 3: transfer matrix → Markov chain (lead from ofri)

Preregistered (PREREGISTRATION.md Round 3); probe `transfer_matrix_doob_probe.py`, 6 pass, 2
preregistered verdicts negative. The p-p crossing matrix `[[h,1],[1,0]]` has Perron data `(q; (q,1))`;
its Doob transform `[[1−q⁻², q⁻²],[1, 0]]` is stochastic with stationary law `(ρ_D, 1−ρ_D)`
(Lean `tpp_doob_stationary`). n-n and mixed have a negative diagonal entry, invariant under every
diagonal similarity, so no Doob transform of them is stochastic (`tnn_diag_neg`, scope (b) for this
route). Gap `1 − q⁻²`: not `k·q(q−1)` (E₀, `tpp_gap_not_multiple`) and not `k·ν_q`; scope (a).
Literature and the gap map: survey §6. New bean: qou-m1js (binding, Conditional).

**Scope note (owner OK, 2026-12-04 09:22Z).** The p-p / n-n / mixed labels in Round 3 come from
`def:transfer-matrix-operator`, a single-crossing letter assignment. The 2026-11-15 γγ ruling
(`docs/audits/2026-11-15-gg-rule-rescopes-old-letter-binding.md`) makes nuclear bond letters
γγ-selected. So what Round 3 establishes is the chirality fact: `σ` Doob-transforms to a chain with
stationary law Bernoulli(`ρ_D`) and `σ⁻¹` does not (`q > 1`). Its flavour reading waits on the
γγ bond word (bean `qou-brng`).
