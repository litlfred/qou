---
doc_id: arxiv-1107.5588v2
doc_title: "Dimers and cluster integrable systems"
section_id: sec-053-42-spider-moves-and-partition-functions
section_title: "Spider moves and partition functions"
section_number: 4.2
pages: 42-45
source_pdf: arxiv-1107.5588v2.pdf
source_sha256: 7117944a18d0e833
toc_source: outline
doc_brief: "Dimers and cluster integrable systems — We show that the dimer model on a bipartite graph Γ on a torus gi ves rise to a quantum integrable system of special type, which we call a cluster integrable"
---
We have seen that elementary transformations Γ → Γ ′ give rise to rational maps between
the moduli spaces LΓ → LΓ ′. In this Section we show that they do not change the
partition functions for the dimer models related to the graphs Γ and Γ ′. Moreover, we
show that the rational maps are characterised by the condition th at they preserve the
partition functions.
Theorem 4.7. Given a spider move, there is a unique rational transformati on of the face
weights preserving the modiﬁed partition function Pα. This transformation is a cluster
Poisson transformation, see Figure 21:
W ′ = W −1,
W ′
i = Wi(1 +W ), i = 1, 3, (39)
W ′
j = Wj(1 +W −1)−1, j = 2, 4.
It preserves the product of the face weights.
W1
W2
W
W4
W3
W1
'
W2
'
W'
W4
'
W3
'
Figure 21: A spider move and a mutation of the face weights.
Proof. Let us show ﬁrst that formula (39) is a cluster Poisson transforma tion. Precisely:
Lemma 4.8. Formula (39) describes the cluster Poisson mutation center ed at γF , where
F is the center of the spider move.
42
Proof. Let us compare formula (39) with the formula for the cluster trans formation at γF .
For this purpose, let us write the action of the mutation at the vect orek on the functions
Xe′
i in terms of the original functions Xei:
µ∗
ek :Xe′
i↦−→
{ X −1
k if i =k,
Xi(1 +X −sgn(ei,ek)
k )−(ei,ek) if i⁄=k. (40)
Evidently, thanks to (32), formula (39) is a specilaization of the gen eral formula (40).
Proof of Theorem 4.7. We use the edge weights, where the notation are as on Figure
22. The equality of the modiﬁed partition functions reads as follows:
PΓ
Mα
= PΓ ′
M ′
α
(41)
where PΓ is the partition function of the dimer model on the bipartite graph Γ d eﬁned
using the edge weights, and
Mα :=
∏
edges E
weight(E)ϕ(E).
Here ϕ(E) = αr−αl is determined by the function α, see (19), (20), and Figure 15.
Observe that the maps α for the graphs Γ and Γ ′ are the same maps.
The face weights are calculated via the edge weights as follows, wher e W ∗
i are factors
common for both graphs Γ and Γ ′, and the edge weights are as on Figure 22:
W = dc
be, W 1 = b
aW ∗
1, W 2 = a
cW ∗
2 ,W 3 = e
fW ∗
3, W 4 = f
dW ∗
4.
W ′ = AC
BD, W ′
1 = F
AW ∗
1, W ′
2 = B
EW ∗
2 ,W ′
3 = E
CW ∗
3, W ′
4 = D
FW ∗
4.
a
b
c
d
e
f A
B C
D
E
F
1
2
4
3 1
2
4
3
Figure 22: A spider move and a mutation of the edge weights.
Let us number the external vertices on the graphs shown on Figur e 22 by 1 , 2, 3, 4.
We present the graphs as unions of the inside and outside graphs, where the inside graphs
43
are the ones shown on Fig 22. Given a pair of vertices i,j ∈{ 1, 2, 3, 4}, consider all
perfect matchings where the vertices i and j are matched to the outside vertices. Their
contribution to the partition function is the product of the total w eight of the perfect
matchings for the outside graph by the weight pij of the perfect matchings for the inside
graph. Similarly p′
ij for Γ ′. One should have
pij =Cp ′
ij, (42)
i.e. the points in CP5 with the coordinates ( p12 : p13 : ... : p34) and ( p′
12 : p′
13 : ... : p′
34)
coincide. One has
p12 =bf, p 13 =be +dc, p 14 =cf, p 23 =ad, p 24 =af, p 34 =ae. (43)
p′
12 =CF, p ′
13 =EF, p ′
14 =DE, p ′
23 =BF, p ′
24 =AC +BD, p ′
34 =AE. (44)
For example, there are exactly two matchings of the inside graph wh ich do not use the
vertices 1, 3, and their total weight is p13 =be +dc.
Then for every pair ( ij) and (kl) there is a condition
pij
pkl
= p′
ij
p′
kl
.
Let us investigate its consequences. We deduce that W ′ =W −1 by looking at
p13p24
p12p34
= (be +dc)af
(bf )(ae) = 1 + dc
be = 1 + W ;
p′
13p′
24
p′
12p′
34
= (EF )(AC +BD)
(CF )(AE) = 1 + (W ′)−1.
The condition p12
p24
= p′
12
p′
24
leads to the following:
p12
p24
= b
a, p′
12
p′
24
= F
A
AC
AC +BD => W ′
1 =W1(1 +W ).
The rest of the relations (39), see Figure 21 are obtained by looking at p23
p24
, p34
p24
, and p14
p24
.
Conversely, transformation formulas (39) imply that the vectors (pij) and ( p′
ij) in CP5
coincide.
Furthermore, we claim that (42) implies (41). The subtlety is that th e modiﬁed
partition function involves the function α. Let us set, see the right picture on Figure 18,
q1 =p3−p1,q 2 =p2−p3,q 3 =p4−p2,q 4 =p1−p4.
Then the denominators in (41) for the inner graphs are
M in
α =ap1−p2bp2−p3cp3−p1dp4−p2ep1−p4fp2−p1 = (cf )q1(bf )q2(ad)q3(ae)q4,
M ′in
α =Ap1−p4Bp4−p2Cp2−p3Dp3−p1Ep3−p4Fp4−p3 = (DE)q1(CF )q2(BF )q3(AE)q4.
Therefore, using (42), M in
α = Cq1+q2+q3+q4M ′in
α = CM ′in
α since q1 +q2 +q3 +q4 = 1. So,
using (42) again, we get (41).
44
Figure 23: Shrinking a 2-valent vertex.
There is another transformation, see Figure 23, which obviously do es not change the
face weights and the Poisson structure. Its inverse involves splitt ing of a high valency
vertices by adding valency two vertices.
