# Units and scale factors: every unit in the corpus, its source, and the factors between them (2026-12-12)

**Scope:** (a). Nothing is wired, no number in the paper moves, no Conditional row is added, no Lean class is needed because no row is wired.
**Preregistration:** [`PREREGISTRATION.md`](../../computations/probes/unit_scale_factors/PREREGISTRATION.md), committed alone first (`44242436f`). **Probe:** `computations/probes/unit_scale_factors/probe.py`, output `probe.out.txt` (exact Fractions at q = 9/4 for closure, 50-digit Decimal at the proton pin; measured constants appear only in comparison lines).
**Owner question:** "which energy unit is the dimensionless temperature 0.0990 measured in?" Answer in one line: T_q = ħ_q is a pure number in step units; the kelvin value needs one number, E_step/m_e, and the corpus offers several candidates that differ by 10²; none is derived, and the diatomic route does not need it (U7).

## Literature and corpus first
SI 2019 fixes k_B, h and c, so a step-to-kelvin map needs exactly one energy per step. Corpus: `def:discrete-planck-step`, `def:quantum-temperature`, `def:boltzmann-constant`, `g-q-closed-form`, `spacetime-length-distance-layers` (three layers, two base-ring walls), audit 2026-07-11 (Planck tick is Compton, gravity is a fourth calibration), audit 2026-12-07 (nuclear length), `energy-scale-planck` (U-1). No corpus text derives an energy per step.

## 1. The units (q = q₀ proton pin, q-rational unless noted)

| quantity | step-unit value | source | fixed by |
|---|---|---|---|
| ħ_q (action, Reeb phase per iteration) | (q−1)/q = 0.0990 | `def:quantum-planck-constant` | q₀ (CAL-2) |
| c_q | 1/(q−1) = 9.09 | Lieb–Robinson, `speed-of-light-regimes-lieb-robinson` | q₀ |
| T_q, β_q, k_B | ħ_q, 1/ħ_q = t_I, 1 | `def:quantum-temperature`, `def:boltzmann-constant` | convention k_B = 1 |
| t_I (Layer I Planck time = one Reeb circuit) | q/(q−1) = 10.09 | `def:discrete-planck-step` | q₀ |
| ℓ_I (Layer I "Planck length") | 1 (a Reeb phase, not a fibre length) | same | normalisation |
| G_q | q²/(q−1)⁴ | `g-q-closed-form` (S_cell = c ħ³ is the content) | q₀; no field equation carries it |
| ℓ_G, t_G, m_G (gravitational triple) | √q, √q(q−1) = 0.116, (q−1)²/q^{3/2} | same | q₀ |
| E_G = m_G c² | q^{−3/2} | derived | q₀ |
| m_e | the mass unit of the weak chart | CAL-1 | CAL-1 |
| E = m c_q² | 82.68 m_e = 42.25 MeV for m = m_e | `cor:braid-rest-energy` | CAL-1, q₀ |
| E₀ | m_e c²ħ = m_e/(q(q−1)) = 8.19 m_e = 4.186 MeV | `energy-scale-planck`, U-1 Reading | CAL-1, q₀, one choice |
| nuclear length ℓ = λ̄_π | one length for the whole nuclear model | audit 2026-12-07 | CAL-3 (not q₀) |
| Compton length / time of m_e | (q−1)²/q = 0.0109, (q−1)³/q = 1.2e-3 | closure | CAL-1 |
| electric charge | not located in a block in this pass; the coordinator's |Q| = qħ_q² is unverified here | — | — |

## 2. Pairwise factors: derived, assumed, missing

**Derived (exact, probe U1/U2).**
- The gravitational triple closes: c = ℓ_G/t_G, ħ = E_G t_G, G(ħ/c)² = 1 (the last is equivalent to S_cell's value, it adds no constraint).
- c·ħ = 1/q, i.e. c = q⁻¹/ħ_q: the speed is the horizontal coupling q⁻¹ per iteration over the Reeb share ħ_q per iteration. Also t_I·q⁻¹ = c_q: one Reeb circuit (t_I iterations) correlates c_q fibres.
- E₀/m_e = c²ħ = 1/(q(q−1)): E₀ is the mass–energy factor c² times one ħ_q.

**Missing, and now sized.**
- **M2, the two clocks.** Layer I fails c = ℓ/t: c/(ℓ_I/t_I) = q/(q−1)² = 91.77. Layer I's ℓ_I = ħ_q t_I = 1 is a Reeb **phase**, and the spatial length of one circuit is c_q fibre spacings (identity above), so the two layers measure different quantities. Conversion between the Layer I and triple scales: ℓ_G/ℓ_I = √q, t_I/t_G = E_G/E_I = √q c² = 87.10 (exact, 50 digits). So the "two Planck times" (10.09 and 0.116) differ by √q c_q², the same c² that defines E = mc².
- **M1, the energy per step** (the owner's question). Candidates in m_e units and the implied T_q·E_step (comparison, k_B = 8.617e-11 MeV/K):

| E_step | m_e units | T_q·E_step | kelvin |
|---|---|---|---|
| m_e | 1 | 0.0506 MeV | 5.9e8 |
| m_e c² (q-Planck/inertia) | 82.68 | 4.186 MeV | 4.9e10 |
| E₀ = m_e c²ħ | 8.19 | 0.415 MeV | 4.8e9 |
| U-1 unit m_e/f (the ruled Reading) | 8.81 | 0.446 MeV | 5.2e9 |
| m_e c²ħ² | 0.812 | 0.0411 MeV | 4.8e8 |
| class unit m_e q³/[4] (backup) | 0.333 | 0.0169 MeV | 2.0e8 |
| that times c² (backup) | 27.5 | 1.393 MeV | 1.6e10 |

  **U4:** for T_q to be 300 K the unit would be 0.261 eV = 5.1e-7 m_e, which matches no candidate. So T_q is the aether's quantum temperature (10⁸ to 10¹⁰ K), not a gas temperature.
- **M4, gravity chart.** If one step mass M satisfies m_e = x M and G_q is Newton's G, then x = 4.3e-25 (step mass = 2.3e24 m_e), against E₀ ≈ 8 m_e from the weak chart. No single unit serves both. This is CAL-4, excluded by the 2026-07-11 ruling; recorded as missing, not derived.
- **M3, step length to metres.** The nuclear length is λ̄_π (CAL-3), and the audit of 2026-12-07 shows no tower length fixes it; the Compton length (q−1)²/q of m_e is a different candidate. Not derived.
- **M5, charge and α:** not derived here.

**Assumed:** k_B = 1; m_e = unit mass in the weak chart; ℓ_I = 1 normalisation; U-1 electron weight; E = m c_q².

## 3. Derivation attempts (preregistered; results)

- **Chosen route (kinematic closure).** Require c = ℓ/t, ħ = Et, E = mc² with the electron as the unit mass. This fixes E_step = κ⁻¹ m_e c_q² with κ the electron's mass in step units, and moves the whole question into κ: **the energy per step is not a new choice, it is the already-recorded U-1 choice** (κ = f q... under U-1, E_step = m_e/f, which equals E₀ at the u → 1 truncation). The probe cannot select κ: the candidates differ by c² = 82.7, ħ_q, 1/f, [4]/q³. No derivation of κ. Result: reduced to U-1, not derived.
- **Backup B1 (Compton clock as the step time).** t_C = 1.2e-3 matches neither t_I (ratio 1.2e-4) nor t_G (ratio 1.034e-2 = m_G): t_C = t_G only if m_e = m_G, i.e. the gravity chart again. Fails closure with Layer I (U1 fails there already).
- **Backup B2 (pion range as the step length).** Nothing in q₀ ties m_π (audit 2026-12-07); the Planck-step reading 2m_π = 3ħ_q m_p was tested there and failed T1/T2. No new content.
- **Backup B3 (U-1 unit) and B4 (whole class mass [4]/q³).** Both tabulated above; they differ by a factor 26 and are not distinguished without an electron-weight choice.
- **U6 (Reeb-step thermal energy).** From q = e^{−βε} with β = t_I: ε = ħ_q ln q = 0.01034 and ε/T_q = ln q = 0.1043, a pure number. It ties the step energy to the temperature without giving a kelvin.
- **U7 (diatomic route needs no unit).** A bond of energy D in m_e units has Boltzmann weight set by k T/D. Laboratory T is a state variable, not T_q, so the unit never enters; a kelvin value of E_step is only needed to quote T_q itself.

## 4. What this means for the open threads
- The sentence "the same unresolved choice as for E₀" is correct, and sharper: it is U-1's choice of how much of the electron's class mass is m_e, times c².
- Do not read T_q = 0.099 as a gas temperature (U4). The diatomic thread can proceed with kT in m_e units from SI and no step unit.
- Missing factors worth a derivation attempt next: M2 (a rule that identifies the circuit phase with c_q fibres would unify the two clocks), and κ.

Nothing here is Derived. All new identities are exact rational-function facts about the corpus's own primitives.
