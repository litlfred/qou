---
doc_id: bar-natan-1995-vassiliev
doc_title: "On the Vassiliev knot invariants"
section_id: sec-040-kontsevichs-integral-invariants-page-44
section_title: "Kontsevich’s integral invariants (page 44)"
section_number: null
pages: 44-44
source_pdf: bar-natan-1995-vassiliev.pdf
source_sha256: 16c9299481b99ed1
toc_source: inferred
doc_brief: "On the Vassiliev knot invariants — The theory of knot invariants of ﬁnite type (Vassiliev invariants) is described."
---
the multi-degree of a cover:
←→
{−2, 2, 1}.
Exercise 6.43. Explain how coverings of the circle correspond to general cablings of framed
knots, generalizing deﬁnitions 3.13 and 6.21. Generalize exercises 3.14 and 6.22 to general
cablings.
A labeled covering will be a quadruple L = (s, N, L0, m) where L0 is a covering of the
circle, m is a non-negative integer called ‘the degree of L’, s is called ‘the symbol of L’ and
is either the symbol ‘gl’ or the symbol ‘so’, and N is an integer. A covering bouquet is a
ﬁnite non-empty set of labeled coverings of the circle — something that looks like
{(gl, 54, {2, 2, 1}, 6), (so, 9, {7, 3}, 14), . . .} .
Deﬁnition 6.44. Let L be the vector space spanned by the collection of all covering bou-
quets.
Deﬁnition 6.45. Let L = (s, N, L0 = {q1, . . . , qk}, m) be a labeled covering of the circle
and let M be a marked surface with n marked tangents. Deﬁne
⟨M, L⟩=











0
if deg M̸ = m,
0
if s =‘gl’ and M is not
normalized orientable,
X
π∈Sn
X
all liftings
l of π
Nb(τL0∪lM)
otherwise,
(39)
where:
• The outer sum is over the n! ways (each indexed by a permutation π ∈Sn) of
arranging the n markings of M around the base S1 of the covering L0.
• The inner sum is over the (P |qi|)n ways of lifting π from the base S1 to the covering
itself.
• τL0 is the thickening of L0 into a disjoint union of k punctured disks as described in
exercise 6.14.
• τL0 ∪l M is the punctured surface (with boundary) obtained by gluing M to τL0 in
the n sites speciﬁed by l, in such a way that in each such site the orientation given
on L0 matches with the corresponding marking of M.
• b(τL0 ∪l M) is the number of boundary components of τL0 ∪l M.
Example 6.46. Let us compute the pairing of a disk marked by three aligned tangents with
the labeled covering (gl, N, {1, 1}, 2). The sum is over 48 terms, but after dividing by the
3-fold cyclic symmetry of the circle and by the possibility to exchange the two leafs of the
44
