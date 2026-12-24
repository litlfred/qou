# Stability of results under the quantum-pressure term

Issue #11300. Preregistration: [`computations/probes/quantum_pressure_stability/PREREGISTRATION.md`](../../computations/probes/quantum_pressure_stability/PREREGISTRATION.md)
(committed `e74aee61c` before the probe ran). Probe and witness in the same directory.
Owner hypothesis, 2026-12-04: results should be stable with respect to the quantum pressure;
it should not matter, except maybe at q = 1.

## Answer

**Every production scorecard row is stable: none contains a quantum-pressure or kinetic term,
so 0 rows move under any variation.** Inside the corpus's own quantum-pressure objects, what is
observable (level ratios, forces = pressure differences) is independent of the term's size and
of q. The only q-dependent part is a uniform bulk shift −q·ħ_q², which cancels in every
difference and is zero at q = 1. One probe-level term is **not** stable: the Fermi-gas
kinetic coefficient of the Pauli-ladder audit (#11262). That term is degeneracy pressure, not
the gradient (Bohm) quantum pressure, and in the literature it is a real bulk effect.

## Literature (read first)

| Source | What it says that matters here |
|---|---|
| Madelung 1927; Bohm 1952 | Q = −(ħ²/2m)Δ√ρ/√ρ; ∝ ħ², vanishes as ħ → 0. In a stationary state −∇Q cancels −∇V. |
| Dalfovo, Giorgini, Pitaevskii, Stringari, RMP 71 (1999) 463 ([cond-mat/9806038](https://arxiv.org/abs/cond-mat/9806038)) | Thomas–Fermi limit: dropping quantum pressure is exact in the bulk to leading order; it matters only in a surface layer of width the healing length, and in vortex cores. |
| von Weizsäcker 1935; Kirzhnits gradient expansion ([0707.0833](https://arxiv.org/abs/0707.0833)) | The gradient correction to Thomas–Fermi kinetic energy is a surface term. |
| Fermi degeneracy pressure P ∝ ħ²n^{5/3}/m | A bulk equation-of-state term. Also ∝ ħ²/m, often called "quantum pressure", but a different object. |
| Coulomb scaling / virial | ħ²/(2m) ↦ λ·ħ²/(2m) scales every level by 1/λ; level ratios do not move. |

So the literature agrees with the owner's hypothesis for the **gradient** quantum pressure in
the bulk, and disagrees for degeneracy pressure.

## Results (probe `quantum_pressure_stability_probe.py`, mpmath 50 dps / sympy exact)

| # | Object | Variation | What moves | By how much | Only at q = 1? | Verdict |
|---|---|---|---|---|---|---|
| S1 | τ in `prop:rydberg-scale-balance`, E(s) = τn²/s² − κ/s | τ ↦ λτ | ratios E_n/E_m: **nothing** (exact 0); absolute E_n: ×1/λ; scale s: ×λ | — | no q in it | **Stable.** τ sets the energy unit only. With τ_e W_e = 1/(2q²) (#11298), E₁/W_e = −α²/2 for every q: τ is absorbed by CAL-1. |
| S2 | discrete quantum pressure on Rep U_q(sl₂), `prop:discrete-quantum-pressure` (f) | amplitude a ↦ c·a; κ ↦ kκ; q ∈ (1, q₀, …) | bulk Q = **−(q−1)²/q = −q·ħ_q²** (−0.010897 at q₀, 0 at q = 1); boundary Q(V₀) = 1 − q − 1/q (−1 at q = 1); bulk force Q₄ − Q₃ = **0** for every q; boundary force Q₁ − Q₀ = **1** for every q; κ ↦ kκ scales forces by k | bulk shift O((q−1)²) | **the q-dependent part vanishes at q = 1** and cancels in every force | **Stable** (forces q-independent). Bulk value is the Madelung ħ_q² prefactor in categorical form. |
| S3 | intra-level force on the 2-row Hecke tower, Markov weights, `prop:tower-quantum-pressure` | q ∈ {1, 2, q₀}, n = 1…8 | Q↑ = up-degree − 1 ∈ {0, 1}; identical at all three q | 0 | no | **Stable**, as the proposition already proves. 0 exactly at the two-row-equal diagrams (even n). |
| S4 | Madelung Q_q = −½ħ_q²Δ_q√ρ/√ρ, `rem:madelung-fluid` | q → 1 | the term itself → 0 | ∝ ħ_q² | yes, it **switches off** at q = 1 | Matters at q₀, not at q = 1: the opposite placement from the hypothesis. The prose already says so. Not wired to any number. |
| S5 | Fermi-gas a_kin = ε_F/3 = 8.025 MeV (#11262; degeneracy, not gradient) | a_kin ↦ λ·a_kin | see table below | large | no ħ appears (ħc cancels via λ̄_π), so q → 1 does nothing | **Not stable.** Probe-only; not in production. |
| S6 | production scorecard (`mass_table_comprehensive.py`, `scorecard_epistemic_status.py`) | grep for kinetic / pressure / Bohm / Weizsäcker / a_kin / Laplacian | **0 matches; 0 rows move** | 0 | — | **Stable** (vacuously: the term is absent). R∞ rows are α²m_e/2, no τ. |

S5 scan, same frame as #11262 (2540 isobar rows; 1009 Q_β⁻ transitions; AME comparison only):

| λ | missing isobar curvature (MeV per (N−Z)²/A) | Q_β⁻ median relative error |
|---|---:|---:|
| 0 | 8.301 | 175.9 % |
| 0.5 | 4.288 | 116.7 % |
| 1 (as derived) | 0.276 | 70.5 % |
| 1.5 | −3.737 | 44.0 % |
| 2 | −7.749 | 82.3 % |

The Q_β⁻ minimum near λ = 1.5 is **not adopted**: choosing λ by it would be a fit. λ = 1 is the
derived value and the curvature, a separate observable, crosses zero there.

All six preregistered expectations held. Reproduce: `python3 computations/probes/quantum_pressure_stability/quantum_pressure_stability_probe.py`.

## What would make the unstable piece stable

1. **Name it correctly.** The #11262 term is Fermi degeneracy pressure (Pauli exclusion on the
   ladder), not the Bohm/Madelung gradient pressure. Under the owner's hypothesis read for the
   gradient term, it is out of scope, and the literature says it should move results: it is
   about half the empirical symmetry energy in standard nuclear physics.
2. **If the owner wants every kinetic-like term to drop out away from q = 1,** the degeneracy
   term would need a q-form whose q₀ part is a uniform shift, as in S2. It does not have one
   now: it carries no ħ_q at all, because the corpus radius law uses λ̄_π = ħc/m_π. Deriving
   the radius law (open, underived since #11262) is the step that would decide whether a ħ_q
   appears.
3. **For the gradient term,** nothing to fix. Any future use should enter through forces
   (differences of Q), never through the bulk value −q·ħ_q², which is a normalisation (tower
   proposition (a)).

## Classical-formula remark (owner rule 2026-12-03; added on owner approval 2026-12-04)

The bulk value −q·ħ_q² = −(q^{1/2} − q^{−1/2})² is the categorical form of the Madelung
factor ħ²: quantum pressure ∝ ħ², gone in the classical limit. Added as
`rem:discrete-quantum-pressure-madelung-factor` beside `prop:discrete-quantum-pressure`.

## Lean

`QOU/FluidDynamics/QuantumPressureStability.lean`, generic field, sorry-free (lean-direct exit 0,
`#print axioms`: propext, Classical.choice, Quot.sound only): `scaleLevel_smul`,
`scaleLevel_ratio_smul`, `scaleLevel_one_div_of_calib` (S1), `qp_smul_weights`,
`two_sub_qtwo_eq_neg_q_hbar_sq`, `two_sub_qtwo_at_one`, `qp_chain_boundary`,
`bulk_force_eq_zero`, `boundary_force_eq_one` (S2).

## Not done

No production change, no wiring.
Note a name collision found on the way: "Madelung" in `aufbau_*` scripts is the n + ℓ filling
rule, unrelated to Madelung hydrodynamics.
