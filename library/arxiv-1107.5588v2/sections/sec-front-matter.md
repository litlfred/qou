---
doc_id: arxiv-1107.5588v2
doc_title: "Dimers and cluster integrable systems"
section_id: sec-front-matter
section_title: "Front matter"
section_number: null
pages: 1-4
source_pdf: arxiv-1107.5588v2.pdf
source_sha256: 7117944a18d0e833
toc_source: outline
doc_brief: "Dimers and cluster integrable systems — We show that the dimer model on a bipartite graph Γ on a torus gi ves rise to a quantum integrable system of special type, which we call a cluster integrable"
---
arXiv:1107.5588v2  [math.AG]  12 Nov 2012
Dimers and cluster integrable systems
A.B. Goncharov, R. Kenyon
Abstract
We show that the dimer model on a bipartite graph Γ on a torus gi ves rise
to a quantum integrable system of special type, which we call a cluster integrable
system. The phase space of the classical system contains, as an open dense subset,
the moduli space LΓ of line bundles with connections on the graph Γ. The sum of
Hamiltonians is essentially the partition function of the d imer model.
We say that two such graphs Γ 1 and Γ 2 are equivalent if the Newton polygons
of the corresponding partition functions coincide up to tra nslation. We deﬁne ele-
mentary transformations of bipartite surface graphs, and s how that two equivalent
minimal bipartite graphs are related by a sequence of elemen tary transformations.
For each elementary transformation we deﬁne a birational Po isson isomorphism
LΓ 1→L Γ 2 providing an equivalence of the integrable systems. We show that it is
a cluster Poisson transformation, as deﬁned in [FG03b].
We show that for any convex integral polygon N there is a non-empty ﬁnite set
of minimal graphs Γ for which N is the Newton polygon of the partition function
related to Γ. Gluing the varieties LΓ for graphs Γ related by elementary transfor-
mations via the corresponding cluster Poisson transformat ions, we get a Poisson
spaceXN . It is a natural phase space for the integrable system. The Ha miltonians
are functions onXN , parametrized by the interior points of the Newton polygon N .
We construct Casimir functions whose level sets are the symp lectic leaves of XN .
The spaceXN has a structure of a cluster Poisson variety. Therefore the a lgebra
of regular functions on XN has a non-commutative q-deformation to a ∗-algebra
Oq(XN ). We show that the Hamiltonians give rise to a commuting fami ly of quan-
tum Hamiltonians. Together with the quantum Casimirs, they provide a quantum
integrable system. Applying the general quantization sche me [FG07], we get a
∗-representation of the ∗-algebraOq(XN ) in a Hilbert space. The quantum Hamil-
tonians act by commuting unbounded selfadjoint operators.
For square grid bipartite graphs on a torus we get discrete quantum integrable
systems, where the evolution is a cluster automorphism of the ∗-algebraOq(XN )
commuting with the quantum Hamiltonians. We show that the octahedral recur-
rence, closely related to Hirota’s bilinear diﬀerence equation [Hir81], appears this
way.
Any graph G on a torus T gives rise to a bipartite graph Γ G on T. We show
that the phase space X related to the graph Γ G has a Lagrangian subvariety R,
deﬁned in each coordinate system by a system of monomial equa tions. We identify
it with the space parametrizing resistor networks on G. The pair (X ,R) has a large
1
group of cluster automorphisms. In particular, for a hexago nal grid graph we get a
discrete quantum integrable system on X whose restriction toR is essentially given
by the cube recurrence [Miwa82], [CS04].
The set of positive real points XN (R>0) of the phase space is well deﬁned. It is
isomorphic to the moduli space of simple Harnack curves with divisors studied in
[KO03]. The Liouville tori of the real integrable system are given by the product of
ovals of the simple Harnack curves.
In the sequel [GK] to this paper we show that the set of complex pointsXN (C) of
the phase space is birationally isomorphic to a ﬁnite cover o f the Beauville complex
algebraic integrable system related to the toric surface as signed to the polygon N .
Contents
1 Introduction 4
1.1 Dimer models and Poisson geometry. . . . . . . . . . . . . . . . . . . . . . 5
1.1.1 Conjugate surface graph and Poisson structure . . . . . . . . . . . . 5
1.1.2 Natural coordinates on LΓ . . . . . . . . . . . . . . . . . . . . . . . . 6
1.1.3 Zig-zag loops and the center of the Poisson algebra of function s on
LΓ . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6
1.1.4 Gluing the Poisson phase space . . . . . . . . . . . . . . . . . . . . 7
1.2 Cluster integrable systems for dimer models on a torus. . . . . . . . . . . . 7
1.2.1 Classical integrable system . . . . . . . . . . . . . . . . . . . . . . . 7
1.2.2 Quantum integrable system . . . . . . . . . . . . . . . . . . . . . . 8
1.2.3 Discrete cluster integrable systems. . . . . . . . . . . . . . . . . . . 9
1.3 Cluster nature of a resistor network model on a torus . . . . . . . . . . . . 9
1.3.1 Dimer model arising from a graph on a torus . . . . . . . . . . . . . 9
1.3.2 Resistor network Lagrangian subvariety . . . . . . . . . . . . . . . . 10
1.4 Toric surfaces, spectral data and the Beauville integrable syst em . . . . . . 11
1.4.1 The Kasteleyn operator . . . . . . . . . . . . . . . . . . . . . . . . 11
1.4.2 The spectral data. . . . . . . . . . . . . . . . . . . . . . . . . . . . 11
1.4.3 A cover of the Beauville integrable system. . . . . . . . . . . . . . . 12
1.4.4 Connection with the dimer integrable system. . . . . . . . . . . . . 13
1.5 Analogies between dimers, Teichm¨ uller theory and cluster variet ies. . . . . 13
1.6 Further perspectives. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15
1.7 Historical remarks . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15
1.8 The structure of the paper. . . . . . . . . . . . . . . . . . . . . . . . . . . . 16
2 Newton polygons and minimal bipartite graphs on surfaces 1 7
2.1 Zig-zag paths and minimal bipartite surface graphs. . . . . . . . . . . . . . 17
2.2 From Newton polygons to collections of admissible graphs. . . . . . . . . . 18
2.2.1 From admissible surface graphs to bipartite surface graphs. . . . . . 18
2.2.2 Minimal triple point diagrams [Thur04]. . . . . . . . . . . . . . . . 19
2.3 From minimal triple point diagrams to minimal bipartite surface grap hs. . 20
2
2.4 Boundary intervals of the Newton polygon and zig-zag paths. . . . . . . . . 21
2.5 Elementary transformations of bipartite surface graphs. . . . . . . . . . . . 21
2.6 From minimal bipartite surface graphs to minimal triple point diagra ms. . 21
2.7 Graphs from polygons . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22
3 Integrability of the dimer model 25
3.1 Edge weights and line bundles with connections on a graph . . . . . . . . . 25
3.2 The partition function and the Hamiltonians . . . . . . . . . . . . . . . . . 26
3.2.1 The weight of a dimer cover . . . . . . . . . . . . . . . . . . . . . . 26
3.2.2 The homology class of a dimer cover . . . . . . . . . . . . . . . . . 27
3.2.3 The α-deformed partition function . . . . . . . . . . . . . . . . . . 27
3.2.4 The Hamiltonians . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29
3.2.5 A coordinate expression. . . . . . . . . . . . . . . . . . . . . . . . . 30
3.3 The classical Hamiltonians commute . . . . . . . . . . . . . . . . . . . . . 30
3.4 The matching polytope . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33
3.5 The Newton polygon . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34
3.6 Counting triple crossings and faces . . . . . . . . . . . . . . . . . . . . . . 34
3.7 The number of Hamiltonians . . . . . . . . . . . . . . . . . . . . . . . . . . 36
4 Dimers, cluster Poisson transformations, and quantum int egrability 36
4.1 Dimer models on surfaces and cluster Poisson varieties. . . . . . . . . . . . 36
4.1.1 Gluing the conjugated surfaces according to a spider move . . . . . 36
4.1.2 Seeds, mutations, conjugated surfaces and spider moves . . . . . . . 38
4.1.3 Quantum cluster transformations [FG03b] . . . . . . . . . . . . . . 3 9
4.1.4 Cluster Poisson varieties [FG03b] . . . . . . . . . . . . . . . . . . . 40
4.1.5 Gluing the moduli spaces LΓ according to a spider move . . . . . . 41
4.1.6 Traditional cluster Poisson variety related to the dimer model . . . 41
4.2 Spider moves and partition functions . . . . . . . . . . . . . . . . . . . . . 42
4.3 Quantum integrable system . . . . . . . . . . . . . . . . . . . . . . . . . . 45
5 Resistor network model and its cluster nature 47
5.1 Resistor network model . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 7
5.1.1 Laplacians . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47
5.1.2 Dual graph . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48
5.1.3 Zig-zag paths for a graph G on a torus. . . . . . . . . . . . . . . . . 48
5.1.4 Elementary transformations. . . . . . . . . . . . . . . . . . . . . . . 48
5.2 The associated dimer model on a torus . . . . . . . . . . . . . . . . . . . . 50
5.2.1 The bipartite graph assigned to a graph on a torus. . . . . . . . . . 50
5.2.2 The resistor network subvariety. . . . . . . . . . . . . . . . . . . . . 5 0
5.2.3 Determinant of the Laplacian and the dimer model partition func tion 50
5.2.4 Zig-zag paths and the Newton polygon . . . . . . . . . . . . . . . . 51
5.2.5 Equations deﬁning the resistor network subvariety. . . . . . . . . . 52
5.2.6 The resistor network subvariety is Lagrangian. . . . . . . . . . . . . 53
3
5.2.7 Quantized cluster monomial Lagrangian subvarieties . . . . . . . . . 54
5.3 Cluster nature of the resistor network space . . . . . . . . . . . . . . . . . 55
5.3.1 The basic commutative diagram for a graph G . . . . . . . . . . . . 55
5.3.2 Action of the Y-∆-move on coordinates. . . . . . . . . . . . . . . . 58
6 Discrete cluster integrable systems 60
6.1 Discrete cluster integrable systems on a square grid on a torus . . . . . . . 60
6.2 Cluster automorphisms for resistor networks on a torus. . . . . . . . . . . . 62
6.3 The cube recurrence discrete cluster integrable system . . . . . . . . . . . . 63
7 Newton polygons, toric surfaces and integrable systems 64
7.1 Newton polygons and toric surfaces . . . . . . . . . . . . . . . . . . . . . . 64
7.2 The spectral data [KO03] . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 5
7.3 The real positive points [KO03] . . . . . . . . . . . . . . . . . . . . . . . . 6 7
7.4 Independence of the Hamiltonians . . . . . . . . . . . . . . . . . . . . . . . 67
8 Appendix: Calculating the Poisson structure on LΓ 68
8.1 The local pairing. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68
8.2 The global pairing . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69
8.3 Amalgamation and the Poisson structure on LΓ . . . . . . . . . . . . . . . . 71
8.3.1 Bipartite ribbon graphs . . . . . . . . . . . . . . . . . . . . . . . . 71
