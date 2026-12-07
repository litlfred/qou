---
doc_id: arxiv-1601.08181v3
doc_title: "LOCAL MIRROR SYMMETRY AND THE SUNSET FEYNMAN INTEGRAL"
section_id: sec-008-4-approach-via-motives
section_title: "Approach via Motives"
section_number: 4
pages: 20-25
source_pdf: arxiv-1601.08181v3.pdf
source_sha256: 85aaa63b54897a5c
toc_source: outline
doc_brief: "LOCAL MIRROR SYMMETRY AND THE SUNSET FEYNMAN INTEGRAL — — We study the sunset Feynman integral deﬁned as the scalar two-point self-energy at two-loop order in a two dimensional space-time."
---
The purpose of this section is to prove formula (3.79) for the sunset Feynman integral
in two dimensions with arbitrary masses. This is a beautiful illustration how the theory
of motives can yield information about Feynman integrals. With an eye toward future
applications, we will permit ourselves to say a bit more than what is strictly necessary
for the sunset case.
We ﬁx masses and external momenta and just writeE for the resulting elliptic
curve, which is an element in the family (3.5). We haveE ↪→ P2 with homogeneous
coordinates X,Y,Z , and E meets the coordinate triangle XYZ = 0 in a set S of
6 points, S :={P1,P 2,P 3,Q 1,Q 2,Q 3}. Let E0 := E−S. Following [BV, §6], let
ρ :P→ P2 be the blowup of the vertices of the coordinate triangle, and leth⊂P be
the resulting hexagon. We can liftE ↪→P and write h0 = h−E∩ h.
Let σ⊂ P2(R) be the positive real simplex which is the chain of integration for the
Feynman integral. for general values of external momenta,σ will not meetE, and we
can lift to~σ⊂P−E. We have∂~σ⊂ h0, so
~σ∈H2(P−E, h0; Q) =H2(P−E, h0; Q)∨. (4.1)
The formΩ⊖, (3.3), represents a class inF 2H2(P−E, h0; C), and the Feynman integral
I⊖ =⟨Ω⊖,~σ⟩. (4.2)
The idea is to interpretI⊖ as a quantity intrinsic to the Hodge structureH2(P−
E, h0; Q) together with the choice ofΩ⊖. That way, whenever we see the Hodge struc-
ture (and we will see it in two other guises below) we can be sure that the sunset
Feynman integralI⊖ is involved.
To begin, we can invoke [BKV], lemma 6.1.4 to get
H2(P−E, h0; Q) =H2(P−E, h0; Q)∨∼=H2(G2
m,E 0; Q(2)). (4.3)
Here we identify
G2
m = P2−{XYZ = 0} =P− h. (4.4)
We consider the long-exact sequence of Hodge structures
H1(G2
m, Q(2))
α
− →H1(E0, Q(2))→H2(G2
m,E 0; Q(2)) (4.5)
→H2(G2
m, Q(2))→ 0.
The image ofα above is spanned by the logarithmic classes
d log(X/Z),d log(Y/Z).
We can avoid these by replacingG2
m by the relative space(Gm,{1})2. One has
Hi((Gm,{1})n, Q) =
{
0 i⁄=n
Q(−n) i =n (4.6)
21
We now build a diagram
0− →H1(E0, Q(2)) − →H2((Gm,{1})2,E 0; Q(2))− →Q(0)− →0↓
↓a
‖‖‖
0− →H1(E0, Q(2))/Im(α)− →H2(G2
m,E 0; Q(2)) − →Q(0)− →0
(4.7)
where the bottom line comes from truncating (4.5).
We are interested in the extensions of Hodge structures associated to these sequences.
Since the sequence on the bottom comes by pushout, it
will suﬃce to consider the top line. We consider splittings sQ ∈
H2((Gm,{1})2,E 0; Q(2)) and sF∈ F 0H2((Gm,{1})2,E 0; C(2)) lifting 1∈ Q(0). The
obstruction to splitting the sequence of Hodge structures (4.7) is
sQ−sF∈H1(E0, C(2))/H1(E0, Q(2)) (4.8)
We can choosesQ so its image inH2(G2
m,E 0; Q(2)) coincides with~σ under the identiﬁ-
cation (4.3). Indeed, the boundary∂~σ = 1∈H1(h0)∼= Q(0). Also, in (4.7) the dual to
the map labeleda induces an isomorphism onF 2. (This is becauseIm(α)∨ = Q(−1)2
and F 2C(−1) = (0).) In particular,Ω⊖ lifts canonically to an element
Ω∈F 2H2((Gm,{1})2,E 0; C(2))∨.
Note that this element is orthogonal toF−1H2((Gm,{1})2,E 0; C(2)) so in particular
it killssF∈F 0⊂F−1. We conclude
I⊖ =⟨Ω⊖,~σ⟩ =⟨Ω,s Q−sF⟩. (4.9)
Our objective now is to reinterpretI⊖ in terms of elliptic dilogarithms. Let□ :=
P1−{ 1} and write∂□ ={0,∞}. Poincaré duality yields an identiﬁcation
H∗((□,∂□)n)∼=H2n−∗((Gm, 1)n)(n)∨∼=
{
Z(0) ∗ =n
0 else. (4.10)
Let Γ0⊂E0× G2
m be the graph of the embeddingE0 ↪→ G2
m. Note thatΓ0 is actually
closed inE0× (P1)2 and we may intersect to get a closed codimension2 cycle which
we also callΓ0 onX× (P1−{ 1})2. This cycle doesn’t meet the loci where coordinates
∈{ 0,∞}. The Gysin sequence yields
0− →H3(E0× (□,∂□)2)(2)− →H3(E0× (□,∂□)2− Γ0)(2)− →Z(0)− →0
‖‖‖
H1(E0)(2)
(4.11)
Lemma 4.1. — The sequence(4.11) and the top row of(4.7) agree as extensions of
Hodge structure.
22 SPENCER BLOCH, MATT KERR & PIERRE V ANHOVE
Proof. — Note that we can generalize the top row of (4.7) to an extension
0→Hn−1(X)(n)→Hn((Gm,{1})n,X )(n)→ Q(0)→ 0 (4.12)
for any f : X → Gn
m. (To avoid technicalities, we assume in the sequel thatX is
smooth). We will construct a commutative diagram
0− → Hn−1(X)(n) − →Hn((Gm,{1})n,X )(n) − →Q(0)− →0
↓∼=
↓
‖‖‖
0− →H2n−1(X× (□,∂□)n)(n)− →H2n−1(X× (□,∂□)n− Γf)(n)− →Z(0) − →0
(4.13)
We consider the universal case X = Gn
m, f = id. Let Ξ ⊂ Gn
m×□n be the
corresponding graph. NoteΞ∼= (Gm−{1})n. We want to understandH∗((Gm,{1})n×
(□,∂□)n− Ξ). Consider the projection
p : (Gm,{1})n× (□,∂□)n− Ξ→ Gn
m. (4.14)
The cohomology on the left is calculated by the sheafS which is the constant sheaf
with ﬁbreQ on (Gm−{1})n×(□−∂□)n extended by0 to Gn
m×□n and then restricted
to the complement ofΞ. Forz = (z1,...,z n)∈ Gn
m we have
S|p−1(z) =
{
Q□n−{z} no zi = 1
(0) some zi = 1 (4.15)
The cohomology along the ﬁbres ofp is thus
H∗(S|p−1(z)) =



(0) ∗⁄ =n, 2n− 1; or somezi = 1
Z(0) ∗ =n; no zi = 1
Z(−n) ∗ = 2n− 1; no zi = 1.
(4.16)
Using again that H∗((Gm,{1})n) = (0) for∗ ⁄= n, we conclude that in the Leray
spectral sequence associated top, (4.14), one has
Eab
2 ⇒Ha+b((Gm,{1})n× (□,∂□)n− Ξ) (4.17)
and Eab
2 = (0) unless a =n and b =n, 2n− 1. In particular,
H2n−1((Gm,{1})n× (□,∂□)n− Ξ) = (0).
The Gysin sequence yields
0→H0(Ξ)(−n)
gysin
−−−→H2n((Gm,{1})n× (□,∂□)n) (4.18)
restrict
−−−−→H2n((Gm,{1})n× (□,∂□)n− Ξ).
Both domain and target of the map labeled gysin are Q(−n). Since this map is
injective, it is an isomorphism, so the map labeledrestrict is zero.
23
We now have a diagram (to shorten we writeB = (□,∂□)n)
0− →H2n−1(X×B) − →H2n(((Gm,{1})n,X )×B) − →H2n((Gm,{1})n×B)
↓ a
↓ 0
↓
0− →H2n−1(X×B− Γf)− →H2n(((Gm,{1})n,X )×B− Ξ)− →H2n((Gm,{1})n×B− Ξ).
(4.19)
As a consequence of the above calculations, the map on the lower left is injective and
the vertical map on the right is zero. It follows that the vertical map labeleda lifts to
˜a ﬁtting into a diagram
0− →H2n−1(X×B)− →H2n(((Gm,{1})n,X )×B) − →H2n((Gm,{1})n×B)− →0
‖‖‖ ˜a
↓ ∼=
↓
0− →H2n−1(X×B)− →H2n−1(X×B− Γf) residue−−−−→ Q(−n) − →0
(4.20)
After twisting byZ(n) we ﬁnd (4.20) coincides with (4.13), proving the lemma.
We can now computeI⊖ using (4.11). We have, again by lemma 6.1.4 in [BKV]
(writing S :=E−E0)
H3(E0× (□,∂□)2)(2)∨ =H3((E,S )× (Gm,{1})2)(1). (4.21)
We ﬁx coordinatesx,y on G2
m and a holomorphic 1-form de on E. The role of Ω in
(4.9) will be played by
η :=de∧dx/x∧dy/y∈F 2(H3((E,S )× (Gm,{1})2)(1)). (4.22)
LetS :=E−E0. A homological interpretation of the top row of (4.7) is rather tricky.
We need to deﬁne the groupH3((E,S )×(Gm,{1})2, Γ; Q) where Γ∼=E is the complete
curve. To justify this, let
Gm−{ 1}
𝓁
↪→ Gm
k
↪→ P1; E0 j
↪→E (4.23)
be the open immersions. Letf :E ↪→E× P1× P1 extend the graphE0 ↪→E0× G2
m.
The point is that the natural map overE0 extends to
f∗(j!QE0⊠k∗𝓁!QGm−{1}⊠k∗𝓁!QGm−{1})→ QE. (4.24)
This is because the points onE× P1× P1 where Γ meets ({0,∞}× P1)∪ (P1×{ 0,∞})
are contained inS×P1×P1 so the stalks of the sheafj!QE0⊠k∗𝓁!QGm−{1}⊠k∗𝓁!QGm−{1}
are zero.
We will integrateη over a relative homology3-chainC onE× P2. An argument (left
to the reader) similar to the above will show thatC represents a class inH3((E,S )×
(Gm,{1})2, Γ; Q) and that∂C = Γ. Deﬁne (cf. [KLM])
C :={(e, (1−v) +vx(e),y (e))| e∈E, 0≤v≤ 1} (4.25)
24 SPENCER BLOCH, MATT KERR & PIERRE V ANHOVE
Cut E and C along the locusTy :={e| y(e)≤ 0}. On the cut chain we can write
dy(e)/y(e) =d(logy(e)) and apply Stokes theorem. (More precisely,Ty is an inﬁnitely
thin strip with two sides. The value oflogy diﬀers by2πi at corresponding points on
the two sides ofTy, so we ﬁndˆ
C
η = 2πi
ˆ
γ
log(x)de (4.26)
where γ is a 1-chain with∂γ = (y), the divisor ofy = Y/Z on E. Using (4.9) and
lemma 4.1, we deduce
Proposition 4.2. — The sunset Feynman integral
I⊖ =κ
ˆ
γ
log(x)·η (4.27)
whereκη = Ω under the identiﬁcation
F 3H3((E,S )× (Gm,{1})2, C) =F 2H3(E× (Gm,{1})2, C(1)). (4.28)
Remark 4.3. — Note that the2-chain~σ (4.1) deﬁnes (after reinterpretation in terms
of cohomology as explained above) a splitting of the bottom row of (4.7). This chain
does not lift to yield a splitting of the top row. This is because the chainσ meets
the linesX = Z and Y = Z in P2 and so does not represent a class inH2(P2−E−
{X = Z}−{ Y = Z}). The eﬀect of this is to introduce some elementary log terms
corresponding to periods ofd(X/Z)/(X/Z) in (3.69).
Consider one last time the top sequence from (4.7). WritingM for the middle group
in this sequence, we see that the weight-graded pieces are
WiMQ =



H1(E, Q(2)) i =−3⨁
5 Q(1) i =−2
Q(0) i = 0.
(4.29)
M should be viewed as a representation of a sort of generalized graded Lie algebra
with graded pieces the above pure Hodge structures (or pure motives). The Feynman
integral is a period associated to the lower lefthand corner of the representation matrix.
In trying to generalize to more complicated Feynman diagrams, two problems arise.
Firstly, the pieces one sees combinatorially by shrinking edges on the graph have Hodge
structureswhicharethemselvesmixedratherthanpure. Andsecondly, itisnotpossible
ingeneraltomaketheintersectionbetweenthepolarlocus X andthesimplexatinﬁnity
transverse by simply blowing up faces of the simplex. Presumably, therefore, the analog
of the duality used above
H2(P−E, h0)∨∼=H2(G2
m,E 0)(2) (4.30)
is not valid in general, which means that the link between the Feynman integral and
polylogarithms is more tenuous.
25
Remark 4.4. — In section 7, formula (4.27) is rederived in terms of regulator cur-
rents, as a byproduct of theK-theoretic approach to the inhomogeneous Picard-Fuchs
equation. The relationship between these currents andC (in (4.25)) is explained in
[KLM].
PART III
