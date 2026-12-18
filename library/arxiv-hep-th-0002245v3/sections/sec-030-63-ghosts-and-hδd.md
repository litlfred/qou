---
doc_id: arxiv-hep-th-0002245v3
doc_title: "arXiv:hep-th/0002245v3 13 Nov 2000"
section_id: sec-030-63-ghosts-and-hδd
section_title: "Ghosts and H(δ|d)"
section_number: 6.3
pages: 42-43
source_pdf: 0002245v3.pdf
source_sha256: 5ee9e6cfdd557a06
toc_source: inferred
---
So far, we have not taken the ghosts into account in the calcul ation of the homology of
δ modulo d (the ghosts are denoted by C α; in Yang-Mills theories one has C α ≡C I).
These are easy to treat since they are not constrained by the e quations of motion.
As we have seen, δ acts trivially on them, δC α = 0, and they do not occur in the
δ-transformation of any antiﬁeld. Let NC be the counting operator for the ghosts
and their derivatives, NC = ∑
n≥0C α
(µ1...µn)∂/∂C α
(µ1...µn). This counting operator is of
course the pure ghost number. The vector space of local forms is the direct sum of
the vector space of forms with zero pure ghost number (= forms which do not depend
on the C α
(µ1...µn)) and the vector space of forms that vanish when one puts the gh osts
and their derivatives equal to zero, Ω ∗ = Ω ∗
NC =0 ⊕ Ω ∗
NC >0. In fact, Ω ∗
NC >0 is itself the
direct sum of the vector spaces of forms with pure ghost numbe r one, two, etc. Since
[NC,δ ] = 0, δ(Ω ∗
NC =0) is included in Ω ∗
NC =0 and δ(Ω ∗
NC >0) is included in Ω ∗
NC >0.
Theorem 6.3 The cohomology of δ modulod in form degree n and positive antiﬁeld
number vanishes for forms in Ω ∗
NC >0, H n
k (δ|d, Ω ∗
NC >0) = 0 for k ≥ 1.
Proof: Letωk =dnx ak, with k ≥ 1, be a cycle of H n
k (δ|d, Ω ∗
NC >0),δak +∂µkµ = 0.
Because of theorem 4.1, δ
δC α δak = 0. Since δ does not involve the ghosts, this implies
δ( δ
δC α ak) = 0. Theorem 5.1 then yields
δak
δC α =δbα k+1. (6.20)
Now, by an argument similar to the one that leads to the homoto py formula (4.7),
one ﬁnds that ak satisﬁes
ak(ξ, [C]) −ak(ξ, 0) = ∂µkµ +
∫ 1
0
dλ
λ [C αδak
δC α ](ξ, [λC β]) (6.21)
where ξ stands for x, the antiﬁelds, and all the ﬁelds but the ghosts. The second
term in the left-hand side of (6.21) is zero when ak belongs to Ω ∗
NC >0. Using this
information and (6.20) in (6.21), together with [ δ,C α] = 0, one ﬁnally gets that
ak =δbk+1 +∂µkµ for some bk+1,k µ.
Using that the isomorphisms of theorem 6.2 remain valid when the ghosts are
included in Ω ∗
NC >0 (because they are only based on the algebraic Poincar´ e lemm a and
on the vanishing homology of δ in all positive antiﬁeld numbers), we have
Corollary 6.1 The cohomology groups H p
k (δ|d, Ω ∗
NC >0) andH n−k
0 (d|δ, Ω ∗
NC >0) vanish
for all k ≥ 1.
Note that the constant forms do not appear in H n−k
0 (d|δ, Ω ∗
NC >0), even if one
considers forms with no explicit x-dependence. This is because the constant forms
do not belong to Ω ∗
NC >0.
To summarize, any mod- d δ-closed form can be decomposed as a sum of terms
of deﬁnite pure ghost number, ω = ∑
lωl, where ωl has pure ghost number l. Each
component ωl is δ-closed modulo d. According to the above discussion, it is then
necessarily δ-exact modulo d, unless l = 0.
