---
doc_id: arxiv-2007.08280v4
doc_title: "EXPONENTIAL PERIODS AND O-MINIMALITY"
section_id: sec-014-2-o-minimal-structures
section_title: "O-minimal structures"
section_number: 2
pages: 12-16
source_pdf: 2007.08280v4.pdf
source_sha256: c482d3abac6921cb
toc_source: outline
---
For the purposes of our paper it is helpful to think of o-minim al geom-
etry as a generalisation of semi-algebraic geometry. The ca nonical refer-
ence for o-minimality is [vdD98]. Within the encyclopedia o f mathematics,
o-minimality is ﬁrmly rooted in the ﬁeld of mathematical log ic and more
particularly model theory. In this section we brieﬂy survey the essentials in
a fashion that is geared towards geometers with no background in model the-
ory. The reader is warned in advance that some of the deﬁnitio ns presented
below are severe mutations of more general concepts in model theory.
Deﬁnition 2.1 ([vdD98, Chapter 1, (2.1)]) . A structure on a non-empty
set R is a sequenceS = (Sm)m∈Z≥0 such that for each m≥ 0
EXPONENTIAL PERIODS AND O-MINIMALITY 13
(1)Sm is a boolean subalgebra of the power set P(Rm): that is, ∅∈
Sm, and Sm is closed under complements and binary unions and
intersections;
(2) if A∈S m, then R×A and A×R belong toSm+1;
(3){(x1,...,x m)∈Rm|x1 =xm}∈S m;
(4) if A∈S m+1, then π(A)∈S m, where π : Rm+1→Rm is the projec-
tion onto the ﬁrst m coordinates.
We are actually only going to need the case R = R, but in this section we
will present the deﬁnitions in the general setting.
Deﬁnition 2.2. Letk⊂ R be a subﬁeld. A structure that is relevant to the
topic of this paper is the structure of k-semi-algebraic sets over R consisting
of those subsets of Rm that are ﬁnite unions of sets of the form{
x∈ Rm|f1(x) =... =fk(x) = 0 and g1(x)> 0,...,g l(x)> 0
}
for some polynomials fi,gj∈k[X1,...,X m].
It is a non-trivial fact that the collection of semi-algebra ic sets satisﬁes
the ﬁnal condition in Deﬁnition 2.1. This result is known as t he Tarski–
Seidenberg theorem. The structure does not change when we re place k by
an algebraic subextension in R, hence we may assume k to be real closed.
A structure can often be “generated” by a smaller collection of sets.
This leads to the following concept (one that is more faithfu l to the model-
theoretic point of view). We follow the terminology of [vdD9 8].
Deﬁnition 2.3 ([vdD98, Chapter 1, (5.2)]) . A model theoretic structure
R = (R, (Si)i∈I, (fj)j∈J) consists of a non-empty setR, called its underlying
set, relationsSi⊂Rm(i) (fori∈I andm(i)∈ N0), and functionsfj : Rn(j)→
R (for j∈J and n(j)∈ N0). If n(j) = 0, we call fj a constant and identify
it with its unique value.
IfR = (R, (Si)i∈I, (fj)j∈J) is a model theoretic structure, and C⊂ R a
subset, then we denote the model theoretic structure ( R, (Si)i∈I, (fj)j∈J∪
(c)c∈C) byRC. The elements of C are called parameters.
Deﬁnition 2.4 ([vdD98, Chapter 1, (5.3)]) .
(1) Let R = (R, (Si)i∈I, (fj)j∈J) be a model theoretic structure. We
denote by Def(R) the smallest structure on R that contains the Si,
for i∈I, and the graphs of the functions fj (for j∈J).
(2) A subset A ⊂ Rm is called deﬁnable inR if A ∈ Def(R)m. A
function f : Rm→Rn is deﬁnable inR if its graph
Γ(f) ={(x,y )|y =f(x)}⊂ Rm×Rn =Rm+n
is deﬁnable inR. A point x∈Rm is deﬁnable inR if the singleton
{x}⊂ Rm is deﬁnable inR.
(3) Let C⊂ R be a subset. A subset/function/point is deﬁnable in R
with parameters from C or deﬁnable over C inR or C-deﬁnable in
R if it is deﬁnable in RC.
The following proposition serves two purposes: it makes the relation of
the previous deﬁnitions with logic apparent, and it is a usef ul result for
showing that certain sets are deﬁnable.
14 JOHAN COMMELIN, PHILIPP HABEGGER, AND ANNETTE HUBER
Remark 2.5 ([vdD98, Chapter 1, (5.9) Exercise 1]) . If the tuple R =
(R, (Si)i∈I, (fj)j∈J) is a model theoretic structure, and C ⊂ R a subset,
then a subset A⊂Rm is deﬁnable inR with parameters from C if and only
if there exists a deﬁnable B⊂ Rm+n and elements c1,...,c n∈C such that
A =
{
(a1,...,a m)∈Rm| (a1,...,a m,c 1,...,c n)∈B
}
.
Example 2.6. (1) From now on, we will denote by Ralg the model the-
oretic structure ( R,<, 0, 1, +,·) and (consistent with Deﬁnition 2.4)
for every subﬁeld k⊂ R we denote by Ralg,k the model theoretic
structure obtained from Ralg by adding elements in k as constants.
This is justiﬁed by the fact that the structure Def( Ralg,k) consists
precisely of thek-semi-algebraic sets introduced in Deﬁnition 2.2. In-
deed, they are deﬁned by ﬁrst-order formulas in the language of Ralg
with parameters from k.
(2) Let A⊂ Rm be ak-semi-algebraic set. Using Remark 2.5 it becomes
straightforward to show that the topological closure ¯A⊂ Rm is semi-
algebraic. Indeed
¯A =
{
x∈ Rm|∀ε∈ R,∃y∈A,ε> 0→|x−y|<ε
}
,
which is clearly a ﬁrst-order formula.
Remark 2.7. For our purposes it is essential to keep track of parameters.
For example, π is R-deﬁnable in Ralg but not Q-deﬁnable in Ralg. When
dealing with deﬁnable sets we usually explicitly mention th e scope of our
parameters.
Deﬁnition 2.8. We say that a model theoretic structure R expands the
structure ( R,<, 0, 1, +,·) if its underlying set is R, and if it contains the
relation <, the constants 0, 1, and the functions + ,· with their usual inter-
pretations.
Now we are ﬁnally ready for the central notion.
Deﬁnition 2.9 ([vdD98, Chapter 1, (3.2) and (5.7)]) . A model theoretic
structureR expanding (R,<, 0, 1, +,·) is o-minimal if the R-deﬁnable sub-
sets of R are exactly the ﬁnite unions of points and (possibly unbound ed)
open intervals in R.
Remark 2.10. Note that in this deﬁnition, Van den Dries considers R-deﬁ-
nable subsets of R inR. In particular, it is not required that every interval
is deﬁnable inR without introducing additional parameters.
Example 2.11. Since the R-semi-algebraic subsets of the real line are ex-
actly ﬁnite unions of points and (possibly unbounded) open intervals, we see
that Ralg is an o-minimal structure.
Note that N and Z are not deﬁnable subsets in any o-minimal structure,
because of the ﬁniteness condition in the deﬁnition. In part icular, the func-
tions sin: R→ R and exp: C→ C (after identifying C with R2) cannot be
deﬁnable in any o-minimal structure.
Deﬁnition 2.12. The model theoretic structure (R,<, 0, 1, +,·, exp) will be
denoted by Rexp. Here exp: R→ R is the real exponential function (and
not the complex one, this is important!).
EXPONENTIAL PERIODS AND O-MINIMALITY 15
Deﬁnition 2.13. LetFan be the collection of restricted analytic functions,
that is, functions f : Rm→ R that are zero outside [0 , 1]m and such that
f|[0,1]m can be extended to a real analytic function on an open neighbourhood
of [0, 1]m.
We denote by Ran the model theoretic structure ( R,<, 0, 1, +,·,Fan) and
by Ran,exp the model theoretic structure ( R,<, 0, 1, +,·,Fan, exp). Finally,
we denote byRsin,exp the model theoretic structure (R,<, 0, 1, +,·, sin|[0,1], exp).
For every subﬁeld k⊂ R, we denote by Rsin,exp,k the model theoretic struc-
ture where we adjoin all elements in k as parameters.
This is one of the protagonists in this paper.
Remark 2.14. The model theoretic structure Rsin,exp will be of most in-
terest to us. Note that if the bounded interval I ⊂ R is deﬁnable with
parameters in C, then the functions sin|I and cos|I are deﬁnable in Rsin,exp
with parameters inC. Indeed, one may use the identity sin2(θ)+cos 2(θ) = 1
to deﬁne cos(θ) for θ∈ [0, 1]. After that, cos(θ) can be arbitrarily extended
using cos(−θ) = cos(θ) and cos(2θ) = 2 cos2(θ)−1. This allows one to deﬁne
π: it is twice the smallest positive zero of cos. Finally, one c an deﬁne sin on
arbitrary bounded deﬁnable intervals by translating cos by π/2.
Theorem 2.15. The model theoretic structures Rexp, Ran, Ran,exp, and
Rsin,exp are o-minimal.
Proof. For Ran, the result was proven by Van den Dries in [vdD86] using a
theorem of Gabrielov. Wilkie proved that Rexp is o-minimal in [Wil96].
Building on Wilkie’s result (that was already announced in 1 991), Van
den Dries and Miller [vdDM94] showed that Ran,exp is o-minimal. Finally,
Rsin,exp is o-minimal because its deﬁnable sets are deﬁnable in the o-minimal
structure Ran,exp and it expands Ralg. □
Remark 2.16. A fundamental fact about o-minimal structures is that each
deﬁnable set is a ﬁnite disjoint union of basic building bloc ks called cells.
If the set is deﬁned over a subﬁeld k ⊂ R, then so are the cells. This
follows from the Cell Decomposition Theorem [vdD98, Chapte r 3, (2.11)].
Indeed, suppose the set is deﬁnable in a model theoretic stru cture that
expands (R,<, 0, 1, +,·). Then the cells arising from the Cell Decomposition
Theorem are deﬁned in the same model theoretic structure. In particular,
no additional constants are required to deﬁne the cells. For example, if a set
A is deﬁnable in Ralg,k then the cells in a cell decomposition can be chosen
to be deﬁnable in Ralg,k. In other words, these cells arise from polynomial
equalities and inequalities with coeﬃcients in k, see also [vdD98, Chapter 3,
(2.19) Exercise 4]. Using this theorem one can introduce a go od notion
of dimension of deﬁnable sets that behaves as one expects int uitively. For
example, if X is a non-empty deﬁnable set, then dim( ¯X /integerdivideX) < dim(X).
See [vdD98, Chapter 4] for details and other properties of th e dimension.
The cells in a decomposition of A are in general not uniquely determined by
A.
Remark 2.17. For the reader well versed in o-minimality we remark that
for the remainder of this text, our o-minimal structures wil l always expand
(R,<, 0, 1, +,·). In particular, a deﬁnable subset of Rn is connected if and
16 JOHAN COMMELIN, PHILIPP HABEGGER, AND ANNETTE HUBER
only if it is deﬁnably connected . Moreover, the word compact retains its
meaning from point set topology.
