# Electrical Networks: structure of the volume

This file is the reading order of the Lean library `ElectricalNetworks` (Lake library in `folio/quantum-observable-universe/lean/`, theme moved by qou PR #21091). It is an overlay: no `.lean` file is changed to carry it. It follows the `lean-library-ingestion` skill, steps 3 and 4.

## Authority

- **Owner guidance**: the 2026-12-28 01:22Z row of `docs/coordination/owner-rulings.md`: the Lean package tree is the main hierarchy, and each core Lean package gets a human narrative in the style of the litlfred/mathlib4 volumes.
- **Textbook sources**, in order of use: Doyle–Snell [doyle-snell1984] (open access, GNU FDL, held in `library/`); Lyons–Peres [lyons-peres2016]; Curtis–Ingerman–Morrow [curtis-ingerman-morrow1998]; Biggs [biggs1993]; Kenyon–Wilson [kenyon-wilson2011]; Lam–Pylyavskyy [lam-pylyavskyy2015]; Bourbaki, *Groupes et algèbres de Lie*, ch. IV–VI [bourbaki1968] for root systems. Bourbaki covers no other part of this library.
- **Best-practice principles** where no source covers a topic; each such heading says so.

Within a chapter, modules keep the import order of `lean-library-ingest` (revision `57031e895f`). The import outline is in `outline.md` beside this file; it is a fallback, not the book: the library's single directory gives it 119 one-module chapters.

Coverage: 120 modules; 103 placed, 17 unplaced.

## Part I. Networks and their laws

*Source:* Doyle–Snell [doyle-snell1984] ch. 1; Lyons–Peres [lyons-peres2016] ch. 2.

### 1. Kirchhoff's laws and the Dirichlet problem

*Source:* Doyle–Snell §1.3; Lyons–Peres §2.1–2.2.

- `ElectricalNetworks.Kirchhoff`: Kirchhoff's laws on a finite network
- `ElectricalNetworks.VoltageLaw`: The converse of the voltage law
- `ElectricalNetworks.RingKirchhoff`: Kirchhoff networks over a commutative ring
- `ElectricalNetworks.RingFoster`: Foster's theorem and affine solution sets over a commutative ring
- `ElectricalNetworks.VacuumPrinciples`: Vacuum forms of the classical network principles

### 2. Effective resistance and its monotonicity

*Source:* Doyle–Snell §1.3–1.4 (Rayleigh); Lyons–Peres §2.3–2.4.

- `ElectricalNetworks.SeriesParallel`: The series and parallel laws for the effective resistance
- `ElectricalNetworks.Pushforward`: Monotonicity of effective resistance under maps of networks
- `ElectricalNetworks.IncoherentTransmission`: Incoherent composition of transmissions and the multi-channel bound

### 3. Infinite networks

*Source:* Lyons–Peres §2.5, §9.1 (free and wired limits, Royden decomposition).

- `ElectricalNetworks.Exhaustion`: Free and wired exhaustions of an infinite network, and their limits as Dedekind cuts
- `ElectricalNetworks.Harmonic`: The finite Royden decomposition and the Dirichlet principle
- `ElectricalNetworks.RealLimits`: The ℚ-cut limits agree with the real limits (archimedean stratum)

### 4. Weighted graphs, amenability and Cheeger's inequality

*Source:* Lyons–Peres ch. 6 (isoperimetry); Kesten [kesten1959].

- `ElectricalNetworks.WeightedGraph.Flow`: Flows and gradients on weighted graphs over an ordered commutative ring
- `ElectricalNetworks.WeightedGraph.Amenable`: Amenable weighted graphs over an ordered commutative ring
- `ElectricalNetworks.WeightedGraph.Cayley`: Cayley graphs, and reversible means as invariant means
- `ElectricalNetworks.WeightedGraph.Cheeger`: Cheeger's inequality for a locally finite weighted graph
- `ElectricalNetworks.WeightedGraph.HalfLine`: The fusion half-line

## Part II. Eliminating vertices

*Source:* Curtis–Ingerman–Morrow [curtis-ingerman-morrow1998]; Kennelly [kennelly1899]; Foster [foster1924].

### 5. Kron reduction is a Schur complement

*Source:* Curtis–Ingerman–Morrow §2 (response matrix as Schur complement).

- `ElectricalNetworks.BorderedInverse`: Inverse of a bordered matrix via the Schur complement
- `ElectricalNetworks.Kron`: The Dirichlet problem, Kron reduction and Rayleigh monotonicity
- `ElectricalNetworks.KronSchur`: Kron reduction is the Schur complement of the Laplacian
- `ElectricalNetworks.KronTrans`: Kron reduction is transitive
- `ElectricalNetworks.StarMesh`: Star–mesh elimination, and Kron reduction along a tower of coefficient rings
- `ElectricalNetworks.KronGroebnerElimination`: Kron Reduction as Commutative Buchberger Elimination of the Kirchhoff Ideal
- `ElectricalNetworks.NonabelianKron`: Non-abelian Kron reduction: Schur complements over a noncommutative ring

### 6. The response matrix and local moves

*Source:* Curtis–Ingerman–Morrow §3–4; Lam–Pylyavskyy [lam-pylyavskyy2015] §2.

- `ElectricalNetworks.LocalMoves`: The response of an electrical network, and local moves
- `ElectricalNetworks.MovedPoles`: Moved poles, and the gluing law for response matrices
- `ElectricalNetworks.StarTriangleResponse`: The star–triangle move does not change the response of the whole network
- `ElectricalNetworks.StarTriangleDuality`: Star–triangle and duality: Kennelly's two maps, the self-dual tetrahedron, and the rotated crossing
- `ElectricalNetworks.CitedStarTriangle`: Star–triangle: the cited forms and how they link (Kennelly, Lam–Pylyavskyy, KKS, Goncharov–Kenyon)
- `ElectricalNetworks.BraidMoveSpectrum`: Determinant and trace bookkeeping for local graph moves
- `ElectricalNetworks.WeightedK4Spectrum`: The spectrum of the weighted `K₄` Laplacian, and the weighted triangle

### 7. Refinement towers

*Source:* best-practice principle: refinement is Kron elimination run backwards (no single textbook source; flagged).

- `ElectricalNetworks.SeriesSubdivision`: Series subdivision: a Kron-exact refinement of any network
- `ElectricalNetworks.StellarRefinement`: Kron-exact stellar refinement of a triangulated network (Kennelly split)
- `ElectricalNetworks.StellarMany`: Eliminating many vertices at once: a whole stellar refinement is undone exactly
- `ElectricalNetworks.StellarAll`: Kennelly 1→3 refinement of every triangle at once
- `ElectricalNetworks.StellarTower`: The infinite Kennelly stellar tower of a triangulated network
- `ElectricalNetworks.RefinementTower`: Effective resistance along a Kron-exact refinement tower

### 8. Ladders and reactance

*Source:* Foster [foster1924] (reactance theorem); continued fractions of ladder networks.

- `ElectricalNetworks.LadderContinuedFraction`: Three-term recurrences, continued fractions and ladder networks
- `ElectricalNetworks.Reactance`: Reactance functions: poles, slope and gaps, over an ordered field
- `ElectricalNetworks.ReactanceNetwork`: The driving-point impedance of a network of inductances and capacitances

## Part III. Counting with determinants

*Source:* Biggs [biggs1993] ch. 6; Kenyon–Wilson [kenyon-wilson2011].

### 9. The matrix-tree theorem

*Source:* Biggs ch. 6 (Kirchhoff's theorem); all-minors form after Chaiken.

- `ElectricalNetworks.MatrixTree`: Kirchhoff's matrix-tree theorem over a commutative ring
- `ElectricalNetworks.AllMinors`: The all-minors matrix-tree theorem over a commutative ring
- `ElectricalNetworks.SpanningTreeCount`: Counting spanning trees with the matrix-tree theorem

### 10. Forests, groves and boundary partitions

*Source:* Kenyon–Wilson §1–4.

- `ElectricalNetworks.ForestVectors`: The vectors of the partitions of the vertices of a network
- `ElectricalNetworks.ForestExpansion`: The forest expansion of a network
- `ElectricalNetworks.NetworkVector`: The vector of a network
- `ElectricalNetworks.Groves`: Groves and their node partitions
- `ElectricalNetworks.KenyonWilson`: Grove probabilities are integer polynomials in the response matrix and in the resistances
- `ElectricalNetworks.NoncrossingMinors`: Noncrossing partitions are separated by minors, over the integers
- `ElectricalNetworks.NoncrossingVectors`: The vectors of noncrossing partitions are limits of the electrical orbit

### 11. The Ihara zeta function

*Source:* Ihara [ihara1966]; Bass [bass1992].

- `ElectricalNetworks.IharaBass.SylvesterBridge`: The Weinstein–Aronszajn identity for linear maps between coordinate spaces
- `ElectricalNetworks.IharaBass.Basic`: The Ihara–Bass determinant formula over a commutative ring
- `ElectricalNetworks.IharaBass.WalkCount`: Traces of the Hashimoto operator count closed non-backtracking walks
- `ElectricalNetworks.IharaBass.KernelNewton`: Newton's identities for `det(1 − uK)`, over a commutative ring
- `ElectricalNetworks.IharaBass.Newton`: Newton's identities for the Ihara determinant
- `ElectricalNetworks.IharaBass.PeriodicOrbits`: The Euler product over the periodic orbits of a map
- `ElectricalNetworks.IharaBass.EulerProduct`: The Euler product of `det(1 − uK)` and of the Ihara zeta function
- `ElectricalNetworks.IharaBass.ExpForm`: The exponential form of `det(1 − uK)` and of the Ihara zeta function
- `ElectricalNetworks.IharaBass.EulerStatements`: The Euler product of the Ihara zeta function, in one statement

## Part IV. The electrical Lie algebra and group

*Source:* Lam–Pylyavskyy [lam-pylyavskyy2015]; Bourbaki [bourbaki1968] ch. VI (root systems).

### 12. The electrical Lie algebra

*Source:* Lam–Pylyavskyy §3 (Theorem 3.1, Lemma 3.2).

- `ElectricalNetworks.ElectricalLieAlgebra`: The electrical Lie algebra of type `A` (Lam–Pylyavskyy, Section 3)
- `ElectricalNetworks.ElectricalLiePresentation`: The electrical Lie algebra by generators and relations
- `ElectricalNetworks.ElectricalLieQuadratic`: Electrical generators from an alternating form
- `ElectricalNetworks.ElectricalLieSymplectic`: The electrical Lie algebra is the symplectic Lie algebra (Lam–Pylyavskyy, Theorem 3.1)
- `ElectricalNetworks.ElectricalLieTheorem`: Theorem 3.1 and Lemma 3.2 of Lam–Pylyavskyy
- `ElectricalNetworks.ElectricalLieTwo`: Theorem 3.1 of Lam–Pylyavskyy needs `2` to be invertible

### 13. Root systems and the Serre relations

*Source:* Bourbaki ch. VI §1–4 (Cartan matrices, root strings); Serre [serre1965].

- `ElectricalNetworks.PositiveForm`: Integral forms that are positive on natural vectors
- `ElectricalNetworks.SerreAlgebra`: The Lie algebra of the Serre relations: weights, and the lowering operators
- `ElectricalNetworks.SerreStrings`: The reflection of a string of weight spaces
- `ElectricalNetworks.SerreRoots`: The Lie algebra of the Serre relations has at most one root vector for every positive root

### 14. Electrical Lie algebras of other Cartan types

*Source:* Lam–Pylyavskyy §5 (Lemmas 5.1, 5.4–5.6).

- `ElectricalNetworks.ElectricalLieCartan`: Electrical Lie algebras of a Cartan matrix (Lam–Pylyavskyy, Section 5)
- `ElectricalNetworks.ElectricalLieFinite`: The positive roots span the electrical Lie algebra (Lam–Pylyavskyy, Lemma 5.1)
- `ElectricalNetworks.ElectricalLieSimplyLaced`: The positive roots span: simply laced types (Lam–Pylyavskyy, Lemma 5.1)
- `ElectricalNetworks.ElectricalLieRankTwo`: Electrical Lie algebras of types `B₂` and `G₂` (Lam–Pylyavskyy, Lemmas 5.4 and 5.5)
- `ElectricalNetworks.ElectricalLieC3`: The electrical Lie algebra of type `C₃` (Lam–Pylyavskyy, Lemma 5.6)

### 15. The electrical group and its braid relations

*Source:* Lam–Pylyavskyy §4.1 (Theorem 4.1, Remark 4.1), §5 (Proposition 5.7).

- `ElectricalNetworks.ElectricalSymplectic`: The electrical generators in the symplectic group (Lam–Pylyavskyy, Section 4)
- `ElectricalNetworks.ElectricalRepresentation`: Comparison of the electrical groups of two symplectic spaces
- `ElectricalNetworks.ElectricalExpBraid`: The electrical braid relation for exponentials (Lam–Pylyavskyy, Theorem 4.1 and Remark 4.1)
- `ElectricalNetworks.ElectricalBraidFamily`: The electrical braid family and Ohm's law as a local Yang–Baxter operator
- `ElectricalNetworks.ElectricalBraidKennelly`: The electrical braid parameters are one Kron elimination
- `ElectricalNetworks.ElectricalBraidTypeB`: The star-triangle move of type `B` (Lam–Pylyavskyy, Proposition 5.7 and Remark 5.1)
- `ElectricalNetworks.GrobnerShirshov.ElectricalTL`: The Lam–Pylyavskyy star–triangle relation inside `TL₃(d)`
- `ElectricalNetworks.GrobnerShirshov.ElectricalTLNilpotent`: The two electrical braid relations are one
- `ElectricalNetworks.ElectricalWords`: Products over reduced words (Lam–Pylyavskyy, Section 4.1)

### 16. Response matrices and the orbit of the empty network

*Source:* Lam–Pylyavskyy §4.2–4.3 (Theorems 4.3, 4.5, 4.10, Corollary 4.7).

- `ElectricalNetworks.ElectricalResponse`: Response matrices and the electrical group (Lam–Pylyavskyy, Sections 2 and 4.2)
- `ElectricalNetworks.ElectricalPlanar`: The electrical group acts on planar electrical networks (Lam–Pylyavskyy, Theorem 4.3)
- `ElectricalNetworks.ElectricalLieAction`: The infinitesimal action on response matrices (Lam–Pylyavskyy, Section 4.3)
- `ElectricalNetworks.ElectricalLieStabilizer`: The stabilizer of the zero matrix (Lam–Pylyavskyy, Theorem 4.10)
- `ElectricalNetworks.ElectricalOrbit`: The orbit of the empty network (Lam–Pylyavskyy, Theorem 4.5 and Lemma 4.8)
- `ElectricalNetworks.OrbitDensity`: The orbit of the empty network is dense (Lam–Pylyavskyy, Corollary 4.7)

### 17. Cells, efficient permutations and the big cell

*Source:* Lam–Pylyavskyy §4.1–4.2 (Proposition 4.2), via the exterior algebra.

- `ElectricalNetworks.EfficientPerm`: Efficient permutations
- `ElectricalNetworks.ElectricalEfficient`: Orbits of the electrical group and efficient permutations
- `ElectricalNetworks.AlternatingContraction`: Transvections and contractions on the exterior algebra
- `ElectricalNetworks.LayerPeel`: Peeling off a layer of transvections
- `ElectricalNetworks.LayeredWords`: A layered word whose cell is stable under all letters
- `ElectricalNetworks.ElectricalLevels`: The values of the layered elements of the electrical orbit
- `ElectricalNetworks.ElectricalCells`: The cells of the electrical group are disjoint (Lam–Pylyavskyy, Proposition 4.2)
- `ElectricalNetworks.ElectricalCellRegular`: The parameters of a cell are regular functions of the product (Lam–Pylyavskyy, Proposition 4.2)
- `ElectricalNetworks.ElectricalBigCell`: The big cell of the electrical orbit is stable
- `ElectricalNetworks.ElectricalPeel`: Elements of the big cell of the electrical orbit are recognized by the signs of linear functionals

## Part V. Cochains and Dirac operators

*Source:* Kenyon [kenyon2002] (discrete Dirac); Connes [connes1994] (odd Dirac pair).

### 18. The cellular Dirac operator

*Source:* Eckmann [eckmann1944] (combinatorial Hodge theory); Kenyon [kenyon2002].

- `ElectricalNetworks.CellDiracDuality`: The cellular Dirac operator and duality of a cell complex
- `ElectricalNetworks.CellDiracBridge`: The ring-level odd Dirac operator on a cell complex is the cellular Dirac operator

### 19. The Kähler–Dirac operator on the cubical lattice

*Source:* Clifford algebra on cochains; best-practice ordering (flagged).

- `ElectricalNetworks.KahlerDiracSpin`: The two commuting Clifford actions on the cochains of a 3-cube
- `ElectricalNetworks.KahlerDiracLattice`: The Kähler–Dirac operator on the cubical lattice, in difference-operator form
- `ElectricalNetworks.KahlerDiracOddPair`: The Kähler–Dirac lattice operator is an odd Dirac operator

## Unplaced

These modules fit no heading above. They are grouped, flagged, and not narrated until the owner decides where they live. Most are about QOU's own objects rather than electrical networks in general, so the paper-light rule suggests moving them back to the paper.

### Physics comparison files (Dirac cones, Landauer factor). Candidates to return to the QOU paper.

- `ElectricalNetworks.DiracConeCount`: Four Dirac cones: `e²/(16ħ)` each give `e²/(4ħ)`
- `ElectricalNetworks.DiracConeGoldenRule`: Golden-rule step of the Dirac-cone conductivity
- `ElectricalNetworks.DiracConeAbsorbance`: Dirac-cone optical conductivity and the absorbance `π α`
- `ElectricalNetworks.HoneycombGapless`: The honeycomb tight-binding band function has a zero (graphite has no gap)
- `ElectricalNetworks.DoubletChargeTrace`: Which doublet carries Landauer's factor two (owner review, 2026-12-13, gap B)

### Files about the QOU model's own objects (chiral q-tetrahedron, Hecke-tower Markov trace, collision and folding mechanics, the electroweak continuum limit). Candidates to return to the QOU paper.

- `ElectricalNetworks.FacetStellarCotan`: Stellar 1 → 3 refinement of a triangular facet: cotangent (P1) identities
- `ElectricalNetworks.FacetBrocardSpiral`: The equal-pitch (q-spiral) rule for a cotangent facet: the Brocard angle is forced
- `ElectricalNetworks.FacetSqrt3Flip`: The √3 flip mesh of the chiral q-tetrahedron has positive cotangent weights for every q
- `ElectricalNetworks.FacetSqrt3FlipEnergy`: Energy lost by the √3 hinge flip of the chiral q-tetrahedron
- `ElectricalNetworks.TetFlipWindow`: The tetrahedron flip pairs opposite edges; the window element of a matrix block
- `ElectricalNetworks.MarkovKron`: The Markov trace and non-abelian Kron reduction
- `ElectricalNetworks.MarkovKronBlock`: The Markov trace and Kron reduction of a block
- `ElectricalNetworks.MarkovKronLadder`: The traced inverse of a new-strand pivot, in exact spectral form, and the ladder
- `ElectricalNetworks.ElectricalCollisionSaddle`: Electrical Collision Saddle, Kennelly Invariance, Augmented Dirichlet Lift, & Rebound Force
- `ElectricalNetworks.TopologicalFoldingRebound`: Topological Folding, Network Pleating, and Two-Stage Fold-Then-Rebound Mechanics
- `ElectricalNetworks.CartanMaxwellContinuumLimit`: Electroweak Cartan Projection and Discrete-to-Continuum Reeb Hodge–Maxwell Limit

### Bookkeeping file (a bean resolution, not a subject).

- `ElectricalNetworks.ConstructiveStrataClassification`: Constructive Strata & Base-Ring Classification of Discrete Electrical Network Theory
