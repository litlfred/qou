---
doc_id: arxiv-0801.0129v3
doc_title: "Quantum geometry of 3-dimensional lattices"
section_id: sec-006-variational-principle-the-lagrangian-and-action
section_title: "Variational principle: the Lagrangian and action."
section_number: null
pages: 11-14
source_pdf: arxiv-0801.0129v3.pdf
source_sha256: 9bfbc3fdc8c09cdc
toc_source: outline
doc_brief: "Quantum geometry of 3-dimensional lattices — We study geometric consistency relations between angles on 3-dime nsional (3D) circu- lar quadrilateral lattices — lattices whose faces are planar"
---
Every canonical transformation
Pi, Qi → P ′
i , Q′
i :
∑
i
dPi ∧ dQi =
∑
i
dP ′
i ∧ dQ′
i (30)
deﬁnes a generating function L(Q, Q′):
Pi = ∂L
∂Qi
, P ′
i = − ∂L
∂Q′
i
: dL =
∑
i
(
Pi dQi − P ′
i dQ′
i
)
. (31)
For discrete (in time) canonical transformations, this gen erating function coincides with the
Lagrangian density of the action functional. There are many ways to choose canonical variables;
the resulting Lagrangians diﬀer by equivalence transformat ions. A convenient choice is the
variables log ki and 1
2 log vi,
vi = a∗
i
ai
,
{
log ki , log vj
}
= 2 δij . (32)
The Lagrangian density L = L(v, v′), associated with one cube, is deﬁned as
dL(v, v′) = 1
2
3∑
j=1
(
log kj d log vj − log k′
j d log v′
j
)
, (33)
11
where v = (v1, v2, v3) and similarly for v′. The equations of motion (22) imply the relations
k2
1 =
(
1−
v′
2
v1v3
)(
1−
v2
v1v′
3
)
(
1−
v2
v1v3
)(
1−
v′
2
v1v′
3
) , k 2
2 =
(
1−
v2
v1v3
)(
1−
v2
v′
1v′
3
)
(
1−
v2
v′
1v3
)(
1−
v2
v1v′
3
) , k 2
3 =
(
1−
v′
2
v1v3
)(
1−
v2
v′
1v3
)
(
1−
v2
v1v3
)(
1−
v′
2
v′
1v3
) ,
k′2
1 =
(
1−
v2
v′
1v′
3
)(
1−
v′
2
v′
1v3
)
(
1−
v′
2
v′
1v′
3
)(
1−
v2
v′
1v3
) , k ′2
2 =
(
1−
v′
2
v′
1v′
3
)(
1−
v′
2
v1v3
)
(
1−
v′
2
v′
1v3
)(
1−
v′
2
v1v′
3
) , k ′2
3 =
(
1−
v2
v′
1v′
3
)(
1−
v′
2
v1v′
3
)
(
1−
v′
2
v′
1v′
3
)(
1−
v2
v1v′
3
) .
(34)
Introduce new variables
e−2Ω 2 = v′
2
v′
1v′
3
, e −2Ω 1 = v2
v1v′
3
, e −2Ω 0 = v′
2
v1v3
, e −2Ω 3 = v2
v′
1v3
,
e2Ω ′
2 = v2
v1v3
, e 2Ω ′
1 = v′
2
v′
1v3
, e 2Ω ′
0 = v2
v′
1v′
3
, e 2Ω ′
3 = v′
2
v1v′
3
,
(35)
such that
Ω ′
k = Ω k − (Ω 0 + Ω 1 + Ω 2 + Ω 3)/2, k = 0, 1, 2, 3 . (36)
Remarkably, the diﬀerential (33) depends on four independen t variables only. Indeed rewriting
dL(v, v′) in terms of six independent variables v1, v3, Ω 0, Ω 1, Ω 2, Ω 3, one can easily see that all
its dependence on v1, v3 drops out,
dL(Ω) = 1
4
3∑
j=0
log
(
sinh2 Ω j sinh2 Ω ′
j
sinh Ω ′
0 sinh Ω ′
1 sinh Ω ′
2 sinh Ω ′
3
)
dΩ j . (37)
Integrating the last equation, one obtains
L(v, v′) = 1
2
3∑
k=0
(
Λ
(
Ω k
)
+ Λ
(
Ω ′
k
) )
, (38)
where Λ( x) is the modiﬁed Lobachevsky function,
Λ( x) =
∫ x
0
log |2 sinh y| dy . (39)
The variables Ω k, Ω ′
k in the RHS of (38) are understood as functions of v, v′, deﬁned in (35).
In the above derivations of the equations of motion (34) and t he Lagrangian density (38),
we considered an isolated cube and the associated face varia bles {kj, vj}, {k′
j, v′
j}, j = 1, 2, 3.
Restoring now the coordinates m ∈ Z3 for the whole lattice (see the deﬁnitions before Fig.1),
vj → vj(m), v ′
j → vj(m + ej),
kj → kj(m), k ′
j → kj(m + ej)
j = 1, 2, 3 (40)
one has for the total action
S (cl)({v}) =
∑
m∈Z3
L(v(m), v′(m)) . (41)
12
where v′
j(m) = vj(m + ej). The variational principle for this action leads to the Lag rangian
equations of motion with respect to the variables vj(m). To write them in a covariant form it is
convenient to deﬁne new variables
u1(m) = v1(m) , u 2(m) = 1 /v2(m) , u 3(m) = v3(m) . (42)
For an arbitrary lattice site m ∈ Z3 denote
u(0)
i ≡ ui(m), u (j)
i ≡ ui(m + ej), u (jk )
i ≡ ui(m + ej + ek), (43)
where the indices i, j, k independently take any of the three values 1 , 2, 3. Then the Lagrangian
equations of motion, determining the stationary point of th e action (41) take the form
(
1 − u(i)
i u(ij)
j u(i)
k
)(
1 − u(i)
i u(i)
j u(ik)
k
)
(
1 − u(i)
i u(i)
j u(i)
k
)(
1 − u(i)
i u(ij)
j u(ik)
k
) =
(
1 − u(i)
i u(j)
j u(0)
k
)(
1 − u(i)
i u(0)
j u(k)
k
)
(
1 − u(i)
i u(0)
j u(0)
k
)(
1 − u(i)
i u(j)
j u(k)
k
) , (44)
where (i, j, k) is any permutation of (1 , 2, 3). Note that similar, but diﬀerent, equations of motion
arose previously in [34, 43].
It is sometimes convenient to use the k-variables, kj(m), instead of the v-variables. The
corresponding Lagrangian density for one cube is obtained f rom (38) with a Legendre transform
L(k, k′) = − 1
2
3∑
j=1
log kj log vj + L(v, v′) + 1
2
3∑
j=1
log k′
j log v′
j . (45)
where the variables v, v′ are now considered as functions of k, k′ implicitly deﬁned by (34). The
total action
S (cl)({k}) =
∑
m∈Z3
L(k(m), k′(m)) . (46)
obviously coincides with (41), up to boundary terms. Note th at the Lagrangian L(v, v′) has a
gauge symmetry: it depends only on four combinations of the s ix independent variables vj, v′
j
(see (35,36) above). As a result the variables kj, k′
j in L(k, k′) are constrained by two relations
k1k2 = k′
1k′
2 , k 2k3 = k′
2k′
3 , (47)
which correspond to (29). Here we prefer to avoid Lagrangian multipliers and deal with the
restricted conﬁguration space directly. The local constra int (47), taken for all lattice sites, leads
to certain restrictions for boundary values of k’s and makes the Lagrangian equations of motion
more complicated than those in the v-variables. For instance, the local equations of motion
in the k-variables involve eight adjacent hexahedra, while those i n v-variables, given by (44),
involve only two. Nevertheless, the Dirichlet problem for t he action (46) is well posed [38].
Note also that the logarithmic terms in (45) can be written as
−
3∑
j=1
log kj log vj +
3∑
j=1
log k′
j log v′
j = −
3∑
j=0
(
Ω j log(2 sinh Ω j) + Ω ′
j log(2 sinh Ω ′
j)
)
. (48)
13
