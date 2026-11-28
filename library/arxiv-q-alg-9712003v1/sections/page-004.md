---
doc_id: arxiv-q-alg-9712003v1
doc_title: "arXiv:q-alg/9712003v1 29 Nov 1997"
section_id: page-004
section_title: "Page 4"
section_number: null
pages: 4-4
source_pdf: arxiv-q-alg-9712003v1.pdf
source_sha256: 2b2b06a737702f59
toc_source: undetermined
doc_brief: "arXiv:q-alg/9712003v1 29 Nov 1997 — A spider is an axiomatization of the representation theory of a group, quantum group, Lie algebra, or other group or group-like object."
---
The general operation of join corresponds to tensor product modiﬁed by cyclic permutations.
We explictly construct the φn’s to demonstrate their uniqueness. Assume some non-zero value r ∈V ⊗V
for φ2 of a line segment:
φ2


= r
Any other basis web is obtained from a line segment by repeated joins. Therefore its image under φn is, up
to sign, a combination of cyclic permutations and tensor products of r’s. For example, φ4 of the basis web
φ4


= r ⊗r,
while
φ6
 
!
= −r ⊗ρ4(r ⊗r),
where ρ4 is cyclic permutation of four tensor factors. It remains only to determine r. The stitch of two arcs
is one arc:
Applying φ4 and φ2 to the two sides yields
(I ⊗σ ⊗I)(r ⊗r) = r.
This equation says that r is the inverse of σ in an indirect sense. More explicitly, given a basis {e1, e2} for
V , one natural choice for r and σ is:
σ(e2 ⊗e1) = −σ(e1 ⊗e2) = 1
σ(e1 ⊗e1) = σ(e2 ⊗e2) = 0
r = e1 ⊗e2 −e2 ⊗e1
But in a more direct sense, r is not the inverse of σ, because with this choice of r and σ, as with every other
compatible pair of choices, a closed loop, or σ(r), is −2.
Checking that the φn’s take spider operations to tensor operations reduces to comparing deﬁnitions and
simple calculations. The least trivial part of Theorem 2.2 is the assertion that each φn is an isomorphism.
Since the domain and target of φn have the same dimension, it suﬃces to establish surjectivity. To prove
surjectivity, we use the isomorphism
Inv(V ⊗2n) ∼= End(V ⊗n).
By the Fundamental Theorem of Invariant Theory of Schur and Weyl, the endomorphisms of V ⊗n are
spanned by permutations of tensor factors. Such a permutation can be depicted by a diagram of matched
dots:
V
V
V
V
V
V
It is a composition of many copies of the switching map τ : x ⊗y 7→y ⊗x in End(V ⊗V ). A calculation
demonstrates that τ lies in the image of φ4:
=
+
It follows by multilinear expansion that every permutation is in the image of φ2n. Since the permutations
span, φ2n is surjective.
What if a is not −2? The specialization of the spider should describe the representation theory of some
object related to sl(2, F). The quantum group Uq(sl(2, F)) was invented essentially for this purpose. One
parameterization of the A1 spider is a = −q1/2 −q−1/2 over the ﬁeld C(q, q1/2, q1/3, . . . ). (Note, however,
that the spider is actually deﬁned over the ring C[q, q−1, q1/2, q1/3, . . . ], which allows us to specialize to any
value of q ∈C∗.) Another standard notation is a = −[2], where, by deﬁnition,
[n] = qn/2 −q−n/2
q1/2 −q−1/2 .
