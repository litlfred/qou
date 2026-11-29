---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-042-48-exercises
section_title: "Exercises"
section_number: 4.8
pages: 310-313
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
Section 4.1
1. Suppose O is bounded region with a smooth boundary Γ := O. Suppose
that V : L2(Γ) →L2(Γ) is a bounded operator. Show that
P := −∆+ V ⊗δΓ
satisﬁes the black box hypothesis. Construct Γ and V so that P has embed-
ded eigenvalues. (See Galkowski–Smith [GS15] for more information and
deeper analysis.)
4.8. EXERCISES
311
2. Deﬁne a Hilbert space H := L∞
k=1 L2([0, ∞)) with the norm ∥{bk}∞
k=1∥2
H :=
P∞
k=1 ∥bk∥2
L2([0,∞)). For G(s), a continuous function on [0, ∞), deﬁne
HG :=
(
{bk}∞
k=1 :
∞
X
k=1
Z ∞
0
(|∂sbk(s)|2 + k2eG(s)|bk(s)|2)ds < ∞
)
.
Show that if G(s) →∞as s →∞then
HG ,→H is a compact inclusion.
In particular this proves the compactness of (4.1.21).
Section 4.2
3. Prove (4.2.29). Here are suggested steps, see also [HZ17, Proof of (4.3)].
(a) Show that for a ﬁxed f in (4.2.27), λ 7→u ∈C(Rt; D′(Rn)) is a holo-
morphic function of λ ∈C. Conclude that it is enough to prove (4.2.29) for
Im λ > 0.
(b) Use the Fourier transform to show that if τ ∈R (for f ∈C∞
c (Rn) and
in the distributional sense for f ∈E′(Rn))
Ft→τu(τ, x) =
1
2(2π)n−1
X
±
Z
Sn−1 e±iτ⟨ω,x⟩ˆf(±τω)
τ 2 −λ2 (1 −λ/τ)(±τ)n−1
+
dω,
where Ft→τ is the Fourier transform in t. This formula holds in any dimen-
sion.
(c) Conclude that for n ≥3 and odd
Ft→τu(τ, x) =
1
2(2π)n−1
Z
Sn−1 eiτ⟨ω,x⟩ˆf(τω)
τ + λ τ n−2dω,
and hence τ 7→Ft→τu(τ, x) extends to a holomorphic function in Im τ >
−Im λ.
(d) Use the Schwartz-Paley–Wiener theorem [H¨oI, Theorem 7.3.1] applied
to f to prove that
|Ft→τu(τ, x)| ≤C⟨τ⟩MeIm τ(|x|+R),
Im τ > −Im λ + ε
for some C and M depending on ε > 0.
Use the other direction of the
Schwartz-Paley–Wiener theorem (applied to Ft→τu(τ, x)) to obtain (4.2.29).
Section 4.4
4. Using the proof of Theorem 3.35 justify Theorem 4.17.
5. Prove Theorem 4.20 using the proof of Theorem 3.47 as a blueprint. That
proof can be read independently of the rest of §3.9.
312
4. BLACK BOX SCATTERING IN Rn
6. Suppose that (4.4.11) holds. For S(λ) given in Deﬁnition 4.25 and the
generalized plane wave given by (4.4.1) show that
(4.8.1)
S(λ)e(−λ, •) = e(λ, •),
in the sense that for f ∈Hcomp,
S(λ) (⟨e(−λ, •), f⟩) = ⟨e(λ, •), f⟩,
⟨e(−λ, •), f⟩∈C∞(Sn−1).
7. Show that if λ2 > 0 then mR(λ) = mR(−λ).
Section 4.5
8. Use Theorem 4.32 and invertibility of
e−2iθ∆−λ2 = e−2iθ(∆−(eiθλ)2) : H2(Rn) →L2(Rn),
Im(eiθλ) > 0,
to show directly (that is, without using the explicit calculations of §4.5.2)
that
−∆θ −λ2 : H2(Γθ) →L2(Γθ),
is a Fredholm operator for Im(eiθλ) > 0.
9. Show (4.5.30) directly using (4.5.13) and the expression dw = det(I +
F ′′
θ (y))dy.
Chapter 5
