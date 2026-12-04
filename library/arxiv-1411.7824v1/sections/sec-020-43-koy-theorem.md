---
doc_id: arxiv-1411.7824v1
doc_title: "QUANTIZED COORDINATE RINGS, PBW-TYPE BASES AND q-BOSON ALGEBRAS"
section_id: sec-020-43-koy-theorem
section_title: "KOY theorem"
section_number: 4.3
pages: 15-16
source_pdf: arxiv-1411.7824v1.pdf
source_sha256: 80d75f0092ae4a1a
toc_source: outline
doc_brief: "QUANTIZED COORDINATE RINGS, PBW-TYPE BASES AND q-BOSON ALGEBRAS — In [KOY], Kuniba, Okado and Yamada proved that the transitio n matrix of PBW-type bases of the positive-half of the quantized univ"
---
orem, following [KOY]. We introduce a normalized basis
{
|m⟩⟩i
⏐⏐m ∈ ZN
≥0
}
of Fi as
follows. Set
|mk⟩⟩ik :=
q−mk(mk−1)/2
ik
(1 −q2
ik )mk
|mk⟩ik for each 1 ≤k ≤N,
and
|m⟩⟩i := |m1⟩⟩i1 ⊗ · · · ⊗ |mN ⟩⟩iN.
We note that
|0⟩⟩i = |0⟩i.
Let j = (j1, · · ·,j N ) be another reduced word of w0. By Theorem 4.2.1, there exists
a unique isomorphism of left Aq-modules Ψ : Fi
∼− → Fj such that Ψ
(
|0⟩⟩i
)
= |0⟩⟩j. We
deﬁne the matrix element Ψ n
m of Ψ by
Ψ
(
|m⟩⟩i
)
=
∑
n∈ZN
≥0
Ψ n
m|n⟩⟩j.
Consider PBW-type bases
{
e′
i,1(m)
⏐⏐m ∈ ZN
≥0
}
and
{
e′
j,1(n)
⏐⏐n ∈ ZN
≥0
}
of U +
q . Their
transition coeﬃcients Γ n
m are deﬁned to be
e′
i,1(m) =
∑
n∈ZN
≥0
Γ n
me′
j,1(n).
Under the convention above, KOY theorem is formulated as fol lows.
Theorem 4.3.1 (KOY theorem [KOY]) . For every m, n ∈ ZN
≥0, we have
Ψ n
m = Γ n
m.
In [KOY], they prove the theorem above by using case-by-case checking in rank 2 cases.
In the lest of this article, we will prove the following theor em.
Theorem 4.3.2. For every m ∈ ZN
≥0, we have
b+
i (m)|0⟩i = |m⟩⟩i.
16 YOSHIHISA SAITO
By Theorem 4.3.2, we obtain KOY theorem as an immediate corol lary. Furthermore,
let πi(ϕ) =
(
πi(ϕ)m,n
)
be the representation matrix of ϕ ∈ (Aq)S in Fi:
ϕ|m⟩⟩i =
∑
n
|n⟩⟩iπi(ϕ)n,m.
Let further ρi(X) =
(
ρi(X)m,n
)
be the matrix of the left multiplication of X ∈U +
q with
respect to the PBW basis:
Xe′
i,1(m) =
∑
n
e′
i,1(n)ρi(X)n,m.
The following corollary is easily valid from Theorem 4.2.5 a nd 4.3.2.
Corollary 4.3.3.
πi(b+
i )m,n =ρi(ei)m,n.
Remark . In [KOY], this statement is proved for rank 2 cases (Proposit ion 12) and
conjectured for arbitrary cases (Conjecture 13).
