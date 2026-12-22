---
doc_id: arxiv-2007.08280v4
doc_title: "EXPONENTIAL PERIODS AND O-MINIMALITY"
section_id: sec-013-15-c1-homology
section_title: "C1-homology"
section_number: 1.5
pages: 9-12
source_pdf: 2007.08280v4.pdf
source_sha256: c482d3abac6921cb
toc_source: outline
---
is the interior of a convex hull of m + 1 aﬃnely independent points. Our
most important example is the standard simplex ∆n (in the normalisation
of [War83]), the convex hull of 0 and the standard basis vecto rs of Rn. This
means:
∆n =
{
(x1,...,x n)|xi> 0 and
∑
i
xi < 1
}
⊂ Rn.
It is open in the ambient space. We denote by ¯∆n its closure in Rn. We
ﬁx the standard orientation. We deﬁne the face maps ¯∆n−1→ ¯∆n as in
10 JOHAN COMMELIN, PHILIPP HABEGGER, AND ANNETTE HUBER
[War83, (2) p.142]. Moreover, for any topological space X and subspace Y ,
we let Hn(X,Y ;R) denote n-th singular homology with coeﬃcients in the
ring R.
A manifold with corners is a second countable Hausdorﬀ topological space
such that every point has a neighborhood that is homeomorphi c to an open
subset of Rm1× Rm2
≥0. We will assume that each manifold with corners is
equipped with a set of charts which need not be maximal; later on this set
will be ﬁnite. Say p≥ 1. A map deﬁned on a subset A of Rn with values
in Rm is called Cp if it extends to a Cp map on an open neighborhood
of A in Rn with values in Rm. A Cp-manifold with corners is a manifold
with corners such that all transition maps betweens charts a re Cp. A map
between twoCp-manifolds with corners is called Cp if it is Cp on all charts.
The boundary of a manifold with corners X is the subset ∂X = X /integerdivideX sm
whereX sm is the open subset of regular points of X, i.e., their image under
the chart maps is in Rm1× Rm2
>0.
Remark 1.1. If X is both a manifold with corners and a semi-algebraic
set, then we have deﬁned two conﬂicting notions of boundary ∂X in the
same spirit. For the semi-algebraic manifolds with corners constructed in
Chapter 4 and beyond, the two notions of boundary agree.
Deﬁnition 1.2. LetX be a manifold with corners. A C 1-simplex of dimen-
sion n on X is a continuous map
σ : ¯∆n→X
such that for any chart φ : U → V ⊂ Rm1× Rm2
≥0 with U open in X the
composition φ◦σ|σ−1(U ) :σ−1(U)→V is C 1 in the above sense.
LetSn(X) be the space of formal Q-linear combinations ofC 1-simplices of
dimensionn. For A⊂X closed, we denote by Sn(A)⊂Sn(X) the subspace
spanned by simplices with image in A.
The restriction of σ to a face is again C 1, hence the usual boundary
operator ∂ turns S∗(X) into a complex. The barycentric subdivision of a
C 1-simplex is again C 1.
Remark 1.3. If ω is an n-form of class C 1, then σ∗ω = g dt1∧···∧ dtn
for a C 0-function g on ¯∆n. Hence
∫
σω is equal to the Lebesgue integral of
g and converges absolutely.
Theorem 1.4. Let X be a C 1-manifold with corners. Then the complex
S∗(X) of C 1-chains computes singular homology of X and the complex
S∗(X)/S∗(∂X) computes singular homology of X relative to its boundary
∂X .
Proof. It suﬃces to show that S∗(X) computes singular homology of X and
S∗(∂X) computes singular homology of ∂X. It is equivalent to prove the
result in cohomology instead. The argument for the C ∞-case and smooth
manifolds without boundary is given in [War83, Section 5.31 ]. It works
without changes for S∗(X) (the C 1-case).
We go through the argument to verify that it still applies to m anifolds
with corners and to their boundaries. Recall that the bounda ry∂X is not a
C 1-manifold itself, but only a closed subset in a C 1-manifold with corners.
EXPONENTIAL PERIODS AND O-MINIMALITY 11
We write Y for either X or ∂X. For every open subset U ⊂ Y let S∗(U)
be the dual complex of S∗(U). This deﬁnes a presheaf of complexes. We
consider its sheaﬁﬁcationS ∗ onY . Warner shows that it is a ﬁne resolution
of the constant sheaf Q. Assuming this, we obtain isomorphisms
Hn(Y, Q)∼=Hn(S ∗(Y )).
In [War83, Section 5.32], he shows that, moreover,
Hn(S ∗(Y ))∼=Hn(S∗(Y )).
His argument applies verbatim, once we note that the barycentric subdivison
of a C 1-simplex in Y is again a C 1-simplex in Y . Together
Hn(Y, Q)∼=Hi(S∗(Y ))
as claimed.
It remains to studyS ∗. Warner shows (see [War83, p. 193-194]) that the
complex is ﬁne. His argument on p. 193 depends on the construc tion of a
partition of unity. In the case Y = ∂X, we may use a partion of unity on
X. Otherwise the argument is unchanged.
In order to show that the complex is a resolution of the consta nt sheaf Q,
it suﬃces to show thatS∗(U) is contractible ifU is the intersection of a unit
ball withY (or more precisely its image under a chart). Warner achievesthis
by constructing a simplicial homotopy, see [War83, p. 194–1 96]. Depending
on the situation, U is an open ball (the manifold case) or the intersection
of an open ball with Rn1
≥0× Rn2 (the case of a manifold with corners) or the
boundary of the latter (the case of ∂X). In all cases it contains the line
segment [0,x ] for all x∈ U. If σ is a simplex with values in U, then so is
˜hp(σ) of Equation (21) of loc. cit. □
Theorem 1.5 ([Whi57, Chapter III, §§16-17]). LetX be aC 2-manifold with
corners. Let ω be an n-form of class C 1 on X and let σ : ¯∆n+1→ X be a
C 1-simplex. Then ∫
σ
dω =
∫
∂σ
ω.
Proof. We put together the relevant statements of [Whi57]. In working with
[Whi57] note that Whitney’s notion of smooth means C 1 in modern terms,
see loc. cit. p. 15.
We ﬁrst recall the notion of a regular diﬀerential form in a Euclidean
space introduced by Cartan [Whi57, Section III.16]. (Warni ng: this notion
is unrelated to the usual concept of regularity in algebraic geometry.) A
continuous r-form ω on an open subset R⊂ Rn is regular if there exists
a continuous and necessarily unique ( r + 1)-form ω′ (then called dω) such
that for every oriented linear (r + 1)-simplex ¯∆⊂R (i.e., the convex hull of
(r + 2) aﬃnely independent points) we have
∫
¯∆
ω′ =
∫
∂ ¯∆
ω.
AllC 1-forms onR⊂ Rn are regular by the criterion of [Whi57, Lemma III.16d]
(based on Stokes’s Theorem for ∆ as in [Whi57, Theorem III.14 A]).
12 JOHAN COMMELIN, PHILIPP HABEGGER, AND ANNETTE HUBER
By [Whi57, Section III.17] a regularr-form on a manifold (without bound-
ary) is deﬁned as a continuous r-form such that the restriction to all coor-
dinate charts is regular with dω independent of the chart. In particular, all
C 1-forms on manifolds are also regular. By [Whi57, Theorem III .17B] the
notion is stable under pull-back via C 1-maps. In particular, σ∗ω on ¯∆n+1
is regular. The formula of the theorem holds.
We argue in more detail in order to handle the case of a manifol d with
corners. Let ω andσ be as in the hypothesis. After passing to a barycentric
subdivision we may assume that σ takes values in the domain of a chart
U→V ⊂ Rm1× Rm2
≥0, with U⊂X open. The form ω extends to a C 1-form
on an open neighbourhood ˜V of V in Rm1+m2. By deﬁnition, σ extends to
a C 1-map
˜σ : Ω→ ˜V
on an open neighbourhood Ω ⊂ Rn+1 of ¯∆n+1.
Thusω is regular on ˜V andω′ is the usualdω by Stokes’s theorem for linear
simplices, see [Whi57, Theorem III.14A]. By [Whi57, Theore m III.16B], the
pull-back of a regular form under a C 1-map is again regular and pull-back
commutes with d. So ˜σ∗ω is regular on Ω with d˜σ∗ω = ˜σ∗dω. By deﬁnition
of regularity, we have
∫
¯∆ n+1
˜σ∗dω =
∫
∂ ¯∆ n+1
˜σ∗ω
when considering ¯∆n+1 as a linear simplex inRn+1 with the usual orientation.
So the formula of the theorem holds. □
Remark 1.6. TheC 2-condition is needed in order to make the notion of a
C 1-form and hence dω well-deﬁned. It could be relaxed to a manifold with
corners of class C 1 and ω regular in the sense of Whitney (see the proof
above). The C 2-case is enough for our purposes.
Remark 1.7. An alternative description of singular homology of semi-
algebraic spaces (or more generally, spaces deﬁnable in som e o-minimal
structure, see Chapter 3) using semi-algebraic (deﬁnable) maps without any
regularity assumptions is given in [Hub24]. Theorem 1.5 is u sed to deduce
Stokes’s Theorem in this setting.
