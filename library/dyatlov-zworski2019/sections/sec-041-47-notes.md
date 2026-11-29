---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-041-47-notes
section_title: "Notes"
section_number: 4.7
pages: 308-310
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
The black box formalism was introduced in [SZ91]. The presentation in §4.2
comes from that paper with additional improvements, including (4.2.13) and
the proof of Theorem 4.7, from Sj¨ostrand [Sj02].
Theorem 4.13 comes essentially from [SZ91] but the proof follows Vodev
[Vo92] and Petkov–Zworski [PZ01] and is based on the same ideas as the
proof of Theorem 3.27. The case of global bounds in even dimensions is
proved in Vodev [Vo94a],[Vo94b] (see Intissar [In86] for an earlier con-
tribution) while semiclassical bounds valid for a large class of operators
(including some long range perturbations of −h2∆) are given in Sj¨ostrand
[Sj96a].
The scattering theoretical interpretation of spectral theory on ﬁnite vol-
ume hyperbolic quotients goes back to Selberg and was made explicit by
Fadeev–Pavlov [FP72] and Lax–Phillips [LP76].
The pseudo-Laplacian
was introduced by Colin de Verdi`ere [CdV83] and was used to show generic
absence of embedded eigenvalues for variable curvature surfaces with cusps.
The Fermi Golden rule in that setting was discovered by Phillips–Sarnak
[PS85] and led to much work – see Hillairet–Judge [HJ18] for recent progress
and references and [LZ16] for a version in which a boundary condition
changes. For an early mathematical treatment of the the Fermi Golden rule
see Simon [Si73] and for more recent developments, for instance Soﬀer–
Weinstein [SW98] and Jensen–Nenciu [JN06]. For more general pertur-
bations and continuity statements about resonances see Stefanov [St94].
4.7. NOTES
309
The derivation of the scattering matrix for the modular surfaces com-
bines the classical approach of Titchmarsh and Heath-Brown [Ti86, Notes
for Chapter II] with the black box approach.
That in essence is Colin
de Verdi`ere’s proof of the meromorphic continuation of Eisenstein series
[CdV81b].
The method of complex scaling originated in the work of Aguilar-Combes
[AC71], Balslev-Combes [BC71] and was developed by Simon [Si72],[Si73],
[Si79a], Hunziker [Hu86], Helﬀer-Sj¨ostrand [HS86], Hislop–Sigal [HS89]
(see also [HS96]) and other authors. For compactly supported black box
perturbations (and large θ) it was introduced in Sj¨ostrand–Zworski [SZ91]
while an adaptation to the case of long range black box perturbations was
provided in Sj¨ostrand [Sj96a]. In our presentation we opted for a quick
approach which beneﬁts from the precise knowledge of the resolvent of the
free Laplacian. A more systematic approach is based on the theory of diﬀer-
ential operators with analytic coeﬃcients – see [SZ91] and [Sj02]. For an
adaptation to asymptotically euclidean manifold satisfying certain (strong)
analyticity conditions at inﬁnity see Wunsch–Zworski [WZ00].
The complex scaling method has been extensively used in computational
chemistry – see Reinhardt [Re07] for a review. As the method of perfectly
matched layers it reappeared in numerical analysis – see Berenger [Be94].
Another computational technique for scattering resonances is the method
of complex absorbing potentials (CAP) – see Seideman–Miller [SM92], Riss–
Meyer [RM95] for the original presentation and Jagau at al [J∗14] for more
recent developments. The method is based on replacing P by
(4.7.1)
Pε := P −iε(1 −χ)x2,
where χ ≡1 near the black box. The potential (1 −χ)x2 in (4.7.1), or
another potentials with similar properties is a CAP. The operator Pε has
discrete spectrum and as ε →0+ the eigenvalues with arg z > −π/4 tend
to resonances uniformly on compact sets – see Zworski [Zw18]. This deﬁ-
nition using ”viscosity limits” is similar to the deﬁnition of Pollicott–Ruelle
resonances obtained by adding iε∆to the generator of an Anosov ﬂow – see
Dyatlov–Zworski [DZ15] and Drouot [Dr17]. A relation of resonances to
eigenvalues of a ﬁxed CAP (Pε for a ﬁxed ε) was investigated mathematically
by Stefanov [St05].
Theorem 4.39 is a slight generalization of a result of Klopp–Zworski
[KZ95].
It extends to the case of resonances the now classical result of
Uhlenbeck [Uh76] for eigenvalues of the Laplacian on a compact manifold.
Instead of complex scaling one could use Agmon’s theory of resonance per-
turbations [Ag98] as was done by Borthwick–Perry [BP02]. That extends
310
4. BLACK BOX SCATTERING IN Rn
applicability of the method to, for instance, scattering on asymptotically
hyperbolic manifolds – see §5.1.
The presentation of resolvent estimates for non-trapping black boxes in
§4.6 is based on Tang–Zworski [TZ00, §3] but the method is due to Va˘ınberg
[Va73],[Va89]. See these references for the case of even dimensions. For
a diﬀerent presentation see Sj¨ostrand [Sj02, §3] and for some recent ap-
plications Baskin–Wunsch [BW13], Baskin–Spence–Wunsch [BSW16] and
Galkowski [Ga17]. Another point of view on linking propagation of singular-
ities with resolvent estimates and energy decay is given by the Lax–Phillips
theory – see [LP68] and for a “black box” presentation [SZ94]. One of the
main applications is to obstacle problems where propagation of singularities
was established by Andersson, Ivrii, Melrose, Lebeau, Sj¨ostrand and Taylor
– see H¨ormander [H¨oIII, Chapter 24] and references given there. Earlier
results for star shaped obstacle but with geometric bounds on the distance
of resonances to the real axis were obtained by Morawetz [Mo61], Ralston
[Ra78], see also Morawetz–Ralston–Strauss [MRS77]. That non-trapping
condition is necessary for uniform energy decay in obstacle scattering is a
classical result of Ralston [Ra69]. For energy decay of solutions to the (con-
formal) wave equation for obstacles in hyperbolic space see Hintz–Zworski
[HZ18].
For non-trapping obstacles with analytic boundaries and for strictly
convex obstacles with smooth boundaries larger, | Im λ| ≤(Re λ)
1
3 /C −C,
resonance free regions were established by Lebeau [Le84], Popov [Po85],
Bardos–Lebeau–Rauch [BLR87], Harg´e–Lebeau [HL94] and Sj¨ostrand–
Zworski [SZ95].
Convex obstacles with smooth boundaries provide one
of the rare instances in which asymptotics for the number of resonances are
possible [SZ99]. That in particular, shows optimality of the cubic resonance
free regions. See also Jin [Ji15],[Ji14] for more general boundary conditions.
For recent advances on resonance free regions for transmission problems
see Galkowski [Ga14],[Ga16],[Ga19] and references given there.
