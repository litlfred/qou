---
doc_id: arxiv-2007.08280v4
doc_title: "EXPONENTIAL PERIODS AND O-MINIMALITY"
section_id: sec-033-84-converse-direction
section_title: "Converse direction"
section_number: 8.4
pages: 50-52
source_pdf: 2007.08280v4.pdf
source_sha256: c482d3abac6921cb
toc_source: outline
---
tial periods as naive exponential periods. This means that w e start with a
marked curve (C,Y ), a regular function f∈O (Y ) and cohomology classes
γ∈ H rd
1 (C,Y,f ) and ω∈ H 1
dR(C,Y,f ). We want to show that the period
pairing⟨ω,γ⟩ is a naive exponential period. Let us sketch the ingredients of
the proof:
(i) The ﬁrst step is the observation that rapid decay homologyH rd
1 (C,Y,f )
is computed via the ordinary homology of the space B◦(C,f ).
(ii) We then note thatB◦(C,f ) is homotopic to a certain subsetB♯(C,f ).
We will give an ad hoc deﬁnition of this subset here; for the ge neral
deﬁnition see Deﬁnition 10.3.
EXPONENTIAL PERIODS AND O-MINIMALITY 51
This step is crucial, because in the next step it will allow us to
obtain semi-algebraic sets G whose image is contained in a suitable
strip: f(G)⊂Sr,s. See also Remark 8.2.
(iii) Finally, we use semi-algebraic triangulation results and the delicate
Proposition 7.7 to realise γ as a linear combination of homology
classes of semi-algebraic sets. This will allow us to realis e⟨ω,γ⟩
as a naive exponential period.
Proposition 8.4 (Special case of Proposition 10.1) . Let C ⊂ An be a
smooth aﬃne curve over k, f∈O (C), and Y ⊂ C a proper closed subva-
riety. Then every cohomological exponential period of (C,Y,f, 1) is a naive
exponential period.
Proof. By deﬁnition,f∈k[C]. We also writef for a polynomial ink[z1,...,z n]
representing it. AsC is aﬃne, the twisted de Rham cohomologyH 1
dR(C,Y,f )
is a quotient of Ω 1(C)⊕ ⨁
y∈Y k, hence every element is represented by a
tuple (ω,ay). As in Example 6.14, the ay contribute ∑
σY aY ∈k to the co-
homological exponential period. This is a naive exponentia l period. Hence
it suﬃces to consider the case ay = 0 for all y∈ Y from now on. We also
write ω for the element of Ω 1(An) representing ω∈ Ω1(C).
Step 1. Let ¯C be a smooth compactiﬁcation of C and let Z = ¯C /integerdivideC be
the points at inﬁnity. By Proposition 6.4 and Remark 6.5
H rd
1 (C,Y,f ) =H1(B◦(C,f ),Y an∪∂B ◦(C,f ); Q).
We decompose Z =Zf∪Z∞ such that f is regular at the points of Zf and
has a pole at the points of Z∞. Let dz≥ 1 be the multiplicity of ¯f atz∈Z.
The oriented real blow-up of ¯C inZ replaces each point z∈Z an by a circle
Sz. It is compact. The boundary is a disjoint union of circles. T he map
˜f : B(C)→ ˜P1 maps these circles either to C (the case z∈ Zf) or to the
circle at inﬁnity (the case z∈Z∞). In the latter case, the map on the circle
is a dz to 1 cover.
By deﬁnition the subset B◦(C,f ) is the union of the preimage of C an and
those points P in the circles Sz above z∈ Z an
∞ that are in the preimage of
the half circle {w∞|ℜ (w) > 0}. Hence the boundary of B◦(C,f ) consists
of dz many circle segments for every z∈Z an
∞ .
Step 2. Now consider the smaller subsetB♯(C,f ) deﬁned as the union of
the preimage ofC an and the pointsP in the circlesSz abovez∈Z an
∞ that are
in the preimage of 1∞. Hence the boundary ∂B♯(C,f ) of B♯(C,f ) consists
ofdz many disjoint points for everyz∈Z an
∞ . In particular the boundaries of
B◦(C,f ) andB♯(C,f ) are homotopy equivalent. BothB◦(C,f ) andB♯(C,f )
are homotopy equivalent to C an. Thus
H rd
1 (C,Y,f ) =H1(B♯(C,f ),Y an∪∂B♯(C,f ); Q).
Note that B♯(C,f ) is not a manifold with corners, hence we are not able
to interpret the right hand side in the sense of C 1-homology as deﬁned in
Section 1.5. However, it is a topological space so ordinary singular homology
is perfectly well-deﬁned and this is how we interpret the rig ht-hand side.
Step 3. The space B◦(C,f ) is a k0-semi-algebraic C ∞-manifold with
boundary. The subset B♯(C,f ) is k0-semi-algebraic. By Proposition 7.6,
B◦(C,f ) has a k0-semi-algebraic triangulation compatible with B♯(C,f ),Y
52 JOHAN COMMELIN, PHILIPP HABEGGER, AND ANNETTE HUBER
and ∂B♯(C,f ) that is globally of class C 1. In particular, the points in
Y an∪∂B♯(C,f ) are vertices. By Proposition 7.7, the closed core of its
barycentric subdivision is a strong deformation retract of B♯(C,f ). We
denote the closed core by A. It contains all vertices of the triangulation, in
particular Y an∪∂B♯(C,f )⊂A. Hence
H1(B♯(C,f ),Y an∪∂B♯(C,f ); Q) =H1(A,Y an∪∂B♯(C,f ); Q).
The subcomplex A is compact, hence simplicial and singular homology
of A agree. Therefore every homology class is represented by a li near com-
bination of closed semi-algebraic 1-simplices in A. The triangulation is C 1,
hence the closed 1-simplices in the triangulation of C an deﬁne elements of
S1(C,f ). In all, each homology class in H rd
1 (C,Y ; Q) is represented by a lin-
ear combination of C 1-paths in B♯(C,f ) (in fact even in A) with boundary
in Y an∪∂B♯(C,f ). The period integral is deﬁned by integrating e −fω on
these paths, see Deﬁnition 6.12 and Lemma 6.13.
Letγ : [0, 1]→A be one these C 1-paths. We put G =γ([0, 1])∩C an. We
need to check that it satisﬁes the conditions needed for naiv e exponential
periods. The subset G isk0-semi-algebraic. The closure ¯G =γ([0, 1]) diﬀers
from G by at most two points, the endpoints. The image ˜f( ¯G) in ˜P1 is
compact and contained in B♯(C,f ), hence f(G) is contained in a suitable
strip Sr,s for r∈ R,s > 0. The map ˜f : ¯G→ ˜P1 is proper because ¯G is
compact. By deﬁnition, the preimage ˜f −1(1∞) does not contain any points
of G. Hence f : G→ C is also proper. We conclude that
∫
G e−fω is a naive
exponential period.
Our cohomological period was a linear combination of such. By Lemma 5.6
a linear combination of naive exponential periods is a naive exponential pe-
riod. □
