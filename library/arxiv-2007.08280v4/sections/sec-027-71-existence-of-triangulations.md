---
doc_id: arxiv-2007.08280v4
doc_title: "EXPONENTIAL PERIODS AND O-MINIMALITY"
section_id: sec-027-71-existence-of-triangulations
section_title: "Existence of triangulations"
section_number: 7.1
pages: 44-46
source_pdf: 2007.08280v4.pdf
source_sha256: c482d3abac6921cb
toc_source: outline
---
manifolds with corners, see Deﬁnition 3.1.
Lemma 7.5. LetX be a compactd-dimensional ˜k-semi-algebraicC 1-manifold
with corners. Then there exist ˜k-semi-algebraic maps
g1,...,g m :X→ Rd
of class C 1 with the following property: Let Y be another ˜k-semi-algebraic
C 1-manifold with corners and h : Y → X a continuous ˜k-semi-algebraic
map. Then h is C 1 if and only if all gj◦h areC 1.
Proof. Pick an atlas (φi :Ui→Vi|i = 1,...,N ) of X. We claim that there
are ˜k-semi-algebraic functions of class C 1
f1,...,f m :X→ [0, 1]
such that for every j there is an i(j) such that
• the support of fj is contained in Ui(j),
• there is an open subset Wj⊂Ui(j) on which fj is identically 1,
and, moreover, the Wj are a cover of X.
For eachP∈X we ﬁx a chartUi containingP . Each Vi is an open subset
of some Rni× Rmi
≥0. There is an open ball B in Rni+mi centered at φi(P ) of
radiusr> 0 such thatφi(P )∈B∩(Rni×Rmi
≥0)⊂Vi. Let f ′
P : Rni+mi→ [0, 1]
be a ˜k-semi algebraic C 1-function that is identically 1 on the open ball of
radius r/2 centered at φi(P ) and with support contained completely in B.
We denote by WP the preimage in Ui of the said ball of radius r/2 and by
fP the composition f ′
P◦φi extended by zero on X /integerdivideUi. As X is compact,
EXPONENTIAL PERIODS AND O-MINIMALITY 45
there are ﬁnitely many P1,...,P m such that WP1∪···∪ WPm = X. The
claim follows with Wj =WPj and fj =fPj.
Now let
gj =fjφi(j) :X→ Rd
be the product and consider h :Y→X as in the statement. If h isC 1, then
so are all compositions gj◦h. Conversely, assume that all gj◦h are C 1. As
W1,...,W m cover X, it suﬃces to check the claim after restricting to the
preimage of some Wj. By deﬁnition, a map is C 1 if its composition with all
φi(j) is. This is the case because gj = fjφi(j) = φi(j) on Wj and gj◦h is
C 1. □
Proposition 7.6. Let X be a compact ˜k-semi-algebraic C 1-manifold with
corners, A1,...,A M semi-algebraic subsets of X. Then there is a ˜k-semi-
algebraic triangulation of X compatible with A1,...,A M that is globally of
class C 1.
Proof. By [Rob83, Theorem 1], there exists a ˜k-semi-algebraic set X ′⊂ Rn
and a ˜k-semi-algebraic homeomorphism ψ : X→ X ′. We stress that ψ is
not C 1 in general.
Now let g1,...,g m : X→ Rd be as in Lemma 7.5. We consider the graph
Γ ={(ψ(x),g 1(x),...,g m(x))|x∈X}⊂ Rn× (Rd)m.
We denote by π0 : Γ → X ′ the ﬁrst projection, and πj : Γ → Rd, for j =
1,...,m the other projections. Let ι = (ψ,g 1,...,g m): X → Γ be the
canonical map. It is a homeomorphism with inverse ψ−1◦π0.
Let Φ: |K| → Γ be a ˜k-semi-algebraic triangulation globally of class
C 1 and compatible with ι(A1),...,ι (AM). Such a triangulation exists by
Proposition 7.3. Let h:|K|→ X be the composition ψ−1◦π0◦ Φ. Hence
the diagram
X Γ
|K|
ι
ι−1=ψ−1◦π0
Φh
commutes. Clearly, h is a homeomorphism, as it is the composition of
two homeomorphisms. We claim that it is also C 1 (but not necessarily a
diﬀeomorphism). By Lemma 7.5 it suﬃces to check that the compo sitions
gj◦h are C 1. We have the equalities
gj◦h = (πj◦ι)◦ (ι−1◦ Φ) =πj◦ Φ,
and the latter is a composition of C 1 maps. So h is aC 1-triangulation of X.
It is compatible with each Aj. We are done. □
The existence of these triangulation is used to relate cohom ological expo-
nential periods to naive exponential periods. In the curve c ase this happens
in Step 3 of the proof of Proposition 8.4. In the general case i t is the input
for Proposition 10.9.
46 JOHAN COMMELIN, PHILIPP HABEGGER, AND ANNETTE HUBER
