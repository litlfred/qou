# Preregistration: ground-state placement with Coulomb on the actual proton sites

**Date:** 2026-12-07 · **Scope:** (a) comparison probe; nothing wired, production unchanged. Owner card 14:18:56Z, step 2 of "Do all of these, light first". Committed before any number was computed.

## Question
PR 12901 chose the proton placement that maximises the strong count; Coulomb was the placement-independent site sum Z(Z−1)S(A)/(A(A−1)). Here the placement minimises the full energy, strong count minus Coulomb summed over the actual proton pairs, E_C(s) = Σ_{i<j, both protons} V(d_ij), with the site-sum pair potential V(r) = αħc/r · (1 − e^{−r/a}(1 + r/2a)), d = (3/2)λ̄_π per lattice step √2, a = λ̄_π/2 (`coulomb_lattice_strand_sum/lattice_strand_sum_probe.V`, same constants). No parameter.

## A fact found before the run
The strong count uses the FCC ball `build_fcc_shell_ordering`, and the site-sum Coulomb uses `fcc_ball` from the Coulomb probe. They fill the same shells but pick different sites in a partial shell, so their pair-distance multisets differ for 294 of 298 sizes A = 2..299. A placement-dependent Coulomb has to live on the strong's sites, so every arm here computes Coulomb on those sites. Arm U reports the uniform average on the strong's sites so that the site-set difference is visible separately.

## Arms (all on the strong's own sites; octahedra, TF shares, shell as in PR 12901; each with and without the Pauli ladder of the light probe)
* U: strong ground state (PR 12901 placement), Coulomb = uniform average on these sites, Z(Z−1)/(A(A−1)) Σ_{i<j} V(d_ij).
* S: same placement, Coulomb summed over its proton pairs.
* C: placement minimising strong − E_C(s), swap search started from the better of the PR 12901 placement and `p_pref`, accepted only on an exact rise of B.

## Predictions
* P1: U differs from the committed G arm by less than 0.3 points in mean |error| (the site-set difference is small).
* P2: S binds less than U for heavy nuclei (the strong ground state clusters protons into 2p2n cells, which costs Coulomb above the uniform average).
* P3: C binds more than S everywhere (by construction) and more than U for A ≥ 100 (protons move outward, the classic Coulomb polarisation); heavy band C − U between +0.2 and +2 points.
* P4: in C, E_C(208Pb) is lower than U's by 1 to 6 %.

## Bars
* **Pass** if the C + ladder arm's heavy band (A ≥ 151) signed mean is at least 1 point above the U + ladder arm's.
* Otherwise the outcome is that Coulomb polarisation is not a material part of the heavy shortfall (scope a).
