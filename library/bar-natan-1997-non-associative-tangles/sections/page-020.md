---
doc_id: bar-natan-1997-non-associative-tangles
doc_title: "Non-associative tangles"
section_id: page-020
section_title: "Page 20"
section_number: null
pages: 20-20
source_pdf: bar-natan-1997-non-associative-tangles.pdf
source_sha256: e0dc094cec9aab7f
toc_source: undetermined
doc_brief: "Non-associative tangles — Following Drinfel’d, Kontsevich and Piunikhin, we study the iterated integral expression for the holonomy of the formal Knizhnik-Zamolodchikov con- nection, ﬁnding that by"
---
20
DROR BAR-NATAN
In other words, if D is a chord diagram and the singular knot KD is an embedding
(as deﬁned in [2, section 2.2]) of D in R3, then
ZK(KD) = D + higher degree terms.
(This of course means that if W is a degree m weight system, then the numerical
knot invariant W ◦ZK is Vassiliev of type m and its underlying weight system is W,
meaning that we can reconstruct any Vassiliev invariant out of ZK.)
Proof. The proof is essentially identical to the proofs that all standard knot polyno-
mials are series of Vassiliev invariants, as in [2]. The main point is that R −R−1 =
+higher degree terms, and so every double point in KD forces a chord in ZK(KD),
in just the right place.
Similarly, one can use ZPT to deﬁne a link invariant ZL, and ZL will have a parallel
universality property.
Remark 3.12. Following Drinfel’d’s analysis of the non-uniqueness of (R, Φ) Le and
Murakami [18] had proven that if R is central, the resulting link invariant ZL is
independent of the choice of Φ and if in addition R = exp
/2, then ZK is equal to
the Kontsevich integral ˜Z as in (1).
4. Cohomological preliminaries
Before we can present our algorithm for computing a pair (R, Φ) which solves the
equations of the previous section, we need to discuss some cohomological preliminar-
ies. Most of the homological algebra that we will use can be found in [20, section 1.6]
(though we need the cohomological versions of the homological results there).
4.1. Deﬁning the complexes.
Deﬁnition 4.1. Let Cn = Cn(AP) = APn and deﬁne coface maps dn
i : Cn →Cn+1
(0 ≤i ≤n + 1) by
dn
i (ξ) =









ξ234...(n+1)
i = 0
(1 ⊗· · · ⊗∆
i ⊗· · · ⊗1)(ξ)
1 ≤i ≤n
ξ123...n
i = n + 1
(Namely, dn
0 adds one strand on the left, dn
n+1 adds one strand on the right, and
otherwise dn
i doubles the ith strand.) Deﬁne a diﬀerential dn : Cn →Cn+1 by
dn =
n+1
X
i=0
(−1)idn
i ,
and let the nth formal Hochschild cohomology of AP, Hn(AP), be the cohomology
of the resulting complex; namely, set Zn = ker dn, Bn = im dn−1, and Hn = Zn/Bn.
