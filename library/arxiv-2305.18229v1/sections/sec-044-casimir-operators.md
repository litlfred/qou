---
doc_id: arxiv-2305.18229v1
doc_title: "Dynamical Symmetries of the H Atom, One of the Most Important Tools Of Modern Physics: SO(4) to SO(4,2), Background, Theory, and Use in Calculating Radiative Shifts"
section_id: sec-044-casimir-operators
section_title: "Casimir Operators"
section_number: null
pages: 50-53
source_pdf: 2305.18229v1.pdf
source_sha256: 5436037262882357
toc_source: outline
doc_brief: "Dynamical Symmetries of the H Atom, One of the Most Important Tools Of Modern Physics: SO(4) to SO(4,2), Background, Theory, and Use in Calculating Radiative Shifts — Understanding the hydrogen atom"
---
The Lie algebra of SO(4,2) is rank three so it has three Casimir operators W2, W3, and W4[43]:
W2 =− 1
2 SABSAB = Q2 + ΓAΓA (217)
where Q2 is the nonvanishing SO(4,1) Casimir operator Eq. 190 and
W3 = ϵABCDEF SABSCD SEF (218)
W4 = SABSBC SCD SDA. (219)
Symmetry 2023, 00, 0 51 of 68
Computation of W3
We can show that W3 = 0 from dynamical considerations similar to those used in the discussion
of SO(4,1) Casimir operators. The only terms that can be included in W3 are scalars formed from
products of three generators with different indices
B· A× Γ, A· Γ× B, Γ· B× A (220)
Γ4L· B, Γ0L· A, SΓ· L (221)
It is interesting that these terms are actually all pseudoscalars. Terms like B· A× L are simply not
possible because of the structure of W3. We know that Γ = ( Γ1, Γ2, Γ3) must not be pseudovector,
otherwise it would be proportional to L. Since it is a vector, it must equal a linear combination of r and
p. Therefore we conclude
Γ· L = L· Γ = 0. (222)
Since Γ and B are both vectors and L is the only pseudovector we have Γ× B = ΛL . In order to
determine the scalar Λ we evaluate the commutators
[Bk, (Γ× B)k], and [Γk, (Γ× B)k] (223)
and find
Γ× B = Γ0L =−B× Γ. (224)
The analogous equations for A and Γ, and for A and B, are
Γ× A =−Γ4L =−A× Γ (225)
A× B = SL =− B× A. (226)
From Eqs. 225 and 226 we see that because of the dynamical structure of the generators each of
the quantities in the first line of Eq. 220 is proportional to the quantity directly below in Eq. 221. We
have also shown that (Eqs. 194, 222)
L· B = L· A = Γ· L = 0. (227)
Accordingly each scalar in our list vanishes and
W3 = 0. (228)
Computation of W2
In order to compute W2 we need to evaluate
Γ2≡ ΓAΓA = Γ2
4 + ΓiΓi− Γ2
0. (229)
From the structure of W2 as shown in Eq. 217, we see that Γ2 must be a number since W2 and Q2 are
both Casimir operators and therefore numbers for a particular representation. Accordingly we have
[Γ2, ΓA] = 0. (230)
From this equation we can deduce a lemma allowing us to easily evaluate W2 and W4 in terms of the
number Γ2. Using Eq. 230 and the definition of SAB Eq. 213 we find
ΓASAB + SAB ΓA = 0.
Symmetry 2023, 00, 0 52 of 68
Contracting Eq. 212 with gAC gives
SAB ΓA− ΓASAB = 4iΓB.
Consequently it must follow that
SAB ΓA = 2iΓB =−ΓASAB. (231)
We are now able to evaluate the quantity
SABSB
C = iSAB [ΓB, ΓC] = i(SAB ΓBΓC− SAB ΓCΓB).
Using Eq. 212 for the commutator of SAB with ΓC and Eq. 231 for the contraction SAB ΓB we prove the
lemma
SABSB
C = 2iSCA− ΓAΓC + Γ2gAC. (232)
The value of the SO(4,1) Casimir operator Q2 = 1
2 gACSABSB
C follows directly from the lemma:
Q2 = 2Γ2. (233)
So we have from Eq. 217
W2 = 3Γ2. (234)
Computation of W4
The Casimir operator W4 can be written as
W4 = SABSBCSCDSDA + SABSB5S5DSDA + S5BSBCSCDSD5 + S5BSB5S5DSD5. (235)
whereB,D = 0, 1, 2, 3, 4, 5 and A, C= 0, 1, 2, 3, 4.
In order to evaluate W4 in terms of Γ2 we compute SABSBC . Recalling ΓA = SA5 =−S5A we see
SABSBC = ΓAΓC + SABSBC (236)
where onlyB goes from 0 to 5. Substituting the lemma Eq. 232, we find
SABSBC = 2iSC
A + Γ2g C
A . (237)
From Eq. 231, it follows that
S5BSBC = 2iΓC. (238)
Substituting Eqs. 233, 234, 237, and 238 into Eq. 235 for W4 we find
W4 = 6(Γ2)2− 24Γ2. (239)
The fact that the nonvanishing Casimir operators (Q2, W2, and W4) for SO(4,1) and SO(4,2) are given
in terms of Γ2 implies that the representation of SO(4,2) determines the particular representation of
SO(4,l) appropriate to the hydrogenlike atom. In turn the value of Γ2 is determined by the structure of
the Γs in terms of the canonical variables. In Section 7.4 we derive these structures and find that
Γ2 = 1.
Therefore the quadratic SO(4,1) Casimir operator Q2 has the value
Q2 = 2
Symmetry 2023, 00, 0 53 of 68
and the SO(4,2) Casimir operators have the values:
W2 = 3 W3 = 0 W4 =−18.
The researchers that have published different representations of SO(4,2) based on the hydrogen atom
that give their Casimir operators all have W2 = 3 (or its equivalent) and W3=0 [34][78] [81], however,
two authors have representations with W4 = 0[34][81] and one [78] has W4 =−12, compared to our
value of -18.
From the mathematical theory of representations it follows that our representations of SO(4,1) and
SO(4,2) are both unitary and irreducible. This means there is no subset of basis vectors that transform
among themselves as either SO(4,1) or as SO(4,2).
