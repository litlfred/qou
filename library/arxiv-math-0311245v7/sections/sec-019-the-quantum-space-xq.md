---
doc_id: arxiv-math-0311245v7
doc_title: "Cluster ensembles, quantization and the dilogarithm"
section_id: sec-019-the-quantum-space-xq
section_title: "The quantum space Xq"
section_number: null
pages: 34-37
source_pdf: arxiv-math-0311245v7.pdf
source_sha256: 0a82a34efa08d4cb
toc_source: outline
doc_brief: "Cluster ensembles, quantization and the dilogarithm — 36 sections: Front matter; Introduction and main definitions ; Positive schemes and positive spac"
---
According to Deﬁnition 1.4, a seed i includes a lattice Λ with a skew-symmetric bilinear form ( ∗, ∗),
and thus determines a quantum torus ∗-algebra TΛ , denoted Ti. Using the basis {ei} it is described by
generators and relations, see (49). Denote by Ti the non-commutative fraction ﬁeld of Ti.
The quantum mutation map µq
k is an isomorphism of skew ﬁelds
µq
k : Ti′ − →Ti.
The simplest way to deﬁne it employs the following fact: The a lgebras Ti for the seeds i related by
seed cluster transformations are canonically isomorphic, since each of them is identiﬁed with the algebra
TΛ ,
Deﬁnition 3.2 The mutation homomorphism µq
k : Ti′ − →Ti is the conjugation by Ψ qk(Xk), where
Xk =Xek is a basis element for the seed i:
µq
k := Ad Ψ qk (Xk), q k :=q1/dk.
In other words, the map µq
k is deﬁned as the unique map making the following diagram comm utative.
Here the vertical maps are the canonical isomorphisms.
Ti′
µq
k
− → Ti
∼↓ ↓∼
TΛ
AdΨ qk (Xk )
− → TΛ
Although Ψ qk(Xk) is not a rational function, we show in Lemma 3.4 that µq
k is a rational map.
Lemma 3.3 The map µq
k is a homomorphism of ∗-algebras.
Proof. The map µq
k is given by the conjugation. So is a homomorphism of algebras . It commutes
with the involution ∗ thanks to (53). Indeed, since ∗Xi =Xi, we have
∗
(
Ψ q(Xk)XiΨ q(Xk)−1
)
= Ψ q−1(Xk)−1XiΨ q−1(Xk)
(53)
= Ψ q(Xk)XiΨ q(Xk)−1.
Decomposition of quantum mutations. Although the algebras Ti′ and Ti are canonically isomor-
phic, they are equipped with diﬀerent sets of the generators – the cluster coordinates – {Xe′
i
} and {Xei}.
Let us write the mutation map in the cluster coordinates. The n we have
µq
k =µ♯
k ◦µ′
k, µ ♯
k := Ad Ψ qk (Xk) : Ti − →Ti,
where µ′
k is a map which tells how the coordinates related to the basis {e′
i} are related to the ones
related to the basis {ei}. It is given in the cluster coordinates as follows:
µ′
k : Ti′ − →Ti, X e′
i
↦− →Xe′
i
=Xei+[εik]+ek =q−bεik[εik]+XeiX [εik]+
ek . (55)
So although it is the identity map after the canonical identi ﬁcation of algebras Ti′ and Ti, it looks as
a non-trivial map when written in the cluster coordinates.
An explicit computation of the automorphism µ♯
k.
Lemma 3.4 The automorphism µ♯
k is given on the generators by the formulas
Xi ↦− →X♯
i :=



Xi(1 +qkXk)(1 +q3
kXk)... (1 +q2|εik|−1
k Xk) if εik ≤ 0,
Xi
(
(1 +q−1
k Xk)(1 +q−3
k Xk)... (1 +q1−2|εik|
k Xk)
)−1
if εik ≥ 0.
(56)
Proof. For any formal power series ϕ(x) the relation q−bεkiXkXi =q−bεikXiXk implies
ϕ(Xk)Xi =Xiϕ(q−2bεikXk). (57)
The diﬀerence equation (52) implies that the formula (56) ca n be rewritten as
X♯
i =Xi · Ψ qk(q−2εik
k Xk)Ψ qk(Xk)−1. (58)
Using (57) and q−2εik
k =q−2bεik, we get
Ψ qk(Xk)XiΨ qk(Xk)−1 =XiΨ qk(q−2bεikXk)Ψ qk (Xk)−1 (58)
= X♯
i.
The lemma is proved.
Let a ≥ 0 be an integer and
Ga(q;X) := Ψ q(q2aX)Ψ q(X)−1 =
{ ∏ a
i=1(1 +q2i−1X) a> 0
1 a = 0.
Let µk := i → i′ be a mutation. The following Lemma follows easily from Lemma 3.4.
Lemma 3.5 The quantum mutation homomorphism
µq
k : Ti′ − →Ti
is given in the cluster coordinates by the formula
µq
k :X ′
i ↦− →
{ XiFik(q;Xk) if k ⁄=i
X −1
i if k =i, Fik(q;X) =
{ G|εik|(qk;X) if εik ≤ 0
G|εik|(qk;X −1)−1 if εik ≥ 0.
In particular, it implies
Corollary 3.6 Setting q = 1 we recover the X -mutation formulae.
The Poisson structure on X . The quasiclassical limit of the non commutative space Xq is described
by a Poisson structure on the X -space. This Poisson structure in any cluster coordinate sy stem {Xi}
is given by the formula {Xi,Xj} = 2 ˆεijXiXj. Lemma 3.3 implies that it is independent of the choice of
coordinate system.
Lemma 3.7 We have (µq
k)2 = Id for quantum mutations.
Proof. Suppose that εik =a> 0. Then, using (57) and diﬀerence equation (52), we have
AdΨ qk (X−1
k )AdΨ qk (Xk)Xi =XiGa(qk;X −1
k )Ga(q−1
k ,Xk) = qa2
k XiX −a
k .
Being composed with (55), this gives the identity map. The ot her case is reduced to this one. The
lemma is proved.
Proposition 3.8 The collection of the quantum tori Ti and the quantum mutation maps µq
k provide a
functor ˆG − →QPos∗.
The quantum space Xq is understood as this functor.
Remark. We expect to have a functor G − → QPos∗. The problem is that we do not know the
relations in the groupoid G explicitly.
Proof. We have to check that the composition of maps corresponding to the boundary of any
standard (h + 2)-gon equals to the identity. It can be checked by a calcula tion. We present its crucial
step as Lemma 3.9 below. The proposition is proved.
Remark. Another proof follows from Lemma 2.22 in [FG2] plus the tric k used in the proof of
Proposition 1.8: one embeds the seed i in a bigger seed i′ with det ε′
ij ⁄= 0, and observes that cluster
transformations (16) remain trivial on the classical level after extension of the seed, so by Lemma 2.22
in [FG2] they are trivial on the quantum level.
Examples of quantum relations. Consider a sequence of mutations at the vetrices i,j,i,j,i,... . We
picture it by a polygon, whose vertices match the mutations. The seeds are the sides of the polygon,
and the X -coordinates for a given seed i are assigned to the ﬂags (a vertex of the side, the side). The
X -coordinates assigned to the ﬂags sharing a vertex are oppos ite to each other. Below we calculate the
sequence of the X -coordinates assigned to the ﬂags oriented the same way, clo ckwise. They determine
the set of all X -coordinates
The X -coordinates on the set of all clockwise oriented ﬂags are ob tained from the initial X -coordinates
x1,x 2 by the following inductive procedure.
Classical case . Let F be a ﬁeld, x1,x 2 ∈ F ∗ and b,c are non-negative integers. Consider the
recursion
xm−1xm+1 =
{ (1 +xm)b m: even
(1 +xm)c m: odd . (59)
According to Chapters 2 and 6 of [FZ1], this sequence is perio dic if and only if the Cartan matrix( 2 −b
−c 2
)
or its transpose is of ﬁnite type, i.e. b =c = 0 or 1 ≤ |bc| ≤ 3. Therefore, up to a shift xi ↦− →
xi+1, there are only four periodic sequences, corresponding to t he root systems A1 ×A1,A 2,B 2,G 2. The
period is h + 2, where h is the Coxeter number of the root system.
Quantum case. Let (εij) =
(0 −1
c 0
)
. So the commutation relations are q−2cXiXi+1 =q2cXi+1Xi.
We have:
Xm−1Xm+1 =
{ (1 +qcXm) m: even
(1 +qXm) · (1 +q3Xm) ·... · (1 +q2c−1Xm) m: odd (60)
Leth be the Coxeter number for the Cartan matrix
( 2 −1
−c 2
)
of ﬁnite type, i.e. c = 0, 1, 2, 3. So
h = 2 for c = 0; h = 3 for c = 1; h = 4 for c = 2; and h = 6 for c = 3.
Lemma 3.9 For any integer m one has Xm+h+2 =Xm.
Proof. Compute the elements Xm:
Type A1 ×A1. Then b =c = 0,h = 2 and X3 =X −1
1 , X 4 =X −1
2 .
Type A2. Then b =c = 1,h = 3 and
X3 =X −1
1 (1 +qX2), X 4 = (X1X2)−1
(
X1 +q(1 +qX2)
)
, X 5 =X −1
2 (1 +q−1X1), X 6 =X1.
Type B2. Then b = 1,c = 2,h = 4 and
X1X3 = 1 +q2X2, X 2
1X2X4 =
(
X1 +q(1 +q6X2)
)(
X1 +q3(1 +q2X2)
)
,
X1X2X5 =q2
(
(1 +q−1X1)(1 +q−3X1) +q2X2
)
, X 2X6 = (1 +q−1X1)(1 +q−3X1), X 7 =X1.
Type G2. Then b = 1,c = 3,h = 6 and
X1X3 = 1 +q3X2, X 3
1X2X4 =
(
X1 +q(1 +q15X2)
)(
X1 +q3(1 +q9X2)
)(
X1 +q5(1 +q3X2)
)
,
X 2
1X2X5 = (1 +q−1X1)3 + (q3X2)2 + (1 +q6)q3X2 + 3q−1X1q3X2, ... ,
X2X8 = (1 +q−1X1)(1 +q−3X1)(1 +q−5X1), X 9 =X1.
Remark. This way we get just the half of all X -coordinates. They are related to the ones in
the Example as follows: we get only the X -coordinates assigned to the mutating vertices before the
mutations; the initial coordinates are x1 :=y−1,x 2 :=x.
