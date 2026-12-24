# A=3: rigid triangle and s-wave delocalisation bracket the mirror split (point arm only)

**Date:** 2026-12-05 · **Beans:** `qou-mbfv` (d underived), `qou-usft` (q-Hankel shape) · **Follows:** [`2026-12-05-a3-zero-point-spread-cannot-raise-coulomb.md`](2026-12-05-a3-zero-point-spread-cannot-raise-coulomb.md) (PR #12053)
**Preregistration:** [`PREREGISTRATION.md`](../../computations/probes/a3_swave_spread/PREREGISTRATION.md), committed before the probe. **Probe/witness:** `swave_spread_probe.py`, `swave-spread.witness.json` (mpmath 30 dps). Nothing wired; AME is a comparison only.

## Literature
Jensen's inequality, ⟨1/r⟩ ≥ 1/√⟨r²⟩, is why fixing ⟨r²⟩ and delocalising raises a Coulomb pair energy (the opposite of #12053, which fixed the mean position). The q-Hankel 0s density production uses at A ≤ 4 is a smooth s-wave density (`coulomb_energy.py`, bean `qou-usft`). Nolen–Schiffer / Auerbach context as in the previous audits; no new literature comparison made.

## Setup
d = (3/2)λ̄_π = 2.1207 fm. Relative pp vector: **rigid** (|r| = d) or **s-wave** (centred isotropic Gaussian, ⟨r²⟩ = d²). Pair potential: point charges, or the smeared V_a with a = λ̄_π/2 of the site-sum audit.

## Result
| arm | rigid | s-wave (⟨r²⟩ = d²) | rigid vs AME | s-wave vs AME |
|---|---|---|---|---|
| point | 0.67900 | 0.93836 | −11.10 % | +22.86 % |
| smeared, a = λ̄_π/2 | 0.59448 | 0.64740 | −22.16 % | −15.23 % |

AME 0.763755 MeV; production q-Hankel (c = q₀²) 0.76958 (+0.76 %).
* **P1 holds:** the point s-wave value equals √(6/π)·rigid (= 1.38198×) to 1.2e-14.
* **P2 holds:** in the point arm AME lies between the rigid and s-wave end members.
* **P3 (no prediction):** in the smeared arm even full delocalisation stays 15.2 % below AME; the smearing range, not the localisation, is then the limiting input.

## Reading
Scope (a), a bracket, not a derivation. With point charges the A=3 mirror split is reproduced by a localisation between the two extremes; production's q-Hankel value sits at a fraction (0.0906/0.2594 = 0.349) of the way from rigid to s-wave in the point arm. No derived parameter fixes that fraction: it would follow from the relative-motion ground state of the site spring, which needs ħω for the bond, i.e. the same underived energy-to-length map as d (`qou-mbfv`). With the audit's smeared charges (a = λ̄_π/2) the family cannot reach AME at all, so the earlier "needs d ≈ 0.94 λ̄_π" is a statement about that smearing, not about d alone. Not tested: anisotropic (non-spherical) distributions; a wave-function-based pp distance distribution.
