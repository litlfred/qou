# Why a bridge contact binds like a cell contact, and the SU(4) singlet reduction (issue 12284)

Date 2026-12-06. Preregistration `computations/probes/bridge_singlet_reduction/PREREGISTRATION.md` (committed before the run), probe `probe.py`, output `probe.out.txt`, witness `bridge-singlet-reduction.witness.json`. mpmath, precision through `set_compute_dps`, corpus `coulomb_energy_mev`, shell term as production. Scope (a). Nothing wired, no Conditional row.

## Literature first (named from memory, not re-verified online this session)
Wigner 1937 (supermultiplet, saturation); Majorana and Heisenberg exchange forces (saturation); Wheeler 1937 resonating-group method and Brink 1966 alpha-cluster model (the alpha-alpha core is repulsive because of antisymmetrisation); Ali and Bodmer 1966 alpha-alpha potential; Hecht and Pang 1969 (SU(4) classification). In the corpus: `2026-08-02-alpha-cluster-su4-extensive-term.md`, `2026-12-05-nucleon-su4-two-coupling.md` (pair operator is a projector onto the six spin-isospin-antisymmetric channels), `2026-12-05-port-cap-is-the-valence-budget.md`, PRs 12229, 12232, 12280.

## 1. Why the model binds a bridge like a cell edge
The rule is in `precompute_complex_for_a` (`computations/tetrahedral_3d_simplicial_binding.py`): every FCC nearest-neighbour pair, squared distance 2, becomes an edge with the same share 1/2 (class `BondShareIsContactCount`). Edge weight depends only on the isospin of the two ends (`b_pair` unlike, `b_pair * w_like_ratio` like). Nothing in the edge term knows whether the ends share a tetrahedron. Cells (faces, tetrahedra, hinges) are added on top, so a bridge gets the edge term only and a cell edge gets edge plus cells. So "same contact binding" means the same edge-term weight.

## 2. Is the equality derived
No. The corpus says so itself: "That a surface bond keeps the bulk share is not derived" (`bond-share-is-contact-count.md`). It is a modelling choice with no cluster information. Also: the evaluator's 8Be is not two separate tetrahedra. Its two tetrahedra are (0,1,2,3) and (0,1,4,5), sharing the edge 0-1, so six nucleons are in tetrahedra and sites 6, 7 are in none. Of the seven bridges, six join a loose site to a tetrahedron and only 6-7 joins two loose sites. "Two alphas joined by contacts" is the physical picture, not the evaluator's complex.

## 3. Symmetry candidate: SU(4) singlet (derived, no fit)
A filled `[1^4]` quartet is a spin-isospin singlet (`dim [1^4] = 1`, `su4_supermultiplet_dim_vanishes_iff`), so each of its nucleons has one-body density I/4. For a contact (x, i), i in the quartet, x outside, the pair density is rho_x tensor I/4 and the weight on the six antisymmetric channels of the 16 is (1/4)(6/4) = 3/8, for any rho_x. Inside the quartet it is 1. So bridge/intra = 3/8, independent of w10/w01 and of how many quartets the bridge joins (cross-check: the content sum on `[n^4]` gives <P_sigma-tau> = 1/4 for every n, and (1 - 1/4)/2 = 3/8). Condition: one end in a disjoint filled quartet; a pair of unclustered nucleons keeps weight 1. This is the Pauli/exchange reduction the owner asked about, in the form the corpus operator allows. Other candidates checked: tetrahedral S4/A4 point symmetry acts inside a tetrahedron, not on a bridge; the S5/Bring generation work (PR 12157) and the facet capacitor (PRs 12252, 12255, clamped-charge share 1/t on an edge in t facets) give no factor for an edge in zero facets (t = 0 is outside their formulas); none is tested here.

## 4. Test (preregistered; B1 bridge edges with a tetrahedral end, B2 all bridge edges, B3 disjoint greedy quartets, edges leaving a quartet)
D = B(n alpha) - n B(4He), MeV. AME: 8Be -0.09, 12C 7.27, 16O 14.44, 20Ne 19.17.

| | 8Be | 12C | 16O | 20Ne | weighted error, 2548 |
|---|---|---|---|---|---|
| S0 (production) | 4.39 | 12.88 | 37.03 | 40.72 | 4.56 % |
| B1 | 0.42 | 5.50 | 28.29 | 35.29 | 6.07 % |
| B2 | -0.30 | 5.50 | 28.29 | 35.29 | 6.07 % |
| B3 | -0.86 | 2.25 | 19.52 | 21.47 | 28.73 % |

Predictions scored: B2 8Be predicted -0.29, got -0.295; 12C about 5.5, got 5.50; 16O about 28, got 28.29; 20Ne about 35, got 35.29; secondary predicted to fail, did (6.07 against 4.56). 4He is unchanged at -28.7 %.
Verdict (scope a): the primary fails (16O is 13.9 MeV and 20Ne 16.1 MeV above AME; 12C and 8Be pass); the secondary fails. No Conditional row. Selection caveat: 8Be landing near AME came with a factor derived before the run, but one hit in one trial, and I chose the test knowing the A0 table; it is not evidence.

## 5. What it means
The 3/8 factor is the symmetry-derived size of the cross-cluster reduction and it repairs 8Be and 12C, but 16O and 20Ne stay overbound by 14 to 16 MeV, so the 8Be sign error is not the whole alpha-multiple defect. In the table, cutting bridge edges costs 1.5 points because bulk bridges are not cross-quartet contacts of singlet quartets: most nuclei are not alpha-conjugate and the evaluator's tetrahedra overlap, so the singlet premise is not met there. B3, the strict disjoint-quartet reading, breaks the table (28.7 %): the model's cells already carry the inside-versus-outside distinction, so cutting every leaving edge double counts. Open: a rule that identifies the disjoint quartets from the corpus rather than from the evaluator's overlapping tetrahedra, then re-test. The sibling thread's bridge-energy-versus-n test should be flat per edge if the 3/8 is right; not yet run.
Not derived: that the edge-term weight is the antisymmetric-channel projector (the corpus pair operator says so but "no exchange operator exists in the production edge-class assembly").

Verification: `python3 -I computations/probes/bridge_singlet_reduction/probe.py` exit 0; `scripts/nonexact-compute-audit.py --check` is red on this branch from other probes already NEW on main, none of them mine (no `bridge_singlet_reduction` line).
