---
doc_id: arxiv-1411.7824v1
doc_title: "QUANTIZED COORDINATE RINGS, PBW-TYPE BASES AND q-BOSON ALGEBRAS"
section_id: sec-023-52-reconstruction-of-d
section_title: "Reconstruction of ( , )D"
section_number: 5.2
pages: 18-20
source_pdf: arxiv-1411.7824v1.pdf
source_sha256: 80d75f0092ae4a1a
toc_source: outline
doc_brief: "QUANTIZED COORDINATE RINGS, PBW-TYPE BASES AND q-BOSON ALGEBRAS — In [KOY], Kuniba, Okado and Yamada proved that the transitio n matrix of PBW-type bases of the positive-half of the quantized univ"
---
η(ϕ) := (Sw0ϕ)≤0.
From now on, the restriction η
⏐⏐
A+
q
of η to A+
q is also denoted by η, for simplicity.
Lemma 5.2.1. The map η :A+
q →Aq(b−) is a Q(q)-algebra homomorphism.
Proof. Let ϕ1,ϕ 2 ∈ A+
q . We may assume ϕi = Φ( vi ⊗uw0λi), where λi ∈ P + and vi ∈
V r(λi) (i = 1, 2). Note that
η(ϕi) = η
(
Φ(vi ⊗uw0λi)
)
= Φ ≤0(vi ⊗Sw0uw0λi) = Φ ≤0(vi ⊗uλi).
QUANTIZED COORDINATE RINGS, PBW-TYPE BASES AND q-BOSON ALGEBRAS 19
By Proposition 2.3.4, we have
η(ϕ1ϕ2) = Φ ≤0(
(v1 ⊗v2) ⊗ ∆( Sw0)(uw0λ1 ⊗uw0λ2)
)
= Φ ≤0(
(v1 ⊗v2) ⊗ (Sw0uw0λ1 ⊗Sw0uw0λ2)
)
= Φ ≤0(v1 ⊗uλ1)Φ ≤0(v2 ⊗uλ2)
=η(ϕ1)η(ϕ2).
Thus, the lemma is obtained. □
Lemma 5.2.2. Forλ ∈P +, we have η(σλ) = φλ. Especially, the image of σλ is invertible
in Aq(B−).
Proof. By the deﬁnition, we have η(σλ) = Φ ≤0(vλ ⊗uλ). Therefore, for β ∈ Q,Y ∈ U −
q ,
we have
⟨η(σλ),k βY ⟩ = ⟨Φ ≤0(vλ ⊗uλ),k βY ⟩ = ⟨vλkβY,u λ⟩ =q(λ,β)ε(Y ).
This shows η(σλ) = φλ. □
We can deﬁne an extended Q(q)- algebra homomorphism ~η : (A+
q )S + →Aq(b−) of η by
ϕσ−1
λ ↦→ η(ϕ)φ−λ for ϕ ∈A+
q, λ ∈P +.
Then we have
~η(σλ) = φλ for every λ ∈P.
Lemma 5.2.3. There exists a Q(q)-algebra homomorphism ~ζ :U ≥0
q → (A+
q )S + deﬁned by
~ζ
(
S(kβ)
)
= ~ζ(k−β) := σ−β, ~ζ
(
S(ei)
)
= ~ζ(−k−1
i ei) := b+
i for β ∈Q and i ∈I.
Proof. It is enough to show that they satisfy the opposite of the deﬁn ing relations of U ≥0
q
in (A+
q )S +. However, it is obvious by Proposition 3.6.6. □
Since ~η is an algebra homomorphism, b+
i = ~ζ(−k−1
i ei) = −~ζ(k−1
i )~ζ(ei) = −σ−αi
~ζ(ei).
Therefore we have
~ζ(ei) = −σαib+
i .
Proposition 5.2.4. (1) We have ζ = ~η ◦ ~ζ.
(2) Letϕ ∈ Im ~ζ and X ∈U ≥0
q so that ~ζ(X) = ϕ. Then we have
(X,Y )D = ⟨ζ(X),Y ⟩ = ⟨~η(ϕ),Y ⟩ for every Y ∈U ≤0
q .
Especially, we have
(X,S (Y ))D = ⟨~η(ϕ),S (Y )⟩ for every Y ∈Uq(b−). (5.2.2)
Proof. Let us prove (1). It is enough to show the statement for genera tors of U ≥0
q . Fur-
thermore, since it is trivial for kβ, we only prove it for ei. Hence we have
~η ◦ ~ζ(ei) = ~η(−σαib+
i ) = ~η
(
−σαi
(σiei)σ−1
i
1 −q2
i
)
= ~η(σ−̟i+αi)~η
(
Φ(v̟iei ⊗uw0̟i)
)
qi −q−1
i
= φ−̟i+αiΦ ≤0(v̟iei ⊗u̟i)
qi −q−1
i
= ψi
qi −q−1
i
=ζ(ei).
The assertion (2) is obvious by the construction. □
20 YOSHIHISA SAITO
