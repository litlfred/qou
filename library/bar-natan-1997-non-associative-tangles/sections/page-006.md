---
doc_id: bar-natan-1997-non-associative-tangles
doc_title: "Non-associative tangles"
section_id: page-006
section_title: "Page 6"
section_number: null
pages: 6-6
source_pdf: bar-natan-1997-non-associative-tangles.pdf
source_sha256: e0dc094cec9aab7f
toc_source: undetermined
doc_brief: "Non-associative tangles — Following Drinfel’d, Kontsevich and Piunikhin, we study the iterated integral expression for the holonomy of the formal Knizhnik-Zamolodchikov con- nection, ﬁnding that by"
---
6
DROR BAR-NATAN
and section 5 describing the actual solution method. Section 6 contains some re-
marks, and in section 7 we show how to use mathematica to compute R and Φ and
how to compute the corresponding knot invariant using the methods of the previous
sections.
The idea for writing this paper came from reading Piunikhin’s [24], in which a
universal Vassiliev link invariant is constructed in terms of an appropriate pair (R, Φ),
constructed using the Knizhnik-Zamolodchikov equation. Our additions are that we
make the construction somewhat clearer and more general (as it applies to tangles
and not just to links), and that we give an explicit combinatorial construction of the
necessary pair (R, Φ).
During the preparation of this paper and after the research for it was completed, I
received other papers dealing with closely related subjects: T. Q. T. Le and J. Mu-
rakami wrote four papers [15, 16, 17, 18] in which they cover essentially the same
grounds as sections 2, 3, and 4 of this paper, and then proceed to a diﬀerent direc-
tion and discuss the rationality of the Kontsevich integral and its relation with the
HOMFLY and Kauﬀman polynomials and with the theory of multiple ζ-numbers.
S. Shnider and S. Sternberg [26] wrote a book with an extensive discussion of quasi-
Hopf algebras, mostly as deformations of universal enveloping algebras of Lie algebras.
P. Cartier [7] formalized the same ideas as in our sections 2 and 3 in the language
of monoidal categories. C. Kassel wrote an account (with many additional results)
of Cartier’s paper in a chapter of his forthcoming book [12]. N. Bergeron [5] wrote
a short paper announcing our joint work on section 4 here. S. Piunikhin [25] made
some low order computations for some speciﬁc knots.
One comment has to be made, though. Most of the results in this paper, as well
as in most other papers on this subject, are contained, either explicitly or implicitly,
in the two seminal papers by Drinfel’d [8, 9].
1.4. Acknowledgement. I would like to thank J. Birman, R. Bott, S. Garoufalidis,
D. Kazhdan, S. Piunikhin, B. Sanderson, J. D. Stasheﬀ, S. Sternberg, D. P. Thurston,
S. Willerton and H. L. Wolfgang for their many useful comments. Especially I would
like to thank V. G. Drinfel’d for making a crucial remark in his short visit to Boston
in September 1993, N. Bergeron for for jointly working with me on the results of
section 4, and A. Stoimenow for ﬁnding a gap in an earlier version of this paper.
This paper is essentially an expanded version of talks I gave in in conferences in
Georgia and in Warwick in the summer of 1993. I would like to thank the organizers
of these conferences for inviting me to attend and giving me the possibility to speak.
2. The category of non-associative tangles
2.1. The category.
Deﬁnition 2.1. A parenthesized string is a string (of letters in some alphabet) to-
gether with a balanced and complete choice pairs of parentheses enclosing parts of it.
