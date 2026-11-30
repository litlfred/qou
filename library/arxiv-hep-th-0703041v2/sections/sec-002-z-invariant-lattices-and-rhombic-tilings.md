---
doc_id: arxiv-hep-th-0703041v2
doc_title: "Faddeev-Volkov solution of the Yang-Baxter Equation and Discrete Conformal Symmetry"
section_id: sec-002-z-invariant-lattices-and-rhombic-tilings
section_title: "Z-invariant lattices and rhombic tilings"
section_number: null
pages: 6-11
source_pdf: arxiv-hep-th-0703041v2.pdf
source_sha256: 6afbc1890e524f7c
toc_source: outline
---
The above considerations were explicitly carried out for th e homogeneous square lattice (shown
in Fig.1). However, having in mind connections with the disc rete conformal transformations
considered below, it is useful to reformulate the results fo r more general “Z-invariant” lattices
[37]. A brief review of this important notion with an account of some subsequent developments
is given below.
Following [38] consider a ﬁnite set of L directed lines forming a graph L of the type shown
in Fig. 3. The lines (in this case six) head generally from the bottom of the graph to the top,
Figure 3: A set of directed lines going from the bottom to the top of the ﬁgure .
intersecting one another on the way. They can go locally down wards, but there can be no closed
directed paths in L. This means that one can always distort L, without changing its topology,
so that the lines always head upwards. Now shade alternative faces of L as in Fig. 4. Form
another graph G by placing a site in each unshaded face, with edges connectin g sites belonging
to faces that touch at a corner. These sites and edges of G are represented in Fig. 4 by open
circles and solid lines, respectively. For each intersecti on of lines in L, there is an edge of G
passing through it, and conversely. The graph L is the medial graph of G. Introduce additional
notation. Let F (G), E(G) and V (G) denote the sets of faces, edges and sites (vertices) of G and
Vint(G) the set of interior sites of G. The latter correspond to interior faces of L (with a closed
boundary).
Now we deﬁne a statistical mechanical spin model on G. With each line ℓ of L associate its
own “rapidity” variable pℓ. At each site i of G place a spin σi ∈ R. The edges of G are either of
the ﬁrst type in Fig. 2, or the second, depending on the arrang ement the directed rapidity lines
with respect to the edge. For each edge introduce a “rapidity diﬀerence variable” θe deﬁned as
θe =



p −q, for a ﬁrst type edge,
π −p +q, for a second type edge,
(21)
where p and q are the associated rapidities, arranged as in Fig. 2. Each ed ge is assigned with
the Boltzmann weight factor Wθe(a −b), where a, b are the spins at the ends of the edge.
6
p1 p2 p3 p4 p5 p6
p6 p5 p2 p3 p4 p1
Figure 4: The graph G formed by shading alternate faced of Fig. 3 and putting sites on the unshaded
faces.
The partition is deﬁned as an integral over all conﬁguration s of the interior spins with the
weight equal to the product of the edge weights over all edges of G,
Z =
∫ ∏
(i,j)∈E(G)
Wθ(i,j)(σi −σj)
∏
i∈Vint(G)
dσi . (22)
As before, the exterior spins are kept ﬁxed. Taking into acco unt the symmetry (10) one can
easily see that the expression (3) is just a particular case o f (22) for the homogeneous square
lattice of Fig. 1.
Figure 5: A pictorial representation of the ﬁrst inversion relation in (13).
The partition function (22) possesses remarkable invarian ce properties [37–39]. It remains
unchanged by continuously deforming the lines of L (with their boundary positions kept ﬁxed)
as long as the graph L remains directed. In particular, no closed directed path ar e allowed to
appear1. It is easy to see that all such transformations reduce to a co mbination of the moves
1Actually, these restrictions can be removed if one properly deﬁnes “reﬂected” rapidities for downward going
lines (see Sect.3 of [38]), but we will not elaborate this poi nt here here.
7
shown in Fig. 5, Fig. 6 and Fig. 7. The special role of the star- triangle (12) and inversion
/EΘual
b
a
c a/Equal b
p q
p q
Figure 6: A pictorial representation of the second inversion relation in (13).
p
q
c Σ
b
a
p
q
c
b
a
/EΘual
Figure 7: A pictorial representation of the star-triangle relation (12).
(13) relations is that they guarantee the invariance of the p artition function under these moves.
Given that the graphs L and G can undergo rather drastic changes, the above “ Z-invariance”
statement is rather non-trivial.
The partition function (22) depends on the exterior spins an d the rapidity variables
p1,p 2,...,p L. Of course, it also depends on the graph L, but only on a relative ordering
(permutation) of the rapidity lines at the boundaries and no t on their arrangement inside the
graph. Naturally, this graph can be identiﬁed with an elemen t of the braid group. Then the
partition function Z can be regarded as the corresponding representation matrix , acting on the
continuous boundary spins. There are several celebrated ap pearances of the braid group in the
theory of integrable systems, particularly, in connection with the Jones polynomials [39] and
the Tsuchiya-Kanie monodromy representations in conforma l ﬁeld theory [40]. In Sect. 5 we
will show that the rapidity graph L also describes combinatorial properties of integrable cir cle
patterns.
The integral (22) is well deﬁned in the physical regime, when all the rapidity diﬀerences θ(i,j)
lie in the interval 0 < θ(i,j) < π. It rapidly converges due to the fast exponential decay (11) of
the edge weights. For other values of θ(i,j) the partition function (22) is deﬁned with an analytic
continuation from the physical regime. In what follows we wi ll restrict ourselves to the physical
regime only (in this case the graph L cannot contain more than one intersection for the same
pair of lines).
Let the graph G has a very large number of edges N . We assume that the number of its
exterior sites scales as
√
N and that the boundary spins are kept ﬁnite. Following [37] on e can
8
show that the leading asymptotics of the partition function (22) at large N has the form
logZ = −
∑
(ij)∈E(G)
fedge(θ(ij)) +O(
√
N ) (23)
where the function fedge(θ) does not depend on speciﬁc details of the lattice. It will be the
same as for the regular square lattice. This result holds for anyZ-invariant system with positive
Boltzmann weights for a large graph L in a general position. Then, it follows from (18), that
in the Faddeev-Volkov model with our normalization of the weights (6) the edge free energy
vanishes identically,
fFV
edge(θ) ≡ 0. (24)
Consider some additional combinatorial and geometric stru ctures associated with the graph
L. First, if the unshaded faces in the above deﬁnition of G are replaced by the shaded ones,
one obtains another graph G∗, which is dual to G. Each site of G∗ corresponds to a face of G
and vice versa. Obviously, both graphs G and G∗ have the same medial graph L. Assign the
diﬀerence variables θe∗ to the edges of G∗ by the same rule (21). Note that there is one-to-one
correspondence between the edges of G∗ and G. Moreover, if e ∈ E(G) is of the ﬁrst type then
the corresponding edge e∗ ∈ E(G∗) is of the second (and vice versa). In other words for the
corresponding edges θe +θe∗ = π. Let star(i) denote the set edges meeting at the site i. One
can show that for any interior site of G
∑
(ij)∈star(i)
θ(ij) = 2π, i ∈Vint(G) . (25)
The similar sum rule holds for the dual graph G∗,
∑
(kl)∈star(k)
θ(kl) = 2π, k ∈Vint(G∗) (26)
There is a dual statistical mechanics model with spins σ∗
i attached to the sites i ∈ V (G∗).
Its partition function is deﬁned as
Z ∗ =
∫ ∏
(i,j)∈E(G∗ )
Wθ∗
(i,j)
(σ∗
i −σ∗
j )
∏
i∈Vint(G∗ )
dσ∗
i , (27)
where the spins at the exterior sites of G∗ are ﬁxed. Evidently, it possesses exactly the same
invariance properties under the deformations of L, as the partition function (22). Using the
standard arguments [41] based on the duality transformatio n (14) one can relate (27) with (22).
Consider yet another graph L∗, dual to L. The set of sites of L∗ consists of those of G and G∗.
They are shown in Fig. 8 by white and black dots, respectively . The edges of L∗ always connect
one white and one black site. The faces of L∗ corresponds to the vertices of L. Since the latter
are of the degree four, all faces of L∗ are quadrilateral. The edges of G and G∗ are diagonals
of these quadrilateral (see Fig. 9). Remarkably, the graph L∗ admits a rhombic embedding into
the plane. In other words this graph can be drawn so that all it s edges are line segments of the
same length and, hence, all its faces are rhombi, as shown in F ig. 8. The corresponding theorem
has been recently proven in [42]. It states that such embeddi ng exists if and only if (a) no two
lines of L cross more than once 2 and (b) no line of L crosses itself or periodic. Note, that in the
physical regime these conditions are obviously satisﬁed.
2The lines of L are called “train tracks” (!) in [42].
9
p1 p2 p3 p4 p5 p6
p6 p5 p2 p3 p4 p1
Figure 8: A rhombic embedding of the graph L∗
Assume the edges of the quadrilaterals to be of the unit lengt h and consider them as vectors
in the complex plane. To precisely specify a rhombic embeddi ng one needs to provide angles
between these vectors. A rapidity line always crosses oppos ite (equal) edges of a rhombus.
Therefore, all edges crossed by same rapidity line p are equal to each other. They are determined
by one vector ζp, |ζp| = 1. Thus, if the original rapidity graph L has L lines, there will be only
L diﬀerent edge vectors. Choose them as ζpk =e−ipk , where p1,p 2,...,p L are the corresponding
rapidity variables. Each face of L∗ is crossed by exactly two rapidity lines pk and pℓ. To this
Θ Θ/Stare/MinuΣ/Imagi p
e/MinuΣ/Imagi q
p q
Θ Θ/Star
p q
Figure 9: Two types of rhombi.
face associate a rhombus with the edges ζpk and ζpℓ, as shown in Fig. 9. Its diagonals are edges
of G and G∗. The rhombus angles are precisely the “diﬀerence variables” θe and θ∗
e∗ assigned to
these edges (this is true for both types of rhombi shown in Fig . 9). Glue two rhombi together if
they are adjacent. In the physical regime all their angles wi ll be in the range from 0 to π. So
the rhombi will have a positive area and, thus, will not overl ap. The sum rules (25) and (26)
10
guarantee that the resulting surface is ﬂat with no cusps at t he sites of L∗.
