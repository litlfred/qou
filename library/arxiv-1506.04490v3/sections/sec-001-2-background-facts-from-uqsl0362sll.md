---
doc_id: arxiv-1506.04490v3
doc_title: "MULTISPECIES TASEP AND COMBINATORIAL R"
section_id: sec-001-2-background-facts-from-uqsl0362sll
section_title: "Background facts from Uq(sl'0362slL)"
section_number: 2
pages: 2-3
source_pdf: arxiv-1506.04490v3.pdf
source_sha256: 7b609a820af97cbd
toc_source: outline
---
Let us recapitulate relevant results from the representation the ory of quantum aﬃne algebras,
matrix product forms of the quantum R matrix and combinatorial R.
2.1. Uq( ˆslL) and antisymmetric representation. The Drinfeld-Jimbo quantum aﬃne algebra
Uq = Uq( ˆslL) is a Hopf algebra with generators ei, fi, k±1
i (i ∈ ZL) [8, 15] satisfying the Serre
relation and
kik−1
i = k−1
i ki = 1, [ki, kj] = 0 , k iej = qai,j ejki, k ifj = q−ai,j fjki, [ei, fj] = δi,j
ki − k−1
i
q − q−1 ,
e2
i ej − (q + q−1)eiejei + eje2
i = 0, f 2
i fj − (q + q−1)fifjfi + fjf 2
i = 0 ( i − j ≡ ±1 mod L).
Here ai,j = 2δi,j − δi,j −1 − δi,j +1 with δi,j = 1 if i ≡ j mod L and δi,j = 0 otherwise. All the indices
are to be understood in ZL likewise. We adopt the coproduct ∆ : Uq → Uq ⊗ Uq of the form
∆ ei = ei ⊗ 1 + ki ⊗ ei, ∆ fi = 1 ⊗ fi + fi ⊗ k−1
i , ∆ k±1
i = k±1
i ⊗ k±1
i .
Our ∆ here is opposite of [20]. We assume that q is a generic complex parameter in Section 2.1–2.3.
We are concerned with the degree l antisymmetric tensor representation φx : Uq( ˆslL) → End V l
with 1 ≤ l < L . The representation space V l is given by
V l =
⨁
b∈Bl
C|b⟩, B l = {b = (b1, . . . , bL) ∈ {0, 1}L | |b| = l}, (2.1)
where |b| = b1 + · · · + bL. Thus dim V l =
(L
l
)
. The labeling set Bl of the basis of V l is called
the crystal of V l. Note that the dependence on L is not indicated in the notation Bl. To save
the space, elements of Bl will often be written as words on {0, 1}, .e.g. (1 , 0, 1, 1, 0) ∈ B3 is just
denoted by 10110, etc 1.
Generators act on V l as ( φx(g) for a generator g is denoted by g for simplicity)
ei|b⟩ = xδi,0 |b + ei − ei+1⟩, f i|b⟩ = x−δi,0 |b − ei + ei+1⟩, k ±1
i |b⟩ = q±(bi−bi+1)|b⟩,
where ei = (0 , . . . ,0,
i
1, 0, . . . ,0) ∈ ZL and the right hand sides are to be understood as 0 unless
the arrays in the ket stay within {0, 1}L. The representation φx is irreducible and x is called a
spectral parameter.
1A more standard notation is a one-column semi-standard tabl eau, the one ﬁlled with 1 ,3,4 for this example.
MULTISPECIES TASEP 3
