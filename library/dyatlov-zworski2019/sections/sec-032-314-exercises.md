---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-032-314-exercises
section_title: "Exercises"
section_number: 3.14
pages: 220-223
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
3. EXERCISES
theory of several complex variables. It is also true for generic complex valued
potentials. The paper [CH05] can be consulted for intermediate results on
lower bounds. Here we mention Christiansen [Ch99] and S´a Barreto [S´a01]
who proved that
lim sup
r→∞
N(r)
r
> 0,
and their methods inspired our presentation. Dinh–Vu [DV13] also used
several complex variables techniques and showed that a large class of po-
tentials supported in a ball enjoys the same counting asymptotics as radial
potentials; see also Dinh–Nguyen [DN17].
More recently Smith–Zworski [SZ16] showed that any
V ∈H
n−3
2 (Rn) ∩L∞
comp(Rn; R),
has inﬁnitely many resonances and any V ∈L∞
comp(Rn; R) has some reso-
nances (all for n odd).
When magnetic ﬁeld is added interested new phenomena occur which are
not studied here or in the semiclassical setting of Chapter 5.16. Alexandrova–
Tamura [AT14], Bony–Bruneau–Raikov [BBR14] and Tamura [Ta15] can
be consulted for some recent results and for pointers to the literature.
3.14. EXERCISES
Section 3.1
We assume here that n ≥3 is odd and write R0(λ, x, y) = R0(λ, x −y)
for the Schwartz kernel of the free resolvent.
1. Show that for any r ∈R and c0 there exists a constant C1 such that for
Im λ ≥c0 we have
(3.14.1)
∥⟨x⟩rR0(λ)⟨x⟩−r∥L2→L2 ≤C1,
that is,
R0(λ) : ⟨x⟩−rL2(R2) →⟨x⟩−rL2(Rn).
Hint. Use Theorem 3.3 and Schur’s criterion (see the proof of the Lemma
3.7) noting that ⟨x⟩−r⟨y⟩r ≤⟨x −y⟩|r|.
2. Show that for any C0 > 0 there exists C1 such that for such that for
|λ|/C0 ≤Im λ ≤C0,
(3.14.2)
∥R0(λ, •)∥Lq(R) ≤C1|λ|−2+n(q−1)/q,
1 ≤q <
n
n −2.
3.14. EXERCISES
221
3. Use the deﬁnition of Pn in Theorem 3.3 to show that λ 7→R0(λ)2 =
∂λR0(λ)/2λ is analytic near 0 as an operator from L2
comp →L2
loc. Conclude
that for n ≥5, Lemma 3.6 can be improved to
(3.14.3)
∥ρR0(λ)R0(λ0)kR0(λ)ρ∥L2→H2k ≤C1,
ρ ∈C∞
c (Rn),
for 0 ≤|λ| ≤C0 ≤1
2 Im λ0 ≤2C0, Im λ ≥0.
Section 3.2
4. Suppose that V ∈L∞
comp(Rn; C). Show directly that the Schwartz kernel
of RV (λ) satisﬁes
(3.14.4)
RV (λ, x, y) = RV (λ, y, x),
in the sense of distributions – that is RV (λ) = j∗RV (λ) ∈D′(Rn
x × Rn
y),
j(x, y) = (y, x).
Hint: it is enough to prove (3.14.4) for Im λ ≫1 and that follows from
having
Z
Rn RV (λ)f1(x)f2(x)dx =
Z
Rn f1(x)RV (λ)f2(x)dx, fj ∈L2(Rn), Im λ ≫1.
But for that we can put Fj(x) := RV (λ)fj ∈H2, and use integration by
parts:
R
F1(PV −λ2)F2 =
R
(PV −λ2)F1F2.)
Section 3.6
5. Prove Theorem 3.37.
Hint: (i) ⇒(ii) is obvious and (iv) ⇒(i) follows from the expansion
(3.1.20). Since for λ ∈R \ {0}, RV (λ)ρ = R0(λ)ρ(I + V R0(λ)ρ)−1, and
hence (I + V R0(λ)ρ)−1 (R0(λ) is injective on L∞
comp(Rn)) have not no poles
(Theorem 3.33), we see that (iii) ⇒(iv). We ﬁnally get (ii) ⇒(iii) by
applying Theorem 3.35 to u −RV (λ)f. For the last statement use elliptic
regularity: for V and f smooth, u is smooth.
6. Let R0(λ, x, y) be the Schwartz kernel of R0(λ) and suppose that u =
R0(λ)f where f ∈E′(Rn) and Im λ > 0. Suppose that O is a bounded open
set with a smooth boundary, supp f ⊂O. Show that for u /∈O,
(3.14.5)
u(x) =
Z
∂O
(u(y)∂νR0(λ, x, y) −R0(λ, x, y)∂νu(y)) dS(y),
where ∂ν = ⟨ν(y), ∂⟩, ν(y) is the outward unit normal vector to ∂O and
dS(y) is the surface measure on ∂O. Deduce (3.13.1).
7. Show that if (PV −λ2)u = g, g ∈E′(Rn) and (3.14.5) holds then there
exists f ∈E′(Rn) such that u = R0(λ)f.
Section 3.7
222
3. EXERCISES
8. Suppose that λ > 0. For a given f ∈C∞(Sn−1) construct v0 such that
(−∆−λ2)v0 ∈S (Rn),
v0(rθ) ∼eiλr
r
n−1
2
f(θ).
Show that v0 = RV (λ)(PV −λ2)v0.
9. Show that for n = 3, det S(0) = (−1)m where m is the multiplicity of
resonance at zero and that for n ≥5, det S(0) = 1.
10. Suppose that V ∈L∞(B(0, R); R) and that that iµj, j = 1, . . . , J, are
the poles of the scattering matrix with µj > 0. Show that
(3.14.6)
∥S(λ)∥≤e2R Im λ
J
Y
j=1
|λ + iµj|
|λ −iµj|,
Im λ > 0.
Hint: Consider
S1(λ) := e2Riλ
J
Y
j=1
λ −iµj
λ + iµj
S(λ),
which is holomorphic in Im λ ≥0 and ∥S1(λ)∥= 1 for Im λ = 0.
The
bound (3.14.6) is equivalent to ∥S1(λ)∥≤1. Representation of the scattering
matrix (3.7.8) shows that ∥S1(λ)∥≤C(1 + |λ|)N for Im λ > 0. Applying
the Phragm´en–Lindel¨of principle to S1(λ) in the upper half plane (see for
instance [Ti86, §5.61]) gives ∥S1(λ)∥≤1, Im λ ≥0, and that proves (3.14.6).
Section 3.11
11. Prove the following reﬁnement of Lemma 3.52:
tr(e−tPV −e−tP0) =
K
X
k=1
e−tEk + 1
2 emR(0)
+ t−1
2 −
(n−5)+
2
K
X
k=0
t−khk + O(t−K−n
2 ),
(3.14.7)
as t →+∞. What are the improvements if there is no zero eigenvalue or
resonance?
Hint: Use Theorem 3.51 and the facts that σ′(λ) is polynomially bounded
(Theorem 3.62), σ′(λ) = O(λn−5) for n ≥5 and O(1) for n = 3 near 0 (use
Theorem 3.58 and the structure of the resolvent at 0 from §3.3).
Part 2
