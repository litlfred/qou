# The nearest-neighbour length d = (3/2)λ̄_π is consistent with the corpus, not derived from it (bean `qou-mbfv`)

**Date:** 2026-12-05 · **Preregistration:** [`PREREGISTRATION.md`](../../computations/probes/bond_length_d_derivation/PREREGISTRATION.md), committed alone first. **Probe:** [`bond_length_d_probe.py`](../../computations/probes/bond_length_d_derivation/bond_length_d_probe.py), witness `bond-length-d.witness.json` (mpmath, proton pin). Nothing is wired; AME2020 enters only the diagnostic P5 column.

## Literature first
* Saturation and charge radii: r₀A^{1/3} with r₀ ≈ 1.2 fm for A ≳ 12, larger (1.5–1.7 fm) at A ≤ 4 (Angeli–Marinova 2013). Nuclear-matter density 0.16 fm⁻³ gives an FCC spacing 2.07 fm = 1.46 λ̄_π: an empirical comparison value, not an input.
* Nolen–Schiffer / Auerbach (1983): Coulomb displacement energies need a finite-size, self-term-free charge; already used in the site sum (PR #11819).
* Oscillator size: ħω ≈ 41 A^{−1/3} MeV (Bohr–Mottelson). A bond ħω needs a mass in the Schrödinger oscillator; see P4.
* Finite range: Krappe–Nix–Sierk (1979), FRDM (Möller et al. 1995): Yukawa-folded sphere, used in PR #11829.

## Results (units of λ̄_π = 1.4138 fm)
| route | d | note |
|---|---|---|
| R0 asserted | 1.5 | α-decay block, PR #11819 input arm |
| R1 contact + bond range, d = 1 + 1/k | 1.5 (k = 2) | premise, not a derivation |
| **R2 cell consistency**: fold with a = λ̄/2 reproduces the ruled c(3) = q₀² | **1.4746** | −1.69 % from 3/2, data free |
| R3 q₀⁴ | 1.5180 | +1.2 % from 3/2; near coincidence, selection hazard |
| R2 for other bond ranges k = 1, 3, 4 | no root below 6, 1.896, 2.039 | d* tracks the bond range |
| P5 diagnostic: site-sum median error (A ≥ 11) vs d | min at 1.45 (1.95 %); 1.40 gives 1.95 %, 1.50 gives 4.61 % | comparison only, a fit if used to choose d |

R1 family check (a = 1/k, d = 1 + 1/k): c_eff(3)/q₀² − 1 = +71 % (k = 1), **+0.83 % (k = 2)**, −21 % (k = 3), −32 % (k = 4). Only k = 2 closes.

## Reading
1. **Preregistered P1, P2, P3, P5 held; P4 (negative) held.** d* = 1.4746 is within 1.7 % of 3/2, but 3/2 and q₀⁴ are 1.7 % and 2.9 % off d* in opposite directions, so no two routes coincide exactly.
2. **What is established.** Given the ruled strand-pair range a = λ̄/2 and the ruled cell c(3) = q₀², the spacing is fixed near 1.47 λ̄ with no data. That is the strongest corpus statement on d: a consistency, since the same fold already gives c(3) within 0.83 % at d = 3/2.
3. **What is not.** Both inputs (cell q₀², range λ̄/k) are Conditional rulings, and 0.83 % remains unexplained between a q-free fold and the q-geometric cell (PR #11829). So d is a consequence of two premises plus an unexplained 1.7 % residual, not a derivation. Selecting 3/2 or q₀⁴ for being closer would be selection.
4. **Energy-to-length map.** E = ħc/L gives 2 m_πc² (279 MeV) at L = a and (2/3) m_πc² (93 MeV) at L = d. A bond ħω is not data-free: an oscillator frequency needs mass over curvature, and the nucleon-to-pion mass ratio is not derived here (absolute mass was excised, 2026-08-11). Hence the A = 3 localisation (PR #12055) cannot be closed from the corpus without a derived mass ratio or a bond stiffness; the missing object is the stiffness of the strand-pair bond at its equilibrium separation.

## Next
Derive the bond stiffness (second derivative of the strand-pair amplitude at d) with a mass premise made explicit; or the 0.83 % between q₀² and the fold.
