---
doc_id: arxiv-hep-th-9810250v1
doc_title: "3-Sasakian Manifolds"
section_id: sec-018-5-killing-spinors-and-g2-structures
section_title: "Killing Spinors and G2-Structures"
section_number: 5
pages: 29-31
source_pdf: 9810250v1.pdf
source_sha256: 6fa5866a408150bc
toc_source: inferred
doc_brief: "3-Sasakian Manifolds — 34 sections: Front matter; Deﬁnitions and Basic Properties; Sasakian Manifolds"
---
In this section we discuss some additional properties of Sasakian and Sasakian-Einstein
manifolds which are connected with spin structure and eigenvalues of the Dirac operator
5.1 Killing Spinors
Definition 5.1.1: Let (M, g) be a complete n-dimensional Riemannian spin manifold,
and let S(M) be the spin bundle of M and ψ a smooth section of S(M). We say that ψ
is a Killing spinor if
5.1.2
∇Xψ = α·X·ψ,
∀X ∈Γ(TM),
where ∇is the Levi-Civita connection of g and X ·ψ denotes the Cliﬀord product of X
and ψ. We say that ψ is imaginary when α ∈Im(C∗), ψ is parallel if α = 0 and ψ is real
if α ∈Re(C∗).
From the point of view of Einstein geometry the importance of Killing spinors is an
immediate consequence of the following theorem of Friedrich [Fr]:
Theorem 5.1.2: Let (M, g) be an n-dimensional; complete Riemannian spin manifold
with a Killing spinor. Then M is Einstein with Einstein constant λ = 4(n −1)α2. In
particular, when α ∈Re(C∗), M is compact of positive scalar curvature.
On the other hand, Friedrich showed that if M is a compact spin manifold of positive
scalar curvature and R0 is the minimum of the scalar curvature, then for all eigenvalues
β of the Dirac operator D one has β2 ≥1
4
nR0
n−1 [Fr 1]. If the equality holds than it follows
that the corresponding eigenspinor must be a Killing spinor with α = ± 1
2[
R0
n(n−1)]1/2. We
have the following important property of manifolds with Killing spinors [B-G-F-K]:
Theorem 5.1.3: Let (M n, g) be a connected Riemannian spin manifold admitting a non-
trivial Killing spinor with α̸ = 0. Then (M, g) is locally irreducible. Furthermore, if M is
locally symmetric, or n ≤4, then M is a space of constant sectional curvature equal 4α2.
From now on we will be interested only in the case of real Killing spinors. It was
Friedrich and Kath [Fr-Kat 1-2] who ﬁrst noticed that in some low odd dimensions the
existence of real Killing spinors leads naturally to the existence of Sasakian-Einstein or
3-Sasakian structures. Later, the problem found a simple classiﬁcation in terms of the
holonomy of the associated metric cone C(M) [B¨ar]. First, we have the following deﬁnition:
Definition 5.1.4: We say that M is of type (p, q) if it carries exactly p linearly indepen-
dent real Killing spinors with α > 0 and exactly q linearly independent real Killing spinors
with α < 0, or vice versa.
For, example, the standard sphere Sn is of type (2[n/2], 2[n/2]). B¨ar shows that when
M admits a real Killing spinor then the cone (C(M), ¯g) has a parallel spinor. In particular,
C(M) is always Ricci-ﬂat and, when M is simply-connected, then only a few holonomy
groups Hol(¯g) are possible [Wan 3]:
Theorem 5.1.5: Let (M n, g) be a simply-connected Riemannian spin manifold admitting
a non-trivial Killing spinor and let Hol(¯g) be the holonomy group of the metric cone
(C(M), ¯g). Then there are only the following 6 possibilities for the triple
n, Hol(¯g), (p, q)

:
(1) n arbitrary,
Hol(¯g) = id,
(p, q) = (2[n/2], 2[n/2]),
(2) n = 2m + 1, m even,
Hol(¯g) = SU(m + 1),
(p, q) = (1, 1),
29
(3) n = 4m + 3,
Hol(¯g) = SU(2m + 2),
(p, q) = (2, 0),
(4) n = 4m + 3,
Hol(¯g) = Sp(m + 1),
(p, q) = (m + 2, 0),
(5) n = 7,
Hol(¯g) = Spin(7),
(p, q) = (1, 0),
(6) n = 6,
Hol(¯g) = G2,
(p, q) = (1, 1).
The ﬁrst case is special as M is the n-dimensional round sphere. Since M is assumed
to be simply-connected, in the next two cases, by Proposition 1.1.9, M must be Sasakian-
Einstein. In the case (4), by Deﬁnition 1.2.1, M is 3-Sasakian. Speciﬁcally, we get the
following theorem [B¨ar]:
Theorem 5.1.6: Let (M n, g) be a complete simply-connected Riemannian spin manifold
admitting a non-trivial Killing spinor with α > 0 or α < 0. If n = 2m + 1, m ≥2 even,
then there are two possibilities:
(i) (M, g) = (Sn, gcan),
(ii) (M, g) is of type (1, 1) and it is a Sasakian-Einstein manifold.
Conversely, if (M, g) is a complete simply-connected Sasakian-Einstein manifold of
dimension 4m + 1, then M carries Killing spinors with α > 0 and α < 0.
Remark 5.1.7: Note that in the converse statement we do not need to assume that M is
spin. When π1(M) = 0 this is automatic by Corollary 1.1.11. When π1(M)̸ = 0 then the
‘if’ part of Theorem 5.1.6 can be generalized and we still get two possibilities: (i) either M
is a spin spherical space form, or (ii) it is of type (1, 1) with a Sasakian-Einstein structure
and Hol(¯g) = SU(m + 1) [Wan 3].
Theorem 5.1.8: Let (M n, g) be a complete simply-connected Riemannian spin manifold
admitting a non-trivial Killing spinor with α > 0 or α < 0. If n = 4m + 3, m ≥2, then
there are three possibilities:
(i) (M, g) = (Sn, gcan),
(ii) (M, g) is a Sasakian-Einstein manifolds of type (2, 0), but (M, g) is not 3-Sasakian,
(iii) (M, g) is of type (m + 2, 0) and it is 3-Sasakian.
Conversely, if (M, g) is a complete simply-connected 3-Sasakian manifold, of dimen-
sion 4m+3 which is not of constant curvature, then M carries (m+2) linearly independent
Killing spinors with α > 0. If (M, g) is a complete simply-connected Sasakian-Einstein
manifold of dimension 4m+3 which is not 3-Sasakian then M carries 2 linearly independent
Killing spinors with α > 0.
Remark 5.1.9: Note that in Theorem 5.1.8(ii) we are not excluding the possibility of
M having another 3-Sasakian structure with a diﬀerent metric g′. We are only saying
that the holonomy group Hol(¯g) = SU(2m + 2) rather than Sp(m + 1) ⊂SU(2m + 2),
which, by deﬁnition, means that g cannot be 3-Sasakian. However, we are not aware of
any such example. We have excluded dim(M) = 7 because in this case we have one more
possibility due to Theorem 5.1.5 and we want to discuss the associated geometry in more
detail later. Again, one can generalize Theorems 5.1.8 to π1(M)̸ = 0. For the full list of
possible holonomy groups Hol(¯g) see [Wan 2]. The coresponding M are then only locally
Sasakian-Einstein or locally 3-Sasakian [Or-Pi, Pi]. The problem of the existence of Killing
spinors on a Sasakian-Einstein or 3-Sasakian manifold with π1(M)̸ = 0 is, however, more
subtle.
Corollary 5.1.10: Let (S, g) be a compact Sasakian-Einstein manifold of dimension
2m + 1. Then S is locally symmetric if and only if S is of constant curvature. Moreover,
(S, g) is locally irreducible as a Riemannian manifold.
30
Proof: If necessary, go to the universal cover ˜S. This is a compact simply-connected
Sasakian-Einstein manifold; hence, it admits a non-trivial Killing spinor by Theorems
5.1.6 and 5.1.8. The statement then follows from the Theorem 5.1.3.
Corollary 5.1.11: Let (S, g) be a compact Sasakian-Einstein manifold of dimension
2m + 1. Then Hol(g) = SO(2m + 1).
Proof: Let us consider universal cover ˜S. This is a compact simply-connected Sasakian-
Einstein manifold; hence, it admits a non-trivial Killing spinor. By the previous corollary,
it can be symmetric if only if it is isomorphic to a space of constant curvature, that
is, a sphere. Then S is a spherical space form and Hol(g) = SO(2m + 1). Assume S
is not locally symmetric. By Corollary 5.1.10 S is locally Riemannian irreducible, so for
dimensional reasons and Berger’s famous classiﬁcation theorem [Ber], the only possibilities
for the restricted holonomy group Hol0(g) are SO(2m + 1) and G2 in dimension 7. But
G2 holonomy implies Ricci-ﬂat and, hence, not Sasakian-Einstein. Hence, the restricted
holonomy group Hol0(g) = SO(2m + 1). Since S is orientable this coincides with the
holonomy group Hol(g).
