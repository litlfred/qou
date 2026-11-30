---
doc_id: arxiv-1703.10007v5
doc_title: "A Course in Interacting Particle Systems"
section_id: sec-039-the-stochastic-order
section_title: "The stochastic order"
section_number: null
pages: 114-116
source_pdf: arxiv-1703.10007v5.pdf
source_sha256: c2548d17b24c9c5f
toc_source: outline
doc_brief: "A Course in Interacting Particle Systems — 64 sections: Front matter; Preface; Introduction"
---
If the local state space𝑆of an interacting particle system is partially ordered, then we equip
the product space𝑆 Λ with theproduct order
𝑥≤𝑦iff𝑥(𝑖)≤𝑦(𝑖)∀𝑖∈Λ.
Many well-known interacting particle systems use the local state space𝑆={0,1}, which is
of course equipped with a natural order 0≤1. Often, it is often useful to prove comparison
results, that say that two interacting particle systems𝑋and𝑌can be coupled in such a way
that𝑋 𝑡≤𝑌𝑡 for all𝑡≥0. Here𝑋and𝑌may be different systems, started in the same initial
state, or also two copies of the same interacting particle system, started in initial states such
that𝑋 0≤𝑌 0. A useful tool in such comparison arguments is the stochastic order, which is
the subject of the present section. We will come back to interacting particle systems in the
next section.
We recall that if𝑆and𝑇are partially ordered sets, then a function𝑓:𝑆→𝑇is called
monotoneiff𝑥≤𝑦implies𝑓(𝑥)≤𝑓(𝑦). In particular, this definition also applies to real-
valued functions (where we equipRwith the well-known order). Throughout this section,𝐸
is a compact metrizable space that is equipped with a partial order≤that iscompatible with
the topologyin the sense that

(𝑥,𝑦)∈𝐸 2 :𝑥≤𝑦
	
is closed in the product topology on𝐸 2.
We recall that𝐵(𝐸)andC(𝐸)denote the spaces of Borel measurable bounded functions and
continuous functions𝑓:𝐸→R, respectively. We set
𝐵+(𝐸):=

𝑓∈𝐵(𝐸):𝑓is monotone
	
andC +(𝐸):=𝐵 +(𝐸)∩C(𝐸).
We need the following technical result.
Lemma 5.1(Distribution determining property)If𝜇,𝜈are probability measures on𝐸such
that
∫
𝜇(d𝑥)𝑓(𝑥)=
∫
𝜈(d𝑥)𝑓(𝑥)for all𝑓∈C +(𝐸), then𝜇=𝜈.
ProofLetF:={𝑓∈C +(X):𝑓≥0}. By Lemma 4.39 it suffices to show thatFis closed
under products in the sense that𝑓,𝑔∈Fimply𝑓𝑔∈F, and separates points in the sense that
for each𝑥,𝑦∈Xwith𝑥≠𝑦, there exists an𝑓∈Fsuch that𝑓(𝑥)≠𝑓(𝑦). Closedness under
products is trivial. Showing thatFseparates points is considerably more work. Assume that
𝑥,𝑦∈𝐸satisfy𝑥≠𝑦. Then either𝑥≰𝑦or𝑦≰𝑥. By symmetry we may assume hat
we are in the second case. Let𝐸 0 :={𝑧∈𝐸:𝑧≤𝑥}and𝐸 1 :={𝑧∈𝐸:𝑧≥𝑦}. Then
104
5.1 The stochastic order105
𝐸0∩𝐸 1 =∅. Since the partial order is compatible with the topology,𝐸 0 and𝐸 1 are closed
subsets of𝐸. Our assumptions on𝐸imply that it is a “compact ordered space” as defined
in [Nac65, Section 1.4], which by the corollary to [Nac65, Theorem I.3.4] implies that𝐸is
a “normally ordered space” as defined in [Nac65, Section 1.2]. We can then apply [Nac65,
Theorem I.2.1] to conclude that there exists a continuous monotone function𝑓:𝐸→[0,1]
such that𝑓=0 on𝐸 0 and𝑓=1 on𝐸 1.
The following theorem gives necessary and sufficient conditions for it to be possible to
couple two random variables𝑋and𝑌with values in𝐸such that𝑋≤𝑌. Acouplingof
two random variables𝑋and𝑌, in the most general sense of the word, isa way to construct
𝑋and𝑌together on one underlying probability space(Ω,F,P). More precisely, if𝑋and
𝑌are random variables defined on different underlying probability spaces, then a coupling
of𝑋and𝑌is a pair of random variables(𝑋 ′,𝑌′)defined on one underlying probability
space(Ω,F,P), such that𝑋 ′ is equally distributed with𝑋and𝑌 ′ is equally distributed with
𝑌. Equivalently, since the laws of𝑋and𝑌are all we really care about, we may say that
acouplingof two probability laws𝜇,𝜈defined on measurable spaces(𝐸,E)and(𝐹,F),
respectively, is a probability measure𝜌on the product space(𝐸×𝐹,E⊗F)such that the
first marginal of𝜌is𝜇and its second marginal is𝜈. If two probability laws𝜇,𝜈satisfy the
equivalent conditions of the following theorem, then we say that𝜇and𝜈arestochastically
orderedand we write 1 𝜇≤𝜈.
Theorem 5.2(Stochastic order)Let𝐸be a compact metrizable space that is equipped with
a partial order that is compatible with the topology, and let𝜇,𝜈be probability laws on𝐸.
Then the following statements are equivalent:
(i)
∫
𝜇(d𝑥)𝑓(𝑥)≤
∫
𝜈(d𝑥)𝑓(𝑥)∀𝑓∈C +(𝐸),
(ii)
∫
𝜇(d𝑥)𝑓(𝑥)≤
∫
𝜈(d𝑥)𝑓(𝑥)∀𝑓∈𝐵 +(𝐸),
(iii)It is possible to couple random variables𝑋,𝑌with laws𝜇=𝑃[𝑋∈·]and𝜈=𝑃[𝑌∈·]
in such a way that𝑋≤𝑌.
Moreover, setting𝜇≤𝜈if and only if these conditions are satisfied defines a partial order
on the space of probability measures on𝐸.
ProofThe implication (iii)⇒(ii) is easy: if𝑋and𝑌are coupled such that𝑋≤𝑌and𝑓is
monotone, then
E

𝑓(𝑌)

−E

𝑓(𝑋)

=E

𝑓(𝑌)−𝑓(𝑋)

≥0,
since𝑓(𝑌)−𝑓(𝑋)≥0 a.s. The implication (ii)⇒(i) is trivial. For the nontrivial implication
(i)⇒(iii) we refer to [Lig85, Theorem II.2.4]. For finite spaces, a nice intuitive proof based
on the max flow min cut theorem can be found in [Pre74]. To see that (i)–(iii) defines a partial
order on the space of probability measures on𝐸we must check that 1.𝜇≤𝜇, 2.𝜇≤𝜈and
1 This notation may look a bit confusing at first sight, since, if𝜇,𝜈are probability measures on a measurable
space(Ω,F), then one might interpret𝜇≤𝜈in a pointwise sense, that is, in the sense that𝜇(𝐴)≤𝜈(𝐴)for
all𝐴∈F. In practice, this does not lead to confusion, since a pointwise inequality for probability measures is
a very uninteresting property. Indeed, it is easy to check that probability measures𝜇,𝜈satisfy𝜇≤𝜈in a
pointwise sense if and only if𝜇=𝜈.
106Monotonicity
𝜈≤𝜇imply𝜇=𝜈, and 3.𝜇≤𝜈≤𝜌implies𝜇≤𝜌. Properties 1 and 3 are immediate from
condition (i). Property 2 follows by combining (i) with Lemma 5.1.
Sometimes it is more convenient (or intuitive) to work with events than with real functions.
A set𝐴is calledincreasingif its indicator function 1 𝐴 is monotone.
Lemma 5.3(Increasing events)Let𝐸be a compact metrizable space that is equipped with
a partial order that is compatible with the topology and let𝜇,𝜈be probability measures on
𝐸. Then𝜇≤𝜈if and only if
𝜇(𝐴)≤𝜈(𝐴)for all closed increasing𝐴⊂𝐸.(5.1)
ProofCondition (ii) of Theorem 5.2 clearly implies (5.1). To prove the converse, by condi-
tion (i) of Theorem 5.2, it suffices to show that (5.1) implies that
∫
𝜇(d𝑥)𝑓(𝑥)≤
∫
𝜈(d𝑥)𝑓(𝑥)
for all𝑓∈C +(𝐸). Fix𝑓∈C +(𝐸). By adding a constant and multiplying with a positive
constant we can without loss of generality assume that𝑓takes values in[0,1]. Define sets
of dyadic rationals by𝐷 𝑛 :={𝑘2 −𝑛 : 0≤𝑘≤2 𝑛}(𝑛≥1)and set𝑓 𝑛(𝑥):=sup{𝑑∈𝐷 𝑛 :
𝑑≤𝑓(𝑥)}. Then
𝑓𝑛=2−𝑛
2𝑛
∑︁
𝑘=1
1𝐴𝑛,𝑘 with𝐴 𝑛,𝑘 :=

𝑥∈𝐸:𝑘2 −𝑛≤𝑓(𝑥)
	
.
The sets𝐴 𝑛,𝑘 are closed and increasing, so (5.1) implies that
∫
𝜇(d𝑥)𝑓 𝑛(𝑥)≤
∫
𝜈(d𝑥)𝑓 𝑛(𝑥)
for all𝑛. Since𝑓 𝑛↑𝑓, the claim follows.
Exercise 5.4LetC +(R𝑑)denote the space of bounded continuous functions𝑓:R 𝑑→R
that are monotone with respect to the product order onR 𝑑. It is well-known [KKO77]
that for two probability measures𝜇,𝜈onR 𝑑 the following statements are equivalent: (i)∫
𝜇(d𝑥)𝑓(𝑥)≤
∫
𝜈(d𝑥)𝑓(𝑥)for all𝑓∈C +(𝐸), (ii) it is possible to couple random variables
𝑋,𝑌with laws𝜇=𝑃[𝑋∈·]and𝜈=𝑃[𝑌∈·]in such a way that𝑋≤𝑌. Give a proof of
this fact using Theorem 5.2.Hint:compactify.
