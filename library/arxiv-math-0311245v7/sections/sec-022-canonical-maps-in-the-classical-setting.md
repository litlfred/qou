---
doc_id: arxiv-math-0311245v7
doc_title: "Cluster ensembles, quantization and the dilogarithm"
section_id: sec-022-canonical-maps-in-the-classical-setting
section_title: "Canonical maps in the classical setting"
section_number: null
pages: 39-42
source_pdf: arxiv-math-0311245v7.pdf
source_sha256: 0a82a34efa08d4cb
toc_source: outline
doc_brief: "Cluster ensembles, quantization and the dilogarithm — 36 sections: Front matter; Introduction and main definitions ; Positive schemes and positive spac"
---
We consider a partial order on monomials Xa = ∏ Xai
i such that Xa ≥ Xb if ai ≥ bi for all i ∈ I.
We say that Xa is the highest term of a Laurent polynomial F if Xa is bigger (i.e. ≥) then any other
monomial in F . Recall the map p : A → X .
Conjecture 4.1 There exist Γ -equivariant isomorphisms of sets
A(Zt) = E(X ∨), X (Zt) = E(A∨). (62)
These isomorphisms give rise to Γ -equivariant isomorphisms
IA : Z+{A(Zt)} ∼− →L+(X ∨), IX : Z+{X (Zt)} ∼− →L+(A∨), (63)
These maps have the following properties:
1. Let (a1,...,a n) be the coordinates of l ∈ A(Zt). Then the highest term of IA(l) is ∏
iXai
i .
2. If in a certain cluster coordinate system the coordinates (x1,...,x n) of an element l ∈ X (Zt) are
non negative numbers, then
IX (l) =
∏
i∈I
Axi
i .
3. Let l ∈ A(Zt) and m is a point of A∨. Then
IA(l)(p(m)) = IX (p(l))(m),
where IA(l)(p(m)) means the value of the function IA(l) on p(m)
4. Extending the coeﬃcients from Z+ to Z, we arrive at isomorphisms
IA : Z{A(Zt)} ∼− →L(X ∨), IX : Z{X (Zt)} ∼− →L(A∨), (64)
The isomorphisms (62) imply that one should have
I∗(l1)I∗(l2) =
∑
l
c∗(l1,l 2;l)I∗(l), (65)
where the coeﬃcients c∗(l1,l 2;l) are positive integers and the sum is ﬁnite. Here ∗ stands for either A
or X . It follows from part 1 of Conjecture 4.1 and (65) that c∗(l1,l 2;l1 +l2) = 1.
In addition, the canonical maps are expected to satisfy the f ollowing additional properties.
i) Convexity conjecture. The structural constants c∗(l1,l 2;l) can be viewed as maps
cA : A(Zt)3 − →Z, c X : X (Zt)3 − →Z.
Conjecture 4.2 In any cluster coordinate system, the supports of the functi ons cA and cX are convex
polytopes.
ii) Frobenius Conjecture. We conjecture that in every cluster coordinate system {Xi}, for every
primep one should have the congruence
IA(p ·l)(Xi) = IA(l)(Xp
i ) modulo p. (66)
Example. Take an element δi
i ∈ X (Zt) whose coordinates ( x1,...,x n) in the coordinate system
related to a seed i are xj = 0 for j ⁄= i, xi = 1. Setting IX (δi
i) := Ai
i we get a universally Laurent
polynomial by the Laurent phenomenon theorem of [FZ3]. Its p ositivity was conjectured in loc. cit. .
Therefore the cluster algebra sits inside of the algebra of u niversally Laurent polynomials L(A). However
the latter can be strictly bigger than the former.
The set of points of a positive space X with values in a semiﬁeld is determined by a single positive
coordinate system on X . Contrary to this, the semiring of universally positive Lau rent polynomials
depends on the whole collection of positive coordinate syst ems on X . So the source of the canonical
map is determined by a single coordinate system of a positive atlas on the source space, while its image
depends on the choice of a positive atlas on the target space. This shows, for instance, that the set of
positive coordinate systems on the target space can not be ”t oo big” or ”too small”.
Conjecture 4.3 There exist canonical Γ -equivariant pairings between the real tropical and real po sitive
spaces
IA : A(Rt) × X ∨(R>0) − →R, IX : X (Rt) × A∨(R>0) − →R, (67)
as well as a canonical Γ -equivariant intersection pairing between the real tropic al spaces
I : A(Rt) × X ∨(Rt) → R, (68)
We expect the following properties of these pairings:
1. All the pairings are convex functions in each of the two var iables, and in each of the cluster
coordinate systems.
2. All the pairings are homogeneous with respect to the tropi cal variable(s): for any α >0 one has
I∗(αl,m ) = αI∗(l,m ), and the same holds for I.
3. Let l ∈ A(Rt) and m is a point of A∨(R). Then
IA(l,p (m)) = I X (p(l),m ).
Similarly, I(l,p (m)) = I(p(l),m ).
4. If the coordinates (x1,...,x n) of a point l ∈ X (Rt) are positive numbers, and a point m ∈ A + has
the logarithmic coordinates (a1,...,a n), then
IX (l,m ) =
∑
i∈I
xiai,
and the same holds for I.
5. Let m be a point of either X ∨(R>0) or A∨(R>0) with logarithmic coordinates u1,...,u n. Let
C ∈ R. Denote by C ·m the point with coordinates Cu 1,...,Cu n. Let mL be the point of either
A(Rt) or X (Rt) with the coordinates u1,...,u n. Then, for both ∗ = A and ∗ = X ,
lim
C→∞
I∗(l,C ·m)/C = I(l,mL). (69)
6. The intersection pairing (68) restricts to a pairing
I : A(Qt) × X ∨(Qt) → Q. (70)
Remark. The convexity property implies that the intersection pair ing is continuous. So an inter-
section pairing (70) satisfying the convexity property 1 de termines the pairing (68). Similarly convex
pairings
IA : A(Qt) × X ∨(R>0) − →R, IX : X (Qt) × A∨(R>0) − →R (71)
can be uniquely extended to continuous pairings (67).
