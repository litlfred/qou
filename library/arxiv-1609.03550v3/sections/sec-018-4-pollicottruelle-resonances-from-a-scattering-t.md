---
doc_id: arxiv-1609.03550v3
doc_title: "MATHEMATICAL STUDY OF SCATTERING RESONANCES"
section_id: sec-018-4-pollicottruelle-resonances-from-a-scattering-t
section_title: "Pollicott–Ruelle resonances from a scattering theory viewpoint"
section_number: 4
pages: 64-66
source_pdf: 1609.03550v3.pdf
source_sha256: d9b63faf88f4c84d
toc_source: outline
doc_brief: "MATHEMATICAL STUDY OF SCATTERING RESONANCES — 25 sections: Front matter; Introduction; Motivation from quantum mechanics"
---
Suppose that M is a manifold and X a smooth vector ﬁeld on M. The ﬂow ϕt :=
exp tX gives a group of diﬀeomorphisms ϕt : M →M and a large branch of the theory
of dynamical systems is concerned with long time properties of the evolution under ϕt.
One way to measure this evolution is by considering correlations: for f, g ∈C∞
c (M)
we deﬁne
ρf,g(t) :=
Z
M
f(ϕ−t(x))g(x)dm(x),
(4.1)
with respect to a measure on M. (Sometimes (
R
M f) × (
R
M g) is subtracted from ρf,g
in the deﬁnition; it also interesting to consider less regular f and g). What measure
one should take is of great interest and invariant measures are the most natural ones.
The particularly interesting Sinai–Ruelle–Bowen (SRB) measures (see [KH97]) have
the property that
ρf,g(t) = lim
T→∞
1
T
Z T
0
f(ϕs−t(x))g(ϕs(x))ds,
SCATTERING RESONANCES
65
x
ξ
ξ2 + V (x) = E
T ∗Rn
x
ξ
T ∗M
ξ(Xx) = 0
Figure 27. Scattering in Rn and Anosov ﬂows on a compact manifold M:
the classical Hamiltonians in phase space (now a “double phase space” in
case of Anosov ﬂow, T ∗M) are p(x, ξ) = |ξ|2 + V (x), (x, ξ) ∈T ∗Rn and
p(x, ξ) = ξ(Xx), (x, ξ) ∈T ∗M (where X generates the Anosov ﬂow). In both
cases, the energy surfaces p = E are non-compact: in scattering x →∞, in
the Anosov case, ξ →∞. Figure 28 below should be compared to [Me94,
Figure 2]: it is not surprising that Melrose’s “radial estimates” play a role in
the analysis of both cases. For ﬂows the situation is simpler since the ﬂow
is linear in the ξ variables (see (4.6)) and there is no additional inﬁnity (in
the scattering case there is also the ξ inﬁnity). When M is non-compact the
situation becomes more complicated as both inﬁnities play a role: see [DG14,
Figure 2].
for almost every x ∈M with respect to a smooth (Lebesgue) measure. This allows a
computation of ρf,g(t) using one “randomly chosen” orbit of the ﬂow.
With U(t)f := f ◦ϕ−t this is the set-up discussed in Figure 3 and we expect that
for chaotic ﬂows we have a picture shown there. That is, we expect an expansion of
correlations in terms of suitably deﬁned resonances of the dynamical systems,
ρf,g(t) ∼
X
Im λj>−γ
e−iλjtuj(f)vj(g) + Of,g(e−γt),
(4.2)
where uj, vj ∈D′(M) and λj are independent of the test functions f and g. If we know
that the number of λj’s with Im λj > −γ is ﬁnite and λ0 = 0 (with u0 = v0 = dm) is
the only real resonance then we have an exponential decay of correlations:
ρf,g(t) −
Z
M
f(x)dm(x)
Z
M
g(x)dm(x) = O(e−αt).
(4.3)
Hence we see that the questions encountered here are similar to the questions asked
in the study of scattering resonances: existence of resonance expansions §§2.5,3.3 and
of resonance free regions (gaps) §§2.4,3.2. One can also ask general questions about
the distribution of λj’s.
66
MACIEJ ZWORSKI
As signatures of a chaotic systems the dynamical resonances λj’s were introduced
by Pollicott [Po86] and Ruelle [Ru86] – see Figure 13 for an example in modeling of
physical phenomena. They can also be studied in the simpler setting of maps, that
is for systems with discrete time – see Baladi–Eckmann–Ruelle [BER89] for an early
study and Baladi [Ba00],[Ba16] for later developments.
The explicit analogy with scattering theory was emphasized by Faure–Sj¨ostrand
[FS11] following earlier works by Faure–Roy–Sj¨ostrand [FRS08] and Faure–Roy [FR06]
in the case of maps. Semiclassical methods for the study of decay of correlations were
also introduced by Tsujii [Ts12] who applied FBI transform techniques to obtain precise
bounds on the asymptotic gaps for certain ﬂows (see §4.4 below). This led to rapid
progress some of which is described below – to see the extent of this progress one can
compare the current state of aﬀairs to that in the early review by Eckmann [Ec89].
For some other recent developments see also Faure–Tsujii [FT14].
In this section we ﬁrst give a precise deﬁnition of chaotic dynamical systems and then
deﬁne Pollicott–Ruelle resonances. We concentrate to the case of M compact but give
indications what happens in the non-compact case. We then explain the connection
to dynamical zeta functions and survey results on resonance free strips and on ounting
of resonances.
