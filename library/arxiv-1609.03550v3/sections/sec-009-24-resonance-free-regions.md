---
doc_id: arxiv-1609.03550v3
doc_title: "MATHEMATICAL STUDY OF SCATTERING RESONANCES"
section_id: sec-009-24-resonance-free-regions
section_title: "Resonance free regions"
section_number: 2.4
pages: 23-27
source_pdf: 1609.03550v3.pdf
source_sha256: d9b63faf88f4c84d
toc_source: outline
doc_brief: "MATHEMATICAL STUDY OF SCATTERING RESONANCES — 25 sections: Front matter; Introduction; Motivation from quantum mechanics"
---
decay rates of the corresponding resonant states – see §2.5 for a justiﬁcation of that
in the context of the wave equation. If there exists a resonance closest to the real axis
then (assuming we can justify expansions like (1.2) – see Theorems 5,12) its imaginary
part determines the principal rate of decay of waves – see the end of this section for
some comments on that. If waves are localized in frequency then imaginary parts of
24
MACIEJ ZWORSKI
resonances with real parts near that frequency should determine the decay of those
waves.
But to assure the possibility of having a principal resonance, that is a resonance
closest to the real axis, we need to know that there exists a strip without any reso-
nances. Hence it is of interest to study high frequency resonance free regions which
are typically of the form
Im λ > −F(Re λ),
Re λ > C,
F(x) =







(a)
e−αx,
α > 0
(b)
M
(c)
M log x
(d)
γxβ,
β ∈R, γ > 0
(2.45)
where M > 0 may be ﬁxed or arbitrarily large. In the setting of compactly supported
potentials we see cases of (c) and (d): ﬁxed M for bounded potentials [LP68], arbitrary
M for smooth potentials [Va73] and β = 1/a for potentials in the a–Gevrey class
[Go73]. For applications it is important that the statement about resonance free region
is quantitative which means that it comes with some resolvent bounds – see (2.46)
below and for applications §2.5.
Here we present the simplest case:
Theorem 4. Suppose that V ∈L∞(R3), supp V ⊂B(0, R0), and that RV (λ) is the
scattering resolvent of Theorem 2.
Then we can ﬁnd A > 0 such that for any χ ∈C∞
c (B(0, R1)), R1 ≥R0, there exists
C for which
∥χRV (λ)χ∥L2→Hj ≤C(1 + |λ|)j−1e2R1(Im λ)−,
j = 0, 1,
(2.46)
when Im λ > −
1
2R0 log | Re λ| + A.
Proof. Without loss of generality we can take χ which is equal to 1 on the support of
ρ used in (2.19). Then using Theorem 1, (2.14), (2.18) and (2.21) we see that
∥χRV (λ)χ∥L2→Hj = ∥χR0(λ)χ(I + V R0(λ)ρ)−1(I −V χR0(λ)χ(1 −ρ))∥L2→Hj
≤∥χR0(λ)χ∥L2→Hj(1 + ∥V ∥∞∥χR0(λ)χ∥)∥(I + V R0(λ)ρ)−1∥
≤C1(1 + |λ|)j−1e4R1(Im λ)−∥(I + V R0(λ)ρ)−1∥,
where the norms are operator norms L2 →L2 unless indicated otherwise. Assuming,
as we may that, supp ρ ⊂B(0, R0) (the only requirement on ρ ∈C∞
c (R3) is that it is
equal to 1 on the support of V ), it is suﬃcient to prove that there exist A such that
∥(I + V R0(λ)ρ)−1∥L2→L2 < 2
when
Im λ > −
1
2R0 log | Re λ| + A.
(2.47)
However, (2.10) applied with j = 0 gives
∥V R0(λ)ρ∥≤C2(1 + |λ|)−1e2R0(Im λ)−< 1
2,
SCATTERING RESONANCES
25
once A is large enough (depending on C2 which depends on ρ and V ). This completes
the proof as we can then invert I + V R0(λ)ρ as a Neumann series.
□
In the setting of obstacle scattering, (see Figure 15 for an example and [DZ, §§4.1,4.2]
for a general framework which includes this case) the study of resonance free re-
gions and of the closely related decay of waves was initiated by Lax–Phillips [LP68],
Morawetz [Mo66] and Ralston [Ra69], see also Morawetz–Ralston–Strauss [MRS77].
These early results stressed the importance of the billiard ﬂow1 and provided an impe-
tus for the study of propagation of singularities for boundary value problems by An-
dersson, Ivrii, Melrose, Lebeau, Sj¨ostrand and Taylor – see H¨ormander [H¨oIII, Chapter
24] and references given there. A direct method, alternative to Lax–Phillips theory, for
relating propagation of singularities to resonance free strips was developed by Vainberg
[Va73],[DZ, §4.6]. All the possibilities in (2.45) can occur in the case of scattering by
obstacles with smooth boundaries:
Geometry
Resonance free region
Arbitrary obstacle
(a) [Bu98]; optimal for obstacles with elliptic closed orbits
[SV96],[TZ98],[St99]
Two convex obstacles
(b) with a pseudo-lattice of resonances below the strip
[Ik83],[G´e88], hence optimal
Several convex obstacles
(b) with M determined by a topological pressure of
the chaotic system [GR89],[Ik88]; an improved gap [PS10]
Smooth non-trapping
(c) with arbitrarily large M [Me79],[Va73], using
obstacles
propagation of singularities [H¨oIII, Chapter 24];
Analytic non-trapping
(d) with β = 1
3 [BLR87],[Po85] based on propagation of
obstacles
Gevrey-3 singularities [Le84]; optimal for convex obstacles
Smooth strictly convex
(d) with β = 1
3 and γ determined by the curvature
obstacles
[HL94],[SZ95][Ji14]; Weyl asymptotics for resonances
in cubic bands ∼rn−1 [SZ99]
There has been recent progress in the study of non-smooth obstacles, and in partic-
ular in taking account of the eﬀect of diﬀraction at conic points on the distribution of
resonances – see the lecture by Wunsch [Wu16] for a survey and references.
Another rich set of recent results concerns scattering by “thin” barriers modeled
by delta function potentials (possibly energy dependent) supported on hypersurfaces
in Rn. For example, reﬁnements of the Melrose–Taylor parametrix techniques give,
1That is the ﬂow deﬁned by propagation along straight lines with reﬂection at the boundary;
trapping refers to existence of trajectories which never escape to inﬁnity.
26
MACIEJ ZWORSKI
Figure 14. An illustration of the results
of [Ga14],[Ga16a].
At the top an im-
age of a quantum corral formed from in-
dividual iron atoms taken using a scan-
ning tunneling microscope; this motivated
the quantum Sabine law of [BZH10] where
other numerical experiments can be found.
In the middle resonances computed for a
simple model of a circular quantum cor-
ral: scattering by a delta function of the
form δS1 where S1 ⊂R2 is the unit cir-
cle.
It shows resonances and the bound
on the resonance free region predicted by
the Sabine law (the dashed black line). To
understand the Sabine law, consider, u0,
a function localized in space and momen-
tum to (x0, ξ0) ∈Ω× S1 up to the scale
allowed by the uncertainty principle (a
“wave packet”). A wave started with ini-
tial data u0 propagates along the billiard
ﬂow starting from (x0, ξ0). At each inter-
section of the billiard ﬂow with the bound-
ary, the amplitude inside of Ωwill decay
by a factor, R, depending on the point
and direction of intersection. Suppose that
the billiard ﬂow from (x0, ξ0) intersects the
boundary at (xn, ξn) ∈∂Ω× S1, n > 0.
Let ln = |xn+1 −xn| be the distance be-
tween two consecutive intersections with
the boundary, as shown at the bottom ﬁg-
ure. Then the amplitude of the wave de-
cays by a factor Qn
i=1 Ri in time Pn
i=1 li
where Ri = R(xi, ξi). The energy scales
as amplitude squared and since the imag-
inary part of a resonance gives the expo-
nential decay rate of L2 norm, this leads
us to the heuristic that resonances should
occur at Im λ = log |R|2
.
(2¯l) where the
mean is deﬁned by ¯f =
1
N
PN
i=1 fi.
We
call this heuristic rule the quantum Sabine
law.
SCATTERING RESONANCES
27
in some cases, the optimal resonance free region deﬁned by F(x) = x−β, β > 0 and
a mathematical explanation of a Sabine law for quantum corrals [BZH10]. See the
works of Galkowski [Ga14],[Ga16a],[Ga15] and Smith–Galkowski [GS15] where refer-
ences to earlier literature on resonances for transmission problems can also be found,
and Figure 14 for an illustration.
Finally we make some comments on low energy bounds on resonance widths. Univer-
sal lower bounds bounds on | Im λ| for star shaped obstacles were obtained by Morawetz
[Mo66],[Mo72] for obstacle problems and by Fern´andez–Lavine [FL90] for more general
operators. In the case of star shaped obstacles the best bound is due to Ralston [Ra78]
who using Lax–Phillips theory [LP68] showed that in all odd dimensions
Im λ < −2 diam(O)−1.
Remarkably this bound is optimal for the sphere in dimensions three and ﬁve. The
obvious diﬃculty in obtaining such bounds is the lack of a variational principle due to
the non-self-adjoint nature of the problem (see §2.6).
The opposite extreme of star shaped obstacles are Helmholtz resonators shown in
Figure 15. Here a cavity is connected to the exterior through a neck of width ε. A recent
breakthrough by Duyckaerts–Grigis–Martinez [DGM15] provided precise asymptotics
(as ε →0) of the resonance width associated to the lowest mode of the cavity.
