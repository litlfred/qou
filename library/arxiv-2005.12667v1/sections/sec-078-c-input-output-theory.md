---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-078-c-input-output-theory
section_title: "C Input-output theory"
section_number: null
pages: 67-69
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
Following closely Yurke (2004) and Yurke and Denker
(1984), we derive the input-output equations of Sec. IV.B.
As illustrated in Fig. 11, we consider an LC oscillator
located at x = 0 and which is capacitively coupled to
a semi-inﬁnite transmission line extending from x = 0
to ∞. In analogy with Eq. (7), the Hamiltonian for the
transmission line is
ˆHtml =
Z ∞
−∞
dx θ(x)
 ˆQtml(x)2
2c
+
h
∂x ˆΦtml(x)
i2
2l

, (C1)
where c and l are, respectively, the capacitance and induc-
tance per unit length, and θ(x) the Heaviside step func-
tion. The ﬂux and charge operators satisfy the canonical
commutation relation [ˆΦtml(x), ˆQtml(x′)] = iℏδ(x −x′).
On the other hand, the Hamiltonian of the LC oscillator
of frequency ωr = 1/√LrCr is ˆHS = ˆQ2
r/(2Cr)+ ˆΦ2
r/(2Lr)
and the interaction Hamiltonian takes the form
ˆHint =
Z ∞
−∞
dx δ(x) Cκ
cCr
ˆQr ˆQtml(x),
(C2)
where Cκ is the coupling capacitance between the oscilla-
tor and the line. In deriving Eq. (C2), we have neglected
renormalizations of c and Cr due to Cκ (c.f Appendix A).
The total Hamiltonian is thus ˆH = ˆHS + ˆHtml + ˆHint =
R ∞
−∞dx H, where we have introduced the Hamiltonian
density H in the obvious way.
Using these results, Hamilton’s equations for the ﬁeld
in the transmission line take the form
˙ˆΦtml(x) = θ(x)
ˆQtml(x)
c
+ δ(x) Cκ
Crc
ˆQr,
(C3)
˙ˆQtml(x) = ∂x
"
θ(x)∂x ˆΦtml(x)
l
#
.
(C4)
These two equations can be combined into a wave equation
for ˆΦtml which, for x > 0, reads
¨ˆΦtml(x) = v2∂2
x ˆΦtml(x),
(C5)
and where v = 1/
√
lc is the speed of light in the line. At
the location x = 0 of the oscillator, we instead ﬁnd
¨ˆΦtml(x) = θ(x)v2 h
δ(x)∂x ˆΦtml(x) + ∂2
x ˆΦtml(x)
i
+ δ(x) Cκ
Crc
˙ˆQr,
(C6)
where we have used ∂xθ(x) = δ(x). We integrate the last
equation over −ε < x < ε and subsequently take ε →0
to ﬁnd the boundary condition
v2∂x ˆΦtml(x = 0) = −Cκ
Crc
˙ˆQr.
(C7)
From Eq. (C5), we ﬁnd that the general solution
for the ﬂux and charge ﬁelds, deﬁned as ˆQtml(x, t) =
c∂t ˆΦtml(x, t), can be written for x > 0 as ˆΦtml(x, t) =
ˆΦL(x, t) + ˆΦR(x, t) and ˆQtml(x, t) = ˆQL(x, t) + ˆQR(x, t),
with the subscript L/R denoting left- and right-moving
ﬁelds
ˆΦL/R(x, t) =
Z ∞
0
dω
r
ℏ
4πωcv e±iωx/v+iωtˆb†
L/Rω
+ H.c.,
(C8a)
ˆQL/R(x, t) = i
Z ∞
0
dω
r
ℏωc
4πv e±iωx/v+iωtˆb†
L/Rω
−H.c.
(C8b)
In this expression, we introduced the operators ˆbνω satis-
fying [ˆbνω,ˆbµω′] = δνµδ(ω −ω′) for ν =L, R.
Because of the boundary condition at x = 0, the left-
and right-moving ﬁelds are not independent. To see this,
we ﬁrst note that, following from the form of ˆΦtml(x, t),
Ztml
∂x ˆΦtml(x, t)
l
= ˙ˆΦL(x, t) −˙ˆΦR(x, t),
(C9)
with Ztml =
p
l/c the characteristic impedance of the
transmission line. Noting that ˆI(x) = ∂x ˆΦtml(x) is the
current and deﬁning voltages ˆVL/R(x) = ˙ˆΦL/R(x), we can
recognize Eq. (C9) as Ohm’s law. Using Eq. (C7), we
ﬁnally arrive at the boundary condition of Eq. (71) at
x = 0
ˆVout(t) −ˆVin(t) = Ztml
Cκ
Cr
˙ˆQr,
(C10)
where
we
have
introduced
the
standard
notation
ˆVin/out(t) = ˆVL/R(x = 0, t).
Using the mode expansion of the ﬁelds in Eq. (C8)
together with Eq. (4) for the LC oscillator charge operator
in terms of the ladder operator ˆa, Eq. (C10) can be
expressed as
Z ∞
0
dω
r
ω
4πcv e−i(ω−ωr)t 
ˆbRω −ˆbLω

= −iωrZtml
Cκ
Cr
r
ωrCr
2
ˆa,
(C11)
where we have neglected terms rotating at ω + ωr. After
some re-arrangements this can be written in the form of
the standard input-output boundary condition (Collett
and Gardiner, 1984; Gardiner and Collett, 1985)
ˆbout(t) −ˆbin(t) = √κˆa(t),
(C12)
with input and output ﬁelds deﬁned as
ˆbin(t) =
−i
√
2π
Z ∞
−∞
dω ˆbLωe−i(ω−ωr)t,
(C13a)
ˆbout(t) =
−i
√
2π
Z ∞
−∞
dω ˆbRωe−i(ω−ωr)t.
(C13b)
and the photon loss rate κ is given by
κ = ZtmlC2
κω2
r
Cr
.
(C14)
There are two further approximations which are made
when going from Eq. (C11) to Eq. (C12): We have ex-
tended the range of integration over frequency from [0, ∞)
to (−∞, ∞), and we have replaced the factor √ω by √ωr
inside the integrand.
Both approximations are made
based on the assumptions that only terms with ω ≃ωr
contribute signiﬁcantly to the integral in Eq. (C11).
Moreover, we rewrite Eq. (C9) as
∂x ˆΦtml(x, t) = Ztml
h
ˆQL(x, t) −ˆQR(x, t)
i
= Ztml
h
2 ˆQL(x, t) −ˆQtml(x, t)
i
,
(C15)
where in the last equality we have used ˆQtml(x, t) =
ˆQL(x, t) + ˆQR(x, t). At x = 0, this gives
ˆQtml(x = 0, t) = 2 ˆQL(x = 0, t) + 1
v
Cκ
Cr
ˆQr(t).
(C16)
Using this result in the Heisenberg representation equa-
tions of motion for the LC oscillator,
˙ˆΦr = i
ℏ[ ˆH, ˆΦr] =
ˆQr
Cr
+ Cκ
Crc
ˆQtml(x = 0),
(C17)
˙ˆQr = i
ℏ[ ˆH, ˆQr] = −
ˆΦr
Lr
,
(C18)
we arrive at a single equation of motion for the oscillator
charge
¨ˆQr = −ω2
r

ˆQr + Cκ
c
1
v
Cκ
Cr
ˆQr + 2 ˆQin

.
(C19)
Again writing ˆQr in terms of bosonic creation and an-
nihilation operators, it is possible to express Eq. (C19)
in the form of the familiar Langevin equation Eq. (75)
for the mode operator ˆa(t). This standard expression is
obtained after neglecting fast rotating terms and making
the following “slowly varying envelope” approximations
(Yurke, 2004)
d2
dt2 ˆae−iωrt ≃−ω2
rˆae−iωrt −2iωr ˙ˆae−iωrt,
(C20a)
d
dtˆae−iωrt ≃−iωrˆae−iωrt,
(C20b)
d
dt
ˆb−ωe−iωt ≃−iωrˆb−ωe−iωt.
(C20c)
Equation (75) can be viewed as a Heisenberg picture
analog to the Markovian master equation Eq. (68).
