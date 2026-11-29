---
doc_id: arxiv-q-alg-9712003v1
doc_title: "arXiv:q-alg/9712003v1 29 Nov 1997"
section_id: page-008
section_title: "Page 8"
section_number: null
pages: 8-8
source_pdf: arxiv-q-alg-9712003v1.pdf
source_sha256: 2b2b06a737702f59
toc_source: undetermined
doc_brief: "arXiv:q-alg/9712003v1 29 Nov 1997 — A spider is an axiomatization of the representation theory of a group, quantum group, Lie algebra, or other group or group-like object."
---
is obtained by identifying the two clasps and introducing an internal clasp, usually depicted as a box:
An internal clasp of size n is a particular web in W2n that satisﬁes the axioms
n
n
n = n
n
n
k
n −k −2
= 0
Equation (2.2) uses the convention that a strand labelled by n denotes n parallel strands. The equation says
that an internal clasp is an idempotent of the n-strand Temperley-Lieb algebra and it annihilates all basis
webs other than the identity on the right. Therefore a clasp concatenated with any web is proportional to
a clasp. In particular, a clasp is unique, if it exists, and it has the same annihilation property on the left.
The Wenzl recursion formula [24] demonstrates that clasps do exist, at least for most values of q:
n
n
=
n −1
n −1
+ [n −1]
[n]
n −1
n −2
n −1
Internal clasps are also called magic weaving elements [7], boxes [10], and Jones-Wenzl idempotents [12].
An internal clasp is the concatenation of the unique basis web of W(n, 1, 1, 1, . . . , 1) with itself:
n
n
n
n
In terms of representations, this concatenation is a composition of the form
V ⊗n →Vn →V ⊗n.
Since the composition is a non-zero idempotent, it is the equivariant projection from V ⊗n to its highest-
weight irreducible summand.
2.3. Isomorphism and equinumeration. In this section, we prove Theorem 2.3.
It is fairly easy to
construct each φN and to prove that is surjective. If n = n1 + . . . + nk, there is a projection
πN = Inv(V ⊗n) →Inv(VN),
and let φN = πN ◦φn ◦iN, where iN is the inclusion W(N) ⊂Wn. Suppose that the ith clasp of a web w
has k U-turns, and let m = n −2k. Then the invariant πN ◦φn(w) lies in the image of some map which has
a tensor factor of the form V ⊗m →Vni , where m < ni, and any such map must be zero.
Thus, πN ◦φn = φN ◦jN, where jN is the projection Wn →W(N). From this, it is routine to show that
the maps phiN take spider operations to spider operations. Moreover, each φN is surjective, because both
πN and φn are surjective and in complements the kernel of πN ◦φn.
We complete the proof that φN is an isomorphism by demonstrating that its domain and target have the
same dimension, thereby generalizing Theorem 2.1 to the clasped case:
Theorem 2.4. If N is a multi-index, then
dim W(N) = dim Inv(VN).
Proof:
The proof is by induction on |N|, the number of indicies in N. The relation is straightforward
for |N| ≤2, so we ﬁrst assume that |N| = 3.
The Clebsch-Gordan theorem states that
dim Inv(Vi ⊗Vj ⊗Vk) = 1
