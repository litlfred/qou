---
doc_id: arxiv-math-0108152v4
doc_title: "arXiv:math/0108152v4 [math.DG] 28 Jan 2002"
section_id: page-004
section_title: "Page 4"
section_number: null
pages: 4-4
source_pdf: math-0108152v4.pdf
source_sha256: 255412eeae3bcf77
toc_source: undetermined
doc_brief: "arXiv:math/0108152v4 [math.DG] 28 Jan 2002 — 30 sections: Page 1; Page 2; Page 3"
---
4
P. P. BOALCH
By a framing of P at 0 we mean a point s0 ∈P0 of the ﬁbre of P at 0. This determines
the leading coeﬃcient A0 := Ah(0) ∈g of A independently of the choice of a section
s through s0. The framed connection (P, A, s0) will be said to be compatibly framed if
A0 ∈t. A compatibly framed connection is generic if A0 ∈treg, i.e. if α(A0)̸ = 0 for all
α ∈R. Let G denote the group of holomorphic maps g : ∆→G and let G[[z]] be the
completion at 0 of G.
Lemma 1. Let (P, A, s0) be a generic compatibly framed connection with leading coef-
ﬁcient A0.
Choose a trivialisation s of P with s(0) = s0 and let As = −s∗(A) as
above. Then there is a unique formal transformation bF ∈G[[z]] and unique elements
A0
0, . . . , A0
k−2, Λ ∈t such that bF(0) = 1, A0
0 = A0 and
bF

A0
= As
where A0 := (A0
0/zk +· · ·+A0
k−2/z2 +Λ/z)dz and bF[A0] denotes the gauge action (which,
in any representation, is bFA0 bF −1 + d bF bF −1). Moreover changing the trivialisation does
not change A0, and changes bF to bg · bF where bg ∈G[[z]] is the Taylor expansion of some
g ∈G with g(0) = 1.
The proof will be given in the appendix. We will refer to A0 as the formal type of
(P, A, s0) and to Λ as the exponent of formal monodromy. The primary aim of this section
is to describe (in terms of Stokes multipliers) the set H(A0) of isomorphism classes of
generic compatibly framed connections on principal G-bundles over ∆with a ﬁxed formal
type A0:
H(A0) = {(P, A, s0)
 formal type A0 }/(isomorphism).
We remark that there are groups G for which this description cannot be reduced (for
any A0) to the GLn(C) case by choosing a representation G ⊂GLn(C) (see Lemma 21).
Since each such principal bundle is trivial our task is equivalent to describing the quo-
tient {As  bF[A0] = As for some bF ∈G[[z]] with bF(0) = 1}/{g ∈G
 g(0) = 1}. This will
involve ‘summing’ the (generally divergent) series bF on various sectors at 0, bounded by
‘anti-Stokes directions’ which are deﬁned as follows.
Let the circle S1 parameterise rays (directed lines) emanating from 0 ∈C. (Intrinsically
this can be thought of as the boundary circle of the real oriented blow-up of C at 0.) Note
that A0 = dQ + Λdz/z where Q := Pk−1
j=1
zj−k
j−k A0
j−1 and let q :=
1
1−kA0z1−k be the leading
term of Q. Since A0 is regular, for each root α ∈R, there is a non-zero complex number
cα such that α ◦q = cαz1−k.
Deﬁnition 2. The anti-Stokes directions A ⊂S1 are the directions along which exp(α◦q)
decays most rapidly as z →0, i.e. the directions along which α◦q(z) is real and negative.
For k = 2 (which will be prominent in Section 3) A simply consists of the directions
from 0 to α(A0) for all α ∈R. (In general A is just the inverse image under the k −1 fold
covering map z →zk−1 of the directions to the points of the set ⟨A0, R⟩⊂C∗.) Clearly
A has π/(k −1) rotational symmetry and so l := #A/(2k −2) is an integer. We will refer
to an l-tuple d ⊂A of consecutive anti-Stokes directions as a half-period.
