---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-051-58-notes
section_title: "Notes"
section_number: 5.8
pages: 370-372
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
5. NOTES
Since the hyperbolic space has no trapped trajectories, arguing similarly
to Theorem 6.13 we see that ( e
X, ˜g) has a resonance free strip of size ν for
any ν > 0 (and N := 0 in (5.7.25)).
2. For the spacetime (5.7.7) corresponding to the hyperbolic cylinder, we
compute
−□˜g = −(1 −r2)∂2
r + 2r∂t∂r + ∂2
t −∂2
θ + ∂t + 2r∂r,
eP(λ) = −(1 −r2)∂2
r + 2(1 −iλ)r∂r −λ2 −iλ −∂2
θ.
In terms of the operator Pψ(λ) computed in (5.3.21) we have
eP(λ) = Pψ(λ) −1
4.
The hyperbolic cylinder has normally hyperbolic trapping (see Example 2
on page 403). Arguing similarly to Theorem 6.16 (see also (6.3.28)) we see
that ( e
X, ˜g) has a resonance free strip of size ν for any ν ∈(0, 1
2) (and N := 1
in (5.7.25)).
5.8. NOTES
The meromorphic continuation of the resolvent (5.0.3) in the case when
M = Γ\H2 is non-compact and has ﬁnite volume was proved by Selberg
[Se53]. That case is an example of black box scattering (with n = 1) and
was presented in Example 1, §4.1, Example 3, §4.2 and Example 3, §4.4. It
is related to many great themes in mathematics, in particular the Selberg
trace formula. (See [GZ99] for a presentation in the spirit of this book.)
The fundamental example for this chapter is given by quotients M =
Γ\H2 of inﬁnite volume which are geometrically ﬁnite and have no cusps.
Such M are called convex co-compact and the study of the resolvent in
this case was initiated by Patterson [Pa75]. Celebrated results of Patterson
[Pa76] and Sullivan [Su79] on the abscissa of convergence of Poincar´e series
and the dimension of the limit set for such Γ\H2 have the following scat-
tering theoretical interpretation: they imply existence of a resonance free
strip under a “pressure condition” stating that the trapped set (see §6.1) is
suﬃciently “thin”. In obstacle scattering this pressure condition appeared
independently in physics in Gaspard–Rice [GR89] and in mathematics in
Ikawa [Ik88] – see §6.6 for a description of recent advances. The book of
Borthwick [Bo16] provides a comprehensive introduction to scattering and
spectral theories on Γ\H2. See also Bourgain–Gamburd–Sarnak [BGS11],
Jakobson–Naud [JN10],[JN12],[JN14] and Oh–Winter [OW16] for related
results with arithmetic connections.
5.8. NOTES
371
For general asymptotically hyperbolic manifolds (and in particular for
any convex co-compact Γ\Hn) the meromorphic continuation of the resol-
vent (5.0.3) was established by Mazzeo–Melrose [MM87]. Earlier contribu-
tions were made by Agmon [Ag86], Fay [Fa77], Lax–Phillips [LP82], Man-
douvalos [Ma88] and Perry [Pe89]. Guillop´e–Zworski [GZ95b] provided
meromorphic continuation for manifolds with constant curvature in a neigh-
bourhood of inﬁnity and their method was extended to the case of more
general constant curvature inﬁnities (mixed rank cusps) by Guillarmou–
Mazzeo [GM12] (see Froese–Hislop–Perry [FHP91] for an earlier version
of the result obtained by Mourre theory methods).
Guillarmou [Gu05] showed that the evenness condition in Deﬁnition 5.5
was needed for a global meromorphic continuation and clariﬁed the construc-
tion given in [MM87].
Roughly speaking, the Mazzeo–Melrose method is based on constructing
a pseudo-diﬀerential calculus which allows solving

−∆g −λ2 −(n −1)2
4

eR(λ) = I + K(λ),
eR(λ) : yN
1 L2(M) →y−N
1
L2(M),
N > −Im λ + n −1
2
,
where K(λ) is compact as in operator yN
1 L2(M) →yN
1 L2(M). That shows
meromorphic continuation of (5.0.3) as an operator yN
1 L2(M) →y−N
1
L2(M).
That is, in spirit, similar to the method used in §§3.2 and 4.2 where the re-
solvent was continued as an operator L2
comp(Rn) →L2
loc(Rn). This approach
does not provide a family of Fredholm operators and hence does not allow
for the use of geometric methods to study the distribution of resonances.
However, the detailed description of the resolvent in [MM87] and [Gu05]
remains essential in the study of the scattering matrix on asymptotically
hyperbolic manifods – see Graham–Zworski [GrZw] and references given
there. That paper related the scattering matrix to conformal structure at
inﬁnity and the work of Feﬀerman–Graham [FG] which in turn is one of the
mathematical foundations of the AdS/CFT correspondence in physics.
Vasy’s method which is used in this chapter is dramatically diﬀerent from
earlier approaches and is related to the study of stationary wave equations
for Kerr–de Sitter black holes – see [Va13] and §5.7. One of the ﬁrst appli-
cations was Datchev–Dyatlov [DD13] who provided fractal upper bounds
on the number of resonances for (even) asymptotically hyperbolic mani-
folds and in particular for convex co-compact quotients of Hn. Previously
only the case of convex co-compact Schottky quotients was known Guillop´e–
Lin–Zworski [GLZ04] and that was established using transfer operators and
zeta function methods. In the context of black holes Vasy’s construction has
been used to obtain a quantitative version of Hawking radiation by Drouot
