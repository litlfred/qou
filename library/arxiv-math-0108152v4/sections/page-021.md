---
doc_id: arxiv-math-0108152v4
doc_title: "arXiv:math/0108152v4 [math.DG] 28 Jan 2002"
section_id: page-021
section_title: "Page 21"
section_number: null
pages: 21-21
source_pdf: math-0108152v4.pdf
source_sha256: 255412eeae3bcf77
toc_source: undetermined
doc_brief: "arXiv:math/0108152v4 [math.DG] 28 Jan 2002 — 30 sections: Page 1; Page 2; Page 3"
---
G-BUNDLES, ISOMONODROMY AND QUANTUM WEYL GROUPS
21
which the leading term of αij ◦Q is real and negative and let Aij
gl be empty otherwise.
Then deﬁne Agl to be the union of all these sets Aij
gl as i and j vary. (One may check that
A ⊂Agl.) Then the main theorem in multisummation theory implies:
Theorem 4 (See [6] Theorem 4.1). If d ∈S1 is not a singular direction then (each ma-
trix entry of) bF is k-summable in the direction d. The k-sum of bF along d is holomorphic
and asymptotic to bF at zero in the sector Sect(d −
π
2k−2 −ǫ, d +
π
2k−2 + ǫ) for some ǫ > 0.
Since they are unneeded here we omit discussion of the ﬁner Gevrey asymptotic prop-
erties that such sums possess, although we do need the fact that multisummation is
a morphism of diﬀerential algebras ([28] Theorem 1 p.348). In more detail recall ([6]
Theorem 4.4) that the set C{z}k,d of formal power series which are k-summable in the
direction d is a diﬀerential subalgebra of C[[z]]. Then k-summation maps this injectively
onto some set Ok,d of germs at 0 of holomorphic functions on Sect(d −
π
2k−2, d +
π
2k−2).
Quite generally the map taking asymptotic expansions is easily seen to be a diﬀerential
algebra morphism, and so here it restrict to an isomorphism Ok,d
∼
=
−→C{z}k,d of diﬀerential
algebras. By deﬁnition the multisummation operator is the inverse morphism.
Now to construct Σi( bF) choose any direction d in Secti which is not in (the ﬁnite set)
Agl. Let Σi( bF) be the multisum of bF along the direction d from Theorem 4 and let S be the
sector appearing there. Since multisummation is a morphism of diﬀerential algebras we
deduce ﬁrst that Σi( bF) satisﬁes equation (16) (as is standard in the theory) and secondly:
Lemma 23. Σi( bF) takes values in G.
Proof.
This is because G, being reductive, is an aﬃne algebraic group and so the matrix
entries of Σi( bF) satisfy the same polynomial equations as the entries of bF. In more detail
there are complex polynomials {pj} such that
G ∼= {(g, x) ∈Cn×n × C
 det(g) · x = 1, pj(g) = 0 ∀j},
(17)
as a subgroup of GLn(C), for some n. For any commutative algebra R over C the alge-
braic group G(R) is deﬁned simply by replacing the two occurrences of C in (17) by R.
Thus we wish to show Σi( bF) ∈G(O(S)) (the group of holomorphic maps S →G), given
that bF ∈G[[z]] := G(C[[z]]). But it is immediate that pj( bF) = 0 implies pj(Σi( bF)) = 0
since multisummation is an algebra morphism.
□
Next we must check that Σi( bF) has property 2) of Theorem 1. The key point is that
there are no Stokes directions in d
Secti \ S; indeed the Stokes directions in the supersector
d
Secti closest to the boundary rays are di+1 −
π
2k−2 and di +
π
2k−2, both of which are in S.
Thus the following G-valued analogue of the extension lemma of [7] will yield 2):
Lemma 24 (cf. [7] Lemma 1 p.73). Suppose S, eS are two sectors with non-empty inter-
section and such that eS contains no Stokes directions. If F : S →G is a holomorphic
map asymptotic to bF at 0 in S and such that F[A0] = A, then the analytic continuation
of F to S ∪eS is asymptotic to bF at 0 in S ∪eS.
