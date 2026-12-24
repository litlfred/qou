# d and the bond energy unit from a structure outside the strand expansion: the Pauli kinetic partner cannot supply them (bean `qou-mbfv`)

**Date:** 2026-12-06 · follows PRs #12063, #12069, #12091, #12152, #12247 · **Preregistration:** [`PREREGISTRATION.md`](../../computations/probes/bond_length_outside_strand_expansion/PREREGISTRATION.md) (committed alone first) · **Probe:** `bond_length_outside_probe.py`, witness `bond-length-outside.witness.json` (mpmath, 40 dps, proton pin). Scope (a); nothing wired; nothing Derived. m_N/m_π = 6.72 is a named premise.

## Literature first
Reid / Argonne v18 / Nijmegen: the repulsive core is fitted (0.4–0.5 fm), not derived. Fermi-gas / Brueckner saturation: Pauli kinetic energy ∝ ρ^{2/3} is the standard partner. Lindemann–Weierstrass: e^x is transcendental for algebraic x ≠ 0. Held-paper prior art is in the 2026-12-05 coulomb-bond literature review; no held paper derives d or a bond unit from strands.

## Results
| check | result |
|---|---|
| K4 exact, Morse family V = −ε e^{−2r} + η e^{−k′r} | rational equilibrium r_e = p/q needs c = η/ε = (2/k′)e^{(k′−2)p/q}, transcendental for every rational r_e ≠ 0. For d = 3/2, k′ = 4: c = e³/2 = 10.043. So **d = 3/2 cannot be an exponential-balance equilibrium with any algebraic count c**; it can only be read as contact + range, 1 + 1/2. |
| K1 (Fermi partner, all FCC shells, four candidate units m_π, ħc/d, 2m_π, E₀) | **failed**: no unit gives a bound minimum, so no d*(ε) exists to compare. |
| K6 (continuum limit, exact) | E = −a/d³ + b/d², a = (ε/2)π√2, b = (3/10r)(3π²/√2)^{2/3}. It has a **maximum** at d = 3a/(2b) (9.83 λ̄ for ε = m_π) and no interior minimum for any ε > 0: the pair attraction grows as ρ and beats the Fermi pressure ρ^{2/3}. Collapse, not saturation. |
| K3 (ε needed for a stationary point at 3/2) | ε = 0.1715 m_π = 23.9 MeV, not a candidate unit (nearest E₀ = 0.030 m_π, ħc/d = 0.667 m_π); the stationary point has E = +0.073 m_π, unbound. |
| K2 | held vacuously (zero hits). |

K6 was added after the first run and is labelled post hoc; it is an exact two-line calculus fact and explains the K1 failure, it was not used to choose anything.

## Reading
1. **Scope (a).** The Pauli kinetic term, taken as the repulsive partner with the strand-pair exponential attraction, does not give saturation at any unit. This is a statement about this pair of terms, not about every possible partner: a hard core, a three-body repulsion, or a short-range repulsion in the strand expansion itself is not excluded.
2. **d.** With c an algebraic count, d = 3/2 is not an equilibrium of the Morse family; the only consistent corpus reading remains d = (contact λ̄_π) + (strand-pair range λ̄_π/2), with the contact length itself the open premise. Prior routes (R2 cell consistency 1.4746, q₀⁴ 1.518, c = [3]_q₀) stay near-coincidences with selection hazard.
3. **ε.** Still the U-1 premise. No new unit; no candidate is singled out.
4. **Blockers unchanged:** the repulsive scale (now one more candidate excluded: Fermi pressure alone), ε (U-1), m_N/m_π (premise).

## Cited, not re-derived
PR #12341 (facet capacitor, Addendum 6): on the tet-oct honeycomb with circumcentre plates the effective permittivity is exactly ε (ratio 1, sympy), so ε is a unit and not a geometric datum; Q = e with d = 3/2 λ̄_π gives a facet force 194× below 0.9 GeV/fm, so the facet unit charge is not the electron charge. This agrees with item 3: only an energy unit or a named charge unit can fix ε.

## Not established
Whether a three-body or strand-crossing repulsion with growth faster than ρ exists in the corpus; whether the contact length λ̄_π has a derivation from the pion ball. Next: test the contact-length premise directly (what fixes the nucleon ball diameter at λ̄_π).
