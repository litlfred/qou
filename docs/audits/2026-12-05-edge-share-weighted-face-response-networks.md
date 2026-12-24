# Edge share from weighted, face and response-matrix networks: none supported (2548 nuclei, corpus Coulomb)

Scope (a). Stacked on PR 12267 (unit-conductance readouts). Three preregistrations committed before any quantity was computed: `computations/probes/edge_share_triangle_count/PREREGISTRATION_NETWORK_{W,F,C}.md`. Probe `weighted_network_probe.py`, witness `weighted-network.witness.json`. Arithmetic: python-flint arb (128-bit) and mpmath mpf; shares kept as mpf, serialised as strings (0 bare floats in the witness). Nothing wired, no free parameter. Coulomb column: corpus `coulomb_energy.coulomb_energy_mev` (labelled).

## Literature first
Corpus (corpus-search CLI unavailable, disclosed): PR 12267 (unit conductance), PRs 12006/12016 (response matrix, FCC lattice Green function), PR 12091, the Potts star-triangle audit. External: Foster's theorem (weighted leverages c_e R_e sum to A - 1); Watson 1939 / Joyce 1998 / Cserti 2000 FCC lattice Green function; Kron reduction (reduced Laplacian K = M^-1, resistance R_ij = M_ii + M_jj - 2 M_ij).

## Readouts
- W (bond-weighted): edge conductance c_e = b_e / b_pair; l_e = c_e R_e. Candidates WL: s_e = l_e; WZ1: s_e = z_D^(1 - l_e).
- F (faces): each triangle is a Y of unit arms, equivalent to a Delta of conductance 1/3 per edge, so c_e = 1 + t_e/3; u_e = R_e of the unit edge. FL: s_e = u_e; FZ1: z_D^(1 - u_e).
- C (Coulomb response): M_ij = I_fcc(r_i - r_j) on the FCC sites of the complex (site order verified to reproduce edge_caps exactly), K = M^-1, c_ij = -K_ij, direct fraction d_ij = c_ij R_ij (scale invariant). CL: s_e = d_ij; CZ1: z_D^(1 - d_ij).

Sanity: the lattice Poisson residual away from the origin is 0 (PC0) and no bonded pair has K_ij > 0 (PC1).

## Result (signed error %, K assembly, 2548 nuclei, 2542 with A >= 5)
| | 2H | 3H | 3He | 4He | 16O | 40Ca | 208Pb |
|---|---|---|---|---|---|---|---|
| N1 | +2.4 | -3.6 | -4.0 | -18.8 | -5.5 | -0.3 | +10.2 |
| NZ4 (PR 12267) | +2.4 | -3.6 | -4.0 | -16.0 | +0.5 | +7.4 | +18.6 |
| WZ1 | +2.4 | -3.5 | -3.9 | -16.0 | +0.6 | +7.5 | +18.7 |
| FZ1 | +2.4 | -8.6 | -9.5 | -19.3 | -3.4 | +3.5 | +14.1 |
| CZ1 | -23.4 | -13.1 | -14.4 | -19.5 | -2.1 | +5.5 | +17.2 |
| WL / FL / CL | 2H +2.4 / +2.4 / -58.2 | -17.0 / -29.8 / -41.8 | -18.7 / -32.8 / -46.1 | -28.5 / -37.7 / -38.2 | -31.2 / -43.1 / -39.0 | -32.8 / -45.0 / -38.7 | -38.3 / -52.4 / -42.8 |

Median signed error (%) by range (max per-A band median in brackets, A >= 7):
| | A 5..40 | A 41..100 | A 101..295 | whole |
|---|---|---|---|---|
| N1 | +0.9 (12.2) | +3.3 (5.2) | +9.8 (16.3) | +7.7 (16.3) |
| NZ4 | +8.6 | +11.0 | +18.2 | +15.7 (25.4) |
| WZ1 | +8.7 | +11.1 | +18.2 | +15.7 (25.5) |
| FZ1 | +4.5 (12.3) | +7.0 (8.9) | +13.7 (20.5) | +11.4 (20.5) |
| CZ1 | +6.2 (13.6) | +9.3 (11.3) | +16.7 (24.0) | +14.1 (24.0) |
| WL / FL / CL | -28 / -41 / -36 | -34 / -47 / -40 | -37 / -51 / -42 | -37 / -50 / -41 |

Preregistered predictions: all held. PW1 (WZ1 above NZ1's +8.6 at A 5..40: +8.7, a gap of 0.1 point, so the weights change almost nothing); PW2, PW3, PF1 (FZ1 +4.5 below +8.6), PF2 (4He worse: -19.3 against -16.0), PF3, PF4, PC0, PC1, PC2 (mean CL share 0.22 at A = 16, whole-population median -41 %), PC3.

## Reading
- Bond weights do not matter (WZ1 = NZ1 to 0.1 point): Foster's identity fixes the mean exponent, and the pair strengths only redistribute it.
- Face conductances do move the answer in the direction a mechanism would need for the bulk (A 5..40 median +8.6 to +4.5) but cost the light nuclei (3H -3.6 to -8.6, 4He -16.0 to -19.3), and N1 (+0.9) is still the better bulk fit. Faces and the share trade off, with no setting that fixes both.
- The lattice-response readout (C) is the least favourable: the environment makes the direct-bond fraction small (shares 0.22 at A = 16), and 2H is -58 % (CL) or -23 % (CZ1) because a two-site cluster in the infinite lattice is almost entirely environment.
- For all of them the heavy end over-binds (A > 100: +14 to +18 %), the same signature seen for N1 in PR 12267: in this assembly the edge share the large nuclei want is below z_D, and the production port cap (3/deg), which this assembly removes, acts there.

## Disposition
Negative, scope (a): none of the bond-weighted, face-conductance and lattice-response readouts supports the share. This closes the preregistered list of PR 12267's "not tested". Untested remains: a readout that includes the port cap as a network element (the cap min(1, 3/deg) is itself a conductance limit), and non-FCC Coulomb response.
