---
doc_id: arxiv-1604.08082v5
doc_title: "The QCD Running Coupling"
section_id: sec-042-45-lattice-gauge-theory
section_title: "Lattice gauge theory"
section_number: 4.5
pages: 94-96
source_pdf: 1604.08082v5.pdf
source_sha256: d14351349b433fa3
toc_source: outline
doc_brief: "The QCD Running Coupling — 122 sections: Front matter; Preamble; Phenomenological overview: QCD and"
---
Lattice gauge theory
Lattice calculations provide another important method for studying the behavior of
the QCD coupling αs in the IR regime. These studies connect with the SDE framework.
Both approaches have greatly beneﬁted from their complementarity. The basics of lattice
QCD have been given in Section 3.9.4. Here, we will ﬁrst describe the steps for typical
lattice calculations of αs(Q2) in the IR. We will then discuss the results obtained by
several groups which use the numerical lattice approach to compute the QCD coupling
αs in the nonperturbative infrared domain.
One method for obtaining αs(Q2) in the IR is to compute the static potential,
as discussed in Sections 3.9.4 and 4.3. Another approach is to compute the coupling
from vertices. In this case, just as for the SDE formalism, it amounts to determining
correlation functions. Those were ﬁrst calculated on the lattice by Mandula and Ogilvie
[293]. In the following, we overview representative lattice methods to obtain αs (valid
in the IR as well as the UV domains). The examples are restricted to the pure gauge
sector.
An example of the lattice determination of αgh
s
As discussed in Section 4.4, αs(Q2) can be deﬁned from the ghost–gluon vertex, see
Eq. (4.25). To compute the ghost and gluon propagator dressing functions, discretized
ghost and gluon ﬁelds need to be deﬁned. The discretized gluon ﬁeld Ac−
→
µ (x), where c is
the color index and −→µ a link direction, may be deﬁned as the diﬀerence between a link
94
and its adjoint:
Ac−
→
µ (x) ≡1
2i

U−
→
µ (x) −U †
−
→
µ (x)

−→
a→0 2a
p
παbare
s
Ac
µ(x).
(4.45)
The continuum limit a →0 corresponds to the physical gluon ﬁeld Ac
µ. The discretiza-
tion of space-time induces a ﬁnite diﬀerence Ac−
→
µ (x) −2a
p
παbare
s
Ac
µ(x). This creates
unphysical tadpole contributions proportional to αbare
s
or to a3. Those can be elimi-
nated by a redeﬁnition of the link variable or of the action, see Refs. [112] or [238].
Other deﬁnitions of Ac−
→
µ (x) have been used, and are equivalent –up to a multiplicative
renormalization factor [321]. The gluon propagator from Eq. (3.53) is
Dbc
µν(x −y) =
Z
DxAb
µ(x)Ac
ν(y)e−iS ≡

Ab
µ(x)Ac
ν(y)

.
(4.46)
It gives on the lattice
Dbc
−
→
µ −
→
ν (x −y) =

Ab−
→
µ (x) Ac−
→
ν (y)

.
(4.47)
Then, Dbc
−
→
µ −
→
ν (x −y) can be transformed to momentum space via a Fourier transform.
This yields the gluon propagator dressing function Z(Q2) ≡δbcδµνDbc
µν(Q2)Q2. The lat-
tice ghost propagator is obtained, by deﬁnition, from the inverse of the Fadeev–Popov
operator (−∂+ A)A; after discretization and evaluation on the lattice, it is Fourier-
transformed to momentum space. The resulting ghost propagator dressing function is
G = δbcQ2DG
bc (Q2). The coupling αgh
s (Q2) is then extracted from Eq. (4.25) after ap-
plying the ghost and gluon propagator renormalization factors, eZ3 and Z3, respectively;
see Section 3.5. The validity of the calculations can be veriﬁed by comparing the UV
running of αgh
s (Q2) with the pQCD expectation.
The above procedure was applied by two diﬀerent groups in [238] using diﬀerent
lattice simulations in the pure gauge sector. The results yield a SU(2) running coupling
which matches the pQCD running at Q2 ≳4 GeV2 and freezes at αgh,SU(2)
s
(0) = 5 ± 1.
It is close to the SDE SU(2) result found in [253]: αgh,SU(2)
s
(0) = 5.24. This result is
extended to SU(3)-color QCD by scaling it by 2/3: it becomes αgh
s (0) = 3.3 ± 0.7. Since
αgh
s (µ2) has been determined in [238] by matching the lattice result to the 2-loop pQCD
expectation, the prediction is scheme-independent, but it is dependent on the order of
truncation order of the perturbative β series; it yields Λ2−loop = 1.1 GeV in the UV.
95
An example of the determination of α3g
s
Another approach, ﬁrst proposed in Ref. [322], is to measure the coupling by calcu-
lating the 3- and 2-point gluon correlation functions,
G3,µ1µ2µ3(p1, p2, p3) ≡⟨Aµ1(p1)Aµ2(p2)Aµ3(p3)⟩
and D(p) = Z(p2)/p2, respectively. The calculations are typically carried out in the
Landau gauge and MOM RS. The 3-gluon vertex G3 can be expressed in term of three
gluon propagators D and a 3-point vertex function Γ3 which is naturally identiﬁed with
the coupling:
G3,µ1µ2µ3(p1, p2, p3) = Γ3,ν1ν2ν3(p1, p2, p3)Dµ1ν1(p1)Dµ2ν2(p2)Dµ3ν3(p3).
(4.48)
The vertex function is then extracted as:
Γ3,ν1ν2ν3(p1, p2, p3) = G3,µ1µ2µ3(p1, p2, p3)
3
Y
n=1
D−1µn
νn
(pn).
(4.49)
The coupling is normally deﬁned at the symmetric Euclidean point, αs(Q2) ≡Γ3(p1, p2, p3)
for p2
1 = p2
2 = p2
3 = Q2 and p1 + p2 + p3 = 0. Such conditions correspond to the MOM
scheme. In contrast, the minimal MOM scheme ^
MOM is preferred on the lattice, corre-
sponding to the condition p1 = p2 + p3 = 0.
4.5.1
