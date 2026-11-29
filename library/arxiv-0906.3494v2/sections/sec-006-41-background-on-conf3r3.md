---
doc_id: arxiv-0906.3494v2
doc_title: "THE THIRD ORDER HELICITY OF MAGNETIC FIELDS VIA LINK MAPS II"
section_id: sec-006-41-background-on-conf3r3
section_title: "Background on Conf3(R3)."
section_number: 4.1
pages: 10-11
source_pdf: 0906.3494v2.pdf
source_sha256: 293479db6f86a30f
toc_source: outline
doc_brief: "THE THIRD ORDER HELICITY OF MAGNETIC FIELDS VIA LINK MAPS II — In this sequel we extend the derivation of the third order helicity to magnetic ﬁelds supported on unlinked domains in 3-space."
---
and deﬁne
q1 = 0,
q2 = 4 e,
q3 = 8 e,
Qi = {q1, . . . , qi},
Q0 = Ø .
The following spherical cycles on Conf3(R3) are of fundamental importance
Ai,j : S2 −→Conf3(R3),
1 ≤j < i ≤3,
A2,1 : ξ −→(q1, ξ, q3),
A3,2 : ξ −→(q1, q2, q2 + ξ),
A3,1 : ξ −→(q1, q2, ξ).
(4.1)
We denote their respective homotopy classes in π2(Conf(R3)) by αi,j. Consider projections
Πi :Conf3(R3) −→Conf2(R3),
Πi(x1, x2, x3) = (. . . , bxi, . . .),
i = 1, 2, 3,
(4.2)
deﬁned by skipping the i-th coordinate factor. Because Conf2(R3) is diﬀeomorphic to R3 ×
R3 −{0}

, via (x1, x2) 7→(x1, x2 −x1), it has a homotopy type of S2. Directly from the
deﬁnition it follows that Πk ◦Ai,j are degree one maps when i, j̸ = k or null homotopic
THE THIRD ORDER HELICITY OF MAGNETIC FIELDS VIA LINK MAPS II.
11
whenever i = k or j = k. Results of [13, 11] tell us that every Πi is a ﬁbration which admits
a section. In particular, choosing i = 3 we obtain the ﬁbration diagram
(4.3)
Conf3(R3)
←−−−Conf1(R3 −Q2) = R3 −Q2 ∼= S3,1 ∨S3,2
yΠ3
Conf2(R3) ∼= S2,1
where by Si,j we denote the images: Ai,j(S2) ⊂Conf3(R3). Obviously, we may choose to
ﬁber over each Si,j separately. As an immediate consequence, we obtain [42, p. 189]
(4.4)
πk(Conf3(R3)) ∼= πk(S2,1) ⊕πk(S3,1 ∨S3,2).
In particular for k = 2, we conclude that αi,j generate π2(Conf3(R3)) ∼= Z ⊕Z ⊕Z. Next, we
describe a structure of the deRham cohomology ring of the conﬁguration space Conf3(R3),
[11].
Every ωi,j represents an integral cohomology class ψi,j := [ωi,j] and is dual to the
cycle [Ai,j] deﬁned in (4.1). The cohomology ring H∗
dR(Confn(R3)) is generated [11] by ψi,j,
1 ≤j < i ≤3 with relations
ψ2
i,j = 0,
ψi,j = −ψj,i,
ψ3,1ψ3,2 = ψ2,1(ψ3,2 −ψ3,1),
(4.5)
see [11] and [13, p. 101]. The last relation on representatives ωi,j reads
(4.6)
ω2,1 ∧ω3,2 −ω3,2 ∧ω3,1 −ω3,1 ∧ω2,1 =
3
X
i=1
ωi,i+1 ∧ωi+1,i+2 = dφ1,2,3,
for some smooth 3-form φ1,2,3.
