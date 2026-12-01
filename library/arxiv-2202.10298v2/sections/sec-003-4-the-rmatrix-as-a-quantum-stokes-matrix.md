---
doc_id: arxiv-2202.10298v2
doc_title: "STOKES PHENOMENA, POISSON–LIE GROUPS AND"
section_id: sec-003-4-the-rmatrix-as-a-quantum-stokes-matrix
section_title: "The R–matrix as a quantum Stokes matrix"
section_number: 4
pages: 16-17
source_pdf: 2202.10298v2.pdf
source_sha256: dca0d4c435cc5baa
toc_source: outline
doc_brief: "STOKES PHENOMENA, POISSON–LIE GROUPS AND — Let g be a complex semisimple Lie algebra, b± ⊂g a pair of opposite Borel subalgebras, and r ∈b−⊗b+ the corresponding solution of the classical Yang–Baxter"
---
4.1. Quantum Stokes matrices. Recall that H± = {z ∈C| Im(z) ≷0}. Deﬁne
the quantum Stokes matrices S± ∈Ug⊗2[[ℏ]]o by
Υ+ = Υ−· S+
and
Υ−· eℏΩ0 = Υ+ · S−
where the ﬁrst identity is understood to hold in H−after Υ+ has been continued
across the ray R≥0, and the second in H+ after Υ−has been continued across R≤0.
Proposition. The following holds
(1) S−= e−ιπhΩ0 · S21
+ · eιπhΩ0.
(2) J−1
+ · e2πιhΩ· J+ = S−1
+ · e2πιhΩ0 · S−1
−
(3) As functions of µ ∈C, the quantum Stokes matrices S± satisfy
dhS± = h
2
X
α∈Φ+
dα
α
h
Kα
(1) + Kα
(2), S±
i
Proof. (1) Let f be a holomorphic function on H±, and denote by P±(f) the
analytic continuation of f to H∓across the half–axis R≷0. By Lemma 3.9, and the
deﬁnition of S−,
P−(Υ∨
+) = P−(Υ−) · eιπhΩ0 = Υ+ · S−· e−ιπhΩ0
7Note that ∆± and R± depend on the additional choice of µ ∈C. Speciﬁcally, if µ0, µ1 ∈C,
p : [0, 1] →C is a path with p(0) = µ0, p(1) = µ1, and ap ∈Ug[[ℏ]]0 is the holonomy of the Casimir
connection along p, then
∆±(x)(µ1) = a⊗2
p
· ∆±(a−1
p xap)(µ0) · (a⊗2
p )−1
and
R±(µ1) = a⊗2
p
· R±(µ0) · (a⊗2
p )−1
In particular, the quasitriangular Hopf algebras corresponding to diﬀerent values of µ ∈C are all
isomorphic.
STOKES PHENOMENA, POISSON–LIE GROUPS AND QUANTUM GROUPS
17
On the other hand, if ı : C →C is the inversion z →−z,
P−(Υ∨
+) = ez ad(µ(1)+µ(2)) · (1 2) · P−(Υ+ ◦ı) · (1 2)
= ez ad(µ(1)+µ(2)) · (1 2) · P+(Υ+) ◦ı · (1 2)
= ez ad(µ(1)+µ(2)) · (1 2) · Υ−◦ı · S+ · (1 2)
= Υ∨
−· S21
+
= Υ+ · e−ιπhΩ0 · S21
+
where the last identity uses Lemma 3.9.
(2) By construction, the monodromy of the fundamental solution Υ0 around a
positively oriented loop γ0 around 0 is e2πιhΩ. Let now γ∞be a clockwise loop
around ∞based at x0 ∈H+. Since such a loop crosses the negative real axis before
the positive one, the monodromy of Υ+ around γ+ is S−1
+ ·e2πιhΩ0 ·S−1
−. The result
now follows from the fact that γ∞is homotopic to γ0, and Υ+ = Υ0 · J+.
(3) follows from the PDE satisﬁes by Υ0 and Υ±.
□
4.2. The R–matrix as a quantum Stokes matrix.
Theorem. The following holds
R+ = eπιhΩ0 · S−1
−
and
R−= eπιhΩ0 · S−1
+
Proof. By deﬁnition of S+, Υ+ = Υ−· S+, when both Υ± are considered as
single–valued functions on C \ R≤0. On the other hand, by deﬁnition of J±,
Υ+ = Υ0 · J+ = Υ−· J−1
−· J+
Using Proposition 3.11 therefore yields
S+ = eιπhΩ0 · (J−1
+ )21 · e−ιπhΩ· J+ = eιπhΩ0 · (R−1
+ )21
where the last equality uses the fact that RKZ = exp(πιhΩ) = R21
KZ. The ﬁrst stated
identity now follows from (1) of Proposition 4.1. The second one follows from the
ﬁrst and (3.5).
□
