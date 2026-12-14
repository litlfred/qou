---
doc_id: arxiv-hep-th-0002245v3
doc_title: "arXiv:hep-th/0002245v3 13 Nov 2000"
section_id: sec-049-84-whiteheads-theorem
section_title: "Whitehead’s theorem"
section_number: 8.4
pages: 65-66
source_pdf: 0002245v3.pdf
source_sha256: 5ee9e6cfdd557a06
toc_source: inferred
---
In order to proceed, we shall now assume that the gauge group G is the direct product
of a compact abelian group G0 times a semi-simple group G1. Thus, G = G0 ×G1,
withG0 = (U(1))q. This assumption on G was not necessary for the previous analysis,
but is used for the subsequent developments since in this cas e one has complete results
on the Lie algebra cohomology. On these conditions, it can th en be shown that any
ﬁnite-dimensional representation of G is completely reducible [60].
We can now follow the standard literature (e.g. [121]). For a ny representation
space V with representation ρ, let Vρ=0 be the invariant subspace of V carrying the
trivial representation, which may occur several times ( v ∈Vρ=0 ⇒ ρ(eI )v = 0 ∀I).
Note that the space Λ( C) of ghost polynomials is a representation of G for
ρC(eI) = −C JfIJ
K ∂
∂C K .
(With the above interpretation of the C I, it is the extension of the coadjoint repre-
sentation to Λ G∗.) The total representation on V ⊗ Λ( C) is ρT (eI) = ρ(eI) +ρC(eI).
It satisﬁes {
γ, ∂
∂C I
}
=eρT (eI), [γ,ρ T (eI)] = 0, (8.12)
the ﬁrst relation following by direct computation, the seco nd one from the ﬁrst and
γ2 = 0. Hence the cohomology H(γ, (V ⊗ Λ( C))ρT =0) is well deﬁned. We can write
γ =eC Iρ(eI) + e
2C IρC(eI) = eC IρT (eI) + ˆγ ,
where ˆγ is the restriction of γ to Λ( C), up to the sign:
ˆγ = e
2C IC JfIJ
K ∂
∂C K .
It follows that
H(γ, (V ⊗ Λ( C))ρT =0) ≃H(ˆγ, (V ⊗ Λ( C))ρT =0). (8.13)
Note that we also have,
{
ˆγ, ∂
∂C I
}
= −eρC (eI), [ˆγ,ρ C(eI)] = 0. (8.14)
The ﬁrst mathematical result that we shall need reduces the p roblem of computing
the Lie algebra cohomology of G with coeﬃcients in V to that of ﬁnding the invariant
subspace Vρ=0 and computing the Lie algebra cohomology of G with coeﬃcients in
the trivial, one-dimensional, representation.
Theorem 8.1 (i) H(γ,V ⊗ Λ( C)) is isomorphic to H(γ, (V ⊗ Λ( C))ρT =0). In par-
ticular, H(ˆγ, Λ( C)) is isomorphic to Λ( C)ρC =0.
(ii) H(γ, (V ⊗ Λ( C))ρT =0) is isomorphic to Vρ=0 ⊗ Λ( C)ρC =0.
The proof of this theorem is given in the appendix 8.A. The res ult H(γ, (V ⊗
Λ( C)) ≃Vρ=0 ⊗H(ˆγ, Λ( C)) is known as Whitehead’s theorem.
To determine the cohomology of s, we thus need to determine on the one hand
the invariant monomials in the X u
A, which depends on the precise form of the matter
ﬁeld representations and which will not be discussed here; a nd on the other hand,
H(ˆγ, Λ( C)) ≃ Λ( C)ρC =0. This latter cohomology is known as the Lie algebra coho-
mology of G and is discussed in the next section.
