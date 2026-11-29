---
doc_id: arxiv-quant-ph-9907009v2
doc_title: "arXiv:quant-ph/9907009v2 10 Nov 1999"
section_id: page-002
section_title: "Page 2"
section_number: null
pages: 2-2
source_pdf: 9907009v2.pdf
source_sha256: e3f207a1170ff3ed
toc_source: undetermined
doc_brief: "arXiv:quant-ph/9907009v2 10 Nov 1999 — 15 sections: Page 1; Page 2; Page 3"
---
A. Notation
Let us ﬁrst brieﬂy review the quantum mechanics of
subsystems. The state of an arbitrary quantum system
is described by its density matrix ρ, which left in isolation
will evolve in time according to the Schr¨odinger equation
˙ρ = −i[H, ρ]/¯h.
(1)
It is often useful to view a system as composed of two
subsystems, so that some of the degrees of freedom cor-
respond to the 1st and the rest to the 2nd. The state of
subsystem i is described by the reduced density matrix
ρi obtained by tracing (marginalizing) over the degrees
of freedom of the other: ρ1 ≡tr 2ρ, ρ2 ≡tr 1ρ. Let us
decompose the Hamiltonian as
H = H1 + H2 + Hint,
(2)
where the operator H1 aﬀects only the 1st subsystem
and H2 aﬀects only the 2nd subsystem. The interaction
Hamiltonian Hint is the remaining nonseparable part, de-
ﬁned as Hint ≡H −H1 −H2, so such a decomposition
is always possible, although it is generally only useful if
Hint is in some sense small.
If Hint = 0, i.e., if there is no interaction between
the two subsystems, then it is easy to show that ˙ρi =
−i[Hi, ρi]/¯h, i = 1, 2, that is, we can treat each subsys-
tem as if the rest of the Universe did not exist, ignoring
any correlations with the other subsystem that may have
been present in the full non-separable density matrix ρ.
It is of course this property that makes density matrices
so useful in the ﬁrst place, and that led von Neumann
to invent them [34]: the full system is assumed to obey
equation (1) simply because its interactions with the rest
of the Universe are negligible.
B. Fluctuation, dissipation, communication and
decoherence
In practice, the interaction Hint between subsystems
is usually not zero. This has a number of qualitatively
diﬀerent eﬀects:
1. Fluctuation
2. Dissipation
3. Communication
4. Decoherence
The ﬁrst two involve transfer of energy between the sub-
systems, whereas the last two involve exchange of infor-
mation. The ﬁrst three occur in classical physics as well
- only the last one is a purely quantum-mechanical phe-
nomenon.
For example, consider a tiny colloid grain (subsystem
1) in a jar of water (subsystem 2). Collisions with water
molecules will cause ﬂuctuations in the center-of-mass
position of the colloid (brownian motion). If its initial ve-
locity is high, dissipation (friction) will slow it down to
a mean speed corresponding to thermal equilibrium with
the water. The dissipation timescale τdiss, deﬁned as the
time it would take to lose half of the initial excess energy,
will in this case be of order τcoll × (M/m), where τcoll is
the mean-free time between collisions, M the colloid mass
M and m is the mass of a water molecule. We will deﬁne
communication as exchange of information. The infor-
mation that the two subsystems have about each other,
measured in bits, is
I12 ≡S1 + S2 −S,
(3)
where Si ≡−tr iρi log ρi is the entropy of the ith subsys-
tem, S ≡−tr ρ log ρ is the entropy of the total system,
and the logarithms are base 2. If this mutual informa-
tion is zero, then the states of the two systems are un-
correlated and independent, with the density matrix of
the separable form ρ = ρ1 ⊗ρ2. If the subsystems start
out independent, any interaction will at least initially
increase the subsystem entropies Si, thereby increasing
the mutual information, since the entropy S of the total
system always remains constant.
This apparent entropy increase of subsystems, which
is related to the arrow of time and the 2nd law of of ther-
modynamics [35], occurs also in classical physics. How-
ever, quantum mechanics produces a qualitatively new
eﬀect as well, known as decoherence [11,36,37], sup-
pressing oﬀ-diagonal elements in the reduced density ma-
trices ρi. This eﬀect destroys the ability to observe long-
range quantum superpositions within the subsystems,
and is now rather well-understood and uncontroversial
[30,38–42] – the interested reader is referred to [43] and
a recent book on decoherence [44] for details.
For in-
stance, if our colloid was initially in a superposition of
two locations separated by a centimeter, this macrosu-
perposition would for all practical purposes be destroyed
by the ﬁrst collision with a water molecule, i.e., on a
timescale τdec of order τcoll, with the quantum superpo-
sition surviving only on scales below the de de Broigle
wavelength of the water molecules [45,46].2 This means
2Decoherence picks out a preferred basis in the quantum-
mechanical Hilbert space, termed the “pointer basis” by
Zurek [36], in which superpositions are rapidly destroyed and
classical behavior is approached. This normally includes the
position basis, which is why we never experience superposi-
tions of objects in macroscopically diﬀerent positions. Deco-
herence is quite generic. Although it has been claimed that
this preferred basis consists of the maximal set of commuting
observables that also commute with Hint (the “microstable
basis” of Omnes [43]), this is in fact merely a suﬃcient condi-
tion, not a necessary one. If [Hint, x] = 0 for some observable
x but [Hint, p]̸ = 0 for its conjugate p, then the interaction
2
