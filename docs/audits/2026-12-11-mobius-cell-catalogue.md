# Audit: a Möbius cell catalogue for nuclear binding and masses

Thread "Derive a complete cell-term expansion", 2026-12-11. Owner request (Carl, 15:49Z): *"The missing ~12 MeV is a separate cell term. How can we find these systematically rather than hunting for errors? How do we know we have all cell terms? For all observables."* Owner tap 15:53Z: **"Nuclear and masses together"**. Owner 15:53Z: *"that should be lean proved to be exhaustive and put in paper"*.

## 1. Short answer

Every observable defined on sub-systems has exactly one expansion into cell terms, φ_O(S) = Σ_{T⊆S} (−1)^{|S∖T|} O(T), one per sub-cluster (Möbius inversion). For an observable that adds over non-interacting parts, the cell terms live exactly on the connected clusters. So the complete list of possible cells is the list of connected cluster shapes, and that list can be enumerated. A model is complete when its cell terms equal the observable's on every cluster. The residual's cell terms name the missing cells one at a time. This is proved in Lean and added to the paper (section `sec:cell-expansion`, chapter Measurement and Observation).

## 2. Lean (`QOU/Core/CellExpansion.lean`, Mathlib only, no sorry)

| Theorem | Statement |
|---|---|
| `sum_cellTerm` | O(X) = Σ_{S⊆X} φ_O(S): the expansion is exhaustive |
| `cellTerm_unique` | any ψ with O(X) = Σ_{S⊆X} ψ(S) for all X equals φ_O |
| `cellTerm_cellSum` | a model Σ over a cell family P has cell terms w on P, 0 off P |
| `cellTerm_residual_off_family` | off P, the cell term of target − model equals the target's |
| `cellTerm_split_eq_zero` | a separable observable has φ = 0 on every split cluster |
| `sum_connected_cellTerm` | O(X) = Σ over connected S ⊆ X of φ_O(S) |
| `separable_iff_cellTerm` | separable ⇔ cell terms vanish off connected clusters |
| `cellTerm_map_equiv` | invariant observables have shape-invariant cell terms |

The apartness relation is any hereditary relation between disjoint clusters. `PairApart adj` gives the lattice case (no adjacent pair). Split sublinks give the link case, where pairwise unlinked components can still be inseparable (Borromean rings). Values are in any abelian group, so multiplicative observables are covered by their unit group. Axioms: propext, Classical.choice, Quot.sound.

## 3. Computations (`computations/cell_expansion/`)

- `mobius_cells.py`: generic memoised inversion (additive φ and multiplicative ψ), connected-cluster enumeration, numerical witness of `sum_cellTerm`.
- `fcc_shapes.py`: FCC lattice animals up to O_h and translation, labelled canonical forms, clique test.
- `nuclear_cell_terms.py`: production cell model (`TetrahedralSimplicialEvaluator`: edges, faces, tetrahedra, hinges, three-strand port caps; Coulomb) on every sub-cluster of its own placement with fixed p/n labels; composition-typed AME2020 comparison. Run: `python3 computations/cell_expansion/nuclear_cell_terms.py --max-rank 6` (default `--nuclei 5`, through ¹⁶O; ~20 s).
- `sublink_cell_terms.py`: writhe-normalised Kauffman bracket on every sublink of the ruled lepton and proton words, exact in ℚ(A).

## 4. Findings

### 4.1 Support: the shapes a cell model must cover

Connected FCC shapes up to symmetry: 1, 1, 4, 20, 131, 1211 for sizes 1–6. Among them, only 4 are cliques: the vertex, edge, triangle and tetrahedron. A clique complex weights 4 of the 1,368 shapes of size ≤ 6. Every other shape needs a cell term of 0, and that has to be shown, not assumed.

### 4.2 The production cell model's own cell terms

These are labelled placements; the strong part is summed over connected clusters by size.

| Nucleus | rank 2 | rank 3 | rank 4 | rank 5 | rank 6 | B_strong |
|---|---|---|---|---|---|---|
| ²H | 2.278 | – | – | – | – | 2.278 |
| ³H | 6.352 | 2.780 | – | – | – | 9.132 |
| ⁴He | 12.704 | 11.121 | 3.393 | – | – | 27.219 |
| ¹²C | 68.08 | 75.07 | 13.57 | **−406.4** | **+811.2** | 84.13 |

- Up to four sites, the model is a clean clique model. Its cell terms sit only on cliques, as `cellTerm_cellSum` predicts, and the exhaustiveness witness holds to 10⁻²⁵.
- From five sites on, it is not a clique model. For ¹²C, 185 non-clique labelled shapes carry nonzero cell terms, with alternating sums of hundreds of MeV at ranks 5 and 6 against a total of 84 MeV. The source is the three-strand port cap min(1, 3/deg), whose value depends on a site's whole neighbourhood, together with the 6-site hinge cell. The cap is therefore an infinite tower of hidden many-body cells. Its expansion does not shrink with size, so no truncation of it is controlled.
- The Coulomb part is purely two-body. Every rank ≥ 3 cell term is 0 to 10⁻⁴⁰, as it must be for a pair sum.

### 4.3 Target versus model, by composition (AME2020 as a comparison target only)

Ursell inversion over sub-compositions (B(pp) = B(nn) = 0: no bound system, labelled):

| Cell | AME | model | missing |
|---|---|---|---|
| nn | 0 | 1.796 | −1.796 |
| pn | 2.225 | 2.278 | −0.054 |
| pp | 0 | 1.640 | −1.640 |
| pnn (³H) | 4.033 | 2.780 | +1.252 |
| ppn (³He) | 3.269 | 2.780 | +0.489 |
| ppnn (⁴He) | 4.794 | 3.393 | +1.401 |

In the corpus uniform convention (every pair is a deuteron), b₄(⁴He) is 9.243 MeV for AME against 4.514 for the model. The two conventions disagree about where the light-nucleus miss sits, and that is itself a finding: per-composition cell terms depend on how unbound sub-systems are read. Past four nucleons the inversion is ill-conditioned, because the alternating weights total 2^A. It returns tens to hundreds of MeV for AME and for the model alike, so data cannot fix cell terms beyond rank 4. They have to come from theory, shape by shape, and the data test only their sum.

The "~12 MeV" of the ⁴He question came from the bond-network (cup–cap, P1 port rule) route of qou-brng, not from production. That route is additive on trees, so its cell terms vanish on trees, and the theorems turn that thread's conclusion into a statement: the missing ⁴He term is a rank-4 cell on the tetrahedron, outside anything the bond network can carry.

### 4.4 Masses: sublink cell factors of the ruled words (exact in ℚ(A))

f = (−A³)^(−w)⟨L⟩, ⟨O⟩ = d = −A² − A⁻², multiplicative under split union.

- electron (Hopf): two knot cells d each; pair cell (A⁸+1)/(A⁸(A⁴+1)).
- muon T(2,4): two knot cells d; pair cell (A¹⁶+A⁸−A⁴+1)/(A²⁰(A⁴+1)).
- tau σ₁⁶σ₂⁻¹: two components; pair cell (A⁸+1)(A¹⁶−A⁴+1)/(A³²(A⁴+1)).
- proton (Borromean): three knot cells d; **all three pair cells are exactly 1**; the whole interaction sits in one 3-body cell −(A²⁴−3A²⁰+2A¹⁶−4A¹²+2A⁸−3A⁴+1)/(A⁸(A⁴+1)²).

In every case the product of the cell factors reproduces f(L) exactly. For leptons, generation lives entirely in the pair cell. For the proton, no pairwise model can see the binding at all.

## 5. Owner "go" (16:10Z): the exact cup–cap trace, cell by cell

For A ≤ 4 the ground-state placements are cliques (K2, K3, K4), so the corpus can already route all of them under port rule P1. The routes are the P1 routes of PR 13472 (`computations/probes/cupcap_cycle_term/`, branch `claude/cupcap-cycle-term-2026-12-11`): one bond for ²H, the Amendment 1 route for ³H and ³He, the Tait route for ⁴He. Each uses the relabelling average with primary weight q^{2ℓ}/[A]_{q²}!. Over and under are the χ mirror bit, and both are reported. Inverting those numbers in the uniform convention (one pair cell for every pair) gives (scripted in `trace_cells_a4.py`, which reads the merged PR 13472 outputs):

| Cell (MeV) | cup–cap trace, over | cup–cap trace, under | production model | AME2020 |
|---|---|---|---|---|
| pair | 2.9532 | 2.9532 | 2.2783 | 2.2246 |
| triangle, ³H | +0.0312 | +0.0805 | 2.2976 | 1.8081 |
| triangle, ³He | +0.0558 | +0.0958 | 2.1424 | 1.0443 |
| tetrahedron, ⁴He | −0.4603 | −0.4187 | 4.5138 | 9.2434 |

The pair cell is E0·ln[2]_q exactly. A tree of bonds adds exactly, so by `cellTerm_cellSum` its rank ≥ 3 cell terms are 0.

Reading, by the theorems:
- The exact trace is a pair model to within 0.1 MeV per triangle and 0.5 MeV per tetrahedron. Its rank-3 and rank-4 cell terms are tiny, and the tetrahedron's is negative.
- Production's triangle and tetrahedron cells, about 2.2 and 4.5 MeV, are therefore not cell terms of the trace it stands for. They are extra cells, weighted by fiat (the face and tetrahedron weights ρ, ρ²), and they need their own derivation.
- Relative to the trace, the data need a **tetrahedron cell of about 9.7 MeV** (9.24 + 0.44) and triangle cells of about 1.0 to 1.8 MeV, from something outside the bond network. Meanwhile the trace's pair cell is 0.73 MeV too large. This is the "~12 MeV" (10.86 over / 10.64 under in total): one rank-4 cell on the tetrahedron, together with the pair-scale excess. The 9.7 MeV is convention-dependent: the uniform convention gives pp and nn the deuteron pair value, while AME's own pp and nn are unbound and the composition convention (§4) gives a rank-4 residual of 1.40 MeV. The theorem `cellTerm_residual_off_family` applies to the modified target O′(pp) = O′(nn) = B(²H).
- Past four sites, a P1 route has to drop bonds wherever a nucleon has more than three neighbours. That makes the port cap a choice of routing, and the corpus has no permutation-invariant rule for it (the open item of PR 13472). Until there is one, the trace cell terms of the 131 five-site and 1,211 six-site shapes are not defined, so no shape-by-shape comparison past A = 4 can be made.

## 6. Stokes collapse, the port cap and the bond rule (owner taps 16:14Z, 16:16Z, 16:17Z)

- **Lean.** `cellTerm_vanish_off_iff`: an observable is a sum of local weights on a cell family exactly when its cell terms vanish off that family. `cellTerm_rank_truncation_iff` is the case of cells with at most k sites, so a local simplicial observable on the q-tetrahedral complex has no cell term above rank 4 (the Stokes collapse). `cellTerm_star_local` (with `cellTerm_restrict_eq_zero` and `cellTerm_finset_sum`): if each term sees only the part of the cluster inside a fixed star, every nonzero cell term lies inside one star.
- **Cap split** (`stokes_cap_split.py`). With every cap frozen at its bulk value 1/4, which is local, production's rank-5 cell terms are 0, and the only rank-6 terms are the hinge cells (two tetrahedra sharing an edge). Dropping the hinges as well leaves nothing above rank 4, so the collapse is confirmed numerically. The non-local (surface) part of the cap is 20.4 MeV of ⁴He's 27.2, 44.7 MeV in ¹²C and 55.1 MeV in ¹⁶O.
- **The bond rule.** The cap 3/d is the dual-cell (vertex-star) average (`occupancy_eq_cap3Strand`), so it is local on the dual complex. A cell's joint occupancy has to stay inside the Fréchet bounds of its ends (`joint_le_left/right`). The corpus already proves production's geometric mean breaks those bounds (`geomean_not_joint`), and the arithmetic mean breaks them too, so the first star-cap reading was withdrawn before any run (preregistration Amendment 1). There is no q-version: a q-deformed placement needs an ordering of a site's bonds, and averaging over orderings gives back 3/d, because occupancy is linear.
- **The two admissible rules on all 3,556 AME2020 entries with A ≥ 2** (`bond_rule_readings.py`; this entry set is wider than the 2,542 measured nuclides of the dashboard, so the light-band means include exotic light entries):

| Rule | mean abs. error | median abs. error | A 17–56 | A 57–150 | A 151+ |
|---|---|---|---|---|---|
| production, geometric (inadmissible) | 10.87 % | 5.32 % | −9.24 % | −7.10 % | −1.00 % |
| R-min, correlated ends (Fréchet maximum) | 23.68 % | 19.41 % | −27.87 % | −22.23 % | −14.19 % |
| R-prod, independent ends | 92.07 % | 89.91 % | −79.18 % | −87.71 % | −92.63 % |

  Up to A = 4 all three agree, because every degree is at most 3 and every cap is 1. From there on, the most binding an admissible joint rule allows (R-min) falls 14–28 % short. Production's heavy-band accuracy therefore rests on a joint occupancy that the corpus's own Lean rules out, and the shortfall it hides is the same heavy deficit the M4 thread found (×1.53 needed per nucleon). Nothing is chosen or wired.

## 7. Octahedra by Stokes average (owner "try", 16:24Z; preregistration Amendment 2)

Stokes on simplices needs every octahedron split into four tetrahedra around one of its three diagonals. The O_h-invariant choice is the uniform average over the diagonals, which adds no constant. The sub-tetrahedra carry production's tetrahedron weight and its 2p2n label rule, with R-min joint occupancy (`octahedron_reading.py`):

| Reading | mean abs. error | median abs. error | A 17–56 (median) | A 57–150 (median) | A 151+ (median) |
|---|---|---|---|---|---|
| production, geometric (inadmissible) | 10.87 % | 5.32 % | −10.72 % | −7.51 % | −1.21 % |
| R-min | 23.68 % | 19.41 % | −28.99 % | −21.77 % | −14.68 % |
| R-min + octahedra (O-prod) | 17.08 % | 12.35 % | −24.28 % | −15.49 % | −6.89 % |

²⁰⁸Pb has 111 octahedra, adding 125.6 MeV. The octahedra close about half of the admissible heavy gap (process note: Amendment 2 was written at 16:24Z after the R-min shortfall was seen at 16:19Z, and before the octahedron numbers at 16:25Z; it adds no constant, but the term was motivated by a miss), so the cavities carry real binding once a cell fills them. This conflicts with the Wigner SU(4) quartet rule of qou-h1e0, under which every diagonal tetrahedron contains a same-coset pair and the octahedron weighs 0 (arm O-wig, identical to R-min). Which label rule a Stokes sub-tetrahedron obeys, charge (2p2n) or spin–isospin quartet, is the open question. The data cannot decide it without selecting by the miss. Nothing is chosen or wired.

## 8. Label rule from the trace (owner tap "Derive it from the trace")

Premise (stated, not derived): the ground state takes a P1 routing with the most bonds. At leading order the trace is then E0·ln[2]_q·ν3(S), where ν3(S) is the largest set of nearest-neighbour bonds in S with every nucleon in at most three bonds. Code `trace_bond_count_cells.py`, outputs `.out.md`/`.out.json`, all 1,368 FCC shapes of size ≤ 6.

- ν3 does not see labels, by assumption: it counts pp, nn and pn bonds alike. The label dressing of a bond from the corpus is a few per cent and enters only below leading order. So at leading order the trace obeys **neither** the 2p2n rule nor the Wigner quartet rule; this is an input of the order, not a derived exclusion.
- Cell terms in bonds (1 bond = 2.953 MeV): size 2 one cell of 1; sizes 3 and 4 all zero; size 5, 18 of 131 shapes at −1; size 6, 35 shapes at +1 and 25 at +3.
- Octahedron: ν3 = 9 of its 12 edges; its cell term is +3 bonds (+8.86 MeV). Each of its six square pyramids has cell −1, so the port-saturation cells on its six sites net −3 bonds against the bare edge count.
- At leading order the trace has **no face or tetrahedron cells**. This is forced by the premise (on ≤ 4 sites every degree is ≤ 3, so ν3 = edge count); the exact trace has sub-MeV face/tetrahedron cells (§5). Its only cells beyond edges are port-saturation cells (−1 on five-site shapes with a degree-4 site; +1/+3 on six-site shapes). Production's face and tetrahedron weights, and the ~9.7 MeV tetrahedron cell the data ask for (§5), stay outside the trace.

### 8.1 Where the trace's label dependence starts (owner "continue")

Card cmsg_01CLiYvjTLE97k3bqmy2GDQMNNNCfUn5cATJT4fqpbZx1r (recommended: dressed bonds with max-weight routing). Exact single-bond traces on two nucleons (`trace_single_bond_labels.py`; 90 words: orders bare, pn, np, pp, nn; all 9 port pairs; both mirror bits; arb at 200 bits) read **exactly one bond** in every case, |value − 1| ≤ 3e-57. So a single bond does not see labels, ports or the mirror bit, the "dressed bond" reading is identical to ν3, and max-weight routing changes nothing. This is the connected-sum property of PR 13472 (trees are additive): closing two nucleon boxes joined by one cup–cap gives a connected sum, and the normalised Markov trace is multiplicative under connected sum, so the bond's reading cannot depend on what is inside either box. The same argument covers any projector inside a box, which is why the spin-½ restriction of §8.3 also reads exactly 1. The trace's label dependence starts at closed cycles: the triangle cells of §5 (³H +0.031/+0.081, ³He +0.056/+0.096 MeV), both positive and differing by ≤ 0.025 MeV between charge types. An octahedron's sub-leading label dependence is therefore carried by its cycle cells, of order tenths of an MeV, against the 125.6 MeV the charge rule assigns ²⁰⁸Pb's octahedra. Conclusion: the trace supplies no label rule at the MeV scale; the 2p2n-vs-quartet question has to be settled outside the trace (Wigner / qou-h1e0). The exact trace on the octahedron itself would need a canonical port and route rule and thousands of words at A = 6 (the dense engine takes 13 s per word at A = 4 and > 10 min at A = 5); not run.

### 8.2 The missing ⁴He binding, rank by rank, read literally (owner "keep going")

def:cell-term read literally takes O(T) = binding of the isolated sub-nucleus T, so the data's pp and nn pair cells are 0 (no bound system), not the deuteron value. The trace's pp and nn pair cells equal its pn cell exactly (§8.1), so its §5 cells are already literal. `literal_cells_a4.py` (production's two-body Coulomb subtracted from the trace's pp pair) gives, in MeV (data / trace / missing; over bit, under within 0.05):

- pn 2.225 / 2.953 / −0.729; pp 0 / 2.798 / −2.798; nn 0 / 2.953 / −2.953
- pnn (³H) 4.033 / 0.031 / +4.002; ppn (³He) 3.269 / 0.056 / +3.213
- ppnn (⁴He) 4.794 / −0.460 / +5.255

Inside ⁴He (4 pn, 1 pp, 1 nn, 2+2 triangles, 1 tetrahedron) the missing 11.0 MeV is **pairs −8.67, triangles +14.43, tetrahedron +5.25** (under: −8.67 / +14.25 / +5.21; total 10.80). So, read literally, the gap is not one tetrahedral cell: it is mostly rank three, plus a rank-four cell about half as large, offset by the trace binding the unbound pp and nn pairs. The trace's bond is blind to labels and to the pair's spin–isospin channel, while the data bind only the T = 0 pn pair; that difference is the whole pair-rank discrepancy. The 9.7 MeV tetrahedron of §5 is the same total redistributed by the uniform convention.

### 8.3 Does the bond see pair spin? (card cmsg_01CLiYvjTLE97k3bqmy2GDQM51DWjxGd9QacS4jeepNppG, recommended option)

`trace_bond_spin_channels.py`: restrict the H_6 two-row trace to the physical sector (both nucleons of type p21, spin ½; projector from each nucleon's full twist, which commutes with the nucleon words) and split by pair spin (j = 1 on λ = (4,2), j = 0 on (3,3)).

- In the spin-½ sector one bond still reads **exactly one bond** in total, for bare, pn, np, pp and nn.
- Bare (no nucleon words) the bond does split by pair spin: j = 1 reads 1.171 bonds (3.46 MeV), j = 0 reads 0.578 (1.71 MeV). So the bare cup–cap bond favours the deuteron's spin channel, but it still binds spin 0.
- With the nucleon words the per-channel ratios are not positive at the real pin (j = 1 reads about −2 bonds; the j = 0 ratio is negative, −8 to −14), while the total stays exactly 1. That is the non-positive Markov state at real q₀ that the M1 thread met (Dec 5). A positive spin-resolved bond therefore does not exist at the pin, and the trace cannot make pp and nn unbound through pair spin.

What remains open is a positive state on the nucleon sector. The M1 thread's unitary route needs |q| = 1, a master-parameter question that is Carl's to decide. Nothing is chosen or wired.

### 8.4 Spin channels at the unitary shadow (card cmsg_01CLiYvjTLE97k3bqmy2GDQMWABz8KPqEFMYBEWpsQ28Bp, standing pick: probe only, q₀ unchanged)

`trace_bond_spin_channels_unitary.py` repeats §8.3 in complex ball arithmetic at q_u = exp(i log q₀) = 0.99456 + 0.10415 i, where the two-row representation is unitary.

- Bare, the split survives and is positive: j = 1 reads 1.169 bonds, j = 0 reads 0.592.
- The spin-½ sector still reads exactly one bond in total (|ratio| = 1/[2]) for every label pair.
- With the nucleon words the physical-sector traces are **negative** (shares ≈ −2e-3 to −1e-2) and the channel ratios have the wrong signs (j = 1 ≈ −1.7 to −3.5, j = 0 ≈ +7 to +12), as at the real pin.

So the failure of positivity comes from the nucleon words, not from q being real. The letters `I` = σ − h and `A` = σ − h/2 make x a non-positive element even in a unitary representation. A unitary pin would not give a spin-resolved bond either, and the spin route to unbinding pp and nn is closed inside the present nucleon words. Nothing was adopted.

### 8.5 Fermi antisymmetry of identical nucleons (owner "keep working")

The connected-sum argument fails only for an operator that straddles both boxes. The natural one is the exact block exchange S (three strands over three), which commutes with x for identical nucleons (pp, nn; checked to 1e-59). Its eigenvalues are real, nonzero and continuous in q, so each keeps the sign of its q → 1 limit; the Fermi sector is the negative part. `trace_bond_exchange_sectors.py` (probe; spectral projectors by mpmath at 50 digits) reads, inside the spin-½ sector:

- pp: antisymmetric 0.851 bonds (2.51 MeV), symmetric 0.870; nn: 0.845 / 0.878; recombined exactly 1.
- bare: 1.169 / 0.908. (pn is listed only for reference: S does not commute with x there.)
- The antisymmetric sector's trace is **negative** for pp and nn (−0.030), so it is not a positive state.

So Fermi antisymmetry lowers the pp and nn bond by about 15 %, not to zero. Unbinding pp and nn, and the +14.4 MeV of rank-three cells in ⁴He, are not reached by spin or exchange symmetry inside the present nucleon words. Nothing adopted.

### 8.6 A pair-level cost outside the bonds? (card cmsg_01CLiYvjTLE97k3bqmy2GDQMRZPxkgXP3dkGxmrLnHUL25, recommended option)

The only pair-sensitive cost in the corpus outside the bond network is the Pauli-ladder kinetic symmetry term K = −a_kin (N−Z)²/A (`computations/probes/asymmetry_pairing_residual`, P1, a_kin = ε_F/3 = 8.03 MeV, conditional on the corpus radius law, an underived step). Its literal cells (`pauli_ladder_cells_a4.py`):

- one site −8.03 (p and n); pair pn +16.05, pp 0, nn 0; triangles −10.70; tetrahedron +10.70 MeV.

It does favour pn over pp and nn, but it is a bulk Fermi-gas term: it puts cells on single sites (measured one-site cells are 0), its pair split is 16 MeV against the needed ≈ 2.2, and it alternates in sign at ranks 3 and 4. So it is not the missing pair term, and the corpus has no derived pair-level cost that separates pn from pp and nn at A ≤ 4. That pair-level datum, a spin–isospin-dependent two-nucleon term, is the open item. Nothing adopted.

### 8.7 The corpus's non-bond pair term: one-pion exchange (owner tapped "Look for a non-bond pair term")

The corpus does have a derived, spin–isospin-dependent two-nucleon term outside the bond network: the zero-fit, dipole-regularised one-pion exchange of `computations/nuclear/deuteron_triton_coupled_tensor_probe.py` (bean qou-w4d5, Conditional, coupled ³S₁–³D₁ at ≥ 85 digits; its arms are reported with selectedArm = none). `ope_pair_cells_a4.py` reads its literal pair cells from the witness, every arm, none chosen:

- In **every arm** the ¹S₀ channel has no bound state at A = 2, so the pp and nn pair cells are 0, and the ³S₁–³D₁ deuteron is bound. This is exactly the measured literal pair structure that the bond trace cannot give (§8.1–8.6).
- The arms differ in the deuteron scale: pn = 0.61 to 2.30 MeV (two arms within 3.3 % of 2.2246, one at −1.9 %; not chosen).
- With these pairs, the literal remainder that three- and four-body cells must carry is ³H 3.9–7.3, ³He 3.1–6.5, ⁴He 19.1–25.9 MeV. For the deuteron-scale arms this is the data's own rank-3 + rank-4 total (2·4.03 + 2·3.27 + 4.79 = 19.4 MeV).

So the pair rank separates cleanly: the pion-exchange term supplies the pair structure (pp, nn unbound; pn bound), and the bond trace's pair is the wrong object for it. The missing ⁴He binding is then a genuine three- and four-body cell, about 4 MeV per triangle and 5 MeV on the tetrahedron, which matches the chiral-EFT need for a three-nucleon force (library refs in the M1 note). The bond trace contributes at most 0.1 MeV per triangle to it. The A = 3 side of the OPE probe gives only Hall–Post upper bounds, so the three-body cell is not computed here. Nothing adopted or wired.

### 8.8 The pion three-nucleon force (owner "keep trying to close the gaps")

The corpus's derived three-body term is the zero-fit Fujita–Miyazawa Δ(1232) two-pion-exchange force (`computations/nuclear/fujita_miyazawa_3n_and_bbn_qvalues_probe.py`, bean qou-w7a1, Conditional, four arms, selected = none). Its literal cells (`fm_three_body_cells_a4.py`): triangle = W(K₃) = **0.33–0.42 MeV**; tetrahedron = W(K₄) − 4 W(K₃) = **−0.04 to −0.42 MeV**.

- Against the literal data cells (pnn 4.03, ppn 3.27, ppnn 4.79), the pion three-nucleon force supplies **8–13 % of each triangle cell and none of the tetrahedron**. With OPE pairs (§8.7) and FM triangles, ⁴He still lacks about 2·3.6 + 2·2.9 + 4.8 ≈ 18 MeV.
- The probe's headline ("⁴He closed to < 0.8 %") adds W(K₄) ≈ 1.3 MeV to production's 27.06 MeV ⁴He. Production's 27.06 already carries its own triangle (2.78) and tetrahedron (3.39) cells, which are model weights, not derived cells (§5–7), and whose heavy-band joint rule is inadmissible (§6). So the 0.8 % closure is production's fiat cells plus a 1.3 MeV derived correction, not a derivation of the three- and four-body cells.

Cross-check row (M1 thread, Dec 5; comparison only, not adopted). M1's three-nucleon Brunnian letter B3-Bor has κ₂ = 0, so it carries only the connected u₃. It was evaluated in the E_Z centre chart (block route, K = 9 plus a proved tail; docs/audits/2026-12-04-m1-centre-chart-fusion-loss.md §4b, `m1_brunnian_block_probe.py`). It gives u₃ = 4.08–4.29 MeV (³H, pnn) and 3.78–4.00 MeV (³He, ppn). That has the same ordering and size as the literal triangle cells after OPE pairs, 4.03 and 3.27. On Dec 5 it was judged 2.3–3.8× too big, against the uniform-convention cells 1.81 and 1.04. That judgement used a different convention, and the literal convention (§8.2) removes the discrepancy. Cautions: the chart and units (U-1, 4.547 MeV) differ from this Möbius/E₀ reading; polar and unitary normalisations read lower; and the four-body Brunnian letter is bounded by u₄ ≤ 1.97 MeV, so it cannot supply the ≈ 4.8 MeV tetrahedron. M1's q-strand routing average moves ⁴He by only about 1 MeV (14.2–15.9 over 587 of 1,296 routings), so routing is not the source.

So the open datum is now sharp: a three-body cell of about 3.6 MeV (pnn) and 2.9 MeV (ppn) beyond Fujita–Miyazawa, and a four-body cell of about 4.8 MeV, from anything derived. Neither the bond trace, its spin/exchange sectors, nor the pion-exchange two- and three-body terms supply it. Nothing adopted.

## 9. QA review (owner "make sure all compute is updated and complete … set up QA")

`computations/cell_expansion/cell_expansion_qa.py` is the standing check, registered as compute-qa gates `cell-expansion` (warn, with self-test; step in `witness-staleness.yml`) and `cell-expansion-rerun` (advisory). It checks:

- the Möbius identities on random integer and rational observables (exhaustive, unique, residual = missing cells, rank truncation, connected-only cells), with a non-separable known positive;
- the catalogue invariants read back from the committed outputs (shape counts, production exhaustive on ²H–¹²C, Coulomb two-body, ¹²C/¹⁶O hidden rank-5/6 cells, bulk-cap truncation, sublink exhaustiveness and Borromean pair cells, trace cells at A ≤ 4 and on all shapes ≤ 6, octahedron arms);
- `CellExpansion.lean`: no sorry/admit/axiom, Mathlib-only imports, all 12 cited theorems defined;
- the five paper blocks with their labels and JSON-LD;
- that every script is registered with its outputs, and (`--rerun`) that every producer reproduces its committed outputs byte for byte.

State on this branch at the first QA commit (merged with main 0e1c6965d): 44/44 pass, including the rerun (≈2 min); the Lean file recompiles clean. The rerun found one stale output: `nuclear_cell_terms.out.*` had been committed from a run without ¹⁶O (the ¹⁶O numbers in §4 came from a separate run); it is now regenerated at default arguments. ¹⁶O's own exhaustive check is skipped by the producer (too many subsets) and is not claimed.

### 9.1 Independent agent audit (owner "did you do an agentic audit of compute?")

A separate reviewer agent, not told any conclusions, re-derived the compute: independent FCC enumeration (fixed counts 1, 6, 50, 475, 4881, 52835; Burnside over O_h gives 1, 1, 4, 20, 131, 1211), a bitmask re-implementation of ν3 (exact b-matching; same 5- and 6-site cell counts), the octahedron cell by hand, Kauffman bracket invariance (unknot, Markov, braid relation, trefoil Jones), the A ≤ 4 inversion, the R-min rule against production (geo arm reproduces `b_pred_beta_MeV` to 12 digits), and relabelling invariance to 7e-39. No mathematical error and no fitting found. Fixed from its findings:

- Wording: "every cluster with ≤ 4 sites is a clique" → the A ≤ 4 placements are cliques; the 9.7 MeV tetrahedral cell is convention-dependent (uniform convention gives pp, nn the deuteron value; composition convention gives 1.40 MeV); "no face or tetrahedron cells" and "neither label rule" hold at leading order and are forced by the premise (ν3 is label-blind and equals the edge count on ≤ 4 sites).
- Data hygiene: 1,008 of 3,556 AME2020 entries are estimated and two are unbound. Both AME producers now also report band medians over the 2,548 measured entries only. R-min above A = 16: −29.0 / −22.1 / −15.2 %; R-min + octahedra −24.4 / −15.8 / −7.5 %; geo −10.9 / −7.7 / −1.8 %. The paper now quotes these.
- Process note on Amendment 2 (§7).
- QA gate hardened: independent shape references (fixed FCC animals 1, 6, 50, 475, 4881, 52835 enumerated without O_h, and Burnside orbit sums back to them; size 6 under `--rerun`), Kauffman bracket invariance (unknot, Markov, braid relation, trefoil Jones), numbers quoted in the paper and audit read against the outputs, all cited Lean names incl. the port-cap file, a stricter axiom regex, optional `--lean` compile, and a self-test that plants faults in a copy of the outputs and in Lean text and runs the real checks on them. The always-true checks (Coulomb two-body, sublink exhaustiveness) are now labelled structural. State: 58/58 with `--rerun --lean`, self-test 12/12.

## 10. What this does not do

- Nothing is wired and no route is selected by residual.
- The exact trace cell terms are computed only for A ≤ 4 (§5). Shapes of 5 and 6 sites use the leading-order max-bond premise (§8), not an exact route rule.
- The sublink cell factors use the Kauffman bracket as the trace observable. Wiring them to the scored mass identity needs the mass map on sublinks, which is a separate derivation.
