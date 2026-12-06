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
