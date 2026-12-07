---
doc_id: arxiv-math-0311245v7
doc_title: "Cluster ensembles, quantization and the dilogarithm"
section_id: sec-030-the-basic-lemma
section_title: "The Basic Lemma"
section_number: null
pages: 50-51
source_pdf: arxiv-math-0311245v7.pdf
source_sha256: 0a82a34efa08d4cb
toc_source: outline
doc_brief: "Cluster ensembles, quantization and the dilogarithm — 36 sections: Front matter; Introduction and main definitions ; Positive schemes and positive spac"
---
Given a seed i, the seed cluster tori Ai and Xi are dual to each other. Recall the cluster A- and X -
coordinates {Ai} and {Xi} related to the seed i. The set of of characters {Xdi
i } of the torus Xi is dual
to the basis of characters {Ai} of the torus Ai, see (4). So there is a natural Casimir element
Pi :=
∑
i∈I
di ·Ai ⊗Xi ∈ Q(A)∗ ⊗ Q(X )∗. (90)
Here Q(A)∗ is the multiplicative group of the ﬁeld of rational function s on A, similarly Q(X )∗. We
denote by d · ∗ multiplication of an element ∗ of the tensor product by an integer d.
Let us investigate how the Casimir element Pi changes under a mutation µk : i − →i′. Denote by
{A′
i} and {X ′
i} the cluster coordinates related to the seed i′. Recall the notation
p∗Xk =
∏
j∈I
Aεkj
j = A+
k
A−
k
∈ Q(A)∗.
Lemma 6.1 Given a mutation µk : i − →i′ at the vertex k, one has
Pi′ − Pi =dk
(
p∗Xk ⊗ (1 +Xk) − (1 +p∗Xk) ⊗Xk
)
.
Proof. We decompose the mutation µk into the composition µk =µ′
k ◦µ♯
k (Section 2.1). The map
µ′
k clearly preserves the element Pi. Let us calculate the eﬀect of the automorphism µ♯
k. We have
∑
i
di ·A′
i ⊗X ′
i −
∑
i
di ·Ai ⊗Xi
(26)−(27)
=
∑
i
di ·Ai ⊗Xi(1 +Xk)−εik + (1 +p∗Xk)−1 ⊗Xk −
∑
i
di ·Ai ⊗Xi =
∑
i
di ·Ai ⊗ (1 +Xk)−εik −dk · (1 +p∗Xk) ⊗Xk =
∑
i
−diεik ·Ai ⊗ (1 +Xk) −dk · (1 +p∗Xk) ⊗Xk.
Notice that −diεik = −εik =εki =dkεki. So the ﬁrst term equals to
∑
i
dkεki ·Ai ⊗ (1 +Xk) = dk ·p∗Xk ⊗ (1 +Xk).
The Basic Lemma is proved.
Proof of Proposition 5.3. Notice that Pi is nothing else but the tropicalization of the element
Pi. Furthermore, max(0,x ) = [x]+. So the Basic Lemma implies
(Pi′ −Pi)(a,x ) = dk
(
ϕ∗
k(a) [xk]+ − [ϕ∗
k(a)]+ xk
)
.
If xk > 0, we get
(Pi′ −Pi)(a,x ) = dkxk
(
ϕ∗
k(a) − [ϕ∗
k(a)]+
)
=
{ 0 if ϕ∗
k(a) ≥ 0
dkxkϕ∗
k(a)< 0 if ϕ∗
k(a)< 0.
If xk < 0, we get
(Pi′ −Pi)(a,x ) = −dkxk[ϕ∗
k(a)]+ =
{ −dkxkϕ∗
k(a)> 0 if ϕ∗
k(a)> 0
0 if ϕ∗
k(a) ≤ 0.
The Proposition is proved.
