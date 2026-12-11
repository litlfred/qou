---
doc_id: arxiv-1506.04490v3
doc_title: "MULTISPECIES TASEP AND COMBINATORIAL R"
section_id: sec-007-31-n-tasep
section_title: "n-TASEP"
section_number: 3.1
pages: 7-8
source_pdf: arxiv-1506.04490v3.pdf
source_sha256: 7b609a820af97cbd
toc_source: outline
---
site i ∈ ZL is assigned with a physical variable (local state) σi ∈ { 0, 1, . . . , n}. It is interpreted
as the species of the particle occupying it or 0 indicating the absence of particles. We assume
1 ≤ n < L throughout. Consider a stochastic model on ZL such that neighboring pairs of local
states ( σ, σ′) = ( σi, σi+1) are interchanged as σ σ′ → σ′ σ if σ > σ ′ with the uniform transition
rate. The whole space of states is given by
(Cn+1)⊗L ≃
⨁
(σ 1,...,σ L)∈{0,...,n }L
C|σ1, . . . , σL⟩, (3.1)
where we suppose that the ket | · · · ⟩here can safely be distinguished from |b⟩ ∈ V l for b ∈ Bl in
Section 2.1 and also from |m⟩ ∈ F for m ∈ Z≥0 in (2.7) by the context. Let P (σ1, . . . , σL; t) be
the probability of ﬁnding the conﬁguration ( σ1, . . . , σL) at time t, and set
|P (t)⟩ =
∑
(σ 1,...,σ L)∈{0,...,n }L
P (σ1, . . . , σL; t)|σ1, . . . , σL⟩. (3.2)
By n-species TASEP, or n-TASEP for short, we mean the stochastic system governed by th e
continuous-time master equation
d
dt |P (t)⟩ = H|P (t)⟩, (3.3)
8 ATSUO KUNIBA, SHOUYA MARUYAMA, AND MASATO OKADO
where the Markov matrix (also called “Hamiltonian” by abuse of termin ology despite it is not
Hermitian in general) has the form
H =
∑
i∈ZL
hi,i +1, h |σ, σ′⟩ =
{
|σ′, σ⟩ − |σ, σ′⟩ (σ > σ ′),
0 ( σ ≤ σ′). (3.4)
Here hi,i +1 is the local Hamiltonian that acts as h on the ith and the ( i + 1)th components and
as the identity elsewhere. As H preserves the particle content, it acts on each sector labeled with
the multiplicity m = (m0, . . . , mn) ∈ (Z≥0)n+1 of the particles 7:
V (m) =
∑
σ ∈S(m)
C|σ ⟩, S (m) = {σ = (σ1, . . . , σL) ∈ {0, . . . , n}L |
L∑
j=1
δk,σ j = mk, ∀k}. (3.5)
It has the dimension dim V (m) = L!
m0!···mn! . The space of states is decomposed as ( Cn+1)⊗L =⨁
m=(m0,...,m n) V (m), where the sum ranges over mi ∈ Z≥0 such that m0 + · · ·+ mn = L. A sector
V (m0, . . . , mn) such that mi ≥ 1 for all 0 ≤ i ≤ n is called basic. Non-basic sectors are equivalent
to a basic sector for n′-TASEP with some n′ < n by a suitable relabeling of species. Thus we shall
exclusively deal with basic sectors in this paper (hence n < L as mentioned before). For various
symmetry and spectral property of H, see [2]. In each sector V (m) there is a unique state | ¯P (m)⟩
up to a normalization, called the steady state , satisfying H| ¯P (m)⟩ = 0.
Example 3.1. Up to an overall normalization, the steady states in V (1, 1, 1), V (2, 1, 1) and
V (1, 2, 1) for 2-TASEP are given by
| ¯P (1, 1, 1)⟩ = 2|012⟩+ |021⟩ + |102⟩+ 2|120⟩+ 2|201⟩+ |210⟩,
| ¯P (2, 1, 1)⟩ = 3|0012⟩+ |0021⟩+ 2|0102⟩+ 3|0120⟩+ 2|0201⟩+ |0210⟩
+ |1002⟩+ 2|1020⟩+ 3|1200⟩+ 3|2001⟩+ 2|2010⟩+ |2100⟩,
| ¯P (1, 2, 1)⟩ = 2|0112⟩+ |0121⟩+ |0211⟩+ |1012⟩+ |1021⟩+ |1102⟩
+ 2|1120⟩+ 2|1201⟩+ |1210⟩+ 2|2011⟩+ |2101⟩+ |2110⟩.
Similarly the steady state in V (1, 1, 1, 1) for 3-TASEP is given by
| ¯P (1, 1, 1, 1)⟩ = 9|0123⟩+ 3|0132⟩+ 3|0213⟩+ 3|0231⟩+ 5|0312⟩+ |0321⟩+ 3|1023⟩+ |1032⟩
+ 5|1203⟩+ 9|1230⟩+ 3|1302⟩+ 3|1320⟩+ 3|2013⟩+ 5|2031⟩+ |2103⟩+ 3|2130⟩
+ 9|2301⟩+ 3|2310⟩+ 9|3012⟩+ 3|3021⟩+ 3|3102⟩+ 5|3120⟩+ 3|3201⟩+ |3210⟩.
One can observe the symmetry under the ZL cyclic shifts which holds in general.
A combinatorial algorithm to construct the steady state | ¯P (m)⟩ ∈ V (m) for general basic sectors
V (m) of the n-TASEP on ZL was obtained by Ferrari-Martin [11]. In the rest of this section we
show that it is most naturally formulated in terms of the combinatoria l R in the previous section.
