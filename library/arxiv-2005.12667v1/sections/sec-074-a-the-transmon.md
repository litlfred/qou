---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-074-a-the-transmon
section_title: "a The transmon"
section_number: null
pages: 65-65
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
The transmon capacitively coupled to an oscillator is
one example of the above result.
From Eq. (32), we
identify the free Hamiltonian as
ˆH0 = ℏωrˆa†ˆa + ℏωqˆb†ˆb −EC
2
ˆb†ˆb†ˆbˆb,
(B14)
and the perturbation as
ˆV = ℏg(ˆb†ˆa + ˆbˆa†).
(B15)
In this nonlinear oscillator approximation for the trans-
mon, the transmon eigenstates are number states ˆb†ˆb|j⟩=
j|j⟩, with j = 0, 1, . . . , ∞. Moreover, the coupling opera-
tor is ˆB = ℏgˆb, and thus
gj,j+1 = g⟨j|ˆb|j + 1⟩= g
p
j + 1 = g∗
j,j+1,
(B16)
while all other matrix elements gij are zero. We conse-
quently ﬁnd
Λj = χj−1,j =
jg2
ωq −EC/ℏ(j −1) −ωr
,
(B17a)
χj = χj−1,j −χj,j+1
= g2

j
ωj −ωj−1 −ωr
−
j + 1
ωj+1 −ωj −ωr

, (B17b)
for j > 0, while for j = 0 we have Λ0 = 0 and χ0 =
−χ01 = −g2/∆where ∆≡ωq −ωr. In the two-level
approximation of Eq. (B13), this becomes (Koch et al.,
2007)
ω′
r = ωr −χ12
2
= ωr −
g2
∆−EC/ℏ,
(B18a)
ω′
q = ω1 −ω0 + χ01 = ωq + g2
∆,
(B18b)
χ = χ01 −χ12
2
= −
g2EC/ℏ
∆(∆−EC/ℏ),
(B18c)
which are the results quoted in Eq. (43).
Recall that this Schrieﬀer-Wolﬀperturbation theory
is only valid if the perturbation ˆV is suﬃciently small.
Following Bravyi et al. (2011), a more precise statement is
that we require 2|| ˆV || < ∆min, where ∆min is the smallest
energy gap between any of the bare energy eigenstates
|n⟩⊗|j⟩, where |n⟩is a number state for the oscillator.
Here, ˆV = g(ˆb†ˆa+ˆbˆa†) is formally unbounded but physical
states have ﬁnite excitation numbers. Therefore, replacing
the operator norm by ⟨n, j| ˆV † ˆV |n, j⟩1/2 and using ∆min =
|∆−jEC/ℏ| corresponding to the minimum energy gap
between neighboring states |n, j⟩and |n ± 1, j ∓1⟩, we
ﬁnd that a more precise criterion for the validity of the
above perturbative results is
n ≪ncrit ≡
1
2j + 1
|∆−jEC/ℏ|2
4g2
−j

.
(B19)
Setting j = 0, this gives the familiar expression ncrit =
(∆/2g)2, while setting j = 1 gives a more conservative
estimate. As quoted in the main text, the appropriate
small parameter is therefore ¯n/ncrit, with ¯n the average
oscillator photon number. For the second order eﬀective
Hamiltonian ˆHdisp to be an accurate description of the
system requires ¯n/ncrit to be signiﬁcantly smaller than
unity (it is diﬃcult to make a precise statement but the
criteria ¯n/ncrit ≲0.1 is often used).
