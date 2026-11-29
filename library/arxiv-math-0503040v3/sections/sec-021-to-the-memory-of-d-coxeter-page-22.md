---
doc_id: arxiv-math-0503040v3
doc_title: "arXiv:math/0503040v3 [math.RT] 20 Apr 2005"
section_id: sec-021-to-the-memory-of-d-coxeter-page-22
section_title: "To the memory of D. Coxeter (page 22)"
section_number: null
pages: 22-22
source_pdf: 0503040v3.pdf
source_sha256: bf19d2e52303f20f
toc_source: inferred
doc_brief: "arXiv:math/0503040v3 [math.RT] 20 Apr 2005 — The present paper is a revised Russian translation of the paper “A new approach to representation theory of symmetric groups,” Selecta Math., New Series"
---
Theorem 5.8. The Young graph Y is the branching graph of the symmetric groups;
the spectrum of the Gelfand–Tsetlin algebra GZ(n) is the space of paths in the
ﬁnite graph Yn, i.e., the space of Young tableaux with n boxes; we have Spec (n) =
Cont (n), where Spec (n) is the spectrum of GZ(n) with respect to the YJM-ge-
nerators X1, . . . , Xn and Cont (n) is the set of content vectors; the corresponding
equivalence relations coincide: ∼= ≈.
Proof. As we have seen, the set of classes Cont (n)/ ≈is the set of classes of tableaux
with the same diagram. Hence
#

Cont (n)/ ≈
	
= p(n),
where p(n) is the number of partitions of the number n, i.e., the number of diagrams
with n boxes. By Corollary 5.5, each equivalence class in Cont (n)/ ≈either does
not contain elements of the set Spec (n), or is a subset of some class in Spec (n)/ ∼.
But
#

Spec (n)/ ∼
	
= #

S∧
n
	
= p(n),
because the number of irreducible representations is equal to the number of conju-
gacy classes, which is again the number of partitions of n (as the number of cycle
types of permutations). Therefore each class of Cont (n)/ ≈coincides with one of
the classes of Spec (n)/ ∼. In other words,
Spec (n) = Cont (n)
and
∼= ≈.
Obviously, it follows that the graph Y is the branching graph of the symmetric
groups.
□
Thus the main theorem is proved.
But the above analysis gives much more
than the proof of the branching theorem; in subsequent sections we will use it to
obtain an explicit model of representations (Young’s orthogonal form) and sketch
the derivation of the formula for characters.
6. Young formulas
Up to now we have been considering vectors vT of the Young basis up to scalar
factors. In this section, we will specify the choice of these factors.
Let us start with the tableau T λ deﬁned in the proof of Lemma 5.4 (see the
ﬁgure). Choose any nonzero vector vT λ corresponding to this tableau.
Now consider a tableau T ∈Tab(λ) and put
ℓ(T ) = ℓ(s) ,
where s is the permutation that maps T λ to T . Recall that PT denotes the orthog-
onal projection onto VT (see Sec. 1). Put
vT = PT · s · vT λ.
(6.1)
By Lemma 5.4, the permutation s can be represented as the product of ℓ(T ) ad-
missible transpositions. Therefore, by deﬁnition (6.1) and formulas (4.2),
s · vT λ = vT +
X
R∈Tab(λ), ℓ(R)<ℓ(T )
γR vR,
(6.2)
22
