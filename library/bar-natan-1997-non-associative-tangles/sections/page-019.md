---
doc_id: bar-natan-1997-non-associative-tangles
doc_title: "Non-associative tangles"
section_id: page-019
section_title: "Page 19"
section_number: null
pages: 19-19
source_pdf: bar-natan-1997-non-associative-tangles.pdf
source_sha256: e0dc094cec9aab7f
toc_source: undetermined
doc_brief: "Non-associative tangles — Following Drinfel’d, Kontsevich and Piunikhin, we study the iterated integral expression for the holonomy of the formal Knizhnik-Zamolodchikov con- nection, ﬁnding that by"
---
NON-ASSOCIATIVE TANGLES
19
Proof. (R1), (R2) and (R4)–(R7) hold because they held for ZPB (there is no problem
with generalizing lemma 3.4 to the current situation). (R3) and (R8) hold by our
choice of R and Φ, and the deﬁnition of ZPFT on creation/annihilation morphisms
was clearly cooked up so that (R9) would hold (I wish to thank D. P. Thurston
for encouraging me to include exercise 3.8). The remaining relation, (R10), follows
by sliding the two factors ˜R and ˜R−1 on the left hand side of (R10) until they are
adjacent to each other (this is possible using the commutativity of A proven in [2]
and essentially re-proven here as lemma 3.4). When they are adjacent, they can
be cancelled using R = R21, and the remaining factors can be dealt with using the
previous relations.
3.4. Invariants of unframed tangles. There is a standard way to “renormalize”
a regular isotopy invariant Z satisfying Z
³
´
= cZ(↑) for some scalar c, to become
a complete isotopy invariant satisfying Z
³
´
= Z(↑). Simply replace Z by Zc−writhe.
We can apply a variant of the same procedure to our ZPFT, getting an invariant ZPT
of unframed parenthesized tangles:
Deﬁnition 3.10. Let C be the result of composing
with (∆↓⊗1)(R−1), and
regarding the result as an element of A:
C =
R
R
.
(7)
Deﬁnition 3.11. The writhe of a component of a tangle is half the number of positive
crossings it goes through, minus half the number of negative crossings it goes through
(counting self-crossings of the same component twice).
Finally, to compute ZPT(M) for a given M ∈NAB, attach C−writhe to each of
the components (i.e., strands) in ZPFT(M). The usual commutativity property of
A shows that it doesn’t matter where the attachement is made. Remembering that
the writhes are regular isotopy invariants, the commutativity property also shows
that M 7→ZPT(M) is a functor. Clearly, relations (R1)–(R10) are not aﬀected, and
meanwhile, we’ve ﬁxed (R11) to hold for ZPT.
Theorem 3. (See also [7, 18, 12]) ZPT respects (R1)–(R11), and thus it descends to
an AT-valued parenthesized framed tangle invariant.
3.5. Invariants of knots and links. The restriction ZK of ZPT to knots has values
in the algebra A of chord diagrams [2]. Assume now that R = 1+
/2+higher degree
terms.
Theorem 4. (See also [7, 18, 12]) ZK is a universal Vassiliev invariant.
