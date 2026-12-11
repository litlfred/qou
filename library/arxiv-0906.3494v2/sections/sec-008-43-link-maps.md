---
doc_id: arxiv-0906.3494v2
doc_title: "THE THIRD ORDER HELICITY OF MAGNETIC FIELDS VIA LINK MAPS II"
section_id: sec-008-43-link-maps
section_title: "Link maps."
section_number: 4.3
pages: 14-15
source_pdf: 0906.3494v2.pdf
source_sha256: 293479db6f86a30f
toc_source: outline
doc_brief: "THE THIRD ORDER HELICITY OF MAGNETIC FIELDS VIA LINK MAPS II — In this sequel we extend the derivation of the third order helicity to magnetic ﬁelds supported on unlinked domains in 3-space."
---
(where Li : S1 7→R3, such that Li(S1) ∩Lk(S1) = Ø, i̸ = k), L deﬁnes a link map, cf.
[22, 23]:
L :
nG
i=1
S1 −→R3,
L

S1
i = Li.
We denote by LM(n) the set of link homotopy classes of n-component link maps. In [22, 23]
the author deﬁnes the κ-invariant
κ : LM(n) −→[(S1)n, Confn(R3)],
κ(L) = [FL : (S1)n −→Confn(R3)],
FL = L1 × . . . × Ln .
(4.14)
κ(L) is well deﬁned because a link homotopy of L in R3 yields a homotopy of the associated
FL. Note that the set of based homotopy classes is in bijective correspondence with the set of
base point free homotopy classes because Confn(R3) is simply connected cf. [42]. κ-invariants
are closely tied to ¯µ-invariants. It is has been proven by Koschorke in Corollary 6.2 of [23,
p. 314] that whenever L is a Borromean n-component link, κ(L) can be identiﬁed, up to a
sign, with (n −2)! integers which are all possible ¯µ-invariants of L.
Let us review the basic case of the linking number ¯µ12(L1, L2) in R3. Denote parametriza-
tions of components by L1 = {x(s)}, L2 = {y(t)}. We have
(4.15)
FL : S1 × S1
L1×L2
−−−−−→Conf2(R3)
r
−→S2,
(L1 × L2)(s, t) = (x(s), y(t)) .
where r(x, y) =
x−y
∥x−y∥is a retraction of Conf2(R3) onto S2.
The Gauss linking number
formula [16] reads
(4.16)
¯µ12(L1, L2) = deg(FL) =
Z
S1×S1 F ∗
L(ω),
where ω ∈Ω2(S2) is an area form of S2. The ﬁrst identity in Equation 4.16 is a consequence
of the diagrammatic deﬁnition of ¯µ12(L1, L2) (see [34]) equivalent to the intersection theory
deﬁnition provided in Section 2.
In the following we focus exclusively on relation between κ-invariants and ¯µ-invariants in
the 3-component case. In the context of results [24, 22, 23, 21, 12] consider a 3-component
link L = {L1, L2, L3} in S3 parametrized by {x(s), y(t), z(u)} and
˜FL : S1 × S1 × S1
L1×L2×L3
−−−−−−−→Conf3(S3)
H
−→S2,
(L1 × L2 × L3)(s, t, u) = (x(s), y(t), z(u)),
(4.17)
THE THIRD ORDER HELICITY OF MAGNETIC FIELDS VIA LINK MAPS II.
15
where H is a projection on the second factor of Conf3(S3) ∼= S3 × S2, and ∼= denotes the
homotopy equivalence. The map H may be deﬁned with help of the quaternionic structure
of S3 as follows
Conf3(S3) ∋(x, y, z)
H
−→
pr(x−1 · y) −pr(x−1 · z)
∥pr(x−1 · y) −pr(x−1 · z)∥∈S2,
(4.18)
where · stands for the quaternionic multiplication,
−1 is the quaternionic inverse, and pr :
S3 −{1} −→R3 the stereographic projection from 1, cf. [12].
Theorem 4.4 ([12], for (b) also see [21]). Let ˜L = {L1, L2, L3} be a 3-component link in S3,
then the associated map to ˜FL deﬁned in (4.17) satisﬁes
(a) deg( ˜FL|S1
i ×S1
j ) = ¯µ12(Li, Lj),
(b) whenever ˜L is Borromean, ˜FL is homotopic to ± 2¯µ123× the Hopf map, where the
sign depends on the orientation of components.
(c) in the general case
ν( ˜FL) = ± 2 ¯µ123(L)
mod 2 gcd(¯µ12(L1, L2), ¯µ12(L2, L3), ¯µ12(L1, L3)),
where ν( ˜FL) is the Pontryagin invariant of ˜FL i.e. the framing of the inverse image
of a regular value of ˜FL (consult [12] for a precise deﬁnition).
(d) for Borromean ˜L we have the following formula
¯µ123 = ± 1
2
Z
(S1)3
˜F ∗
Lω ∧η,
where ω is the area form on S2 and dη = ω.
In the next theorem, Theorem 4.5, (a), (b) and (d) are extended to link maps valued in R3.
The theorem has been obtained earlier by Koschorke as Corollary 6.2 in [23, p. 314], which
treats the general n-component Borromean case. In the appendix of this article we show
how Theorem 4.5 follows from Theorem 4.4. (Note that (c) of Theorem 4.4 is an original
contribution of [12].) Paraphrasing Corollary 6.2 of [23, p. 314] we state
Theorem 4.5 ([23]). Let L = {L1, L2, L3} be a 3-component link in R3, then the map FL
deﬁned in (4.14) satisﬁes
(i) deg(FL|S1
i ×S1
j ) = ¯µ12(Li, Lj).
(ii) whenever L is Borromean FL is homotopic to ¯µ123× one of the Whitehead products
[α3,2, α3,1], [α3,1, α2,1], −[α3,2, α2,1].
