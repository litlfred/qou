---
doc_id: arxiv-math-0108152v4
doc_title: "arXiv:math/0108152v4 [math.DG] 28 Jan 2002"
section_id: page-011
section_title: "Page 11"
section_number: null
pages: 11-11
source_pdf: math-0108152v4.pdf
source_sha256: 255412eeae3bcf77
toc_source: undetermined
doc_brief: "arXiv:math/0108152v4 [math.DG] 28 Jan 2002 — 30 sections: Page 1; Page 2; Page 3"
---
G-BUNDLES, ISOMONODROMY AND QUANTUM WEYL GROUPS
11
Proof.
Choose g ∈Γ ⊂N(T) and bA0 ∈btreg. It is suﬃcient to show that, under the
action of g, local horizontal sections of c
M over a neighbourhood of bA0 become horizontal
sections over a neighbourhood of g( bA0). To this end, choose open U ⊂treg containing
A0 := pr( bA0) as in the proof of Proposition 10 and so small that pr−1(U) consists of #Γ1
connected components. Let bU be the component containing bA0.
Now choose ep ∈f
∆∗as in Proposition 10 and thereby obtain a (horizontal) trivialisation
of M over U and also of c
M over bU:
c
M
bU∼= U+ × U−× t × bU,
where U± are determined by A0 and ep as in Theorem 2.
Let A′
0 := gA0g−1 so that
pr(g( bA0)) = A′
0. Thus pr(g(bU)) is a neighbourhood of A′
0 over which we may trivialise M
using the same choice of ep as above (since A0 and A′
0 determine the same set of anti-Stokes
directions). Thus in turn c
M

g(bU)∼= U′
+ × U′
−× t × g(bU), where U′
± are determined by A′
0
and ep as in Theorem 2.
Finally we claim that U′
± = gU±g−1 and that, in terms of the above trivialisations, the
action of g on c
M is given by
g(S+, S−, Λ) = (gS+g−1, gS−g−1, gΛg−1)
(4)
(together with the standard action on the base btreg), where (S+, S−, Λ) ∈U+ × U−× t.
Since there is no dependence on the base, this clearly implies the proposition. The claim
is established by a straightforward unwinding of the deﬁnitions.
□
In [8] (for G = GLn(C)) it was found to be natural to identify the space U+ × U−× t of
monodromy data with the simply-connected Poisson Lie group G∗dual to G, which we
will now do here in general (cf. also Appendix B for motivation). Given a choice B± of
opposite Borel subgroups of G with B+ ∩B−= T, the group G∗is deﬁned to be
G∗:= {(b−, b+, Λ) ∈B−× B+ × t
 δ−(b−)δ+(b+) = 1, δ+(b+) = exp(πiΛ)},
(5)
where δ± : B± →T is the natural projection (with kernel the unipotent part U± of
B±) and exp : t →T is the exponential map for T. This is a simply-connected (indeed
contractible) subgroup of B−×B+ ×t (where t is a group under +) of the same dimension
as G.
The group G∗is then identiﬁed with U+ × U−× t as follows (cf. [8] Deﬁnition 20)
U+ × U−× t ∼= G∗;
(S+, S−, Λ) 7→(b−, b+, Λ)
(6)
where b−= e−πiΛS−1
−and b+ = e−πiΛS+e2πiΛ, so that b−1
−b+ = S−S+ exp(2πiΛ).
Thus the ﬁbrations (3) can now be viewed as having standard ﬁbre G∗(although they
are not principal G∗-bundles).
The ﬁnal (trivial) complication is that we have G∗simply-connected, whereas [13, 14]
use the quotient group deﬁned by omitting the Λ component in (5) (or equivalently one
only remembers eπiΛ rather than Λ). We will abuse notation and denote both groups G∗;
in terms of the braid groups actions this is reasonable since 1) It is immediate that the
connection on M′ is invariant under the corresponding action of the lattice ker(exp(πi·) :
