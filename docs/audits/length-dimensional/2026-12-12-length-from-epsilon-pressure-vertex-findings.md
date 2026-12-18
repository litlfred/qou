# Length from epsilon, pressure, vertex operators and q-roots: findings (2026-12-12)

Scope (a) negative plus one structural statement. Nothing wired, no ACCURACY row, no Lean class written (see "What would be formalised"). Preregistration (committed first, with one addendum before the final run): `2026-12-12-length-from-epsilon-pressure-vertex-preregistration.md`. Probe: `computations/probes/length_dimensional_probe.py`; output `2026-12-12-length-from-epsilon-pressure-vertex-output.json`. epsilon is the U-1 Reading (E0 = m_e/(q(q-1)), ruled a Reading); every use below is conditional on it.

## Answer to the question
No: not as a derivation, and for a structural reason, not an accident of the search. ε, the pure-number pressure, the vertex operators and the module q-numbers are all either energies (a pure number times m_e c^2) or dimensionless, so they can only rescale a length unit. They cannot supply one.

## 1. Dimensional analysis (D1 to D4, measured)
- D1 held. The exponent solve for ħ^a c^b m_e^d = length is unique (sympy): a = 1, b = -1, d = -1, the Compton length. ε = m_e c^2/(q(q-1)) adds no dimension, so ħc/ε = λ_C q(q-1): a rescaled λ_C, not a new length.
- D2. The Reeb pressure P = q + q^-1 - 2 = q ħ_q^2 (PR 13851) is a pure number. A physical pressure is energy per volume, so ε/ℓ^3 would give a length only if an external pressure were supplied (ℓ^3 = ε/p_ext). That is an empirical input. The bound-state equilibrium V W' = -N W (BoundKnotGasLaw) fixes V/V_cell, a number; V_cell needs the unit.
- D3. Vertex operators (Hecke eigenvalues q and -q^-1, the photon form with σ0σ1⁻¹, the weak factor (1+o)^-2, h q and h/q from the V^3 factorisation) are amplitudes. They multiply a length.
- D4. So there is exactly one free length per calibrated sector: λ_C (CAL-1), λ̄_π (CAL-3), and α-dressed versions λ_C α^-k with k = 1 (a0) and k = 2 (ħc/E_h, the length an energy unit gives). This is the same count as the three calibrations: nothing here adds or removes one.
- Correction found in the existing probes: the "λ_C" unit in the causal-distance findings is λ_C/α^2 = ħc/E_h (r_e/"λ_C" = 0.0102 = ρα), not λ_C (for which r_e/λ_C = 192). The conclusions there stand; the label should read ħc/E_h. Reported to the diatomic thread.

## 2. Combination search (preregistered, 18,828 formulas)
Family: prefactor r (12 values) times at most two atoms to the power ±1, from 28 atoms: q, q-1, P, h, ħ_q, o, 1±o, the vertex factors, [m+1]_q, the q-norm q^(m^2/4) and the q-Casimir of the sl2 module V_m for m = 1..4 (reading A of "q-root for modules"), and q^(1/2), q^(1/3), q^(1/4) (reading B, the q-th-root reading). Reading C (positive real roots of x^2 - [n]_q x + 1) returns q^±1, already present.

Hits against 2000 random targets (null), per target and unit (observed / null mean, tolerance 1 % then 0.1 %):

| target | unit | 1 % obs / null | 0.1 % obs / null (3σ upper) |
|---|---|---|---|
| H2 r_e | λ_C | 4 / 10.5 | 0 / 1.07 (4.2) |
| H2 r_e | a0 | 51 / 47.7 | 5 / 4.8 (11.4) |
| H2 r_e | ħc/E_h | 5 / 16.4 | 0 / 1.6 (5.4) |
| H2 r_e | ħc/ε | 1 / 2.2 | 0 / 0.23 (1.7) |
| nuclear d = 3/2 λ̄_π | λ̄_π | 79 / 47.3 | 14 / 4.8 (11.4) |
| nuclear d | ħc/ε | 23 / 31.9 | 2 / 3.0 (8.1) |
| nuclear d | λ_C | 7 / 11.5 | 0 / 1.1 (4.2) |
| control: classical radius = α | λ_C | 11 / 13.7 | 2 / 1.4 (5.0) |

- The one excess, d in λ̄_π, is an artifact: the target is 3/2 and 3/2 is in the prefactor set. Of the 14 hits, 7 are exact identities equal to 3/2 (for example 3/2 · q · (q^(2^2/4))^-1). The other 7 are below the null mean 4.8 + 3σ. At chance.
- P2 held, P3 held (all rows within the 3σ bound once the artifact is removed), P6 held (ħc/ε: 0 hits at 0.1 % for H2, 2 at chance for d).
- P4 held: P is +6.6 % and ħ_q^2 is -4.0 % in the ħc/E_h unit, and no listed formula improves them within 1 %. They are the two near-hits already on record, not new evidence.
- P5 held, 51 of 51: every formula within 1 % of H2 in a0 misses N2 by more than 15 %. The bond-order dependence is not in any atom.
- The control passes the right way: the family can reach α within 0.1 % twice (1/3 · P · [2]_q), as often as chance (null 1.4, upper 5.0). So 1/3 · P · [2]_q ≈ α to 0.1 % is a numerological coincidence of the same kind, and it is reported as such, not used.
- q-roots for modules: the q-norm q^(m^2/4), the q-Casimir and the q-dimensions all appear in the 0.1 % hit lists above (e.g. q-Casimir of V_1 in 2·Cas_1 = 1.50136), at the rate the null predicts. No module quantity ranks above chance for either target.

## 3. What this means for the owner's question
- ε, eV (the unit ε in eV is m_e c^2/(q(q-1)) in energy), pressure and vertex operators: a length from them is λ_C (or ħc/E_h, λ̄_π) times a pure number. The pure number is the open question, and a 28-atom family does not locate it above chance.
- The one structure that could make a length unit-free is an equilibrium that fixes a ratio of two lengths: both the bond equilibrium V W' = -N W and the q-spiral rule (PR 13854, QSpiralLengthRule) are of that type. They give ratios of bond lengths (depth ratios), consistent with the existing `depth_ratio` theorem, not an absolute length. That is the part worth pursuing, and it is the diatomic thread's route.
- Nuclear sector: d = 3/2 λ̄_π stays one free datum (consistent with PR 12063, 12152, 12349).

## 4. What would be formalised (not done here, honestly)
A Lean statement of D1 (exponent uniqueness over ℤ, by omega) plus a Conditional class `LengthIsUnitTimesPureNumber` carrying the hypothesis that a bond length equals a unit length times a function of q alone, with no instance. I did not write it: this container has no Lean toolchain (no elan, no olean cache), and an unchecked Lean file would be a review failure under the strict-Lean rule. Tracked as a bean.

## 5. Options for the owner
1. Accept the structural result (D1 to D4) and fold it into the diatomic thread as a unit-labelling fix (ħc/E_h not λ_C). Costs nothing; changes no number.
2. Write and compile the Lean statement of D1 and the class (cost: a Lean-equipped session, about one file). No numbers move.
3. Try the ratio route only (depth ratios from V W' = -N W with Gibbs W): no new unit, testable on isotopologue and homologous series. Costs one preregistered probe; the diatomic thread already holds the nearest piece.
Recommendation (judgement): 1 now, 3 next. Default if nothing is said: nothing changes; the findings stay on the PR.
