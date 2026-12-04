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
