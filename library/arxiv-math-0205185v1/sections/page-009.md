---
doc_id: arxiv-math-0205185v1
doc_title: "arXiv:math/0205185v1 [math.QA] 16 May 2002"
section_id: page-009
section_title: "Page 9"
section_number: null
pages: 9-9
source_pdf: math-0205185v1.pdf
source_sha256: 6cd59a6b0e542ac1
toc_source: undetermined
doc_brief: "arXiv:math/0205185v1 [math.QA] 16 May 2002 — We review the Kohno–Drinfeld theorem and a conjectural analogue relating quantum Weyl groups to the monodromy of a ﬂat connection ∇C on the Cartan"
---
FLAT CONNECTIONS AND QUANTUM GROUPS
9
Proof. Kohno’s ﬂatness criterion translates into the statement that ∇C is
ﬂat iﬀfor any rank 2 root system R2 ⊆R determined by the intersection of
R with a two–dimensional plane in h∗, the following holds for any positive
root α ∈R2,
[Cα,
X
β∈R2,β≻0
Cβ] = 0
Our original proof of this statement was a cumbersome case–by–case check
for the root systems R2 = A1 × A1, A2, B2, G2. This was immediately made
obsolete by A. Knutson’s elegant observation that the second term in the
commutator above is, modulo terms in h, the Casimir operator of the sub-
algebra g2 ⊆g with root system R2 and therefore commutes with Cα. The
reducibility of ∇C follows from the fact that the Cα commute with h ■
We now wish to push the Casimir connection down to the quotient hreg/W
to get a monodromy representation of the generalised braid group Bg = BW.
This requires a little work because the Weyl group W does not act on U
and its Tits extension f
W, while acting on U, does not act freely on hreg.
To circumvent this diﬃculty, we pull–back the Casimir connection ∇C to
the universal cover g
hreg
p−→hreg. Since f
W is a quotient of Bg, the latter acts
on U and, freely, on g
hreg. The desired one–parameter family ρh of repre-
sentations is obtained by taking the monodromy of the ﬂat vector bundle
(g
hreg × U, p∗∇C)/Bg. It factors through the action of f
W on U for h = 0.
Example 5.2. Let V = g be the adjoint representation of g so that the zero
weight space V [0] of V is the Cartan subalgebra h of g. V [0] is acted upon
by the Casimirs Cα as well as the Weyl group W of g and, if t ∈h
Cα t = ⟨α, α⟩ad(eα) ad(fα) t
= ⟨α, α⟩⟨α, t⟩hα
= ⟨α, α⟩(1 −sα)t
From this we conclude that the Casimir connection with values in h =
V [0] coincides with the Coxeter–KZ connection with values in the reﬂection
representation of W, provided the weights kα are given by −h⟨α, α⟩and we
tensor the CKZ connection with the character of π1(hreg/W) given by the
multi–valuedness of the function
f =
Y
α≻0
αh⟨α,α⟩
One cannot expect a similar coincidence to arise on the zero weight space
of any g–module V because the monodromy of the CKZ connection with
values in V [0] always factors through the Hecke algebra of W while simple
calculations show that that of the Casimir connection hardly ever does. We
shall however return to this point in section 9.
