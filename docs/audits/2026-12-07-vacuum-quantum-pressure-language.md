# Vacuum and quantum pressure: misleading language, and what Lean proves

Owner question (2026-12-07, thread "Relate vacuum and quantum pressure"):
*"how are vaccum and quantum pressure related if at all?"*, then *"fix up
inconsistnte/misleading langiage.  be precise.  what lean provable?"*

## Literature (read first)

| Source | What it says that matters here |
|---|---|
| Madelung 1927; Bohm 1952 | Q = −(ħ²/2m)Δ√ρ/√ρ is a potential in the Euler equation; it is called "quantum pressure" only because −ρ∇Q is the divergence of a quantum stress tensor. It is undefined where ρ = 0. |
| Textbook statistical mechanics | Pressure P = −∂F/∂V; a free ideal gas has PV = NkT exactly, whatever the internal partition function. |
| Casimir 1948 | F/A = −π²ħc/(240 d⁴) is a measured, regularised mode-sum result (ζ(−3) = 1/120). |

## Answer to the owner's question

The corpus has **two different objects called "quantum pressure"**, and the
vacuum enters each one differently.

1. **Thermodynamic pressure** `def:quantum-pressure`, P_q = −∂F_q/∂V_q. The
   vacuum (unknot, tr_M(1) = 1) is the zero point of the *conjectured*
   correction to PV = NT (ruling 2026-11-30, "Excess over vacuum"). For the
   free knot gas the correction is zero (`freeGas_anomaly_iff`), so the
   vacuum zero point currently fixes the zero point of a term that vanishes.
2. **Madelung / Bohm quantum potential** Q_q, and its discrete form
   `prop:discrete-quantum-pressure`. It is undefined at the vacuum ψ = 0. On
   the U_q(sl₂) fusion graph the only nonzero force is the one out of V₀, the
   unit object (proved, `boundary_force_eq_one`, `bulk_force_eq_zero`).
   Calling V₀ "the vacuum" is the anyon-theory convention; the corpus does
   not say it.

Vacuum *energy* is zero by normalisation (Geom(unknot) = 0). The only
nonzero vacuum pressure in the corpus is the Casimir ε-vacuum conjecture,
which is postulated to match a measured formula and is not derived.

Modelling point: the corpus calls the unknot the
vacuum and also speaks of "a gas of unknots". Under PV = NT such a gas has
pressure NT, so either unknots are not counted in N, or the vacuum carries
pressure. **Ruled 2026-12-07 (owner card): N counts only nontrivial knots; the vacuum
is not a particle and carries no pressure.**

## Photons in A as an initial state (owner, 2026-12-07)

Owner, verbatim: *"pressue based on phtons taht where dump into A and their
distribution,,,, can vary"*; *"it doesny put them in..."*; *"just an 'intiat'
state, though intial state not reuqired"*. The corpus has no photon gas,
radiation pressure or photon distribution in A (grep of the paper and Lean:
none). An initial photon state is a choice, not an axiom. The proved lemmas
above hold for every distribution: the pressure of an isotropic photon
state is u/3, fixed by its energy density, and never the vacuum value −u
unless u = 0. A single beam (all weight on one null direction) has a rank-1
stress like the (1/2) ξ ⊗ ξ term of `fefferman_einstein_rank_one_decomposition`;
matching the two is an inference, not checked.

## Language fixed in this change

Removed or replaced sentences are kept verbatim below.

| Block | Was | Now |
|---|---|---|
| `rem:quantum-pressure-remark` | "decomposes into bulk and boundary components"; "The boundary term arises directly from the q-anomaly" | the split is an ansatz, not derived from Z_q; zero for the free gas; Madelung Q_q named as a different object |
| `rem:quantum-pressure-interpretation` | "Each interaction with the boundary shifts the action by δS ∝ ħ_q²"; "drives the quantum corrections to the ideal gas law" | stated as an underived hypothesis; zero for the free gas |
| `prop:quantum-ideal-gas-law` | "is expected to correct this to"; "not proved here" | "It is conjectured"; holds for the free gas only with zero correction; Lean ref `IdealKnotGas` (a structure) → `IdealGasSiteCounting.pV_eq_NT` |
| `ex:hydrogen-partition-function` | "The quantum ideal gas law governs the macro-state: [corrected law]"; "measures the ratio of the q-anomaly energy to the fibre volume"; "Its mass arises entirely from vacuum drag." | P_qV_q = Nħ_q is the law; the corrected form is a conjecture and is zero for this gas; "vacuum drag" (undefined) replaced by: the volume term assigns the trefoil zero mass |
| `rem:madelung-fluid` | Q_q linked to the thermodynamic `#quantum-pressure` term; "At q ≫ 1, Q_q dominates; the fluid strongly resists compression. This resistance acts as the inertial mass of the brane."; "the vacuum represents the state of maximal classical certainty" | Q_q is the Bohm potential, not P_q; prefactor ħ_q²/2 → 0 as q → 1 and → 1/2 as q → ∞; no mass relation is derived; at ψ = 0, Q_q is undefined |
| six fluid-dynamics blocks (`q-navier-stokes`, `q-ns-properties`, `ns-classical-formulation`, `hamilton-jacobi-phase`, `acoustic-horizon-conditions`, `vorticity-lower-bound-argument`) | Q_q linked to `#quantum-pressure` | linked to `rem:madelung-fluid` as the Madelung quantum potential. Decided by the corpus: `prop:discrete-quantum-pressure` already says it "is a different object from the thermodynamic pressure of the information-theory chapter". |
| `conj:vacuum-epsilon` | "represents a fine-tuned theory (zero vacuum energy)"; "Every surreal QOU satisfies this relaxation" (inside a conjecture); "(ω·ε = 1)"; "cleaner axioms without fine-tuning" | a normalisation, not fine tuning; stated as the conjecture; "for ε = ω⁻¹"; plain statement of what it would replace |
| `conj:casimir-epsilon-vacuum` | "ensures dimensional consistency"; "resolves the cosmological-constant puzzle"; "The conditional derivation is rigorous modulo the surreal-arithmetic infrastructure" | factor chosen to match; measured force is a target, not an input; recasts, does not solve; "No derivation is given" |
| `quantum-pressure.lean`, `quantum-ideal-gas-law.lean` docstrings | "arises from the q-anomaly"; "Leading-order quantum ideal gas law"; "Full quantum ideal gas law" | ansatz with a free parameter; hypothesis restatements, with pointers to the derivations |
| `def:quantum-pressure` | Lean ref `boundaryPressure` with no caveat | caveat: no Lean declaration defines P_q in general; the ref is the boundary ansatz |

## What Lean proves, what it could prove, and what it cannot

| Claim | Status | Declaration |
|---|---|---|
| PV = NT for N free knots, from the partition function (divided powers, then log) | **proved** | `IdealGasSiteCounting.pV_eq_NT`, `freeEnergy_scaling` |
| The corrected law PV = NT(1 + c) holds for the free gas only if c = 0 | **proved** | `freeGas_anomaly_iff` |
| Discrete quantum pressure: scale invariance, product rule, Dirichlet identity, Bohm balance, fusion graph values, star–mesh invariance | **proved** | `QOU/FluidDynamics/DiscreteQuantumPressure.lean` |
| On the sl₂ chain: bulk force 0, force out of V₀ equal to 1, bulk value −q ħ_q² | **proved** | `QuantumPressureStability.lean`: `bulk_force_eq_zero`, `boundary_force_eq_one`, `two_sub_qtwo_eq_neg_q_hbar_sq` |
| No Λ solves the vacuum Einstein equation for the Fefferman metric; effective Λ_W = R_W/4 plus a rank-1 term | **proved** | `sparling_graham_vacuum_einstein_obstruction`, `fefferman_einstein_rank_one_decomposition` |
| The broken Higgs phase lowers the vacuum energy | **proved** | `higgsPotential_unique_global_min_of_pos_quartic` |
| Excess action of the vacuum is 0; with τ(1) = 1 it is τ(x) − 1; the anomaly factor is 1 at the vacuum | **proved (this change)** | `VacuumZeroPoint.excessAction_one`, `excessAction_eq_sub_one`, `anomalyFactor_vacuum` |
| A region with no knots has PV = 0 | **proved (this change)** | `VacuumZeroPoint.pV_vacuum_and_action_independent` (first half) |
| A gas of N vacuum knots still has PV = NT: the leading law does not see the action | **proved (this change)** | `VacuumZeroPoint.pV_vacuum_and_action_independent` (second half) |
| Photons in any distribution: the stress has zero Minkowski trace; isotropic ⇒ 3P = u; isotropic photons have vacuum stress (P = −u) only if u = 0 | **proved (this change)**, any commutative ring | `VacuumZeroPoint.photonStress_trace_zero`, `photon_isotropic_pressure`, `photon_not_vacuum` |
| A constant shift of Q leaves every force unchanged | provable, one line | — |
| ζ(−3) = 1/120, the number behind π²/720 | provable from Mathlib's Bernoulli values of ζ | — |
| "V₀ is the vacuum": V₀ is the monoidal unit of Rep U_q(sl₂) | provable only with fusion-category machinery the chain model does not carry; today it is a naming convention | — |
| Bulk/boundary split of P_q; the boundary term ħ_q²⟨d_qK, d_qK⟩/V_q | **not provable as stated**: no partition function produces it, and for the free gas it is zero | `boundaryPressure` is an ansatz with a free parameter |
| Casimir ε-vacuum conjecture | **not a formal statement**: it is postulated to reproduce a measured formula in ħ, c, d; needs surreal infrastructure, and measured values do not enter proofs | `QOU_VacuumEnergy` is opaque |
| "Vacuum drag"; "the resistance from Q_q acts as inertial mass" | **not statements**: no definition behind them | — |

## Checks

- `QOU.Information.VacuumZeroPoint` (algebraic, commutative ring) and `QOU.Transcendental.Information.VacuumZeroPointPressure` (one archimedean theorem): compiled with `scripts/lean-direct-cone.sh`, no sorry; `#print axioms` gives propext, Classical.choice, Quot.sound for all main theorems; the strangler ratchet diff adds no new crossing.
- The block siblings `information-theory/quantum-pressure.lean` and `information-theory/quantum-ideal-gas-law.lean` fail on main as well as on this branch (`Unknown identifier ArchimedeanAetherField`); only their docstrings change here.
