---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-068-76-notes
section_title: "Notes"
section_number: 7.6
pages: 475-476
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
475
Using this bound and the bound (7.2.13) (valid on Γ2 because of (7.5.29))
we estimate V2 as follows. Let χ0 ∈C∞
c
be equal to 1 on supp χ. Then for
for f ∈HL,
∥V2(t)f∥L2 ≤Ct−εL
Z γ(c(t))
−γ(c(t))
∥χ1R(c(t) + iy)χ1∥L2→L2e−ytdy∥χf∥HL
≤C′t−εL
Z t−εQ
0
tεMe−tydy + C′t−εL
Z c
t−εQ e−ty+Atεn log tdy
≤C′t−ε(L+M−Q) + C′′t−εL,
if ε <
1
n+1.
This (7.5.27) for j = 2 with K0 = Q −M.
□
7.6. NOTES
Theorem 7.1 was proved by Bony, Burq and Ramond [BBR10]. The com-
ment that C is independent of δ was made by Jean-Fran¸cois Bony. For more
connections between resolvent estimates and local smoothing for Schr¨odinger
propagators see [Bu04],[Da09], and references given there.
The local upper bounds on the number resonances were ﬁrst established
by Sj¨ostrand [Sj90]. That paper also introduced geometric bounds in which
the number of resonances was estimated using the dimension of the trapped
set (6.1.3) and that started develompment of fractal Weyl laws. For more
recent developments and references see [SZ07a], Datchev–Dyatlov [DD13],
Nonnenmacher–Sj¨ostrand–Zworski [NSZ14], and also Naud [Na14], [Na15]
and Dyatlov [Dy19]. The only fractal lower bound was obtained in the set-
ting of quantum maps by Nonnenmacher–Zworski [NZ07], see also [No11]
and [NSZ11].
For a physics perspective on counting resonances see Lin [Li02], Lu–
Sridhar–Zworski [LSZ03], Potzuweit et al [P∗12], K¨orber et al [KMBK13]
and references given there. A somewhat distant oﬀshoot of these develop-
ments was the study of fractal Weyl laws for networks – see the survey
[EFS15] by Ermann, Frahm and Shepelyansky.
The observation that bounds on the number of resonances imply the
bound on the resolvent was made in [Zw90]. It was used by Stefanov–Vodev
[SV96] to show that a sequence of quasimodes with energies converging to
inﬁnity implies existence of resonances converging fast to the real axis. The
argument is related classical works on the completeness of sets of eigenfunc-
tions going back to Carleman [Ca36]. A quantitative generalization was
given by Tang–Zworski [TZ98] and that was reﬁned further by Stefanov
[St99] – Theorem 7.6 comes from [TZ98] and Stefanov’s more precise ver-
sion is presented in Exercise 7.1. For exponentially decaying potentials (in
