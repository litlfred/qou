---
doc_id: arxiv-2509.02365v3
doc_title: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors"
section_id: sec-025-recovering-the-standard-chern-simons-invariant
section_title: "Recovering the standard Chern-Simons invariant"
section_number: null
pages: 34-35
source_pdf: 2509.02365v3.pdf
source_sha256: a6ec49b1d8cc3b2e
toc_source: outline
doc_brief: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors — We deﬁne a sequence of invariants Zψ N of tangles with ﬂat sl2 connections (i.e."
---
Before we prove that Iψ is a tangle invariant we explain why it recovers the Chern-Simons invariant.
Let τ be an ideal triangulation of a cusped 3-manifold M. Choosing shape parameters zj
i indexed by
the tetrahedra i of τ satisfying Thurston’s gluing equations determines a hyperbolic structure on M.
Neumann [Neu04] explains how to compute the Chern-Simons invariant of M using the additional
data of a ﬂattening, which is a choice of logarithms of the z0
i and z1
i satisfying a logarithmic form
of the gluing equations. The usual gluing equations say the product of shapes around each edge
class is 1, so the logarithmic gluing equations require that the sum of the logarithms is 0. In our
normalization the Chern-Simons invariant of a tetrahedron with ﬂattening ζ0, ζ1 is
(4.5)
S(ζ0, ζ1) := λ
ζ0
+ πiζ0ζ1
not simply λ
ζ0
. The extra term πiζ0ζ1 has some factors that cancel out over the triangulation
(as in the proof of Theorem 4.8) and some that combine with ψ to give the quadratic terms in the
octahedral functions Ω±
N of equations (4.1) and (4.2).
Let D = (D, ρ, u) be a shadow-colored diagram of a link L. Suppose that no crossing of D is
pinched. Then if τD is the associated octahedral decomposition of ML Theorem 2.13 says that the
shapes (2.11–2.14) determined by ρ and u give a solution of Thurston’s gluing equations for τD.
Choose log-meridians µi for D. Choose logarithms αj of the region parameters of D and κX of
the parameters KX occurring at each crossing X. We can use these to determine log-parameters
ζ0
N = ϵ(β2′ −β1)
ζ1
N = (κX −αN)
(4.6)
ζ0
W = ϵ(β2 −β1 −µ1)
ζ1
W = (κX −αW + ϵµ1)
(4.7)
ζ0
S = ϵ(β2 −β1′ + µ2 −µ1)
ζ1
S = (κX −αS + ϵ(µ1 −µ2))
(4.8)
ζ0
E = ϵ(β2′ −β1′ + µ2)
ζ1
E = (κX −αE −ϵµ2)
(4.9)
for each tetrahedron at each crossing X, hence for all of τD. It is obvious that e2πiζj
i = zj
i for the
shape parameters (2.11–2.14).
Lemma 4.4. The logarithms of the shape parameters deﬁned above give a ﬂattening of τD.
⌟
Proof. The parameters ai, bj, mk, KX are a version of the deformed Ptolemy coordinates [GTZ15;
Zic16] of τD, so taking logarithms as above will automatically give a ﬂattening. One can see this
directly by using the same arguments as in [McP22b, Theorem 4.2].
Proposition 4.5. The dilogarithm sum S(τD) associated to the ﬂattened ideal triangulation τD
agrees with Iψ:
Iψ(D, µ) = exp(S(τD) + ψ( D))
where ψ is the correction term discussed in Section 1.1.
⌟
Proof. Given our ﬂattening the ideal octahedron at a crossing of sign ϵ has Chern-Simons invariant
ϵ

S(ζ0
N, ζ1
N) + S(ζ0
S, ζ1
S) −S(ζ0
W, ζ1
W) −S(ζ0
E, ζ1
E)

As discussed in the introduction we want to adjust by the correction term ψ. Using the formula for
ℓ2 in Section 3.5 we see that the log-longitudes for the parts of the link at the crossing are
λ1 = ϵ(β3 −β1) + αS −αW
2
λ2 = ϵ(β2 −β4) + αE −αS
2
4. The Chern-Simons invariant Iψ of a tangle
34
[GZ07] S. Goette and C. K. Zickert, “The ex-
tended Bloch group and the Cheeger-Chern-
Simons class”. arXiv doi
Thus, after adding ψ := 2πi(µ1λ1 + µ2λ2) we can now compute that
ϵ

S(ζ0
N, ζ1
N) + S(ζ0
S, ζ1
S) −S(ζ0
W, ζ1
W) −S(ζ0
E, ζ1
E)

+ ψ
= ϵ

λ
ζ0
N

+ λ
ζ0
S

−λ
ζ0
W

−λ
ζ0
E

+ ϵπi

ζ0
Nζ1
N + ζ0
Sζ1
S −ζ0
Wζ1
W −ζ0
Eζ1
E

+ ψ
= Ωϵ
N(µ|β) + ϵπi

αNζ0
N + αSζ0
S −αWζ0
W −αEζ0
E

+ πi [µ1(αS −αW) + µ2(αE −αS)]
When summing this over every crossing in the diagram we get a logarithm of Iψ(D, µ) plus some
extra terms: we explain why these cancel.
The terms µ1(αS −αW) and µ2(αE −αS) cancel for the same reason the region parameters
drop out of the product in Lemma 2.24.
If we group the terms ±αζ0 by region each region j of D corresponds to a term of the form
αj
P
k ϵkζ0
k where k ranges over the corners of j and the ϵk are signs depending on the orientations
of the edges at the corner. As in [McP22b, Theorem 4.2] one can work out that P
k ϵkζ0
k = 0 is
the gluing equation for the edge class associated to the region j. It holds by Lemma 4.4 and the
coeﬃcient of αj vanishes as required.
Example 4.6. Suppose ρ ∈R(L) is a boundary-parabolic representation of a link L. In this case
there is a unique decoration and the meridian and longitude eigenvalues are both ±1. Thus ℓ2
i = 1
for every component of L, so by Theorem 4.8 below Iψ(L, ρ, µ) is independent of the choice of
µ. The correction term eψ is a power of i, and the complex number 2πi log Iψ(L, ρ) ∈C/π2Z is
exactly the PSL2(C) complex volume cvol of Inoue and Kabaya [IK14]. log Iψ(L, ρ) is deﬁned
modulo 2πi and not πi/2 because we added the correction term ψ. This lift is related to using
a SL2(C) (not PSL2(C)) representation and using the dilogarithm (4.5) corresponding to an
extension [GZ07] of the Bloch group used by Neumann [Neu04].
Example 4.7. Suppose Dehn surgery along the framed, oriented link L gives a 3-manifold M.
If ρ maps the distinguished longitudes li of L to the identity matrix it induces a representation
ρ : π1(M) →SL2(C). Again this means that ℓ2
i = 1 for every component of L and Iψ(L, ρ, µ)
does not depend on µ. Now 2π log Iψ(L, ρ) is the complex Chern-Simons invariant of (M, ρ) as
in [Neu04, Theorem 14.5]. Note that even though ℓ2
i = 1 the ﬁlling correction ψ is not necessarily
0 as the log-longitudes induced by a choice of logarithms βj of the segment parameters may be
nonzero integers.
When ρ is a general representation of ML that may not admit a Dehn ﬁlling we interpret
Iψ(L, ρ, µ) as the complex Chern-Simons invariant of a ﬂat connection θ with holonomy ρ
on ML whose behavior on ∂ML is determined by µ. To make this interpretation precise we
would need to work out precisely how the log-meridians determine boundary conditions for ﬂat
connections and do some integrals. This should be possible by extending the methods of Kirk and
Klassen [KK93] and Marché [Mar12]. For links some unpublished work of Goerner and Zickert
deﬁnes a similar invariant of link exteriors [Zickert, personal communication, 2021].
