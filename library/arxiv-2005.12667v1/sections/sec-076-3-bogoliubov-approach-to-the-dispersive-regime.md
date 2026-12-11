---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-076-3-bogoliubov-approach-to-the-dispersive-regime
section_title: "Bogoliubov approach to the dispersive regime"
section_number: 3
pages: 66-67
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
We derive the results presented in Sec. III.C.2. Our
starting point is thus the transmon-resonator Hamilto-
nian Eq. (32) and our ﬁnal result the dispersive Hamilto-
nian of Eq. (50).
It is ﬁrst useful to express Eq. (32) as a sum of a linear
and a nonlinear part, ˆH = ˆHL + ˆHNL where
ˆHL = ℏωrˆa†ˆa + ℏωqˆb†ˆb + ℏg(ˆb†ˆa + ˆbˆa†),
(B22)
ˆHNL = −EC
2
ˆb†ˆb†ˆbˆb.
(B23)
The linear Hamiltonian ˆHL can be diagonalized exactly
with the Bogoliubov transformation
ˆU = exp
h
Λ(ˆa†ˆb −ˆaˆb†)
i
.
(B24)
Under this unitary transformation, the annihilation op-
erators transform as ˆU †ˆa ˆU = cos(Λ)ˆa + sin(Λ)ˆb, ˆU †ˆb ˆU =
cos(Λ)ˆb −sin(Λ)ˆa, leading to
ˆH′
L = ˆU † ˆHL ˆU = ˜ωrˆa†ˆa + ˜ωqˆb†ˆb
+

g cos(2Λ) −∆
2 sin(2Λ)

(ˆa†ˆb + ˆaˆb†),
(B25)
where
˜ωr = cos2(Λ)ωr + sin2(Λ)ωq −g sin(2Λ),
(B26)
˜ωq = cos2(Λ)ωq + sin2(Λ)ωr + g sin(2Λ).
(B27)
To cancel the last term of ˆH′
L, we take Λ = 1
2 arctan(2λ)
with λ = g/∆and ∆= ωq −ωr to obtain the diagonal
form
ˆH′
L = ℏ˜ωrˆa†ˆa + ℏ˜ωqˆb†ˆb,
(B28)
with the mode frequencies
˜ωr = 1
2

ωr + ωq −
p
∆2 + 4g2

,
(B29)
˜ωq = 1
2

ωr + ωq +
p
∆2 + 4g2

.
(B30)
The same transformation on ˆHNL gives
ˆH′
NL = ˆU † ˆHNL ˆU
= −EC
2 cos4(Λ)(ˆb†)2ˆb2 −EC
2 sin4(Λ)(ˆa†)2ˆa2
−2EC cos2(Λ) sin2(Λ)ˆa†ˆaˆb†ˆb
+ EC cos3(Λ) sin(Λ)

ˆb†ˆb ˆa†b + H.c.

+ EC cos(Λ) sin3(Λ)

ˆa†ˆa ˆaˆb† + H.c.

−EC
2 cos(Λ)2 sin(Λ)2[(ˆa†)2ˆb2 + H.c.].
(B31)
Note that, at this stage, the transformation is exact.
In the dispersive regime, we expand the mode frequencies
and ˆH′
NL in powers of λ. For the nonlinear part of the
Hamiltonian, this yields
ˆH′
NL = −EC
2 (ˆb†)2ˆb2 −λ4 EC
2 (ˆa†)2ˆa2
−2λ2ECˆa†ˆaˆb†ˆb
+ λEC(ˆb†ˆb ˆa†ˆb + H.c.)
+ λ3EC(ˆa†ˆa ˆaˆb† + H.c.)
−λ2 EC
2 [(ˆa†)2ˆb2 + H.c.] + O(λ5).
(B32)
The magnitude λ2EC of the cross-Kerr term ˆa†ˆaˆb†ˆb in
this expression does not coincide with Eq. (3.12) of Koch
et al. (2007).
To correct this situation, we apply an
additional transformation to eliminate the third line of
Eq. (B32). This term is important because it corresponds,
roughly, to an exchange interaction ˆa†ˆb + ˆb†ˆa with an
additional number operator ˆb†ˆb which distinghuishes the
diﬀerent transmon levels.
To eliminate this term, we
apply a Schrieﬀer-Wolﬀtransformation to second order
with the generator S = λ′(ˆb†ˆb ˆa†ˆb −H.c.) where λ′ =
λEC/[∆+ EC(1 −2λ2)]. Neglecting the last two lines
of Eq. (B32) and ommiting a correction of order λ2, we
arrive at Eq. (50) which agrees with Koch et al. (2007).
