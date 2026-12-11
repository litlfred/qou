---
doc_id: arxiv-2509.02365v3
doc_title: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors"
section_id: sec-024-crossings
section_title: "Crossings"
section_number: null
pages: 32-34
source_pdf: 2509.02365v3.pdf
source_sha256: a6ec49b1d8cc3b2e
toc_source: outline
doc_brief: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors — We deﬁne a sequence of invariants Zψ N of tangles with ﬂat sl2 connections (i.e."
---
The value of Iψ on a crossing is a particular normalization of the Chern-Simons invariant of an
ideal octahedron, which we divide it into four ideal tetrahedra. The value on each can be computed
using a special function called the dilogarithm. We discuss our variant
λ(ζ) = Li2(e2πiζ)
2πi
+ ζ log(1 −e2πiζ)
of the dilogarithm further in Appendix A. Here we observe that eλ is a meromorphic function so
we do not need to consider any further branch cuts.
Deﬁne functions of complex parameters β = (β1, β2, β3, β4) and µ = (µ1, µ2) by
Ω+
N(µ|β) := λ(β4 −β1) + λ(β2 −β3 + µ2 −µ1)
−λ(β4 −β3 + µ2) −λ(β2 −β1 −µ1)
−µ1(β3 −β1) + µ2(β4 −β2) + µ1µ2
(4.1)
Ω−
N(µ|β) := λ(β3 −β4 + µ1) + λ(β1 −β2 −µ2)
−λ(β2 −β4) −λ(β3 −β2 + µ1 −µ2)
+ µ1(β3 −β1) −µ2(β4 −β2) −µ1µ2
(4.2)
Deﬁnition 4.2. Let X = (X, χ, µ) be a colored crossing of sign ϵ. Write χi = (ai, bi) for the
parameters determining the domain and codomain vector spaces Γ. We deﬁne
Iψ(X, χ, µ) : Iψ(χ1) ⊗Iψ(χ2) ⊗→Iψ(χ4) ⊗Iψ(χ3)
to be the linear map
(4.3)
|β1⟩⊗|β2⟩7→exp(Ωϵ
N(µ|β)) |β4⟩⊗|β3⟩
As discussed below this braiding is still well-deﬁned at a pinched crossing. At such a crossing
the segment parameters are b2 = b1m1, b3 = b1 + m2, and b4 = b2, so the natural choice of
logarithms is
β2 = β1 + µ1, β3 = β1 + µ2, β4 = β1
and then
Ωϵ
N(µ1, µ2|β1, β1 + µ1, β1 + µ2, β1) = ϵµ1µ2
Theorem 4.3. Iψ(X, χ, µ) is a well-deﬁned linear map for any coloring (χ, µ). It depends on the
log-meridians as
(4.4)
Iψ(X, χ, µ1 + k1, µ2 + k2) = ℓ2k1
1
(X, χ)ℓ2
2k2(X, χ)Iψ(X, χ, µ1, µ2)
for the longitudes ℓ2
i of Deﬁnition 2.22. These maps are holomorphic sections of a line bundle over
the space A(X) of admissible colorings.
⌟
4. The Chern-Simons invariant Iψ of a tangle
32
Proof. By Lemma A.1 the matrix coeﬃcients eΩ+
N , and eΩ−
N are meromorphic functions on C6.
Thought of as functions on C6 they can have poles when the logarithms
ζ0
N = β4 −β1,
ζ0
W = β2 −β1 −µ1,
ζ0
S = β2 −β3 + µ2 −µ1,
ζ0
E = β4 −β3 + µ2
of the shape parameters (2.11–2.14) are integers. We need to check that none of these poles occur
on the subspace corresponding to admissible colorings of X. As discussed in Section 2.3, the ζ0
i
are integers (i.e. the z0
i are 1) only at pinched crossings, where all four are integers simultaneously.
It is not hard to use equation (A.2) to show that the poles of the four eλ terms cancel so eΩϵ
N is
well-deﬁned at every admissible coloring.
Next we need to check that the values of Iψ(X) have the right quasi-periodicity behavior.
This follows from checking that the expression (4.3) transforms correctly when we change the βi
by integers, and in turn this follows from Corollary 2.14.
For example, suppose we have a positive crossing. Label the segment and region parameters bi
and aj as in Figure 1. Let β = (β1, . . . , β4) be a choice of logarithms of the segment parameters
and β′ be the same choice except that β′
1 = β1 + 1. Then by equation (A.2)
eΩ+
N(µ|β′) = eΩ+
N(µ|β)m1
1 −b2/b1m1
1 −b4/b2
while
|β1 + 1⟩= aW/aN |β1⟩.
The required equation
aW
aN
= m1
1 −b2/b1m1
1 −b4/b2
follows from Corollary 2.14. The other cases are similar.
The dependence on the log-meridians follows from similar computations. For example, at a
positive crossing replacing µ1 with µ1 + 1 gives a factor of
1 −z0
W
1 −z0
S
m2
b1
b3
= aS
aW
b1
b3
which by Example 2.23 is the value of ℓ2
1 on a positive crossing.
Finally, we explain why the braidings are sections of a line bundle. For any coloring χ of X
there is a vector space of linear maps
Iψ(χ1) ⊗Iψ(χ2) ⊗→Iψ(χ4) ⊗Iψ(χ3)
depending on a choice of log-meridians that transform as in (4.4). Together these give a line bundle
over A(X) and χ 7→Iψ(X, χ) is a section of this line bundle. Because the exp Ω±
N(µ|β) are
holomorphic functions of the parameters µ, β it is a holomorphic section.
As before we can think of think of the braiding as a section of a line bundle Iψ(X) →A(X)
over the space of admissible shadow colorings of a crossing. The segment log-parameters βi
are “local coordinates” for the endpoints of then tangle, while the meridian-log parameters µij
correspond to the boundary of a regular neighborhood of X.
4. The Chern-Simons invariant Iψ of a tangle
33
[GTZ15] S. Garoufalidis, D. P. Thurston,
and C. K. Zickert, “The complex volume
of SL(n, C)-representations of 3-manifolds”.
arXiv doi
[Zic16] C. K. Zickert, “Ptolemy coordinates,
Dehn invariant and the A-polynomial”. arXiv
doi
