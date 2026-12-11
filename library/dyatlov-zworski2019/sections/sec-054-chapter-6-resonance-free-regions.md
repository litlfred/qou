---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-054-chapter-6-resonance-free-regions
section_title: "Chapter 6. Resonance free regions"
section_number: null
pages: 379-381
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
REGIONS
6.1 Geometry of trapping
6.2 Resonances in strips
6.3 Normally hyperbolic trapping
6.4 Logarithmic resonance free regions
6.5 Lower bounds on resonance widths
6.6 Notes
6.7 Exercises
In this section, we study existence of resonance free regions at high
energies or in the semiclassical limit.
We have already seen logarithmic
resonance free regions in potential scattering in Theorems 2.10, 3.10, 4.41.
Theorem 4.43 provided such resonance free region for black box perturba-
tions under an abstract non-trapping assumption given in Deﬁnition 4.42.
A semiclassical version of these results will be discussed in §6.4.
In this chapter we will discuss resonance free regions including resonance
free strips in some trapping situations.
A basic setting is given by the semiclassical Schr¨odinger operator on Rn:
(6.0.1)
P = P(h) = −h2∆+ V (x),
V ∈C∞
c (Rn; R).
For technical simplicity, and to be able to refer to §4.5, we present the case
of n odd but that restriction is irrelevant for the results of this chapter –
see §6.6 for references. Here h > 0 is a constant called the semiclassical
parameter. We consider the semiclassical r´egime, using the operator P −z
379
380
6. RESONANCE FREE REGIONS
where
z ∈[α, β] + i[−ν(h), ∞),
0 < α ≤β,
ν(h) ∈(0, 1),
h →0.
In terms of the λ-plane picture (see §2.1) this means that we consider P −λ2
with
λ ∈[a, b] + i[−µ(h), ∞),
0 < a < b,
µ(h) ∈(0, 1),
h →0.
(Here the behaviour in 0 ≤−Im z ≪1, 0 ≤−Im λ ≪1 is important.)
For the application to the wave equation we also need estimates on R(λ) for
λ ∈[−b, −a] + i[−µ(h), ∞) but these follow from (4.2.19).
The meromorphic continuation of the scattering/outgoing resolvent
(6.0.2)
R(z, h) = (P −z)−1 :
(
L2 →H2,
z ∈[α, β] + i(0, ∞];
L2
loc →H2
comp,
z ∈[α, β] + i[−ν(h), 0]
follows by rescaling from Theorem 3.8. The set of resonances of P = P(h)
is denoted by
Res(P) = Res(P(h)).
We say that P has a resonance free region of size ν(h) in the energy range
[α, β], if there exist N, h0 > 0 such that for all h ∈(0, h0), χ ∈C∞
0 (Rn) the
following cutoﬀresolvent estimate holds:
(6.0.3)
∥χR(z, h)χ∥L2→L2 ≤Cχh−N,
z ∈[α, β] + i[−ν(h), ∞).
In particular, this implies that there are no resonances in [α, β]+i[−ν(h), ∞),
for h < h0. The estimate (6.0.3) implies decay of solutions to the wave
equation at high frequency, with the rate depending on ν(h) – see the table
below.
The classical objects associated to the operator P are its semiclassical
principal symbol
p(x, ξ) = |ξ|2 + V (x),
(x, ξ) ∈R2n = T ∗Rn,
and its Hamiltonian ﬂow
(6.0.4)
exp(tHp) : T ∗Rn →T ∗Rn,
Hp :=
n
X
j=1
∂ξjp ∂xj −∂xjp ∂ξj.
The size, ν(h), of the resonance free region depends on the structure of the
trapped set K[α,β], consisting of trajectories of exp(tHp) in the energy slab
p−1([α, β]) which do not escape to inﬁnity in either direction – see §6.1.
In case when trapping is present, we treat the interaction region in a
way which is decoupled from the analysis at inﬁnity. To illustrate this, and
to broaden the class of examples to which the results of this chapter apply,
we consider the following two settings, the ﬁrst of which generalizes (6.0.1):
