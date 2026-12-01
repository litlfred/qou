---
doc_id: arxiv-math-ph-0202018v1
doc_title: "arXiv:math-ph/0202018v1 13 Feb 2002"
section_id: sec-017-8-convexity
section_title: "Convexity"
section_number: 8
pages: 21-22
source_pdf: arxiv-math-ph-0202018v1.pdf
source_sha256: 4546c8d54c10b8aa
toc_source: inferred
---
Proposition 8.1 When parametrized by the rhombus angles the set of isoradial em-
beddings of a graph G is convex.
Proof: Each rhombus has angle in [0 , π]. The set of allowed angles is the subset of
[0, π]|E| deﬁned by the linear constraints that the sum of the angles ar ound each vertex
be 2 π. It is therefore convex. □
Theorem 8.2 A periodic graph which has an isoradial embedding has a uniqu e critical
weight function ν maximizing det1 ¯∂, and a unique critical weight function c maximizing
det1 ∆ .
Proof: Given that the set of critical weight functions is convex, an d Z := det 1 ¯∂ or
det1 ∆ is continuous as a function of the rhombus angles, we know th at Z attains its
maximum. To show unicity, it suﬃces to show that log Z is a strictly concave function
of the rhombus angles. Suppose there are n rhombi in a fundamental domain. Then
log Z is the sum over the rhombi in the fundamental domain of a funct ion depending
only on the rhombus angle. Moreover, the functions
fD(θ) = 1
π L(θ) + θ
π log 2 sin θ
and
fT (θ) = 2
π
(
L(θ) + L( π
2 − θ)
)
+ 2θ
π log tan θ
are strictly concave as a function of θ. So we can view log Z as a function on [0 , π]n
(the set of rhombus angles), subject to the linear restricti ons that the sum of the
angles around each vertex be 2 π. Thus log Z is the restriction to a linear subspace of a
strictly concave function on [0 , π]n. As such it is strictly concave and so has a unique
maximum. □
What are the geometric intepretations of these maxima?
