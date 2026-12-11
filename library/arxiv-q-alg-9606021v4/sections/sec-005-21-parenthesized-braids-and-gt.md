---
doc_id: arxiv-q-alg-9606021v4
doc_title: "arXiv:q-alg/9606021v4 3 Jun 1999"
section_id: sec-005-21-parenthesized-braids-and-gt
section_title: "Parenthesized braids and GT"
section_number: 2.1
pages: 4-8
source_pdf: 9606021v4.pdf
source_sha256: e87d99469d6e8214
toc_source: inferred
doc_brief: "arXiv:q-alg/9606021v4 3 Jun 1999 — We present a formalism within which the relationship (discovered by Drinfel’d in [Dr1, Dr2]) between associators (for quasi-triangular quasi-Hopf algebras) and (a"
---
points ordered along a line) together with a parenthesization of its bottom end (the domain)
and its top end (the range). A parenthesization of a sequence of points is a speciﬁcation of
a way of “multiplying” them as if they were elements in a non-associative algebra. Rather
then giving a formal deﬁnition, Figure 1 contains some examples.
Parenthesized braids form a category in an obvious
way. The objects of this category are parenthesizations,
the morphisms are the parenthesized braids themselves,
and composition is the operation of putting two paren-
thesized braid on top of each other, as on the right
(provided the range of the ﬁrst is the domain of the
second).
· · ·
· · ·
B1
◦
· · ·
· · ·
B2
=
· · ·
· · ·
B2
· · ·
· · ·
B1
Furthermore, there are some naturally deﬁned operations on parenthesized braids. If B is
such a braid with n strands, these operations are:
3All quotes taken from the oﬃcial course description.
ASSOCIATORS AND THE GROTHENDIECK-TEICHMULLER GROUP
5
•)
•)
•)
(•
(••))
((••)
(••))
(((••)
((••)
Figure 1. A parenthesized braid whose domain is ((••)•) and whose range is (•(••)) (left),
and a parenthesized braid whose domain is (((••)•)•) and whose range is ((••)(••)) (right).
Notice that by convention we draw “inner multiplications” as closer endpoints, and “outer
multiplications” as farther endpoints. Below we will not bother to specify the parenthesiza-
tions at the ends explicitly, as this information can be read from the distance scales appearing
in the way we draw the ends.
• Extension operations: Let d0B = dn
0B (dn+1B = dn
n+1B) be B with one straight strand
added on the left (right), with ends regarded as outer-most:
d0
 
!
=
;
d3
 
!
=
.
• Cabling operations: Let diB = dn
i B for 1 ≤i ≤n be the parenthesized braid obtained
from B by doubling its ith strand (counting at the bottom), taking the ends of the
resulting “daughter strands” as an inner-most product:
d2
 
!
=
.
• Strand removal operations4: Let siB = sn
i B for 1 ≤i ≤n be the parenthesized braid
obtained from B by removing its ith strand (counting at the bottom):
s2







=
.
The skeleton SB of a parenthesized braid B is the map that it induces from the points of
its domain to the points of its range, taken together with the domain and range:
S







=
.
(1)
More precisely, the skeleton S is a functor on the category of parenthesized braids whose
image is in the category PaP of parenthesized permutations, whose deﬁnition should be clear
from its name and a simple inspection of the example in (1). There are naturally deﬁned
operations di and si on PaP as in the case of parenthesized braids, and the skeleton functor
4The strand removal operations (and all other si’s below) are important in the applications, but play no
crucial role in this paper and can be systematically removed with no change to the end results.
6
DROR BAR-NATAN
S intertwines the di’s and the si’s acting on parenthesized braids and on parenthesized
permutations.
The category that we really need is a category of formal linear combinations of parenthe-
sized braids sharing the same skeleton:
Deﬁnition 2.1. Let PaB(A) = PaB (for Parenthesized Braids) be the category whose
objects are parenthesizations and whose morphisms are pairs (P, Pk
j=1 βjBj), where P is a
morphism in the category of parenthesized permutations, the Bj’s are parenthesized braids
whose skeleton is P, and the βj’s are coeﬃcients in the ground algebra A. The composition
law in PaB is the bilinear extension of the composition law of parenthesized braids. There
is a natural forgetful “skeleton” functor S : PaB →PaP. If the sum P βjBj is not the
empty sum, we usually suppress P from the notation, as it can be inferred from the Bj’s.
See Figure 2.
−
+ 22
7
S(B) =
B =
Figure 2. A morphism B in PaB and its skeleton S(B) in PaP.
2.1.1. Fibered linear categories. The category PaB together with the functor S : PaB →
PaP is an example of a ﬁbered linear category. Let P be a category “of skeletons”. A ﬁbered
linear category over P is a pair (B, S : B →P) of the form (category, functor into P), in
which B has the same objects as P, the “skeleton” functor S is the identity on objects, the
inverse image S−1(P) of every morphism P in P is a linear space, and so the composition
maps in B are bilinear in the natural sense.
Many notions from the theory of algebras
have analogs for ﬁbered linear categories, with the composition of morphisms replacing the
multiplication of elements. Let us list the few such notions that we will use, without giving
precise deﬁnitions:
• A subcategory of a ﬁbered linear category (B, S : B →P) is a choice of a linear subspace in
each “space of morphisms with a ﬁxed skeleton” S−1(P), so that the system of subspaces
thus chosen is closed under composition.
• An ideal in (B, S : B →P) is a subcategory I so that if at least one of the two composable
morphisms B1 and B2 in B is actually in I, then the composition B1 ◦B2 is also in I.
• One can take powers of ideals — The morphisms of Im will be all the morphisms in B
that can be presented as compositions of m morphisms in I. The power Im is also an
ideal in B.
• One can form the quotient B/I of a ﬁbered linear category B by an ideal I in it, and the
result is again a ﬁbered linear category.
• Direct sums of ﬁbered linear categories that are ﬁbered over the same skeleton category
can be formed.
• One can deﬁne ﬁltered and graded ﬁbered linear categories.
One can talk about the
associated graded ﬁbered linear category of a given ﬁltered ﬁbered linear category.
• One can take the inverse limit of an inverse system of ﬁbered linear categories (ﬁbered
in a compatible way over the same category of skeletons). In particular, if I is an ideal
ASSOCIATORS AND THE GROTHENDIECK-TEICHMULLER GROUP
7
in a ﬁbered linear category B, one can form “the I-adic completion ˆB = lim
←−m→∞B/Im.
The I-adic completion is a ﬁltered ﬁbered linear category.
• Tensor powers of a ﬁbered linear category (B, S : B →P) can be deﬁned. For example,
B ⊗B will have the same set of objects as B, and for any two such objects O1 and O2,
we set
morB⊗B(O1, O2) =
a
P ∈morP(O1,O2)
S−1(P) ⊗S−1(P).
B ⊗B is again a ﬁbered linear category.
• The notion of a coproduct functor ✷: B →B ⊗B makes sense.
2.1.2. Back to parenthesized braids. We can now introduce some more structure on PaB,
and specify completely the mathematical structures that will play the role of B in Principle 1.
Deﬁnition 2.2. Let ✷: PaB →PaB ⊗PaB be the coproduct functor deﬁned by setting
each individual parenthesized braid B to be group-like, that is, by setting ✷(B) = B ⊗B.
Let I be the augmentation ideal of PaB, the ideal of all pairs (P, P βjBj) in which
P βj = 0. Powers of this ideal deﬁne the unipotent ﬁltration of PaB: FmPaB = Im+1.
Deﬁnition 2.3. Let PaB(m) = PaB/FmPaB = PaB/Im+1 be the mth unipotent quotient5
of PaB, and let [
PaB = lim
←−m→∞PaB(m) be the unipotent completion of PaB.
Let σ be the parenthesized braid
.
The ﬁbered linear categories PaB(m) and [
PaB inherit the operations di and si from paren-
thesized braids, and a coproduct ✷and a ﬁltration F⋆from PaB. The speciﬁc parenthesized
braid σ can be regarded as a morphism in any of these categories.
Deﬁnition 2.4. Let GT(m) and d
GT (really, GT(m)(A) and d
GT(A)) be the groups of struc-
ture preserving automorphisms of PaB(m) and [
PaB, respectively. That is, the groups of all
functors PaB(m) →PaB(m) (or [
PaB →[
PaB) that cover the skeleton functor, intertwine
di, si and ✷and ﬁx σ. In short, let
B(m)
=
 PaB(m), S : PaB(m) →PaP, di, si, ✷, σ

;
ˆB
=

[
PaB, S : [
PaB →PaP, di, si, ✷, σ

;
GT(m) = Aut B(m);
d
GT = Aut ˆB.
Remark 2.5. One easily sees that elements of GT(m) (d
GT) automatically preserve the ﬁl-
tration F⋆.
Claim 2.6. PaB is generated by a±1, σ±1, and their various images by repeated applications
of the di’s, where
a =
,
σ =
.
5If you are familiar with Vassiliev invariants, notice that PaB(m) is simply PaB moded out by “(m + 1)-
singular parenthesized braids”.
8
DROR BAR-NATAN
Proof. (sketch) The main point is that any of the standard generators of the braid group
can be written in terms of a±1 and σ±1 and their images. For example,
=
= d0a−1 ◦d0d3σ ◦d0a.
✷
