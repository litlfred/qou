# Electrical Networks — narrative outline

> Linearised from the import graph of `ElectricalNetworks` at revision `57031e895f` by `lean-library-ingest`. 120 modules, 2395 declarations (1464 with docstrings), in 5 parts. Chapter order is a topological order of the chapter-level import DAG and section order a topological order of modules, ties broken elementary-first (smaller transitive import closure). Subsections are the headings of each module's own docstring. It is a proposal for an author: every section names the Lean module it narrates, which is its provenance.

# Part I. Transvections and contractions on the exterior algebra, and 54 further short topics

## 1. Transvections and contractions on the exterior algebra

### 1.1 Transvections and contractions on the exterior algebra

*Source:* `ElectricalNetworks.AlternatingContraction` (196 lines; 5 definitions/instances, 23 results)

- 1.1.1 Contractions with alternating parity

## 2. Inverse of a bordered matrix via the Schur complement

### 2.1 Inverse of a bordered matrix via the Schur complement

*Source:* `ElectricalNetworks.BorderedInverse` (101 lines; 5 definitions/instances, 3 results)

## 3. Four Dirac cones: `e²/(16ħ)` each give `e²/(4ħ)`

### 3.1 Four Dirac cones: `e²/(16ħ)` each give `e²/(4ħ)`

*Source:* `ElectricalNetworks.DiracConeCount` (21 lines; 0 definitions/instances, 1 results)

## 4. The honeycomb tight-binding band function has a zero (graphite has no gap)

### 4.1 The honeycomb tight-binding band function has a zero (graphite has no gap)

*Source:* `ElectricalNetworks.HoneycombGapless` (45 lines; 2 definitions/instances, 2 results)

## 5. A layered word whose cell is stable under all letters

### 5.1 A layered word whose cell is stable under all letters

*Source:* `ElectricalNetworks.LayeredWords` (155 lines; 4 definitions/instances, 7 results)

## 6. Golden-rule step of the Dirac-cone conductivity

### 6.1 Golden-rule step of the Dirac-cone conductivity

*Source:* `ElectricalNetworks.DiracConeGoldenRule` (50 lines; 0 definitions/instances, 1 results)

## 7. Which doublet carries Landauer's factor two (owner review, 2026-12-13, gap B)

### 7.1 Which doublet carries Landauer's factor two (owner review, 2026-12-13, gap B)

*Source:* `ElectricalNetworks.DoubletChargeTrace` (62 lines; 1 definitions/instances, 5 results)

## 8. The electrical braid family and Ohm's law as a local Yang–Baxter operator

### 8.1 The electrical braid family and Ohm's law as a local Yang–Baxter operator

*Source:* `ElectricalNetworks.ElectricalBraidFamily` (82 lines; 3 definitions/instances, 2 results) · *cites* [lam-pylyavskyy2015], [gorbounov-talalaev2019]

## 9. Peeling off a layer of transvections

### 9.1 Peeling off a layer of transvections

*Source:* `ElectricalNetworks.LayerPeel` (331 lines; 7 definitions/instances, 32 results)

- 9.1.1 The degree zero part
- 9.1.2 Operators that commute with a vector up to sign
- 9.1.3 The functionals
- 9.1.4 Chains of forms and vectors

## 10. Integral forms that are positive on natural vectors

### 10.1 Integral forms that are positive on natural vectors

*Source:* `ElectricalNetworks.PositiveForm` (131 lines; 2 definitions/instances, 6 results)

## 11. The cellular Dirac operator and duality of a cell complex

### 11.1 The cellular Dirac operator and duality of a cell complex

*Source:* `ElectricalNetworks.CellDiracDuality` (116 lines; 6 definitions/instances, 8 results)

- 11.1.1 The tetrahedron

## 12. Dirac-cone optical conductivity and the absorbance `π α`

### 12.1 Dirac-cone optical conductivity and the absorbance `π α`

*Source:* `ElectricalNetworks.DiracConeAbsorbance` (55 lines; 2 definitions/instances, 1 results)

## 13. The electrical Lie algebra of type `A` (Lam–Pylyavskyy, Section 3)

### 13.1 The electrical Lie algebra of type `A` (Lam–Pylyavskyy, Section 3)

*Source:* `ElectricalNetworks.ElectricalLieAlgebra` (349 lines; 8 definitions/instances, 22 results) · *cites* [lam-pylyavskyy2015]

- 13.1.1 The relations
- 13.1.2 Iterated brackets
- 13.1.3 Finitely many generators

## 14. Products over reduced words (Lam–Pylyavskyy, Section 4.1)

### 14.1 Products over reduced words (Lam–Pylyavskyy, Section 4.1)

*Source:* `ElectricalNetworks.ElectricalWords` (431 lines; 9 definitions/instances, 26 results) · *cites* [lam-pylyavskyy2015]

- 14.1.1 Reduced words
- 14.1.2 Products over words

## 15. The equal-pitch (q-spiral) rule for a cotangent facet: the Brocard angle is forced

### 15.1 The equal-pitch (q-spiral) rule for a cotangent facet: the Brocard angle is forced

*Source:* `ElectricalNetworks.FacetBrocardSpiral` (119 lines; 0 definitions/instances, 7 results)

## 16. The √3 flip mesh of the chiral q-tetrahedron has positive cotangent weights for every q

### 16.1 The √3 flip mesh of the chiral q-tetrahedron has positive cotangent weights for every q

*Source:* `ElectricalNetworks.FacetSqrt3Flip` (573 lines; 2 definitions/instances, 19 results)

## 17. Kirchhoff's laws on a finite network

### 17.1 Kirchhoff's laws on a finite network

*Source:* `ElectricalNetworks.Kirchhoff` (469 lines; 14 definitions/instances, 37 results)

- 17.1.1 Effective resistance
- 17.1.2 Flows
- 17.1.3 Existence of potentials, over an ordered field
- 17.1.4 Thomson's principle
- 17.1.5 Foster's theorem

## 18. Efficient permutations

### 18.1 Efficient permutations

*Source:* `ElectricalNetworks.EfficientPerm` (246 lines; 1 definitions/instances, 14 results) · *cites* [lam-pylyavskyy2015]

- 18.1.1 Reduced words from the right

## 19. The electrical Lie algebra by generators and relations

### 19.1 The electrical Lie algebra by generators and relations

*Source:* `ElectricalNetworks.ElectricalLiePresentation` (218 lines; 13 definitions/instances, 19 results) · *cites* [lam-pylyavskyy2015]

- 19.1.1 Quotients of a free Lie algebra by relations
- 19.1.2 The electrical Lie algebra

## 20. Stellar 1 → 3 refinement of a triangular facet: cotangent (P1) identities

### 20.1 Stellar 1 → 3 refinement of a triangular facet: cotangent (P1) identities

*Source:* `ElectricalNetworks.FacetStellarCotan` (614 lines; 13 definitions/instances, 22 results)

- 20.1.1 The full statement, item by item

## 21. The two commuting Clifford actions on the cochains of a 3-cube

### 21.1 The two commuting Clifford actions on the cochains of a 3-cube

*Source:* `ElectricalNetworks.KahlerDiracSpin` (119 lines; 5 definitions/instances, 9 results)

## 22. The Dirichlet problem, Kron reduction and Rayleigh monotonicity

### 22.1 The Dirichlet problem, Kron reduction and Rayleigh monotonicity

*Source:* `ElectricalNetworks.Kron` (358 lines; 9 definitions/instances, 21 results)

- 22.1.1 Rayleigh monotonicity

## 23. Monotonicity of effective resistance under maps of networks

### 23.1 Monotonicity of effective resistance under maps of networks

*Source:* `ElectricalNetworks.Pushforward` (200 lines; 0 definitions/instances, 5 results)

## 24. Reactance functions: poles, slope and gaps, over an ordered field

### 24.1 Reactance functions: poles, slope and gaps, over an ordered field

*Source:* `ElectricalNetworks.Reactance` (351 lines; 5 definitions/instances, 10 results) · *cites* [foster1924]

## 25. The series and parallel laws for the effective resistance

### 25.1 The series and parallel laws for the effective resistance

*Source:* `ElectricalNetworks.SeriesParallel` (364 lines; 4 definitions/instances, 10 results) · *cites* [doyle-snell1984]

- 25.1.1 Single resistors

## 26. The reflection of a string of weight spaces

### 26.1 The reflection of a string of weight spaces

*Source:* `ElectricalNetworks.SerreStrings` (209 lines; 3 definitions/instances, 11 results)

## 27. The converse of the voltage law

### 27.1 The converse of the voltage law

*Source:* `ElectricalNetworks.VoltageLaw` (81 lines; 1 definitions/instances, 4 results)

## 28. Determinant and trace bookkeeping for local graph moves

### 28.1 Determinant and trace bookkeeping for local graph moves

*Source:* `ElectricalNetworks.BraidMoveSpectrum` (189 lines; 0 definitions/instances, 9 results)

## 29. Electrical Lie algebras of a Cartan matrix (Lam–Pylyavskyy, Section 5)

### 29.1 Electrical Lie algebras of a Cartan matrix (Lam–Pylyavskyy, Section 5)

*Source:* `ElectricalNetworks.ElectricalLieCartan` (198 lines; 7 definitions/instances, 9 results) · *cites* [lam-pylyavskyy2015]

- 29.1.1 Type `A`
- 29.1.2 Recognising a presented Lie algebra

## 30. Free and wired exhaustions of an infinite network, and their limits as Dedekind cuts

### 30.1 Free and wired exhaustions of an infinite network, and their limits as Dedekind cuts

*Source:* `ElectricalNetworks.Exhaustion` (290 lines; 15 definitions/instances, 19 results)

- 30.1.1 Dedekind cuts in `ℚ`

## 31. Energy lost by the √3 hinge flip of the chiral q-tetrahedron

### 31.1 Energy lost by the √3 hinge flip of the chiral q-tetrahedron

*Source:* `ElectricalNetworks.FacetSqrt3FlipEnergy` (254 lines; 6 definitions/instances, 9 results)

## 32. The finite Royden decomposition and the Dirichlet principle

### 32.1 The finite Royden decomposition and the Dirichlet principle

*Source:* `ElectricalNetworks.Harmonic` (107 lines; 1 definitions/instances, 8 results)

## 33. Incoherent composition of transmissions and the multi-channel bound

### 33.1 Incoherent composition of transmissions and the multi-channel bound

*Source:* `ElectricalNetworks.IncoherentTransmission` (271 lines; 1 definitions/instances, 19 results)

- 33.1.1 Uniform chains: `(1 + M ρ) T_M = 1`
- 33.1.2 Probe elimination and the series network (owner review, 2026-12-13, gap C)

## 34. Kron reduction is the Schur complement of the Laplacian

### 34.1 Kron reduction is the Schur complement of the Laplacian

*Source:* `ElectricalNetworks.KronSchur` (116 lines; 2 definitions/instances, 3 results)

## 35. Kron reduction is transitive

### 35.1 Kron reduction is transitive

*Source:* `ElectricalNetworks.KronTrans` (142 lines; 0 definitions/instances, 6 results)

## 36. Moved poles, and the gluing law for response matrices

### 36.1 Moved poles, and the gluing law for response matrices

*Source:* `ElectricalNetworks.MovedPoles` (152 lines; 3 definitions/instances, 8 results)

## 37. The tetrahedron flip pairs opposite edges; the window element of a matrix block

### 37.1 The tetrahedron flip pairs opposite edges; the window element of a matrix block

*Source:* `ElectricalNetworks.TetFlipWindow` (183 lines; 6 definitions/instances, 13 results)

- 37.1.1 1. The flip
- 37.1.2 Every Pachner move is "simplex ↔ complementary simplex"
- 37.1.3 2. The window element
- 37.1.4 Face-count changes of the complement moves

## 38. Vacuum forms of the classical network principles

### 38.1 Vacuum forms of the classical network principles

*Source:* `ElectricalNetworks.VacuumPrinciples` (147 lines; 4 definitions/instances, 8 results)

## 39. The spectrum of the weighted `K₄` Laplacian, and the weighted triangle

### 39.1 The spectrum of the weighted `K₄` Laplacian, and the weighted triangle

*Source:* `ElectricalNetworks.WeightedK4Spectrum` (155 lines; 2 definitions/instances, 14 results)

## 40. The ring-level odd Dirac operator on a cell complex is the cellular Dirac operator

### 40.1 The ring-level odd Dirac operator on a cell complex is the cellular Dirac operator

*Source:* `ElectricalNetworks.CellDiracBridge` (292 lines; 8 definitions/instances, 16 results) · *cites* [eckmann1944], [lim2020], [kenyon2002]

## 41. The electrical braid relation for exponentials (Lam–Pylyavskyy, Theorem 4.1 and Remark 4.1)

### 41.1 The electrical braid relation for exponentials (Lam–Pylyavskyy, Theorem 4.1 and Remark 4.1)

*Source:* `ElectricalNetworks.ElectricalExpBraid` (683 lines; 11 definitions/instances, 37 results) · *cites* [lam-pylyavskyy2015]

- 41.1.1 Method
- 41.1.2 Divided powers of one element
- 41.1.3 Clearing the denominator
- 41.1.4 The formal path from the trivial case
- 41.1.5 Relations (2) and (3) for a family

## 42. Star–mesh elimination, and Kron reduction along a tower of coefficient rings

### 42.1 Star–mesh elimination, and Kron reduction along a tower of coefficient rings

*Source:* `ElectricalNetworks.StarMesh` (152 lines; 2 definitions/instances, 6 results)

- 42.1.1 Star–mesh (Kennelly)
- 42.1.2 Coefficient towers
- 42.1.3 Star–mesh over a commutative ring, and its naturality

## 43. The response of an electrical network, and local moves

### 43.1 The response of an electrical network, and local moves

*Source:* `ElectricalNetworks.LocalMoves` (304 lines; 8 definitions/instances, 16 results) · *cites* [lam-pylyavskyy2015]

- 43.1.1 Local networks

## 44. The driving-point impedance of a network of inductances and capacitances

### 44.1 The driving-point impedance of a network of inductances and capacitances

*Source:* `ElectricalNetworks.ReactanceNetwork` (288 lines; 5 definitions/instances, 6 results) · *cites* [foster1924]

## 45. The ℚ-cut limits agree with the real limits (archimedean stratum)

### 45.1 The ℚ-cut limits agree with the real limits (archimedean stratum)

*Source:* `ElectricalNetworks.RealLimits` (67 lines; 0 definitions/instances, 3 results)

## 46. Kron-exact stellar refinement of a triangulated network (Kennelly split)

### 46.1 Kron-exact stellar refinement of a triangulated network (Kennelly split)

*Source:* `ElectricalNetworks.StellarRefinement` (100 lines; 0 definitions/instances, 2 results)

## 47. Electroweak Cartan Projection and Discrete-to-Continuum Reeb Hodge–Maxwell Limit

### 47.1 Electroweak Cartan Projection and Discrete-to-Continuum Reeb Hodge–Maxwell Limit

*Source:* `ElectricalNetworks.CartanMaxwellContinuumLimit` (626 lines; 27 definitions/instances, 17 results) · *cites* [dipper-james1986], [weinberg1990], [weyl1923]

- 47.1.1 Wing (i): Projecting `SU_q(2) × H_4(q)` Onto the Abelian `Q_EM = T_3 + Y` Cartan Line
- 47.1.2 Wing (ii): Discrete Exterior Calculus (DEC) Hodge-Star / Reeb-Metric Maxwell Limit
- 47.1.3 §1. Wing (i): `SU_q(2) × H_4` Cartan Projection Onto `Q_EM = T_3 + Y`
- 47.1.4 §2. Wing (ii): DEC Hodge-Star / Reeb-Metric Maxwell Equations & `O(a²)` Continuum Limit
- 47.1.5 §2.2 Reeb-Metric Uniaxial Hodge Stars & Exact `O(a²)` Continuum Wave Scaling

## 48. The Kähler–Dirac operator on the cubical lattice, in difference-operator form

### 48.1 The Kähler–Dirac operator on the cubical lattice, in difference-operator form

*Source:* `ElectricalNetworks.KahlerDiracLattice` (160 lines; 8 definitions/instances, 11 results)

## 49. Kron Reduction as Commutative Buchberger Elimination of the Kirchhoff Ideal

### 49.1 Kron Reduction as Commutative Buchberger Elimination of the Kirchhoff Ideal

*Source:* `ElectricalNetworks.KronGroebnerElimination` (414 lines; 10 definitions/instances, 14 results) · *cites* [buchberger2006], [dorfler-bullo2013], [kennelly1899], [lam-pylyavskyy2015]

- 49.1.1 §1 Indeterminates & KCL Polynomial Generators in `MvPolynomial`
- 49.1.2 §2 Quadratic Ohm–KCL Elimination & Cleared Kennelly `Δ`–`Y` Identity (`[CommRing R]`)
- 49.1.3 §3 Multi-Node Block Elimination = Dirichlet-to-Neumann Schur Complement (`[CommRing R]`)
- 49.1.4 §4 Normalized Gröbner Generators & Conductance Laws Over `[Field K]`
- 49.1.5 §5 The full statement, item by item

## 50. Three-term recurrences, continued fractions and ladder networks

### 50.1 Three-term recurrences, continued fractions and ladder networks

*Source:* `ElectricalNetworks.LadderContinuedFraction` (131 lines; 2 definitions/instances, 9 results)

## 51. Non-abelian Kron reduction: Schur complements over a noncommutative ring

### 51.1 Non-abelian Kron reduction: Schur complements over a noncommutative ring

*Source:* `ElectricalNetworks.NonabelianKron` (346 lines; 2 definitions/instances, 19 results)

- 51.1.1 Non-abelian Stokes reading
- 51.1.2 Correspondence with the braid side, and what is missing
- 51.1.3 Block-inverse identities
- 51.1.4 Commutative scalar conductances: the star–mesh network
- 51.1.5 The electrical braid relation

## 52. Eliminating many vertices at once: a whole stellar refinement is undone exactly

### 52.1 Eliminating many vertices at once: a whole stellar refinement is undone exactly

*Source:* `ElectricalNetworks.StellarMany` (175 lines; 0 definitions/instances, 5 results)

## 53. The electrical braid parameters are one Kron elimination

### 53.1 The electrical braid parameters are one Kron elimination

*Source:* `ElectricalNetworks.ElectricalBraidKennelly` (73 lines; 1 definitions/instances, 2 results) · *cites* [kennelly1899], [lam-pylyavskyy2015]

## 54. The electrical generators in the symplectic group (Lam–Pylyavskyy, Section 4)

### 54.1 The electrical generators in the symplectic group (Lam–Pylyavskyy, Section 4)

*Source:* `ElectricalNetworks.ElectricalSymplectic` (237 lines; 7 definitions/instances, 14 results) · *cites* [lam-pylyavskyy2015]

- 54.1.1 The form on `k^m`

## 55. The Markov trace and non-abelian Kron reduction

### 55.1 The Markov trace and non-abelian Kron reduction

*Source:* `ElectricalNetworks.MarkovKron` (212 lines; 0 definitions/instances, 10 results)

- 55.1.1 What is NOT claimed
- 55.1.2 A pivot on the new strand
- 55.1.3 The defect

# Part II. Weighted Graph

## 56. Cheeger's inequality for a locally finite weighted graph

### 56.1 Cheeger's inequality for a locally finite weighted graph

*Source:* `ElectricalNetworks.WeightedGraph.Cheeger` (458 lines; 7 definitions/instances, 26 results) · *cites* [kesten1959]

- 56.1.1 The co-area inequality on a finite set
- 56.1.2 Weighted graphs
- 56.1.3 From the form to the operator
- 56.1.4 The indicator vector

## 57. Amenable weighted graphs over an ordered commutative ring

### 57.1 Amenable weighted graphs over an ordered commutative ring

*Source:* `ElectricalNetworks.WeightedGraph.Amenable` (182 lines; 3 definitions/instances, 9 results) · *cites* [kesten1959], [popa1994]

- 57.1.1 Relabelling the vertices
- 57.1.2 The theorem of Kesten

## 58. Flows and gradients on weighted graphs over an ordered commutative ring

### 58.1 Flows and gradients on weighted graphs over an ordered commutative ring

*Source:* `ElectricalNetworks.WeightedGraph.Flow` (206 lines; 4 definitions/instances, 11 results)

- 58.1.1 The gradient

## 59. The fusion half-line

### 59.1 The fusion half-line

*Source:* `ElectricalNetworks.WeightedGraph.HalfLine` (160 lines; 3 definitions/instances, 8 results) · *cites* [popa1994]

## 60. Cayley graphs, and reversible means as invariant means

### 60.1 Cayley graphs, and reversible means as invariant means

*Source:* `ElectricalNetworks.WeightedGraph.Cayley` (135 lines; 2 definitions/instances, 3 results) · *cites* [kesten1959]

# Part III. The Markov trace and Kron reduction of a block, and 23 further short topics

## 61. The Markov trace and Kron reduction of a block

### 61.1 The Markov trace and Kron reduction of a block

*Source:* `ElectricalNetworks.MarkovKronBlock` (96 lines; 0 definitions/instances, 4 results)

## 62. The traced inverse of a new-strand pivot, in exact spectral form, and the ladder

### 62.1 The traced inverse of a new-strand pivot, in exact spectral form, and the ladder

*Source:* `ElectricalNetworks.MarkovKronLadder` (118 lines; 0 definitions/instances, 8 results)

## 63. Kirchhoff networks over a commutative ring

### 63.1 Kirchhoff networks over a commutative ring

*Source:* `ElectricalNetworks.RingKirchhoff` (175 lines; 4 definitions/instances, 11 results)

## 64. The Kähler–Dirac lattice operator is an odd Dirac operator

### 64.1 The Kähler–Dirac lattice operator is an odd Dirac operator

*Source:* `ElectricalNetworks.KahlerDiracOddPair` (130 lines; 7 definitions/instances, 6 results) · *cites* [connes1994]

## 65. Effective resistance along a Kron-exact refinement tower

### 65.1 Effective resistance along a Kron-exact refinement tower

*Source:* `ElectricalNetworks.RefinementTower` (235 lines; 6 definitions/instances, 13 results)

- 65.1.1 The limit of a Kron tower: energy identity and the trace property

## 66. The star–triangle move does not change the response of the whole network

### 66.1 The star–triangle move does not change the response of the whole network

*Source:* `ElectricalNetworks.StarTriangleResponse` (192 lines; 5 definitions/instances, 4 results) · *cites* [lam-pylyavskyy2015]

## 67. Star–triangle: the cited forms and how they link (Kennelly, Lam–Pylyavskyy, KKS, Goncharov–Kenyon)

### 67.1 Star–triangle: the cited forms and how they link (Kennelly, Lam–Pylyavskyy, KKS, Goncharov–Kenyon)

*Source:* `ElectricalNetworks.CitedStarTriangle` (330 lines; 7 definitions/instances, 12 results) · *cites* [lam-pylyavskyy2015], [kashaev-korepanov-sergeev1998], [goncharov-kenyon2013]

- 67.1.1 Cited results and their status here
- 67.1.2 Linkages proved here
- 67.1.3 Kennelly's Y–Δ (Lam–Pylyavskyy Prop. 2.2; Goncharov–Kenyon (49)–(50))
- 67.1.4 The Kashaev–Korepanov–Sergeev electric map (eq. (7))
- 67.1.5 The functional tetrahedron equation (KKS eq. (3))
- 67.1.6 Goncharov–Kenyon Lemma 5.11 on the resistor locus

## 68. Electrical Lie algebras of types `B₂` and `G₂` (Lam–Pylyavskyy, Lemmas 5.4 and 5.5)

### 68.1 Electrical Lie algebras of types `B₂` and `G₂` (Lam–Pylyavskyy, Lemmas 5.4 and 5.5)

*Source:* `ElectricalNetworks.ElectricalLieRankTwo` (507 lines; 28 definitions/instances, 29 results) · *cites* [lam-pylyavskyy2015]

- 68.1.1 Type `B₂`
- 68.1.2 Type `G₂`

## 69. The positive roots span: simply laced types (Lam–Pylyavskyy, Lemma 5.1)

### 69.1 The positive roots span: simply laced types (Lam–Pylyavskyy, Lemma 5.1)

*Source:* `ElectricalNetworks.ElectricalLieSimplyLaced` (723 lines; 11 definitions/instances, 36 results) · *cites* [lam-pylyavskyy2015]

- 69.1.1 Roots of a simply laced form
- 69.1.2 Iterated brackets
- 69.1.3 There are finitely many roots

## 70. Foster's theorem and affine solution sets over a commutative ring

### 70.1 Foster's theorem and affine solution sets over a commutative ring

*Source:* `ElectricalNetworks.RingFoster` (145 lines; 2 definitions/instances, 8 results)

- 70.1.1 Grounded Green function from a unit reduced Laplacian

## 71. Series subdivision: a Kron-exact refinement of any network

### 71.1 Series subdivision: a Kron-exact refinement of any network

*Source:* `ElectricalNetworks.SeriesSubdivision` (260 lines; 11 definitions/instances, 13 results)

- 71.1.1 The infinite series-subdivision tower

## 72. Kennelly 1→3 refinement of every triangle at once

### 72.1 Kennelly 1→3 refinement of every triangle at once

*Source:* `ElectricalNetworks.StellarAll` (213 lines; 8 definitions/instances, 12 results)

## 73. Topological Folding, Network Pleating, and Two-Stage Fold-Then-Rebound Mechanics

### 73.1 Topological Folding, Network Pleating, and Two-Stage Fold-Then-Rebound Mechanics

*Source:* `ElectricalNetworks.TopologicalFoldingRebound` (649 lines; 10 definitions/instances, 21 results)

- 73.1.1 §1b. Division-Free Covariant Star–Mesh and Parallel Frustration Identities
- 73.1.2 §2. Two-Stage Fold-Then-Rebound Energy Split, Turnaround, Hysteresis, and Staircase

## 74. The electrical Lie algebra of type `C₃` (Lam–Pylyavskyy, Lemma 5.6)

### 74.1 The electrical Lie algebra of type `C₃` (Lam–Pylyavskyy, Lemma 5.6)

*Source:* `ElectricalNetworks.ElectricalLieC3` (486 lines; 13 definitions/instances, 56 results) · *cites* [lam-pylyavskyy2015]

- 74.1.1 The brackets of the generators with the words
- 74.1.2 Rank nine

## 75. The infinite Kennelly stellar tower of a triangulated network

### 75.1 The infinite Kennelly stellar tower of a triangulated network

*Source:* `ElectricalNetworks.StellarTower` (233 lines; 15 definitions/instances, 13 results)

- 75.1.1 The tower

## 76. The star-triangle move of type `B` (Lam–Pylyavskyy, Proposition 5.7 and Remark 5.1)

### 76.1 The star-triangle move of type `B` (Lam–Pylyavskyy, Proposition 5.7 and Remark 5.1)

*Source:* `ElectricalNetworks.ElectricalBraidTypeB` (129 lines; 3 definitions/instances, 5 results) · *cites* [lam-pylyavskyy2015]

## 77. Electrical generators from an alternating form

### 77.1 Electrical generators from an alternating form

*Source:* `ElectricalNetworks.ElectricalLieQuadratic` (119 lines; 2 definitions/instances, 6 results) · *cites* [lam-pylyavskyy2015]

## 78. Grobner Shirshov

### 78.1 The Lam–Pylyavskyy star–triangle relation inside `TL₃(d)`

*Source:* `ElectricalNetworks.GrobnerShirshov.ElectricalTL` (94 lines; 2 definitions/instances, 4 results) · *cites* [lampylyavskyy2015]

### 78.2 The two electrical braid relations are one

*Source:* `ElectricalNetworks.GrobnerShirshov.ElectricalTLNilpotent` (44 lines; 0 definitions/instances, 4 results)

## 79. Star–triangle and duality: Kennelly's two maps, the self-dual tetrahedron, and the rotated crossing

### 79.1 Star–triangle and duality: Kennelly's two maps, the self-dual tetrahedron, and the rotated crossing

*Source:* `ElectricalNetworks.StarTriangleDuality` (218 lines; 3 definitions/instances, 10 results)

- 79.1.1 1. Kennelly's maps under `c ↦ 1/c`
- 79.1.2 2. The tetrahedron `K₄` is self-dual, edge ↔ opposite edge
- 79.1.3 3. The quarter-turned crossing is the inverse crossing
- 79.1.4 4. The 1 → 3 and 1 → 4 splits change the dual cell graph by Y → Δ and star → `K₄`
- 79.1.5 5. The electrical braid relation across the dual

## 80. The cells of the electrical group are disjoint (Lam–Pylyavskyy, Proposition 4.2)

### 80.1 The cells of the electrical group are disjoint (Lam–Pylyavskyy, Proposition 4.2)

*Source:* `ElectricalNetworks.ElectricalCells` (680 lines; 6 definitions/instances, 33 results) · *cites* [lam-pylyavskyy2015]

- 80.1.1 Relative position
- 80.1.2 The operators on the extended path
- 80.1.3 Any path
- 80.1.4 Invertible parameters, on the extended path
- 80.1.5 Parameters that are not zero divisors
- 80.1.6 Proposition 4.2
- 80.1.7 The symplectic group

## 81. The parameters of a cell are regular functions of the product (Lam–Pylyavskyy, Proposition 4.2)

### 81.1 The parameters of a cell are regular functions of the product (Lam–Pylyavskyy, Proposition 4.2)

*Source:* `ElectricalNetworks.ElectricalCellRegular` (267 lines; 4 definitions/instances, 9 results) · *cites* [lam-pylyavskyy2015]

## 82. Comparison of the electrical groups of two symplectic spaces

### 82.1 Comparison of the electrical groups of two symplectic spaces

*Source:* `ElectricalNetworks.ElectricalRepresentation` (228 lines; 3 definitions/instances, 9 results) · *cites* [lam-pylyavskyy2015]

## 83. Orbits of the electrical group and efficient permutations

### 83.1 Orbits of the electrical group and efficient permutations

*Source:* `ElectricalNetworks.ElectricalEfficient` (444 lines; 5 definitions/instances, 23 results) · *cites* [lam-pylyavskyy2015]

- 83.1.1 The operators in coordinates
- 83.1.2 Submodules with a basis supported on intervals
- 83.1.3 The orbit of the span of the even vectors

## 84. Response matrices and the electrical group (Lam–Pylyavskyy, Sections 2 and 4.2)

### 84.1 Response matrices and the electrical group (Lam–Pylyavskyy, Sections 2 and 4.2)

*Source:* `ElectricalNetworks.ElectricalResponse` (723 lines; 18 definitions/instances, 30 results) · *cites* [lam-pylyavskyy2015]

- 84.1.1 Boundary voltages and currents
- 84.1.2 The path of the boundary `{0, …, n}`
- 84.1.3 Graphs of response matrices
- 84.1.4 Networks
- 84.1.5 The action

# Part IV. Ihara Bass

## 85. The Euler product over the periodic orbits of a map

### 85.1 The Euler product over the periodic orbits of a map

*Source:* `ElectricalNetworks.IharaBass.PeriodicOrbits` (196 lines; 4 definitions/instances, 9 results)

- 85.1.1 The product

## 86. The Weinstein–Aronszajn identity for linear maps between coordinate spaces

### 86.1 The Weinstein–Aronszajn identity for linear maps between coordinate spaces

*Source:* `ElectricalNetworks.IharaBass.SylvesterBridge` (119 lines; 1 definitions/instances, 7 results)

## 87. The Ihara–Bass determinant formula over a commutative ring

### 87.1 The Ihara–Bass determinant formula over a commutative ring

*Source:* `ElectricalNetworks.IharaBass.Basic` (278 lines; 8 definitions/instances, 10 results)

- 87.1.1 Proof

## 88. Newton's identities for `det(1 − uK)`, over a commutative ring

### 88.1 Newton's identities for `det(1 − uK)`, over a commutative ring

*Source:* `ElectricalNetworks.IharaBass.KernelNewton` (237 lines; 1 definitions/instances, 14 results) · *cites* [bass1992]

- 88.1.1 Proof

## 89. Traces of the Hashimoto operator count closed non-backtracking walks

### 89.1 Traces of the Hashimoto operator count closed non-backtracking walks

*Source:* `ElectricalNetworks.IharaBass.WalkCount` (103 lines; 4 definitions/instances, 4 results)

## 90. Newton's identities for the Ihara determinant

### 90.1 Newton's identities for the Ihara determinant

*Source:* `ElectricalNetworks.IharaBass.Newton` (81 lines; 1 definitions/instances, 4 results)

- 90.1.1 Proof

## 91. The Euler product of `det(1 − uK)` and of the Ihara zeta function

### 91.1 The Euler product of `det(1 − uK)` and of the Ihara zeta function

*Source:* `ElectricalNetworks.IharaBass.EulerProduct` (234 lines; 5 definitions/instances, 16 results) · *cites* [ihara1966], [bass1992]

- 91.1.1 The Euler product

## 92. The exponential form of `det(1 − uK)` and of the Ihara zeta function

### 92.1 The exponential form of `det(1 − uK)` and of the Ihara zeta function

*Source:* `ElectricalNetworks.IharaBass.ExpForm` (104 lines; 1 definitions/instances, 4 results)

## 93. The Euler product of the Ihara zeta function, in one statement

### 93.1 The Euler product of the Ihara zeta function, in one statement

*Source:* `ElectricalNetworks.IharaBass.EulerStatements` (45 lines; 0 definitions/instances, 1 results)

# Part V. Kirchhoff's matrix-tree theorem over a commutative ring, and 25 further short topics

## 94. Kirchhoff's matrix-tree theorem over a commutative ring

### 94.1 Kirchhoff's matrix-tree theorem over a commutative ring

*Source:* `ElectricalNetworks.MatrixTree` (367 lines; 7 definitions/instances, 20 results) · *cites* [biggs1993]

## 95. The all-minors matrix-tree theorem over a commutative ring

### 95.1 The all-minors matrix-tree theorem over a commutative ring

*Source:* `ElectricalNetworks.AllMinors` (443 lines; 11 definitions/instances, 23 results)

- 95.1.1 Row operations and rows that are unit vectors
- 95.1.2 Maps that lead to `A`

## 96. The Lie algebra of the Serre relations: weights, and the lowering operators

### 96.1 The Lie algebra of the Serre relations: weights, and the lowering operators

*Source:* `ElectricalNetworks.SerreAlgebra` (339 lines; 22 definitions/instances, 21 results)

- 96.1.1 First order deformations
- 96.1.2 The Lie algebra of the Serre relations
- 96.1.3 The operators

## 97. The Lie algebra of the Serre relations has at most one root vector for every positive root

### 97.1 The Lie algebra of the Serre relations has at most one root vector for every positive root

*Source:* `ElectricalNetworks.SerreRoots` (414 lines; 7 definitions/instances, 21 results)

- 97.1.1 Positive roots

## 98. Counting spanning trees with the matrix-tree theorem

### 98.1 Counting spanning trees with the matrix-tree theorem

*Source:* `ElectricalNetworks.SpanningTreeCount` (101 lines; 2 definitions/instances, 4 results) · *cites* [biggs1993]

## 99. The electrical Lie algebra is the symplectic Lie algebra (Lam–Pylyavskyy, Theorem 3.1)

### 99.1 The electrical Lie algebra is the symplectic Lie algebra (Lam–Pylyavskyy, Theorem 3.1)

*Source:* `ElectricalNetworks.ElectricalLieSymplectic` (318 lines; 3 definitions/instances, 21 results) · *cites* [lam-pylyavskyy2015]

- 99.1.1 Symmetric operators
- 99.1.2 The relations
- 99.1.3 Linear independence
- 99.1.4 Injectivity
- 99.1.5 Surjectivity

## 100. Groves and their node partitions

### 100.1 Groves and their node partitions

*Source:* `ElectricalNetworks.Groves` (390 lines; 18 definitions/instances, 15 results) · *cites* [kenyon-wilson2011]

- 100.1.1 The forest of a map that leads to `A`
- 100.1.2 Groves

## 101. The positive roots span the electrical Lie algebra (Lam–Pylyavskyy, Lemma 5.1)

### 101.1 The positive roots span the electrical Lie algebra (Lam–Pylyavskyy, Lemma 5.1)

*Source:* `ElectricalNetworks.ElectricalLieFinite` (339 lines; 6 definitions/instances, 14 results) · *cites* [lam-pylyavskyy2015]

## 102. Theorem 3.1 and Lemma 3.2 of Lam–Pylyavskyy

### 102.1 Theorem 3.1 and Lemma 3.2 of Lam–Pylyavskyy

*Source:* `ElectricalNetworks.ElectricalLieTheorem` (349 lines; 14 definitions/instances, 22 results) · *cites* [lam-pylyavskyy2015]

- 102.1.1 Dual families
- 102.1.2 The integral form, over any commutative ring
- 102.1.3 The electrical Lie algebra
- 102.1.4 The standard symplectic form

## 103. The electrical group acts on planar electrical networks (Lam–Pylyavskyy, Theorem 4.3)

### 103.1 The electrical group acts on planar electrical networks (Lam–Pylyavskyy, Theorem 4.3)

*Source:* `ElectricalNetworks.ElectricalPlanar` (298 lines; 7 definitions/instances, 11 results) · *cites* [lam-pylyavskyy2015]

## 104. Noncrossing partitions are separated by minors, over the integers

### 104.1 Noncrossing partitions are separated by minors, over the integers

*Source:* `ElectricalNetworks.NoncrossingMinors` (321 lines; 8 definitions/instances, 18 results)

## 105. The values of the layered elements of the electrical orbit

### 105.1 The values of the layered elements of the electrical orbit

*Source:* `ElectricalNetworks.ElectricalLevels` (400 lines; 14 definitions/instances, 31 results)

- 105.1.1 Products of vectors
- 105.1.2 The values of the layered elements

## 106. Elements of the big cell of the electrical orbit are recognized by the signs of linear functionals

### 106.1 Elements of the big cell of the electrical orbit are recognized by the signs of linear functionals

*Source:* `ElectricalNetworks.ElectricalPeel` (551 lines; 5 definitions/instances, 31 results)

- 106.1.1 Elements that represent a subspace
- 106.1.2 Inverse operations
- 106.1.3 Levels
- 106.1.4 The parameters

## 107. Grove probabilities are integer polynomials in the response matrix and in the resistances

### 107.1 Grove probabilities are integer polynomials in the response matrix and in the resistances

*Source:* `ElectricalNetworks.KenyonWilson` (662 lines; 5 definitions/instances, 20 results) · *cites* [kenyon-wilson2011]

- 107.1.1 Rows of the Laplacian and potentials
- 107.1.2 Resistances
- 107.1.3 Planarity
- 107.1.4 The polynomials
- 107.1.5 Connected networks over an ordered field

## 108. Theorem 3.1 of Lam–Pylyavskyy needs `2` to be invertible

### 108.1 Theorem 3.1 of Lam–Pylyavskyy needs `2` to be invertible

*Source:* `ElectricalNetworks.ElectricalLieTwo` (185 lines; 7 definitions/instances, 11 results) · *cites* [lam-pylyavskyy2015]

## 109. The orbit of the empty network (Lam–Pylyavskyy, Theorem 4.5 and Lemma 4.8)

### 109.1 The orbit of the empty network (Lam–Pylyavskyy, Theorem 4.5 and Lemma 4.8)

*Source:* `ElectricalNetworks.ElectricalOrbit` (689 lines; 9 definitions/instances, 32 results) · *cites* [lam-pylyavskyy2015]

- 109.1.1 The path of boundary voltages and currents in coordinates
- 109.1.2 The empty network
- 109.1.3 Words with parameters
- 109.1.4 The empty network under a spike, and under a spike after an edge
- 109.1.5 Theorem 4.5
- 109.1.6 Lemma 4.8

## 110. Constructive Strata & Base-Ring Classification of Discrete Electrical Network Theory

### 110.1 Constructive Strata & Base-Ring Classification of Discrete Electrical Network Theory

*Source:* `ElectricalNetworks.ConstructiveStrataClassification` (848 lines; 24 definitions/instances, 30 results) · *cites* [biggs1993], [doyle-snell1984], [weyl1923], [lyons-peres2016], [kennelly1899]

- 110.1.1 §0. Explicit Constructive & Algebraic Stratum Census (`ElectricalModule` → Stratum)
- 110.1.2 §1. Stratum 1 — `[CommRing R]` and `[CommRing R]` + `Rˣ` Units (Zero Order, Zero Field)
- 110.1.3 §2. Stratum 2 — `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (Ordered Domains `ℤ`, `ℤ[q]`)
- 110.1.4 §3. Stratum 3 — `[Field K] [LinearOrder K] [IsStrictOrderedRing K]` (Computable `effResComp`)
- 110.1.5 §0. Explicit Algebraic & Constructive Stratum Census (`qou-6rl2`, `qou-ifwe`)
- 110.1.6 §1. Stratum 1 — `[CommRing R]` and `[CommRing R]` + `Rˣ` Units
- 110.1.7 Kirchhoff Cofactor Spanning-Tree Polynomial & Computable Adjugate Potentials
- 110.1.8 §2. Stratum 2 — `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (Ordered Domains)
- 110.1.9 §3. Stratum 3 — `[Field K] [LinearOrder K] [IsStrictOrderedRing K]` (Computable `effResComp`)

## 111. The infinitesimal action on response matrices (Lam–Pylyavskyy, Section 4.3)

### 111.1 The infinitesimal action on response matrices (Lam–Pylyavskyy, Section 4.3)

*Source:* `ElectricalNetworks.ElectricalLieAction` (280 lines; 9 definitions/instances, 19 results) · *cites* [lam-pylyavskyy2015]

- 111.1.1 The path
- 111.1.2 The action

## 112. The big cell of the electrical orbit is stable

### 112.1 The big cell of the electrical orbit is stable

*Source:* `ElectricalNetworks.ElectricalBigCell` (217 lines; 3 definitions/instances, 14 results)

## 113. The stabilizer of the zero matrix (Lam–Pylyavskyy, Theorem 4.10)

### 113.1 The stabilizer of the zero matrix (Lam–Pylyavskyy, Theorem 4.10)

*Source:* `ElectricalNetworks.ElectricalLieStabilizer` (329 lines; 6 definitions/instances, 15 results) · *cites* [lam-pylyavskyy2015]

- 113.1.1 The stabilizer
- 113.1.2 The chains in the stabilizer
- 113.1.3 The other chains
- 113.1.4 The theorem
- 113.1.5 The printed list of generators is too small

## 114. The vectors of the partitions of the vertices of a network

### 114.1 The vectors of the partitions of the vertices of a network

*Source:* `ElectricalNetworks.ForestVectors` (230 lines; 9 definitions/instances, 29 results)

- 114.1.1 The vector of a partition

## 115. The vectors of noncrossing partitions are limits of the electrical orbit

### 115.1 The vectors of noncrossing partitions are limits of the electrical orbit

*Source:* `ElectricalNetworks.NoncrossingVectors` (444 lines; 5 definitions/instances, 15 results)

- 115.1.1 Good vectors

## 116. Electrical Collision Saddle, Kennelly Invariance, Augmented Dirichlet Lift, & Rebound Force

### 116.1 Electrical Collision Saddle, Kennelly Invariance, Augmented Dirichlet Lift, & Rebound Force

*Source:* `ElectricalNetworks.ElectricalCollisionSaddle` (858 lines; 18 definitions/instances, 29 results)

- 116.1.1 §1. Elastic Invariance: Kennelly R3, Series/Parallel R2, Conjugation, & Writhe
- 116.1.2 §2. Thomson Current Localization & Rank-1 Conductance Perturbation
- 116.1.3 §3. Sequential Minimax Barrier Law vs. Sum/Average & Parallel Cut Additivity
- 116.1.4 §4. Complementary-Slackness Tie Flatness & Augmented Dirichlet Separation
- 116.1.5 §5. Inward Compliance Saturation, Outward Rebound Force, & Restitution Regimes

## 117. The forest expansion of a network

### 117.1 The forest expansion of a network

*Source:* `ElectricalNetworks.ForestExpansion` (611 lines; 12 definitions/instances, 34 results)

- 117.1.1 Elimination of the interior vertices from the vector of a partition
- 117.1.2 The sum over the sets of edges

## 118. The vector of a network

### 118.1 The vector of a network

*Source:* `ElectricalNetworks.NetworkVector` (253 lines; 1 definitions/instances, 13 results)

- 118.1.1 The graph of a response matrix is a level

## 119. The orbit of the empty network is dense (Lam–Pylyavskyy, Corollary 4.7)

### 119.1 The orbit of the empty network is dense (Lam–Pylyavskyy, Corollary 4.7)

*Source:* `ElectricalNetworks.OrbitDensity` (365 lines; 2 definitions/instances, 25 results) · *cites* [lam-pylyavskyy2015]

- 119.1.1 The functionals are nonnegative on good vectors
- 119.1.2 Networks are taken to the big cell
- 119.1.3 Small parameters
- 119.1.4 The word as a list

