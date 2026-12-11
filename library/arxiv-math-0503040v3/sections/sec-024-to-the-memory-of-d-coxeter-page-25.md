---
doc_id: arxiv-math-0503040v3
doc_title: "arXiv:math/0503040v3 [math.RT] 20 Apr 2005"
section_id: sec-024-to-the-memory-of-d-coxeter-page-25
section_title: "To the memory of D. Coxeter (page 25)"
section_number: null
pages: 25-25
source_pdf: 0503040v3.pdf
source_sha256: bf19d2e52303f20f
toc_source: inferred
doc_brief: "arXiv:math/0503040v3 [math.RT] 20 Apr 2005 — The present paper is a revised Russian translation of the paper “A new approach to representation theory of symmetric groups,” Selecta Math., New Series"
---
Note that the Young graph is the so-called Hasse diagram of the distributive
lattice of ﬁnite ideals of the lattice Z+ + Z+, hence intervals in the Young graph
have a standard description, and the generic interval is a Boolean algebra. A priori
this important fact is quite nonobvious, but eventually it proved to be a corollary of
the Coxeter relations. Taking it as an assumption, one can also derive the branching
theory (see [30, 31]).
The next important conclusion is an abstract description of the Young–Jucys–
Murphy generators based on the previous results.
Deﬁne a mapping
˜pn : Sn →Sn−1
by the following operation of deleting the last symbol:
˜pn((. . . , n, . . . )(. . . ) . . . (. . . )) = ((. . . ,̸ n, . . . )(. . . ) . . . (. . . )),
where the parentheses contain the cycle decomposition of a permutation g ∈Sn
and ˜pn leaves all cycles except the ﬁrst one, which contains n, unchanged and delete
n from the ﬁrst cycle. The mapping ˜pn enjoys the following obvious properties:
(1) ˜pn(In) = In−1, where Ik is the identity in Sk;
(2) ˜pn|Sn−1 = idSn−1
(Sn−1 ⊂Sn);
(3) ˜pn(g1hg2) = g1˜pn(h)g2,
g1, g2 ∈Sn−1, h ∈Sn.
Note that conditions (1) and (2) follow from (3). Indeed, (3) implies
˜pn(gI) = g˜pn(I) = ˜pn(Ig) = ˜pn(I)g
for all g ∈Sn−1, whence ˜pn(I) = I. But then ˜pn(g) = g for g ∈Sn−1.
By pn denote the extension of the mapping ˜pn by linearity to the group algebra
C[Sn]:
pn : C[Sn] →C[Sn−1].
Thus pn is a projection of the algebra C[Sn] to the subalgebra C[Sn−1]. For n = 2, 3,
such a projection is not unique, but for n ≥4, condition (3) uniquely determines
an operation ˜pn : Sn →Sn−1. It is easy to see that the existence of ˜pn means the
existence of an Sn−1-biinvariant partition of Sn into (n −1)! sets of n elements.
Such a property of a pair of groups (G, H) is not satisﬁed often; however, there
exists a generalization of this construction to semisimple algebras (in particular, to
group algebras) in the most general case.
Proposition 7.2.
p−1
n ({cI}) ∩Z(n −1, 1) = {aXn + bI},
a, b, c ∈C.
In other words, the inverse image of scalars intersects the centralizer of Sn−1 in
C[Sn] by the two-dimensional subspace spanned by the identity and the Young–
Jucys–Murphy element Xn. In particular, Xn is uniquely determined (up to scalar)
as an element of the intersection
p−1
n ({cI}) ∩Z(n −1, 1)
25
