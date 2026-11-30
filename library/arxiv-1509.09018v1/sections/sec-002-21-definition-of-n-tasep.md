---
doc_id: arxiv-1509.09018v1
doc_title: "MULTISPECIES TASEP AND THE TETRAHEDRON EQUATION"
section_id: sec-002-21-definition-of-n-tasep
section_title: "Definition of n-TASEP"
section_number: 2.1
pages: 2-3
source_pdf: arxiv-1509.09018v1.pdf
source_sha256: bc43f190e332f638
toc_source: outline
---
is populated with a local state σi∈{ 0, 1, . . . , n }. It is interpreted as the species of the particle
occupying it or 0 indicating the absence of particles. We assume 1 ≤ n < L . Consider a stochastic
model on ZL such that neighboring pairs of local states ( σi, σ i+1) = ( α, β ) are interchanged as
α β→ β α if α > β with the uniform transition rate. The space of states is given by
(Cn+1)⊗L≃
⨁
(σ 1,...,σ L)∈{0,...,n }L
C|σ1, . . . , σ L⟩. (2.1)
Let P(σ1, . . . , σ L; t) be the probability of ﬁnding the conﬁguration ( σ1, . . . , σ L) at time t, and set
|P (t)⟩ =
∑
(σ 1,...,σ L)∈{0,...,n }L
P(σ1, . . . , σ L; t)|σ1, . . . , σ L⟩.
By n-TASEP we mean the stochastic system governed by the continuou s-time master equation
d
dt|P (t)⟩ = H|P (t)⟩,
where the Markov matrix has the form
H =
∑
i∈ZL
hi,i +1, h |α, β⟩ =
{
|β, α⟩−| α, β⟩ (α > β ),
0 ( α≤ β ). (2.2)
Here hi,i +1 is the local Markov matrix that acts as h on the i-th and the ( i + 1)-th components and
as the identity elsewhere. As H preserves the particle content, it acts on each sector consisting of
the conﬁgurations with prescribed multiplicity m = (m0, . . . , m n)∈ (Z≥0)n+1 of particles:
S(m) ={σ = (σ1, . . . , σ L)∈{ 0, . . . , n }L|
L∑
j=1
δk,σ j = mk,∀k}.
The space of states (2.1) is decomposed as ⨁
m
⨁
σ ∈S(m) C|σ⟩, where the outer sum ranges over
mi∈ Z≥0 such that m0 +··· + mn = L. A sector ⨁
σ ∈S(m) C|σ⟩ such that mi≥ 1 for all 0 ≤ i≤ n
is called basic. Non-basic sectors are equivalent to a basic sector for n′-TASEP with some n′ < n
MULTISPECIES TASEP 3
by a suitable relabeling of species. Thus we shall exclusively deal with b asic sectors in this paper,
hence n < L as mentioned before. This condition guarantees [10] the converge nce of the right hand
side of (2.4). The spectrum of H is known to exhibit a remarkable duality [1].
