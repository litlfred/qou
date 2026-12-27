---
doc_id: arxiv-math-0601019v1
doc_title: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006"
section_id: sec-007-front-matter-page-8
section_title: "Front matter (page 8)"
section_number: null
pages: 8-8
source_pdf: 0601019v1.pdf
source_sha256: c08f79d3b76a8398
toc_source: inferred
doc_brief: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006 — Periodic Schur process is a generalization of the Schur proc ess intro- duced in [OR1] (math.CO/0107056)."
---
8 ALEXEI BORODIN
4 3 3 2 1 1
34
1
12245
We will denote by N the period of the sequences above. For any integer m, let
m(N ) be the smallest positive integer such that m ≡m(N ) mod N .
Proposition. For any proﬁle {A[k]}N
k=1, {B[k]}N
k=1 as above we have
∑
cylindric partitions π
of the given proﬁle
s|π| =
∏
n≥1
1
1 −snN
∏
p∈1,N:A[p ]=1
q∈1,N :B[q ]=1
1
1 −s(p−q)(N )+(n−1)N .
Here | · | denotes the norm (=the sum of ﬁlling numbers ) of cylindric partitions.
We were unable to ﬁnd this formula in the literature, although it may we ll fol-
low from more reﬁned results of [GK]. In the limit when the radius of the cylinder
becomes large, if A = (1,..., 1, 0,..., 0), B = (0,..., 0, 1,..., 1), and κ remains
bounded away from 0 and ∞ (this means that the boundary of the cylindric par-
titions locally looks like the boundary of the quarter plane), the form ula of the
proposition reproduces the celebrated formula of MacMahon for t he sum of the
weightssnorm over all plane partitions.
The applicability of the periodic Schur process to cylindric partitions f ollows
from the following basic property of the skew Schur functions evalu ated at a single
indeterminate x: sκ/ν(x) = x|κ|−|ν| if κ ≻ ν and 0 otherwise. One readily checks
that the periodic Schur process with t =sN and specializations a[k] and b[k] being
the evaluations at skA[k] and s−kB[k], respectively, for all k = 1,...,N , is exactly
the measure const ·snorm on cylindric partitions with a ﬁxed proﬁle described by
{A[k]} and {B[k]}. From now on we will use the term “uniform measure” for this
distribution.
The above observation implies that Theorem A provides a determinan tal formula
for correlation functions of the shift-mixed modiﬁcation of the unif orm measure on
cylindric partitions. 7 Our next goal is to explain what happens to Theorem B.
In order to state our next result, we need to introduce a curve Γ κ in the complex
plane via (here κ is a positive parameter)
Γ κ =
{
−
sin ϕ
1+κ
sin ϕ
1+κ −1
eiϕ |ϕ ∈ [−π,π ]
}
.
This is a piecewise smooth closed curve which has a corner-like singular ity at the
point 1. We orient Γ κ counterclockwise.
Forσ ≤ τ set A(σ,τ ] = ∑ τ
k=σ+1A[k], and similarly for B(σ,τ ]. The the slope
κ is equal to B(0,N ]/A(0,N ].
7By correlation functions of the uniform measure on cylindri c partitions we mean the corre-
lation functions of the corresponding periodic Schur proce ss, and similarly for the shift-mixed
versions.
