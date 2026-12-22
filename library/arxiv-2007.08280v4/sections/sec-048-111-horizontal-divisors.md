---
doc_id: arxiv-2007.08280v4
doc_title: "EXPONENTIAL PERIODS AND O-MINIMALITY"
section_id: sec-048-111-horizontal-divisors
section_title: "Horizontal divisors"
section_number: 11.1
pages: 65-68
source_pdf: 2007.08280v4.pdf
source_sha256: c482d3abac6921cb
toc_source: outline
---
from the components of the divisor that are horizontal relat ive to f. We
start with a local criterion.
Lemma 11.2. Let k ⊂ R be a real closed ﬁeld, so that ¯k = k(i). Let
E ⊂ An
k be a union of coordinate hyperplanes, i.e., E =
{ ∏
j∈Jxj = 0
}
,
with J⊂{ 1,...,n }. Let G be a semi-algebraic subset of An
k(R) = Rn such
that ¯G contains the origin. Let ∂ ¯G = ¯G /integerdivide¯Gint be its boundary in Rn. Let
U⊂ An
k(R) be an open neighbourhood of the origin, and assume that G∩U
is open in Rn and∂ ¯G∩U⊂E(R). Then G meets all coordinate hyperplanes
Di ={xi = 0} for i /∈J.
66 JOHAN COMMELIN, PHILIPP HABEGGER, AND ANNETTE HUBER
E
Di 0 U0⊂G
Proof. Without loss of generality, we may assume that U is an open ball.
Note that U\E(R) has 2 |J| connected components. Since G∩U is open,
and ¯G contains the origin, we see that G intersects at least one of these
components, say U0. Since ∂ ¯G∩U⊂ E(R), we ﬁnd that U0⊂ G. On the
other hand, for every i /∈J, it is clear that Di ={xi = 0} intersectsU0. □
Setting 11.3. For the actual proof of Proposition 11.1, we are going to use
the following data:
• a real closed ﬁeld k⊂ R, hence k(i) = ¯k,
• a smooth aﬃne variety X overk of dimension d,
• a simple normal crossings divisor Y⊂X,
• a closedk-semi-algebraic subsetG⊂X(R) of dimension d such that
∂G⊂Y (R) (where ∂G =G /integerdivideGint inside X(R)),
• a pseudo-orientation on G,
• a morphism f : X¯k→ A1¯k such that f : G→ C is proper and such
that the closure f(G)⊂ ˜P1 is contained in B◦,
• a regular algebraic d-form ω on X¯k,
• a good compactiﬁcation ¯X of X relative to f,
• and ﬁnally, we denote by D⊂ ¯X the smallest subvariety of ¯X con-
taining all components of (X∞)¯k = ¯X¯k /integerdivideX¯k on which ¯f is rational,
i.e., not the constant function ∞.
Lemma 11.4. In this setting, we may choose ¯X such that, in addition to
being a good compactiﬁcation, the closure of G in ¯X an is disjoint from Dan.
Proof. Without loss of generality, we may assume thatX is connected. If D
is empty, we are done. Hence assume thatD is not empty. By the properness
assumption on f, we see that ¯G∩Dan lies in the preimage of ∞∈ P1.
Let ¯Y be the Zariski closure of∂ ¯G∪Y in ¯X, where∂ ¯G = ¯G/integerdivide( ¯G)int viewed
as subset of ¯X. It contains the closure ofY in ¯X, but possibly also additional
components mapping to ∞. By resolution of singularities, we may ﬁnd a
modiﬁcation π : ˜X→ ¯X such that π−1(X)→X is an isomorphism, with ˜X
again smooth and such that ˜D∪E∪ ˜Y is a simple normal crossings divisor
in ˜X, where ˜D and ˜Y denote the strict transforms of D and ¯Y respectively,
and whereE denotes the exceptional locus ofπ. In addition, we may assume
that ˜D and ˜Y are disjoint.
Let ˜G denote the strict transform of ¯G under π, i.e., the closure of G∼=
π−1(G) in ˜X an. It is contained in ˜X(R) and, by continuity, in the preimage
of ¯G. This means that ∂ ˜G ⊂ E∪ ˜Y . We identify G and X with their
preimages under π.
EXPONENTIAL PERIODS AND O-MINIMALITY 67
¯f −1(∞)
D
∂G⊂Y
G
˜Y
˜D
E
˜G
We will now show that ˜D(R) is disjoint from ˜G in ˜X(R). Suppose that x
is contained in their intersection. Since ˜Y is disjoint from ˜D, we conclude
thatx∈E(R). As ˜Y is closed, there is even an open neighbourhood U ofx
in ˜X(R) such thatU is disjoint from ˜Y (R). This implies that∂ ˜G∩U⊂E(R),
and that G∩U = (G /integerdivideY )∩U = ( ˜G /integerdivide∂ ˜G)∩U is open in ˜X(R).
We choose suitable continuous semi-algebraic local coordi nates around x,
such that ˜D andE are unions of coordinate hyperplanes. Then Lemma 11.2
tells us that G∩U intersects ˜D(R), which contradicts the fact that G∩U⊂
X(R) and ˜D⊂ ˜X /integerdivideX. As desired ˜G is disjoint from ˜D(R).
We replace ¯X by ˜X in Setting 11.3. Since ˜f = ¯f◦π is not rational
on E, the divisor ˜D takes the role of D. We conclude that ˜X satisﬁes the
conditions of the statement. □
11.2. Proof of Proposition 11.1.
Proof. Letα be a generalised naive exponential period. By Lemma 5.6 and
Lemma 6.11, we may assume without loss of generality that k ⊂ R and
that k is real closed and hence k(i) = ¯k. Generalised naive exponential
periods are absolutely convergent, so we can use the charact erisation of
Proposition 5.20. This brings us into Setting 11.3 with
α =
∫
G
e−fω.
By Lemma 11.4, we may improve the good compactiﬁcation ¯X in such a
way that the closure of G in ¯X an is disjoint from the components of X∞ on
which ¯f has a pole. This implies that the closure ¯G ofG in the real oriented
blow-upB ¯X(X) is contained in B◦¯X(X,f ). Note that ¯G is compact because
B ¯X(X) is so. All constructions in the rest of the argument take pla ce on
X¯k, e.g. f is deﬁned there. To simplify notation we write X instead of X¯k.
LetY• and their compactiﬁcations be as in Section 10.3. Note that w e do
not need to pass to an open ˇCech-cover because X is aﬃne. By deﬁnition
RΓdR(X,Y )d = Ωd(X)⊕ Ωd−1(Y0)⊕···⊕ Ω0(Yd−1).
The tuple (ω, 0,..., 0) is a cocycle because dω = 0 and ω|Y0 = 0, both for
dimension reasons. We denote the induced cohomology class b y
[ω]∈Hd
dR(X,Y,f ).
Recall that G is equipped with a pseudo-orientation. Let G′ ⊂ G be
an oriented semi-algebraic subset with dim(G /integerdivideG′)<d that represents the
68 JOHAN COMMELIN, PHILIPP HABEGGER, AND ANNETTE HUBER
pseudo-orientation. We apply Proposition 7.6 to the semi-algebraic manifold
with cornersB◦¯X(X,f ). Hence we may choose a semi-algebraic triangulation
of ¯G that is globally of classC 1 and that is compatible with the oriented sub-
setG′ and also compatible with the subsetsB◦¯X(YJ)∩ ¯G and∂B ◦¯X(YJ,f )∩ ¯G
for all J. Here YJ is the intersection of irreducible components of Y as in
Section 10.3. The top dimensional simplices inherit an orie ntation from G′.
We use the triangulation of ¯G to deﬁne a cycle (σ,σ 0,...,σ d−1) in
Srd
d (Cone(Y•→X)) =
Sd(B◦(X,f ),∂ )⊕Sd−1(B◦(Y0,f 0),∂ )⊕···⊕ S0(B◦(Yd−1,fd−1,∂ )
where we abbreviate
Sn(B◦(Yi,fi),∂ ) =Sn(B◦¯Yi
(Yi,fi))/Sn(∂B ◦¯Yi
(Yi,fi)).
In detail: We are given a simplicial complex K and a homeomorphism
h :|K|→ ¯G which extends to a C 1-map on a neighbourhood of |K|. For
each closed top-dimensional simplexa = [a0,...,a d]∈K, we choose a linear
isomorphism ¯∆d→ [a0,...,a d]. By composition we obtain a C 1-map
Ta : ¯∆d→ [a0,...,a d]
h|[a0,...,a d]
−−−−−−→B◦¯X(X,f ).
It is a homeomorphism onto its image. The image of Ta is oriented by the
orientation on G′. We can arrange for Ta to respect this orientation. The
formal linear combination
σ =
∑
a∈Kd
Ta
is a chain on B◦¯X(X,f ). Its boundary ˇ∂σ is a linear combination of (d− 1)-
simplices with image contained in one of the componentsYi or in∂B ◦¯X(X,f ).
Let σ0∈Sd−1(Y0) be the chain deﬁned by the simplices in the Yi, ignoring
the ones with image contained in∂B ◦¯X(X,f ). By construction, the simplices
appearing in ˇ∂σ0 are contained in one of the Yij, hence they deﬁne σ1∈
Sd−2(Y1). Recursively, we ﬁnd all σa. By construction, (σ,σ 0,...,σ d−1) is a
cycle. Let
[G]∈H rd
d (X,Y,f )
be its homology class. Because of the special shape of [ ω], we have
⟨[ω], [σ]⟩ =
∑
a∈Kd
∫
¯∆ d
T ∗
aω =
∑
a∈Kd
∫
Ta( ¯∆ d)
ω =
∫
G
ω.
We have writtenα as a cohomological period over ¯k. □
