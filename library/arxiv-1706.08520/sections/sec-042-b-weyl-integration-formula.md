---
doc_id: arxiv-1706.08520v1
doc_title: "Typeset in JHEP format IPMU17-0083"
section_id: sec-042-b-weyl-integration-formula
section_title: "B Weyl integration formula"
section_number: null
pages: 82-85
source_pdf: 1706.08520v1.pdf
source_sha256: e54cd4b54826eea8
toc_source: outline
---
In this appendix we explain the Weyl integration formula, focusing especially on how the
factor|W|−1∏
α∈rt(G)(1−xα)in eq. (3.26) appears. The Weyl integration formula is covered
in many group theory texts; chapter IV of [90] gives a very thorough explanation. We hope
to summarize and pseudo-derive some of the main features in a way that is more easily
read by physicists. After doing this, we then explain how, for the cases that interest us,
the usual Weyl integration formula essentially calculates the same thing|W| times; we can
remove this redundancy, which can signiﬁcantly ease computations. Finally, we record the
Haar measures, when restricted to the torus, for the classical groupsSU (N), SO(N), and
Sp(2N).
Let G be a compact, connected Lie group with dim(G) = n and rank(G) = r. It is a
fact, which we will not prove, that every elementg∈G can be conjugated into a maximal
torus T⊂G, i.e. g can be diagonalized by another group element:h−1gh∈T.
In fact,g is conjugate to multiple elements inT. The diﬀerent elements are basically
related by permutations of the eigenvalues ofg. The discrete subgroup inG which carries
out these permutations is called the Weyl groupW.44 Thus,g is conjugate to|W| elements
inT, where|W| is the order of the Weyl group (the number of elements inW). For example,
for G =SU (N) the Weyl group is the permutation groupSN with|SN| =N!.
Let f be a function on the group. We consider averaging over this function,
∫
G
dµ(g)f(g),
where dµ is the Haar measure onG normalized as
∫
Gdµ = 1. We will elaborate on this
measure below. Since everyg∈ G can be written asg = hth−1, fort∈ T and h∈ G/T,
we can rewrite the above integral to be overT and G/T,
∫
G
dµ(g)f(g)∝
∫
T
dµ(t)
∫
G/T
dµ(h) (Jacobian)f(hth−1), (B.1)
where there is a Jacobian factor from usingg =hth−1 and switching domains of integration
from G to G/T×T. The proportionality constant is ﬁxed by noting that the mapping
G/T×T→G, (h,t )↦→hth−1∈G coversG|W| times. Below we will explicitly compute
the Jacobian. Upon doing so, we arrive at the Weyl integration formula,
∫
G
dµ(g)f(g) = 1
|W|
∫
T
dµ(t) det(1−Adt)|g/t
∫
G/T
dµ(h)f(hth−1). (B.2)
44Precisely, letN(T ) be the normalizer ofT in G,
N(T ) ={g∈G| gTg−1∈T},
i.e. N(T ) consists of all group elements which, acting by conjugation, leave elements of the torus within the
torus. Obviously,N(T ) contains T since the torus acts trivially on itself (as all elements ofT commute).
The elements which act non-trivially make up the Weyl group,i.e. W = N(T )/T. As is obvious by the
deﬁnition, the elements ofW belong toG/T.
– 80 –
In the Jacobian Ad is the adjoint map, which acts on the Lie algebra g by Adt(g) =
tgt−1. Note that the determinant is restricted to theg/t subspace, where t is the Cartan
subalgebra.45
The Weyl integration formula is particularly useful whenf is a class function, so that
f(hth−1) =f(t). In this case, the integral overG/H is trivial and we have
∫
G
dµ(g)f(g) = 1
|W|
∫
T
dµ(t) det(1−Adt)|g/t f(t). (B.3)
As T =U(1)r, the measure of the torus is simply
∫
T
dµ(t) =
∫ 2π
0
r∏
i=1
dθi =
∮
|xi|=1
r∏
i=1
dxi
2πixi
. (B.4)
The determinant is equal to the product over the roots ofG, det(1−Adt)|g/t = Πα∈rt(G)(1−
xα), so that the above coincides with the expression given in eq. (3.26).
Let us now compute the Jacobian from the change of variablesg = hth−1. First, it
is helpful to recall some facts about the Haar measure, which is the unique left and right
invariant measure onG. It can be constructed from the Maurer-Cartan forms
iω≡g−1dg≡δg.
Note thatω =ωAtA is valued in the Lie algebrag, wheretA are the generators ofg. The
metric
ds2 = Tr
(
δgδg−1)
,
whereδg−1 =dg−1g, is invariant under left and right multiplication and therefore provides
an invariant measure on the group.46 From 0 = d(g−1g) we haveδg−1 =−δg, so that the
metric is
ds2 =−Tr
(
δgδg
)
=δABωAωB, (B.5)
where we have normalized the generators as Tr(tAtB) =δAB. Just as the invariant volume
on a metric spaceds2 = ηµνdxµdxν is
√
|detη|dnx, we have the invariant volume on the
group
dµG =dnω =ω1∧···∧ ωn = 1
n!ϵA1...AnωA1∧···∧ ωAn.
With the explicit parameterization of the measure onG byδg it is straightforward to
ﬁnd the induced measure onG/T×T when we change variables tog =hth−1. We rewrite
the measure as
ds2 = Tr
(
δgδg−1)
= Tr
(
dgdg−1)
= Tr
(
h−1dghh−1dg−1h
)
.
Inserting g =hth−1 we have
h−1dgh =h−1(
dhth−1 +hdth−1 +htdh−1)
h
=δht +tδh−1 +dt
= [δh,t ] +dt,
45In plainer language, this is the determinant in the adjoint representation with zero’s omitted.
46δg is invariant under left multiplication,g→g′g: δg→δg, while it is conjugated under right multipli-
cation, g→gg′: δg→g′−1δgg′. The trace ensures invariance under both left and right multiplication.
– 81 –
where we deﬁnedδh≡h−1dh and usedδh−1 =−δh in the last line. Similarly,
h−1δg−1h = [δh,t−1] +dt−1,
so that
ds2 = Tr
(
[δh,t ][δh,t−1]
)
+Tr
(
dtdt−1)
+Tr
(
[δh,t ]dt−1)
+Tr
(
dt[δh,t−1]
)
. (B.6)
Consider the commutator
[δh,t ] =
(
δh−tδht−1)
t.
While δh∈ g , the subtractionδh−tδht−1 is valued ing/t. This means the third trace
in (B.6) vanishes sincetdt−1∈ t. Similarly, Tr
(
[δh,t−1]dt
)
= 0.
We write
δh−tδht−1 = [1−Adt](δh),
where Adt(δh) =tδht−1 is the adjoint action on the Lie algebra. Then the metric is given
by
ds2 = Tr
[
[1−Adt](δh) [1−Adt](δh−1)
]
+Tr
[
δtδt−1
]
, (B.7)
whereδt≡t−1dt. Sinceδt∈ t while [1−Adt](δh)∈ g/t, we have achieved a parameteriza-
tion of the algebra as the direct sumg = t⊕ g/t. In matrix form the metric reads,
ηAB =
(
[1−Adt]2
1
)
,
and hence √
|detη| = det(1−Adt)|g/t, (B.8)
where the determinant is restricted to theg/t subspace.
With this Jacobian factor, we arrive at the Weyl integration formula
∫
G
dµ(g)f(g) = 1
|W|
∫
T
dµ(t) det(1−Adt)|g/t
∫
G/T
dµ(h)f(hth−1),
where we recall that the|W|−1 factor arises because the mapG/T×T → G: (h,t )↦→
hth−1 is a|W|-fold covering ofG. The Jacobian factor is the determinant in the adjoint
representation, restricted to theg/t subspace. This means it is picking up the roots ofG,
so that
det(1−Adt)|g/t =
∏
α∈rt(G)
(1−xα), (B.9)
where the product is over the roots ofG. Upon inserting this for the Weyl integration
formula whenf(g) is a class function, eq. (B.3), we arrive at the formula quoted in the
main text.
– 82 –
