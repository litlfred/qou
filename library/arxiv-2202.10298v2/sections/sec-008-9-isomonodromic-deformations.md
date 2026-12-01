---
doc_id: arxiv-2202.10298v2
doc_title: "STOKES PHENOMENA, POISSON–LIE GROUPS AND"
section_id: sec-008-9-isomonodromic-deformations
section_title: "Isomonodromic deformations"
section_number: 9
pages: 25-26
source_pdf: 2202.10298v2.pdf
source_sha256: dca0d4c435cc5baa
toc_source: outline
doc_brief: "STOKES PHENOMENA, POISSON–LIE GROUPS AND — Let g be a complex semisimple Lie algebra, b± ⊂g a pair of opposite Borel subalgebras, and r ∈b−⊗b+ the corresponding solution of the classical Yang–Baxter"
---
9. Isomonodromic deformations
Let S± ∈Ug⊗2[[ℏ]]o be the Stokes matrices of the dynamical KZ equations, and
Sscl
± ∈G[[g∗]]+ their semiclassical limit.
For any α ∈Φ, let Qα ∈S2g ⊂C[g∗] be given by Qα = xα · x−α = Q−α.
Proposition.
(1) As a function of µ ∈hR
reg, Sscl
± satisﬁes the following PDE
dhSscl
± =
1
2πι
X
α∈Φ+
dα
α {Qα, Sscl
± }
(2) Regard B ∈g as a function of µ ∈hR
reg. Then, the Stokes matrices of (the
classical ODE) are locally constant as µ varies in hreg if, and only if B
satisﬁes the nonlinear PDE
dhB = −1
2πι
X
α∈Φ+
dα
α Hα
where Hα = {Qα, −} is the Hamiltonian vector ﬁeld corresponding to Qα.
Proof. (1) By Proposition 4.1, S± satisfy
dhS± =
1
4πι
X
α∈Φ+
dα
α
h
ℏKα
(1) + ℏKα
(2), S±
i
Note that ℏ2Kα ∈U′, and that its image in U′/ℏU′ is 2Qα. As pointed out in 3.3,
ℏad(Kα) is a derivation of U′. Since [ℏKα, −] = ℏ−1[ℏ2Kα, −], ℏad(Kα) induces
the derivation {Qα, −} on C[g∗]. The result now follows from the fact that ℏK(1)
α
∈
ℏU ⊗U′, so that its image in Ug[[g∗]] is zero.
(2)
dhSscl
± =
1
2πι
X
α∈Φ+
dα
α {Qα, Sscl
± } + dg∗Sscl
± (dhB)
= dg∗Sscl
±

1
2πι
X
α∈Φ+
dα
α Hα + dhB


□
This is the time-dependent Hamiltonian description of the isomonodromic de-
formation given by [21, 7]. Here we give a quantum algebra proof, which enables
us to interpret the symplectic nature of the isomonodromic deformation from the
perspective of the gauge action of Casimir operators on quantum Stokes matrices.
26
V. TOLEDANO LAREDO AND X. XU
