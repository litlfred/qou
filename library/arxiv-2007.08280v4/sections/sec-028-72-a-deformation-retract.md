---
doc_id: arxiv-2007.08280v4
doc_title: "EXPONENTIAL PERIODS AND O-MINIMALITY"
section_id: sec-028-72-a-deformation-retract
section_title: "A deformation retract"
section_number: 7.2
pages: 46-47
source_pdf: 2007.08280v4.pdf
source_sha256: c482d3abac6921cb
toc_source: outline
---
tion, a complex K can be identiﬁed with a closed complex. The arguments
are similar to the ones in [vdD98, Chapter 8, (3.5)]. Compare also with
Friedrich’s [HMS17, Proposition 2.6.9] and its proof, [HMS 17, p 69].
If σ is a simplex in RN, then b(σ) denotes its barycenter. Let K⊂ RN
be a complex. We denote by β(K) its barycentric subdivision as deﬁned in
[vdD98, Chapter 8, (1.8)]. Note that |K| =|β(K)|.
We deﬁne the closed core of a complex K as
cc(K) ={σ∈K|K contains all faces of σ}.
Then cc(K) is a subcomplex of K. It is a closed complex by deﬁnition.
But it can be empty: consider a complex consisting of a single simplex of
positive dimension. This problem is remedied by passing to t he barycentric
subdivision. More precisely, if K is non-empty, then cc(β(K)) is non-empty.
Indeed, the barycenter b(σ) of σ∈ K deﬁnes a face (b(σ)) of β(K), which
lies in cc(β(K)).
Finally, note that if L is a subcomplex of K, then β(L)⊂ β(K) and
cc(L)⊂ cc(K), so we have cc(β(L))⊂ cc(β(K)).
Proposition 7.7. Let K be a complex. There exists a ˜k-semi-algebraic
retractionr :|K| =|β(K)|→| cc(β(K))| with the following properties.
(i) For each x∈|K| the half open line segment [x,r (x)) is contained in
the simplex of β(K) containingx.
(ii) The map
H(x,t ) = (1−t)x +tr(x)
is a ˜k-semi-algebraic strong deformation retraction H :|K|× [0, 1]→
|K| onto|cc(β(K))|.
We use a variation of the arguments found in [vdD98, Chapter 8 , §3].
Proof. Letb =b(σ) be a vertex ofβ(K). As in loc. cit. we deﬁne a continuous
semi-algebraic function
λσ :|K| =|β(K)|→ [0, 1]
which vanishes on|τ| ifb is not a vertex ofτ∈β(K) and equals the barycen-
tric coordinate with respect to b if it is.
Let us deﬁne furthermore
Λ(x) =
∑
σ∈K
λσ(x).
We claim that Λ( x) > 0 for all x∈ |K|. Indeed, x is contained in a
simplex (b(σ0),...,b (σn)) of β(K); here σ0<··· <σ n are open simplices of
K and σn∈ K. In particular, λσn(x) > 0. Thus the contribution coming
from σn to the sum Λ(x) is strictly positive. As all other contributions are
non-negative we ﬁnd Λ(x)> 0, as desired.
We are ready to deﬁne r(x) for x∈|K| as
r(x) =
∑
σ∈Kλσ(x)b(σ)
Λ(x) .
Thusr :|K|→ RN is ˜k-semi-algebraic and continuous.
EXPONENTIAL PERIODS AND O-MINIMALITY 47
Let us verify that r(|K|)⊂| cc(β(K))|. Say x∈|K| and let σ0,...,σ n be
as before. Say σ∈ K. We recall that λσ(x) > 0 if and only if σ is among
{σ0,...,σ n}. Let σi0 <··· < σik =σn be those among the σ0,...,σ n that
lie in K. So r(x) = ∑ k
j=0αjb(σij) with coeﬃcients αj ∈ [0, 1] such that∑ k
j=0αj = 1. Observe that αj > 0 since x ∈ (b(σ0),...,b (σn)). Thus
r(x)∈ (b(σi0),...,b (σik)). Finally, b(σij)∈ σij ∈ K for all j. Therefore,
β(K) contains all faces of the simplex ( b(σi0),...,b (σik)) which must thus
be an element of cc( β(K)). We conclude r(x)∈| cc(β(K))|. So the target
of r is cc(β(K)), as claimed.
Moreover, (b(σi0),...,b (σik)) is a face of (b(σ0),...,b (σn))∈β(K), hence
by convexity the ray [x,r (x)) is in the simplex of β(K) containing x.
We now verify thatr is a retraction. We still assumex∈ (b(σ0),...,b (σn))
as above. Note that x = ∑
σ∈Kλσ(x)b(σ) and ∑
σ∈Kλσ(x) = 1. If λσ(x)>
0 for some σ∈K, then σ is among σ0,...,σ n. Hence
n∑
i=0
λσi(x)b(σi) =x and
n∑
i=0
λσi(x) = 1.
Now suppose x∈| cc(β(K))|. By deﬁnition, β(K) contains all faces of
(b(σ0),...,b (σn)). In particular, b(σi)∈|K| and hence σi∈K for all i. So
Λ(x) = 1 and r(x) =x. In particular, r is a retraction.
For allx∈ (b(σ0),...,b (σn))∈β(K) and all t, we ﬁnd that
(1−t)x +tr(x) =
n∑
i=0
((1−t)Λ(x) +twσi(x))λσi(x)
Λ(x) b(σi),
wherewσi is constant 1 ifσi∈K and constant 0 else. If t∈ [0, 1) each factor
in the sum on the right is strictly positive and their sum is 1. This implies
(1−t)x +tr(x)∈ (b(σ0),...,b (σn)). As we have seen before, r(x) = x for
x∈| cc(β(K))|. Altogether, this proves claim (ii). □
