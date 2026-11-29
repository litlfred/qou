---
doc_id: arxiv-quant-ph-9907009v2
doc_title: "arXiv:quant-ph/9907009v2 10 Nov 1999"
section_id: page-012
section_title: "Page 12"
section_number: null
pages: 12-12
source_pdf: 9907009v2.pdf
source_sha256: e3f207a1170ff3ed
toc_source: undetermined
doc_brief: "arXiv:quant-ph/9907009v2 10 Nov 1999 — 15 sections: Page 1; Page 2; Page 3"
---
3. The binding problem
One of the motivations for models with quantum co-
herence in the brain was the so-called binding problem.
In the words of James [75,76], “the only realities are the
separate molecules, or at most cells. Their aggregation
into a ‘brain’ is a ﬁction of popular speech”. James’ con-
cern, shared by many after him, was that consciousness
did not seem to be spatially localized to any one small
part of the brain, yet subjectively feels like a coherent
entity. Because of this, Stapp [3] and many others have
appealed to quantum coherence, arguing that this could
make consciousness a holistic eﬀect involving the brain
as a whole.
However, non-local degrees of freedom can be impor-
tant even in classical physics, For instance, oscillations
in a guitar string are local in Fourier space, not in real
space, so in this case the “binding problem” can be solved
by a simple change of variables. As Eddington remarked
[77], when observing the ocean we perceive the moving
waves as objects in their own right because they display a
certain permanence, even though the water itself is only
bobbing up and down. Similarly, thoughts are presum-
ably highly non-local excitation patterns in the neural
network of our brain, except of a non-linear and much
more complex nature.
In short, this author feels that
there is no binding problem.
4. Outlook
In summary, our decoherence calculations have in-
dicated that there is nothing fundamentally quantum-
mechanical about cognitive processes in the brain, sup-
porting the Hepp’s conjecture [33]. Speciﬁcally, the com-
putations in the brain appear to be of a classical rather
than quantum nature, and the argument by Lisewski [78]
that quantum corrections may be needed for accurate
modeling of some details, e.g., non-Markovian noise in
neurons, does of course not change this conclusion. This
means that although the current state-of-the-art in neu-
ral network hardware is clearly still very far from be-
ing able to model and understand cognitive processes as
complex as those in the brain, there are no quantum me-
chanical reasons to doubt that this research is on the
right track.
Acknowledgements:
The author wishes to thank
the organizers of the Spaatind-98 and Gausdal-99 win-
ter schools, where much of this work was done, and
Mark Alford, Philippe Blanchard, Carlton Caves, Angel-
ica de Oliveira-Costa, Matthew Donald, Andrei Gruzi-
nov, Piet Hut, Nick Mavromatos, Henry Stapp, Hans-
Dieter Zeh and Woitek Zurek for stimulating discussions
and helpful comments. Support for this work was pro-
vided by the Sloan Foundation and by NASA though
grant NAG5-6034 and Hubble Fellowship HF-01084.01-
96A from STScI, operated by AURA, Inc. under NASA
contract NAS5-26555.
APPENDIX: DECOHERENCE FORMULAS
The quantitative eﬀect of decoherence from both short
range interactions (scattering) and long-range interac-
tions was ﬁrst derived in a seminal paper by Joos & Zeh
[45]. Since our application involved scattering between
particles of comparable mass, we used a generalized ver-
sion of these results that included the eﬀect of recoil [46].
In this Appendix, we derive a slightly generalized formula
for long-range interactions, and brieﬂy comment on the
relation between these short-range and long-range limit-
ing cases.
1. Decoherence due to tidal forces
Even if the dissipation and ﬂuctuation caused by Hint
is dynamically unimportant, H1 and H2 can be neglected
in equation (2) when calculating the decoherence eﬀect in
the many cases where the interaction Hamiltonian deco-
heres the object on a timescale far below the dynamical
time. In this approximation, we consider two particles
with an interaction H = Hint = V (r2 −r1) for some
potential V . According to equation (1), the two-particle
density matrix ρ therefore evolves as
ρ(r1, r′
1, r2, r′
2, t0 + t)
= ρ(r1, r′
1, r2, r′
2, t)e−i[V (r2−r1)−V (r′
2−r′
1)]/¯h.
(A1)
Following [45], we assume that the two particles are fairly
localized near their initial average positions
r0
i ≡⟨ri⟩0 = tr [riρi(t0)],
(A2)
i = 1, 2, and approximate the potential by its second
order Taylor expansion
V (r2 −r1) ≈V (a) −F · (x2 −x1)
+ 1
2(x2 −x1)tM(x2 −x1).
(A3)
Here F ≡= −∇V (a) is the average force, M is the Hes-
sian matrix Mij ≡∂i∂jV (a) and a ≡r0
2−r0
1. We have in-
troduced relative coordinates xi ≡ri−r0
i . Assuming that
the two particles are independent initially as in [45], i.e.,
that ρ(t0) takes the separable form ρ(x1, x′
1, x2, x′
2, t0) =
ρ1(x1, x′
1, t0)ρ2(x2, x′
2, t0), this gives
ρ1(x1, x′
1, t0 + t) = tr 2ρ(t0 + t) =
Z
ρ(x1, x′
1, x, x, t0 + t)d3x = ρ1(x1, x′
1, t0)f(x1, x′
1, t), (A4)
where
12
