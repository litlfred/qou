# Origin of each binding term in the beta-decay Q model (2026-12-06)

Scope (a). Provenance only: nothing here changes a number. Thread "Trace origin of each binding term"; bean qou-8d6i; PR 12567.
Sources read: `computations/tetrahedral_3d_simplicial_binding.py` (evaluator, `strong_contact_budget_mev`), `mass_table_comprehensive.py` (B_pred assembly), `coulomb_energy.py`, `nuclear_shell_term.py`, `pauli_ladder_conditional.py`, `tetrahedral_3d_electrical_stokes_binding_table_probe.py` (composite Q). Literature frame: Weizsaecker 1935, Bethe-Bacher 1936 (liquid drop), cited in `2026-12-05-binding-error-budget.md`.
Status words are the ones the code docstrings use. I read each docstring, I did not re-derive any term. "Not re-verified" means I only repeat what the code says.

## The model in one line
Composite Q_beta-(A,Z) = Q_n(model) + B_pred(A,Z+1) - B_pred(A,Z), and
B_pred(Z,N) = S_contact(Z,N) - E_C(Z,A) + dB_shell(Z,N).
Scaling convention: q = q0 = 1.10997858..., h = q - 1/q, hbar_q = 1 - 1/q, [n] = (q^n - q^-n)/h. Strong unit: b_pair (below), m_e sets the MeV scale (CAL-1).

## Term table
| # | Term | Formula (as coded) | Source | Origin step | Status |
|---|---|---|---|---|---|
| 1 | Q_n, free-neutron Q | `q_beta_base_MeV` pred from mass-theory witness | composite Q probe line 1309 | Markov trace of the decay word at z_D = q^3/(q^2+1), order-zero E0 (owner 2026-09-08); dashboard scored cell | Ruled (owner), not a derivation of the cell; residual +177 ppm in m_n, see neutron-mass thread |
| 2 | Strong unit b_pair | m_e * q_m1_lin * b1_k2_markov; q_m1_lin = (1+q)/hbar_q^3 | evaluator `__init__` | q_m1_lin: linear spectral measure; b1_k2_markov: slot-1 invariant of the k=2 Markov peel (`compute_k2_slot1_invariants`) | Derived from q0 in code; the class-unit/scale identification is the open "unit" question (not re-verified) |
| 3 | Like/pn ratio w_like | `slot1["w_like_over_pn"]` (0.788 corpus) | same | slot-1 invariant, like-pair channel over p-n channel | Derived in code (not re-verified); q^-2 = 0.8117 is a nearby reading, bar-symmetric band |
| 4 | Edge term | s * sum over ALL edges (pn: b_pair, like: b_pair*w_like), s = 1/2 | `strong_contact_budget_mev` | bond share 1/2 at every contact (edges not port-capped) | **Conditional** on `QOU.Nuclear.ContactDependentBudgetConjecture.BondShareIsContactCount` (class, no instance); reading, not derived |
| 5 | Face term | w_face * #(3-strand-capped triangles with 1 or 2 protons), w_face = b_pair*rho, rho = sqrt([2][3]/[4]) | same | q-integer ratio of the face cell; 3-strand cap | Derived from q0 in code; cap = production rule (not re-verified) |
| 6 | Tetrahedron term | w_tet * #(tets with exactly 2 protons), w_tet = b_pair*rho^2 | same | as above | as above |
| 7 | Hinge term | w_hinge * #(hinges with both tets 2-proton), w_hinge = b_pair*rho^2*eta_tv, eta_tv = [2]^2/([3]^2[4]) | same | 2-vertex hinge cell | as above |
| 8 | Placement | radial FCC ordering, hole at (1/2,1/2,1/2); `layers=True` variant not used | `build_fcc_shell_ordering` | D13/D14 of `2026-12-04-finite-surface-and-coulomb-shape.md` (layer fold would count shell twice) | Choice (owner card 2026-12-04); fold level not tracked |
| 9 | Coulomb E_C | f * Z(Z-1) alpha hbar_c / (sqrt(3/5) R), R = lambda_pi A^(1/3) | `coulomb_energy.py` | alpha_EM derived from q0; hbar_c external unit; R from CAL-3 length lambda_pi (radius law, underived step); f = 0.520011 (0s q-Hankel) for small A, (3/5)^(3/2) classical ball above | Mixed: alpha derived, radius law a Reading, ball factor a classical import |
| 10 | Shell dB_shell | Strutinsky shell energy of folded-Yukawa well, range lambda_pi/2, depth E_F + B_pre/A, spin-orbit C = -(q0-1) | `nuclear_shell_term.py` | strand-pair bond range (p=2), spin-orbit reduction | **Conditional** (`StrandPairBondRange`, `RadialSpinOrbitReductionHypothesis`); numerics float64-intentional (documented) |
| 11 | Pauli ladder (comparison column) | -[E(N)+E(Z)-2E_even(A/4)], E(2m)=d m(m-1), d = 8 eps_F/(3A) | `pauli_ladder_conditional.py` | ladder identities Lean-proved; Fermi spacing at FCC density | **Conditional** (`PauliLadderFermiSpacing.FermiSpacing`, no instance); not in B_pred |
| 12 | T=1 pair bonus (comparison) | P = -U1 ln mu_plus, per completed like pair | same | interface scalar mu_plus at q0, U1 = m_e/f | **Conditional** (`T1InterfacePairing.PairBonus`); target known before test |

## What sits where in the error (from the existing budget, not re-derived)
The measured missing piece is the symmetry curvature, c2*A about 26-71 MeV by band (asymmetry-shortfall audit). Terms 4-7 supply only part of it; term 11 supplies a_kin-sized part. See `2026-12-05-binding-error-budget.md`.

## Single-missing-scaling-factor test: NOT done
The original ask also wanted a test of whether one term is off by one scaling factor against decoys. The evidence so far points at scale, not shape: freeing the ladder scale makes radius-law and fixed-omega shapes equal (47.5 vs 48.0 % median Q), and the coordination factor improves Q about as much as generic decoy suppression. That is circumstantial. The direct test (one multiplicative factor per term of rows 4-7, 9, 10, decoy null from random factors) is the next job.

## Literature
Liquid drop and symmetry term: Weizsaecker 1935, Bethe-Bacher 1936 (cited in the budget audit). Surface-volume symmetry split: Danielewicz-Lee (in the library as uploaded 2026-12-06). Nothing new fetched for this table.

## Round 4 strategy file: execution record (2026-12-06, all Conditional, scope (a))

Probes: `computations/probes/symmetry_strategy_d0/` (`d0_probe.py`, `p1_scale_free_probe.py`, `result.json`, `p1_result.json`) and `computations/probes/single_factor_term_test/`.

**P0, a_kin 8.025 vs 11.673 MeV.** Measured with mpmath from production inputs (m_n model 939.0018 MeV): sphere radius r0 = R0_FM = 1.413817 fm (the charged-pion Compton wavelength) gives eps_F = 24.0672, a_kin = 8.0224 MeV; the FCC Wigner-Seitz radius r0 = c R0_FM, c = (3/(4 pi sqrt 2))^(1/3) (3/2) = 0.8290, gives eps_F = 35.0196, a_kin = 11.6732 MeV. So 8.025 vs 11.673 is the density choice (owner tap 2026-12-04, FCC network), not a bug. Their exact ratio is c^2 = 0.687248, which differs from 11/16 by 3.7e-4 (not 1.6e-5, which came from rounded inputs): the 11/16 finite-shell reading is not supported, the geometric reading is exact. Open consequence: the corpus Coulomb term uses R = lambda_pi A^(1/3) (the sphere radius) while the ladder uses the FCC radius, so the two sit on different densities. Not changed here; flagged for the owner.

**P1, scale-free test** (120 one-sided odd-A chains, 400 seeded decoys g = (A/40)^p, p in U(-1/2,1/2)). Total factor input Y0: L_rob of the constant is 0.285, and every candidate lands at 0.279 to 0.313, decoy percentiles 11.8 to 70. Nothing passes the gate (strictly below constant and decoy percentile at most 5). F_harm is the best at 0.2786 (percentile 11.8) and fails. The chain-to-chain scatter (28 % MAD/median) is larger than any shape effect. Exchange input Y1 = Y0 - 4 a_kin: 17 of 120 chains go negative, which makes the ratio statistic unreliable; "extensive A" passes (percentile 0) but I do not trust that pass because of the negative entries and because it was not preregistered for them. Verdict: no candidate shows a missing A-factor; the symmetric-term scatter dominates.

**Single factor per contact-budget term** (global f on one term, 2542 nuclei, decoy = term shuffled within equal A, 40 draws). Best binding-median f: edge 1.075, face 1.10, tet 1.375, hinge >1.5 (edge of grid), Coulomb 0.85, shell <0.5 (edge). Percentiles vs the shuffled decoy: face 100, tet 100, Coulomb 100, edge 55, shell 95, hinge 17.5; for the differential dB that feeds Q only tet (0.277 MeV gain) and Coulomb (0.230 MeV) reach percentile 100. Best-f for tet (1.375 to 1.475) and Coulomb (0.85) are the only two with Z/N structure carrying the gain; neither equals a q-number I checked, and f is a fit location, not a result. Medians stay at 3.8 to 4.0 MeV in dB, so no single factor closes the Q error.

**D0-b secant.** On 120 one-sided chains the first-difference intercept b0 is positive in 110. Band medians of b0: 3.97, 7.33, 9.22, 12.80 MeV; log-log slope of b0 vs A is +0.43, not -0.39, so the intercept is not the A^-0.39 cusp alone (a linear c1 term contributes). Valley crossing Tz = b0/(2|c2|): 0.89, 3.70, 7.45, 13.35, a steeper rise than A^0.61.

**D0-c even-A step-2** (missing c2*A by band, ee / oo): min Tz >= 1: 16-40 -57.6 / -53.5; 41-90 -54.6 / -78.3; 91-150 -82.4 / -70.0; 151-250 -89.5 / -66.6. Band means (-55.5, -66.5, -76.2, -78.1) are within about 10 % of the odd-A profile; the ee/oo split is a pairing effect of up to 30 %. Strict min Tz >= 2 leaves 1 to 2 points in 16-40.

**Lean.** `ExtensivePairWeight` is a class with no instance in `SymmetryContentIdentities.lean`, with two conditional theorems (`weighted_twoRow_content`, `weighted_fourRow_isospin`); lean-direct exit 0, no sorry. The 1/A normalisation stays unproved as a Hecke-tower statement. Kostant L4 Lean not written.
