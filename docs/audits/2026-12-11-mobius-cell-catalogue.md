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
- `nuclear_cell_terms.py`: production cell model (`TetrahedralSimplicialEvaluator`: edges, faces, tetrahedra, hinges, three-strand port caps; Coulomb) on every sub-cluster of its own placement with fixed p/n labels; composition-typed AME2020 comparison. Run: `python3 computations/cell_expansion/nuclear_cell_terms.py --max-rank 6 --nuclei 4` (15 s).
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

## 5. What this does not do

- Nothing is wired and no route is selected by residual.
- The trace-level cell terms that production stands for (the exact ruled cup–cap trace on each labelled FCC shape) are not computed here. That is the next step: compute them for all 1,368 shapes of size ≤ 6, then compare with §4.2 shape by shape.
- The sublink cell factors use the Kauffman bracket as the trace observable. Wiring them to the scored mass identity needs the mass map on sublinks, which is a separate derivation.
