---
doc_id: arxiv-math-0307087v1
doc_title: "Chen Lie algebras"
section_id: sec-019-81-alexander-modules
section_title: "Alexander modules"
section_number: 8.1
pages: 14-15
source_pdf: 0307087v1.pdf
source_sha256: ec47f9475d2d7d18
toc_source: outline
doc_brief: "Chen Lie algebras — The Chen groups of a ﬁnitely-presented group G are the lower central series quotients of its maximal metabelian quotient, G/G′′."
---
ring, ǫ: ZG →Z the augmentation map, given by ǫ(P ngg) = P ng, and IG := ker ǫ the
augmentation ideal. Finally, let G/G′ be the abelianization of G, and α: G ։ G/G′ the
canonical projection.
Associated to G there are two important modules over Z(G/G′):
(1) The Alexander module: AG = Z(G/G′) ⊗ZG IG, the module induced from IG by
the extension of α to group-rings.
(2) The Alexander invariant: BG = G′/G′′, with G/G′ acting on the cosets of G′′
via conjugation: gG′ · hG′′ = ghg−1G′′, for g ∈G, h ∈G′.
CHEN LIE ALGEBRAS
15
These two Z(G/G′)-modules ﬁt into the Crowell exact sequence,
(8.1)
0 →BG →AG →IG/G′ →0.
If X is a connected CW-complex with ﬁnite 2-skeleton and G = π1(X, ∗), and if
p: X →X is the maximal abelian cover, then the homology exact sequence of the pair
(X, p−1(∗)) splits oﬀthe sequence (8.1), with BG = H1(X) and AG = H1(X, p−1(∗)).
