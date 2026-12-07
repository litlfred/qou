---
doc_id: arxiv-1703.10007v5
doc_title: "A Course in Interacting Particle Systems"
section_id: sec-057-introduction
section_title: "Introduction"
section_number: null
pages: 163-164
source_pdf: arxiv-1703.10007v5.pdf
source_sha256: c2548d17b24c9c5f
toc_source: outline
doc_brief: "A Course in Interacting Particle Systems — 64 sections: Front matter; Preface; Introduction"
---
Although we have seen phase transitions in our simulations of interacting particle systems
in Chapter 1, and we have seen how phase transitions are defined and can be calculated in
the mean-field limit in Chapter 3, we have not yet proved the existence of a phase transition
for any of the spatial models that we have seen so far.
In the present chapter, we fill this gap by proving that the contact process onZ 𝑑 with
generator as in (1.8) and death rate𝛿=1 undergoes a phase transition. We will show that
the critical point𝜆 c defined in (6.59) is nontrivial in the sense that 0<𝜆 c<∞. Note that by
Lemma 6.29,
𝜆c=inf{𝜆∈R: the contact process survives}
=inf{𝜆∈R: the upper invariant law is nontrivial}.
In Exercise 5.21, which is based on Theorem 4.36, we have already proved that1
1
|N0|≤𝜆 c,
where|N 0|=2𝑑or=(2𝑅+1) 𝑑−1 is the size of the neighborhood of the origin for the
nearest-neighbor process and for the range𝑅process, respectively. In view of this, it suffices
to prove that𝜆 c <∞. A simple comparison argument (Exercise 5.27) shows that if the
nearest-neighbor one-dimensional contact process survives for some value of𝜆, then the
same is true for the nearest-neighbor and range𝑅processes in dimensions𝑑≥2. Thus, it
suffices to show that𝜆 c<∞for the nearest-neighbor process in dimension one.
The method we will use is comparison with oriented percolation. This neither leads to
a particularly short proof nor does it yield a very good upper bound on𝜆 c, but it has the
advantage that it is a very robust method that can be applied to many other interacting particle
systems. For example, in [SS08] and [SS15], the method is applied to rebellious voter models
and systems with cooperative branching and coalescing random walk dynamics, respectively.
An important paper for propagating the technique was [Dur91], where this was for the first
time applied to non-monotone systems and it was shown that “basically, all one needs” to
prove survival is that a particle system spreads into empty areas at a positive speed.
1 The apparent difference between this formula and the formula in Exercise 5.21 is due to the different
conventions in (1.8) and (5.7).
153
