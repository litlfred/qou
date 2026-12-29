# Reading V: deformation selected by energy minimisation (2026-12-26)

Written and pushed before the run. Probe only; nothing wired. Issue #19860, PR #19861. Owner chose
"Probe a derived deformation" on the decision card (2026-12-26 16:45Z).

## Literature and corpus

- Shell-correction method: the equilibrium deformation is the minimum over β of the liquid-drop
  deformation energy plus the Strutinsky shell correction at that β (Strutinsky 1967; Brack et al., Rev.
  Mod. Phys. 44 (1972) 320; Nilsson and Ragnarsson, *Shapes and Shells in Nuclear Structure*, ch. 8).
- The corpus already states this selection as a hypothesis class:
  `QOU.Nuclear.DeformedShellQuadrupole.DeformedShellSelectionHypothesis` (shell energy `shellE`,
  stiffness `k ≥ 0`, `βstar` minimising `k·β² + shellE β`). The producer only enforces its β = 0 floor;
  its β comes from FCC-cluster inertia (`beta2_beta4_eff`), not from this minimisation. Reading V realises
  the class directly. A row built on it could only ever be Conditional on that class.

## What V computes

For every nuclide with 1 ≤ Z ≤ 28 **and** 1 ≤ N ≤ 28 (both species covered by the full levels):

    tot_def_sh = max over β in the grid of [ S_Z(β) + S_N(β) ] · ħω(A) − k · β²,
    k = (Y₂₀/2) · C₂,   C₂ = the producer's c2_bw (liquid-drop surface minus Coulomb stiffness),

where S_M(β) = −δe_full(M; β) is the full deformed-level shell correction in units of ħω (positive =
extra binding) and ħω(A) = hw_bm_pref · A^(−1/3), the producer's own. This replaces production's
`max(sh_sph, sh_d + db_def)` for those nuclides; everything else in the binding (volume, surface,
symmetry, pairing, octupole, Pauli blocking, Coulomb, and the θ² used by blocking and pairing) is
production's. All other nuclides are production unchanged. Declared simplifications: axial β₂ only, no
β₄ and no γ; no zero-point or rotational correction.

No input is fitted. The cut (both species ≤ 28) is inherited from the earlier readings.

## Numerics and validity

Full levels at N_max 22, checked against 22 vs 20 (A1's V2 missed at 20 vs 18 at β = 0.6). Grid
β = −0.40…0.60 step 0.01. V1: β = 0 full levels against the matched N ≤ 12 reference, ≤ 10⁻⁶ ħω.
V2: max |Δδe| between N_max 22 and 20 over the grid and M ≤ 28, ≤ 10⁻⁴ ħω. If either fails the run is void
and is reported as void. Additional report-only check: the fraction of V nuclides whose β* sits on a grid
edge (−0.40 or 0.60); a large fraction would mean the grid is too short.

## Scoring and pass test

As in `PREREGISTRATION.md` (main set excludes Z or N = 28, 29; Q median, proton-magic, binding median
against production; O→F offset reported).

## Predictions (I know the results of L, D, F, G, H)

- V1. V1 and V2 pass.
- V2'. For M = 10–13 the median β* of V nuclides is below the producer's median β (0.48–0.49).
- V3. V fails the pass test.
- V4. The O→F mean residual of V lies between H's (−0.69 MeV) and production's (+5.71 MeV).

Scope (a). Failed predictions are reported.
