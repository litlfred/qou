---
doc_id: arxiv-1602.04574v2
doc_title: "MULTISPECIES TOTALLY ASYMMETRIC ZERO RANGE PROCESS: II. HA T RELATION AND TETRAHEDRON EQUATION"
section_id: sec-015-53-bilinear-relations-at-q0
section_title: "Bilinear relations at q=0"
section_number: 5.3
pages: 13-15
source_pdf: arxiv-1602.04574v2.pdf
source_sha256: 8d11e367a3ac9634
toc_source: outline
---
T(z)0,...,0,s
0,...,0,r = 0 unless r ≥ s. Therefore specialization of (4.7) to q = 0 leads to
Corollary 5.4. For any r ∈ Z≥0, the q = 0 layer to layer transfer matrices obey the bilinear
relation ∑
r1,r2
r1+r2=r
x2r1 y2r2 T(x)0,...,0,r1
0,...,0,r1T(y)0,...,0,r2
0,...,0,r2 = (x ↔ y).
It is natural to substitute Proposition 5.2 into Corollary 5.4 and seek the consequence on the
TAZRP operators. The result is given by
Proposition 5.5 (Bilinear identities of TAZRP operators) . For any α,β ∈ (Z≥0)n,
x|β| ∑
(γ,δ )≥(α,β)
Xγ(x)Xδ(y) = ( x ↔ y), (5.4)
where (γ, δ) ≥ (α, β) has been deﬁned around (2.1).
Proof. Fix α,β ∈ (Z≥0)n. Set r = |β| and consider Corollary 5.4 with respect to this r:
x2rT(x)0,...,0,r
0,...,0,rT(y)0,...,0,0
0,...,0,0 +
∑
r1<r,r2>0
r1+r2=r
x2r1 y2r2T(x)0,...,0,r1
0,...,0,r1T(y)0,...,0,r2
0,...,0,r2 = (x ↔ y). (5.5)
The ﬁrst term here is calculated by applying Proposition 5.2 as
xr ∑
γ,δ
Xγ(x)Xδ(y) ⊗
(
⊗n≥i≥1(a+)γ≥i(a−)r(a+)δ≥i
)
⊗
n−1
/bracehtipdownleft /bracehtipupright/bracehtipupleft /bracehtipdownright
(a+)r ⊗ · · · ⊗ (a+)r ⊗1⊗N , (5.6)
where the sum is over γ, δ ∈ (Z≥0)n and ⊗n≥i≥1 is arranged from i = n in the left to i = 1 in the
right. As this term exempliﬁes, the rightmost n − 1 + N components only yield a common overall
factor free from x, y for all the terms appearing in (5.5). Therefore we omit them in the se quel and
call the resulting rightmost part ⊗n≥i≥1(· · · ) as the diagonal component.
From (2.4) the product ( a+)f (a−)r(a+)g is reduced to ( a+)f (a−)r−g if r ≥ g and ( a+)f +g−r if
r ≤ g. According to this alternative, (5.6) is expanded, in view of δ≥n ≤ · · · ≤ δ≥1, as
xr
n∑
m=0
∑
γ,δ
δ≥m+1<r≤δ≥m
Xγ(x)Xδ(y) ⊗
[
γ≥n . . . γ ≥m+1 γ≥m +δ≥m−r . . . γ ≥1 +δ≥1−r
r−δ≥n . . . r −δ≥m+1 0 . . . 0
]
, (5.7)
where δ≥0 = ∞, δ≥n+1 = −1 and
[
fn,...,f1
gn,...,g1
]
= ⊗n≥i≥1(a+)fi (a−)gi . We will only encounter the
situation gn ≥ · · · ≥ g1 in the sequel. Notice that the second term in (5.5) and the m = 0 term in
(5.7) have the diagonal component of the form
[
fn,...,f1
gn,...,g1
]
with ∀gi ≥ 1 only, whereas the m ∈ [1, n]
terms in (5.7) contain those with gn ≥ · · · ≥ gm+1 > g m = · · · = g1 = 0. At this point we utilize
14 ATSUO KUNIBA, SHOUYA MARUYAMA, AND MASATO OKADO
the fact that {(a+)f (a−)g|f, g ∈ Z≥0} forms a basis of A0. See the remark after (2.4). Thus (5.5)
leads to the separated identities for each m ∈ [1, n]:
xr ∑
γ,δ
δ≥m+1<r≤δ≥m
Xγ(x)Xδ(y) ⊗
[ γ≥n . . . γ ≥m+1 γ≥m+δ≥m−r . . . γ ≥1 +δ≥1−r
r−δ≥n . . . r −δ≥m+1 0 . . . 0
]
= (x ↔ y). (5.8)
One can further separate (5.8) according to the diagonal compon ent.
(i) Case r = |β| > 0. There is a unique l ∈ [1, n] such that β = (0, . . . ,0, βl, . . . , βn) and βl > 0.
Pick the terms in the left hand side of (5 .8)|m=l whose diagonal component is
[ α≥n . . . α ≥l+1 α≥l +β≥l−r . . . α ≥1+β≥1−r
r−β≥n . . . r −β≥l+1 0 . . . 0
]
. (5.9)
It amounts to imposing the following conditions on the sum xr ∑
γ,δ Xγ(x)Xδ(y):
γj + δj = αj (j ∈ [1, l − 1]), γ l + δl = αl + βl, δ l ≥ βl, (γj , δj) = ( αj , βj) ( j ∈ [l + 1, n]).
By (2.1) this is nothing but ( γ, δ) ≥ (α, β), proving (5.4).
(ii) Case r = |β| = 0. We have β = 0 ∈ (Z≥0)n. Pick the terms in the left hand side of (5 .8)|m=n
whose diagonal component is (5 .9)|β=0,r=0. It leads to the sum xr ∑
γ,δ Xγ(x)Xδ(y) with the
condition γj + δj = αj for j ∈ [1, n]. Again by (2.1) this is equivalent to ( γ, δ) ≥ (α, β = 0). □
Proof of Theorem 2.3 . Diﬀerentiate (5.4) with respect to x and set x = y = z. The result reads
z
∑
(γ,δ )≥(α,β)
(X ′
γ(z)Xδ(z) − Xγ(z)X ′
δ(z)) = −|β|
∑
(γ,δ )≥(α,β)
Xγ(z)Xδ(z). (5.10)
Let {(α(i), β(i))} be the set of minimal elements in {(γ, δ)|(γ, δ) > (α, β)} with respect to ≥.
By the deﬁnition ( α(i), β(i)) > (α, β) and |β(i)| = |β| + 1 are valid. Here is an n = 2 example
for ( α, β) = ((1 , 2), (0, 0)), where the elements in {(γ, δ)|(γ, δ) > (α, β)} are partially ordered as
follows:
((1, 2), (0, 0))
✒
((0, 2), (1, 0))
■
((1, 1), (0, 1))
✒
((0, 1), (1, 1))
■
((1, 0), (0, 2))
■
((0, 0), (1, 2))
Here (γ, δ) → (α, β) denotes (γ, δ) ≥ (α, β). The minimal elements are ((0 , 2), (1, 0)) and ((1, 1), (0, 1)).
We consider the relation (5 .10)|(α,β)→(α(i),β(i)) and subtract it from (5 .10) for all the minimal ele-
ments (α(i), β(i)). In the process each ( γ, δ)-term in (5.10) except ( α, β) is subtracted exactly once
because {(α, β)|(γ, δ) ≥ (α, β)} with ﬁxed ( γ, δ) is a totally ordered set with respect to ≥ and
therefore, any ( γ, δ) such that ( γ, δ) > (α, β) has the unique minimal element ( α(i), β(i)) satisfying
(γ, δ) ≥ (α(i), β(i)). Thus the subtraction yields
z(X ′
α(z)Xβ(z) − Xα(z)X ′
β(z)) =
∑
(γ,δ )>(α,β)
Xγ(z)Xδ(z) − |β|Xα(z)Xβ(z)
=
∑
γ,δ
hα,β
γ,δ Xγ(z)Xδ(z)
(5.11)
owing to (2.2). The proof is ﬁnished by setting z = 1 in (5.11). □
MULTISPECIES TAZRP II 15
One may undo the specialization to z = 1 in (2.6) and consider the z-dependent matrix product
Tr(Xσ1 (z) · · ·XσL (z)). The Baxterized hat relation (5.11) tells that it still satisﬁes the s teady state
probability condition. However, by the uniqueness of the steady st ate, it coincides with the z = 1
case up to an overall power of z.
