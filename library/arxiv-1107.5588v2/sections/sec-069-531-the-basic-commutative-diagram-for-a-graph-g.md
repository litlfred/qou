---
doc_id: arxiv-1107.5588v2
doc_title: "Dimers and cluster integrable systems"
section_id: sec-069-531-the-basic-commutative-diagram-for-a-graph-g
section_title: "The basic commutative diagram for a graph G"
section_number: 5.3.1
pages: 55-58
source_pdf: arxiv-1107.5588v2.pdf
source_sha256: 7117944a18d0e833
toc_source: outline
doc_brief: "Dimers and cluster integrable systems — We show that the dimer model on a bipartite graph Γ on a torus gi ves rise to a quantum integrable system of special type, which we call a cluster integrable"
---
5.3.1 The basic commutative diagram for a graph G
Given a graph G on a torus, let us deﬁne four split algebraic tori (that is, varieties ( C∗)k
for some k)A′
G, B′
G,R′
G,X ′
G, ﬁtting into a commutative diagram
A′
G
j
←֓B′
G
p↓ ւs ↓q
X ′
G
i
←֓R′
G
(53)
The tori A′
G, B′
G, R′
G, X ′
G are deﬁned as the tori with the following canonical coor-
dinates:
• A′
G: coordinates {Af} at the faces f of the graph Γ G.
• B′
G: coordinates {Bb} at the black vertices b of the graph Γ G.
55
• R′
G: coordinates {Cw} at the white vertices w of Γ G, deﬁned up to a scalar.
• X′
G: coordinates {Xf} at the faces f of Γ G, whose product is 1.
The Cw-coordinates are nothing else but the conductances assigned to t he edges of
the graph G, which are identiﬁed with the white vertices of Γ G.
We deﬁne the maps between these tori by their action on the coord inates. Below ∼
means an incidence relation. So b∼f means that a black vertex b is incident to a face f ,
etc.
First, the map p is the standard map [FG03b]
p∗Xf :=
∏
g
A
εf g
g , (54)
where the product is over faces g of Γ G, and εfg is the bilinear form on the faces deﬁned
in Section 2.
Next,
j∗Af :=
∏
b∼f
Bb =BbBb′. (55)
Here b,b ′ are the two black vertices of the face f of the graph Γ G.
f
b b
b2
3
4
b1
Figure 26: The map s∗Xf .
Then, we set
s∗Xf := Bb1Bb3
Bb2Bb4
. (56)
Here (b1,b 2,b 3,b 4) are the four black vertices which lie outside of the face and incident to
the two white vertices of the face, as shown on Figure 26.
Next,
i∗Xf := Cw
Cw′
. (57)
Herew,w′ are the two white vertices of the face f , andw,b,w ′ go counterclockwise around
the face, and the black vertex b is a vertex of f , Figure 27.
56
b
w
b
w
1
2
Figure 27: The map i∗Xf :=Cw/Cw′.
Finally,
q∗Cw := Bc1Bc3
Bc2Bc4
. (58)
where c1,c 2,c 3,c 4 are the four black vertices incident to the white vertex w as shown on
the Figure 28.
c1
c2
c3
c4
Figure 28: The map q∗Cw.
Deﬁne [FG03a] a 2-form on the space A′
G by
Ω A :=
∑
f,g
εfgd logAf∧d logAg.
Proposition 5.10. i) The diagram (53) is commutative.
ii) The map j is an embedding. Its image is isotropic for the 2-form Ω A.
iii) The subvariety i(R′
G) is deﬁned by monomial equations. It is Lagrangian.
iv) The subvariety s(B′
G) is Lagrangian in the symplectic variety
U ′
G :=p(A′
G)⊂X ′
G.
Proof. i) One checks this by looking at the Figure 26, 27, 28.
ii) Follows easily from the deﬁnitions.
iii) The subvariety i(R′
G)⊂X ′
G is given by monomial equations
∏
f : ∑ ∂f =α−β
Xf = 1. (59)
57
Here equations are assigned to pairs of loops α,β onG which are homologous on the torus.
The product is over a set of faces f of Γ G whose total boundary is α−β. In particular,
taking the empty loop β, we get equations
∏
f ∼b
Xf = 1 for each black vertex b of the graph Γ G. (60)
Indeed, it is easy to see that i∗(59) = 1. Recall that EG is the number of the edges of G.
It is also the number of the black as well as the white vertices of Γ G. One has
dim i(R′
G) = EG− 1.
Indeed, there are EG independent equations: EG− 2 are given by (60), and two more by
β’s generatingH1(T, Z). Since dim R′
G =EG− 1, we proved the ﬁrst claim. The second
is similar to the proof of Theorem 5.8.
iv) It is similar to the proof of Theorem 5.8.
c1
c2
c3
C1
C2
C3
B1
B2
B3B0
B4
B5
B6
B1
B2
B3B7
B4
B5
B6
Figure 29: Transformation law for B’s under a Y-∆-move.
