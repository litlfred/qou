---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-031-313-notes
section_title: "Notes"
section_number: 3.13
pages: 217-220
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
217
On the other hand, (3.11.35) shows that the left hand side is equal to −K′ −
m0, m0 := mR(0) + 1
2 emR(0) ≥1
2mR(0) ≥0, and hence,
0 ≥−1
2K′ −m0 = 1
2J1 + J2 ≥0,
which means that both sides vanish. Since we showed that some resonances
exist this gives a contradiction.
□
3.13. NOTES
This chapter presented odd dimensional potential scattering from the per-
spective of the study of resonances. For a direct treatment of obstacle scat-
tering in dimension three see Taylor [TaII, Chapter 9].
Results in §3.1 are classical. The proof of Theorem 3.1 comes from Vodev
[Vo92]. The contour deformation argument in §3.1.4 is a baby version of
homological conditions for the existence of lacunas for hyperbolic equations
due to Petrovsky – see Atiyah–Bott–G˚arding [ABG70] for a detailed pre-
sentation. We learned this many years ago from Johannes Sj¨ostrand – see
[Sj02, §2.1]. Exercise 3.3 was suggested by Gilles Carron.
The discussion of the resonance of zero in §3.3 can be used as an in-
troduction, in the spirit of PDE, to the now classical work of Jensen–Kato
[JK79] (where (3.3.21) is described using the operator given in (3.3.23)).
For further discussion of the threshold behaviour for non-compactly sup-
ported potentials see Jensen–Nenciu [JN01], Rodnianski–Tao [RT15] and
references given there. The survey by Schlag [Sc07] can be consulted for
the role of threshold resonances for non-linear equations, and [HZ09, Fig-
ure 6] for an example of a linearly counterintuitive phenomenon involving a
resonance at zero.
The proof of Theorem 3.27 is based on ideas of Melrose who proved the
bound
X
{mR(λ) : |λ| ≤r} ≤CV rn+1 .
The optimal bound (3.4.7) was proved in [Zw89b]. Our presentation uses
a substantial simpliﬁcation of the argument due to Vodev [Vo92] – see
Chapter 4 for further applications of these methods.
For the early history of Rellich’s uniqueness theorem, Sommerfeld radi-
ation patterns and of outgoing solution see Wilcox [Wi56]. Our deﬁnition
that u = R0(λ)g for g ∈E′(Rn) is equivalent to the more classical deﬁnition
which in dimension three states that for R0 suﬃciently large and |x| > R0,
(3.13.1)
u(x) = 1
4π
Z
∂B(0,R0)

u(y)∂r
 
eiλ|x−y|
|x −y|
!
−eiλ|x−y|
|x −y| ∂ru(y)

dS(y),
218
3. NOTES
see Exercise 3.6.
The class of examples in Theorem 3.29 was constructed by Christiansen
[Ch06].
The interpretation of the (absolute) scattering matrix as mapping the the
incoming “boundary data” to incoming “boundary data” was emphasized
by Melrose in many geometric settings [Me95]. Here the boundary refers to
the boundary at inﬁnity. The more traditional interpretation in which the
scattering matrix provides a mapping between distorted plane waves (see
Theorem 3.47) is given in (3.8.12). In time dependent scattering theory the
scattering operator, S, is deﬁned using wave operators:
W±u :=
lim
t→±∞eitPV e−itP0u,
u ∈L2(Rn),
S := W ∗
+W−.
The scattering operator S commutes with P0 = −∆(as formally follows
from the deﬁnitions of W± which intertwine PV and P0) and hence we can
decompose it using the spectral decomposition of −∆:
S =
Z ∞
0
S(λ)dE0
λ,
f(−∆) =
Z ∞
0
f(λ2)dE0
λ,
and our scattering matrix S(λ) is produced. Reed–Simon [RS79], H¨ormander
[H¨oII, §14.4], Newton [N02], Yafaev [Ya92], [Ya09], Melrose–Uhlmann
[MU] and Taylor [TaII, Chapter 8] can be consulted for diﬀerent mathe-
matical perspectives on the subject. Analytic properties of the scattering
matrix were discussed early on by Jensen [Je80b].
A diﬀerent point of view, rooted in the wave equation and three dimen-
sional obstacle scattering rather than quantum mechanics, was proposed by
Lax–Phillips [LP68].
The key object in their theory is the Lax–Phillips
semigroup, Z(t), obtained by truncating the wave group U(t) by the or-
thogonal projection, π, onto the interaction space which is the orthogonal
complement of spaces of incoming and outgoing data: Z(t) = πU(t)π. This
provides a beautiful dynamical deﬁnition of resonances as eigenvalues of B,
the generator of Z(t) = e−itB.
This point of view played a crucial role
in the understanding of the relation between the distribution of resonances
and trapping (see §4.6), the developments of trace formulas (see later in
this section) and automorphic scattering (see Examples 2 and 3 in §4.4.3).
For a brief, self-contained presentation of generalized Lax-Phillips theory see
Sj¨ostrand–Zworski [SZ94, §2]. Various subtle issues such as multiplicities
and domains of operators were also clariﬁed there.
3.13. NOTES
219
Since this book is devoted to the study of scattering resonance we focus
on the stationary, energy dependent scattering matrix.
The general for-
mula (3.7.18) giving S(λ) in terms of the resolvent is valid for general com-
pactly supported perturbations (see Theorem 4.26) and comes from Petkov–
Zworski [PZ01].
The trace identity in Theorem 3.46 was proved by Buslaev in [Bu62].
Theorem 3.67 and further references can be found in [Gu84]. The Birman–
Kre˘ın formula goes back to the classical paper [BK62] and is related to the
more general study of spectral shift functions. For that connection and for
references see Yafaev [Ya92, Chapter 8] and [Ya09, Chapter 9].
Trace formulas relating the wave group to the resonances were estab-
lished by Lax–Phillips [LP78] and Bardos–Guillot–Ralston [BGR82] (in
the closely related obstacle case) but for t > 2R, where supp V ⊂B(0, R).
The case of t > 0 was proved by Melrose [Me82] and generalized by
Sj¨ostrand–Zworski [SZ94]. A diﬀerent proof with a more precise statement
at t = 0 was given in [Zw97] (see also [GZ97]) and our exposition provides
a more detailed account of the argument there. The idea for obtaining the
correct power of t in (3.10.2) based on Lemma 3.56 was suggested by Jeﬀ
Galkowski. For a trace formula in even dimensions see Christiansen [Ch17b]
and Zworski [Zw98].
Lemma 3.55 reverse engineers [Me88, §4]. The terms in the deﬁnition
(3.10.12) there can be recognized as the Breit–Wigner Lorentzians (1.1.3),
see also Theorem 2.20 and Figure 2.6. Further analysis leads to a justiﬁ-
cation of the Breit–Wigner formulas in the presence of many resonances –
see [PZ99],[PZ01]. For the Breit-Wigner approximation in the semiclassical
limit and for isolated resonances see G´erard–Martinez–Robert [GMR89].
Theorem 3.67 is due to Colin de Verdi`ere [CdV81a] when n = 3 and
Guillop´e [Gu84] for other dimensions, see also Buslaev [Bu75] and Chris-
tiansen [Ch98] and references given there. Analysis of heat trace asymp-
totics follows Hitrik–Polterovich [HP03] where more general potentials were
considered – see that paper for references and also [SZ16] for a more direct
approach to heat trace expansions.
That a smooth compactly supported potential (or any superexponen-
tially decaying potential) in any odd dimension has inﬁnitely many reso-
nances was proved by S´a Barreto–Zworski [SZ96] but the method there was
less direct.
There have been many improvement since.
Christiansen and Hislop
[CH05] proved that for a generic L∞
com(Rn, R) (or C∞
c (Rn, R)) potential
the exponent n in the polynomial bound (3.4.7) is optimal.
That relied
on the existence of a lower bound given by (3.4.16) and on results from the
