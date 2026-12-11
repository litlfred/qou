---
doc_id: arxiv-1504.00792v2
doc_title: "TheZ-invariant massive Laplacian on isoradial graphs"
section_id: sec-040-b-explicit-computations-of-the-green-function
section_title: "B Explicit computations of the Green function"
section_number: null
pages: 62-63
source_pdf: arxiv-1504.00792v2.pdf
source_sha256: 349ccc47386dea85
toc_source: outline
---
In this section, we explicitly compute values of the Green function along the diagonal and for
incident vertices. We use the explicit formula (19) of Theorem 12 and the residue theorem.
The second formula for incident vertices uses the symmetry of the Green function. Note that
it is not immediate that the two formulas (b) and (c) are indeed equal. The ﬁrst is more
useful in the proof of Theorem 12, the third is more attractive since it only involves the
half-angle θ.
Lemma 46.
1. Let x be a vertex of G. Then, the Green function on the diagonal at x is equal to:
Gm(x,x ) = k′K′
π . (70)
2. Let x and y be neighboring vertices in G, endpoints of an edge e in a rhombus spanned
by eiα, and eiβ, of half-angle θ = β−α
2 ∈ (0,K ) with y =x +eiα +eiβ, then we have the
following expressions for the Green function evaluated at (x,y ):
(a) Gm(x,y ) = H(α + 2K)−H(β + 2K)
sc(θ) + k′K′
π e(x,y)(2iK′),
(b) Gm(x,y ) = H(α)−H(β)
sc(θ) + K′
π dn
(α
2
)
dn
(β
2
)
,
(c) Gm(x,y ) =−H(2θ)
sc(θ) + K′
π dn(θ).
Proof of Point 1. Using expression (18), we have
Gm(x,x ) = k′
4iπ
∮
C
1du,
where C is any contour winding once vertically on T(k) (the contour can be anywhere, since
the integrand has no pole). Take for C a vertical segment and parametrize it by the ordinate
w = Im(u). Using that the length of C is 4K′ and that du =idw, one readily gets
Gm(x,x ) = k′
4iπ (i4K′) = k′K′
π .
Proof of Point 2. We ﬁrst prove (a). Using expression (19) and replacing the exponential
function by its deﬁnition, we need to compute
Gm(x,y ) =−k′2
4iπ
∮
γx,y
H(u) sc
(u−α
2
)
sc
(u−β
2
)
du.
62
where γx,y is a trivial contour containing the pole 2 iK′ of H and the poles α + 2K, β + 2K
of the exponential function. The residue of sc at K is−1/k′, see (51) or [AS64, Table 16.7],
from which we deduce that:
Resu=α+K
[
sc
(u−α
2
)]
=− 2
k′.
By the residue theorem, we thus have:
Gm(x,y ) =−k′2
2
(
− 2
k′ [H(α + 2K) sc(K−θ) +H(β + 2K) sc(K +θ)]
| {z }
residues at α + 2K and β + 2K
+ −2K′
k′π ex,y(2iK′)
| {z }
residue at 2iK′
.
)
(51)
= H(β + 2K)−H(α + 2K)
sc(θ) + k′K′
π ex,y(2iK′),
which concludes the proof of (a). Note that by Identity (54), e(x,y)(2iK′) = k′
dn(α
2 ) dn(β
2 ).
Expression (b) is obtained by symmetry of Gm, by exchanging the role of x and y, trans-
forming α and β intoα + 2K and β + 2K, respectively. Using Identity (52), one gets
e(y,x)(2iK′) = k′
dn(α+2K
2 ) dn(β+2K
2 )
= dn(α
2 ) dn(β
2 )
k′ .
To obtain (c) we again use Equation (19) but instead of the function H, we use the function
~H:
~H(u) =H(u−α).
Indeed, since ~H−H is an elliptic function, it satisﬁes the conditions required for Equation (19)
to hold, see Remark 13. After a change of variable v =u−α in the integral, we get
Gm(x,y ) =−k′2
4iπ
∮
γ
H(v) sc
(v
2
)
sc
(v− 2θ
2
)
dv,
which would be the integral expression giving (b) when α = 0, and β = 2θ. Expression (c) is
then obtained using the fact that H(0) = 0 and dn(0) = 1.
