---
doc_id: jensen-nenciu2006a
doc_title: "The Fermi Golden Rule and its Form at Thresholds in Odd Dimensions"
section_id: sec-011-2-then-we-have-the-expansion
section_title: "Then we have the expansion"
section_number: 2
pages: 29-34
source_pdf: jensen-nenciu2006a.pdf
source_sha256: e99a95b9c1173bf1
toc_source: inferred
doc_brief: "The Fermi Golden Rule and its Form at Thresholds in Odd Dimensions — Let H be a Schr¨odinger operator on a Hilbert space H, such that zero is a non- degenerate threshold eigenvalue of H with"
---
R0
0(−κ2) =
p
X
j=0
κjG0
j + O(κp+1)
(A.2)
as κ →0, Re κ ≥0, valid in the norm topology of B(Hs, H−s). The expansion coeﬃcients
are given by the integral kernels
G0
j(x, y) = (−1)j
4πj! |x −y|j−1,
j = 0, 1, 2, . . ..
(A.3)
We have
G0
0 ∈B(Hs1, H−s2),
s1, s2 > 1
2,
s1 + s2 ≥2,
(A.4)
G0
j ∈B(Hs1, H−s2),
s1, s2 > j + 1
2,
j = 1, 2 . . . .
(A.5)
Following [19] we write the resolvent formula in the symmetric form
R(−κ2) = (H + κ2)−1 = R0
0(−κ2) −R0
0(−κ2)vM(κ)−1vR0
0(−κ2),
(A.6)
where
M(κ) = U + vR0
0(−κ2)v = M0 + κM1 + κ2M2 + κ3M3 + O(κ4),
(A.7)
M0 = U + vG0
0v, Mj = vGj
0v; j = 1, 2, ...
(A.8)
29
with V = vUv,
v(x) = |V (x)|1/2; U(x) =
(
+1
for V (x) ≥0,
−1
for V (x) < 0,
(A.9)
and provided β > 9. Notice that U 2 = I. The analysis of the invertibility of M(κ) starts
with an analysis of Ker M0 (see also [18, 10]) .
Lemma A.2. (i) Assume that Φ ∈Ker M0. Let Ψ = −G0
0vΦ. Then Ψ ∈H−s for any
s > 1
2, and HΨ = 0 in the sense of distributions. We have Ψ ∈H, if and only if ⟨v1, Φ⟩= 0
(or equivalently ⟨V 1, Ψ⟩= 0).
(ii) Assume Ψ ∈H−s for some s, 1
2 < s ≤3
2, and HΨ = 0 in the sense of distributions.
Let Φ = UvΨ. Then Φ ∈Ker M0.
Proof. Part (i): Let Φ ∈Ker M0 and Ψ = −G0
0vΦ. Thus (U + vG0
0v)Φ = 0, and we have
−∆Ψ = −vΦ in the sense of distributions. Now vΨ = −vG0
0vΦ = UΦ, such that Φ = UvΨ.
We conclude that HΨ = 0 in the sense of distributions. The mapping properties of G0
0
imply together with the decay of v that Ψ ∈H−s for any s > 1
2.
Use the deﬁnitions to write
Ψ(x) = −1
4π
Z
1
|x −y|(vΦ)(y)dy
= −1
4π
1
|x|
Z
(vΦ)(y)dy −1
4π
Z 
1
|x −y| −1
|x|

(vΦ)(y)dy.
Now the estimate

1
|x −y| −1
|x|

 ≤
|y|
|x −y||x|
implies the last claim in Part (i).
Concerning Part (ii), then let Ψ satisfy the assumptions, and deﬁne Φ = UvΨ. We
have −∆Ψ = −V Ψ = −vΦ. Deﬁne eΨ = −G0
0vΦ. Then −∆eΨ = −vΦ. We conclude that
−∆(Ψ −eΨ) = 0. Since Ψ −eΨ ∈H−s for some s, 1
2 < s ≤3
2, it follows that Ψ −eΨ = 0,
since the only harmonic function in H−s for these values of s is the zero function. We have
shown that Ψ = −G0
0vΦ. Thus Φ = UvΨ = −UvG0
0vΦ. Since U 2 = I, it follows that
Φ ∈Ker M0.
This lemma leads to the classiﬁcation of the point zero in the spectrum of H. Notice
ﬁrst that since M0 = U + vG0
0v = U + compact, Ker M0 is ﬁnite dimensional. Let S be the
orthogonal projection on Ker M0 and S1 be the orthogonal projection on Ker SM1S (as an
operator in L2(R3)) . Now (see (A.8) and (A.3) )
SM1S = −1
4π|Sv1⟩⟨Sv1|
(A.10)
which imply that dim S1 ≥dim S −1 and Φ ∈Ker SM1S, if and only if ⟨Φ, v1⟩= 0. There
are four cases to be considered.
30
(0) dim S = 0. This is the regular case and M(κ)−1 can be computed by Neumann
expansion (see Theorem A.3).
(1) dim S = 1 and S1 = 0. In this case there are no bound states, but there is a threshold
resonance described by the function Ψ = −G0
0vΦ. We say that zero is an exceptional point
of the ﬁrst kind.
(2) dim S = dim S1 ≥1. Then zero is an eigenvalue of H of multiplicity dim S. In this
case we say that zero is an exceptional point of the second kind.
(3) dim S ≥2 and dim S1 = dim S −1. In this case zero is an eigenvalue of H of
multiplicity dim S −1, and in addition there is a threshold resonance. In this case we say
that zero is an exceptional point of the third kind. There is an ambiguity in writing the
resonance function, since for all ⟨Φ, v1⟩̸ = 0, Ψ = −G0
0vΦ /∈L2(R3) and is a candidate for a
resonance function. However there is a distinguised one Ψc = −G0
0vΦc named the canonical
resonance function. It is deﬁned by the condition that the resonance contribution to the
singular part of R(−κ2) takes the form 1
κ|Ψc⟩⟨Ψc|. The proof of Theorem A.4 gives the
following formula for Ψc:
Ψc =
√
4π
∥Sv1∥2(G0
0v|Sv1⟩−P0V G0
2v|Sv1⟩).
(A.11)
All the other resonance functions can be written as Ψ = αΨc + ˜Ψ with α̸ = 0 and ˜Ψ ∈
L2(R3), satisfying H ˜Ψ = 0 in the sense of distributions. In the rest of this appendix we
write down the expansions in the cases of interest .
Theorem A.3. Assume that zero is a regular point for H.
Assume β > 5 in (A.1).
Assume s1, s2 > 5/2. Then we have
R(−κ2) = G0 + κG1 + O(κ2)
(A.12)
in the topology of B(Hs1, H−s2). We have
G0 = G0
0(I + V G0
0)−1,
(A.13)
G1 = −1
4π|(I + G0
0V )−11⟩⟨(I + G0
0V )−11|.
(A.14)
Proof. We only outline the main steps. Assume zero is a regular point for H. Thus we
assume that Ker M0 = {0}. Since U has spectrum contained in {−1, +1} and vG0
0v is
compact, it follows that M0 is invertible. We want to compute explicitly the ﬁrst two
expansion coeﬃcients in R(−κ2). If we assume β > 5, then we have, using the Neumann
series,
M(κ) = M0 + κM1 + O(κ2),
(A.15)
M(κ)−1 = M −1
0
−κM −1
0 M1M −1
0
+ O(κ2).
(A.16)
Now we insert this last expansion into (A.6) and compute to ﬁnd that we have an expansion
R(−κ2) = G0 + κG1 + O(κ2),
31
with
G0 = G0
0 −G0
0vM −1
0 vG0
0
and
G1 = G0
0 −G0
0vM −1
0 M1M −1
0 vG0
0 −G0
1vM −1
0 vG0
0 −G0
0vM −1
0 vG0
1.
These coeﬃcients can be rewritten in various ways. We show how to rewrite G0. We have
G0 = G0
0 −G0
0v(U + vG0
0v)−1vG0
0
= G0
0 −G0
0v(I + UvG0
0v)−1UvG0
0
= G0
0 −G0
0(I + vUvG0
0)−1vUvG0
0
= G0
0 −G0
0(I + V G0
0)−1V G0
0
= G0
0(I + V G0
0)−1,
by straightforward arguments. The coeﬃcient is a bounded operator in B(Hs, H−s) for
s > 1. An analogous, but somewhat longer computation, gives the expression (A.14)
We also look at the case, when zero is an exceptional point of H. In this case we only
carry the computations far enough to identify the coeﬃcients of the singular terms in the
expansion.
Theorem A.4. Assume that zero is an exceptional point for H. Assume that β > 9 in
(A.1). Assume s1, s2 > 9/2. Then we have an asymptotic expansion
R(−κ2) = 1
κ2G−2 + 1
κG−1 + O(1)
(A.17)
for κ small, in the topology of B(Hs1, H−s2), where
G−2 = 0,
(A.18)
G−1 = |Ψc⟩⟨Ψc|,
(A.19)
for an exceptional point of the ﬁrst kind,
G−2 = P0,
(A.20)
G−1 = P0V G0
3V P0,
(A.21)
for an exceptional point of the second kind, and
G−2 = P0,
(A.22)
G−1 = P0V G0
3V P0 + |Ψc⟩⟨Ψc|,
(A.23)
for an exceptional point of the third kind. Here P0 is the orthogonal projection onto the
zero eigenspace, and Ψc is the canonical zero resonance function deﬁned in (A.11). The
operator G0
3 is deﬁned in (A.3).
32
Proof. We give the proof in the case of an exceptional point of third kind; the other two
cases are particular cases when S = S1 and S1 = 0, respectively. The essential ingredient
is [19, Corollary 2.2] (see also [20]). Rewrite (A.7) as
M(κ) = M0 + κM1(κ).
(A.24)
Then by [19, Corollary 2.2] M(κ) is invertible for small κ, if and only if the operator
m(κ) =
∞
X
j=0
(−1)jκjS

M1(κ)(M0 + S)−1j+1S
(A.25)
is invertible in SH. In the aﬃrmative case we have
M(κ)−1 = (M(κ) + S)−1 + 1
κ(M(κ) + S)−1Sm(κ)−1S(M(κ) + S)−1.
(A.26)
Now rewrite the expression for m(κ) by inserting the expansion (A.7) and retaining terms
up to order κ2. The result is
m(κ) = m0 + κm1 + κ2m2 + O(κ3),
(A.27)
where
m0 = SM1S,
(A.28)
m1 = SM2S −SM1(M0 + S)−1M1S,
(A.29)
m2 = SM3S −SM1(M0 + S)−1M2S −SM2(M0 + S)−1M1S
+ SM1(M0 + S)−1M1(M0 + S)−1M1S.
(A.30)
We iterate the procedure (the “telescoping principle”) by applying [19, Corollary 2.2] to
m(κ). Notice that due to (A.28) and (A.10) the orthogonal projection on Ker m0 equals
S1 (see the discussion following Lemma A.2 ) . The result is
m(κ)−1 = (m(κ) + S1)−1 + 1
κ(m(κ) + S1)−1S1q(κ)−1S1(m(κ) + S1)−1.
(A.31)
with
q(κ) = q0 + κq1 + O(κ2)
= S1m1S1 + κ[S1m2S1 −S1m1(m0 + S1)−1m1S1] + O(κ2).
(A.32)
Now q0 is invertible, othervise one continues the procedure leading to stronger singularities
than
1
κ2 for M(κ)−1 and then for R(−κ2). Accordingly
q(κ)−1 = q−1
0
−κq−1
0 q1q−1
0
+ O(κ2),
(A.33)
It is a matter of computation to extract G−2 and G−1 from (A.6), (A.26), (A.31), and
(A.33). Using
33
M1S1 = S1M1 = 0,
(M0 + S)−1S = S(M0 + S)−1 = S,
(m0 + S1)−1S1 = S1(m0 + S1)−1 = S1,
(A.34)
and SS1 = S1S = S1, a straightforward but somewhat tedious computation leads to:
G−2 = −G0
0vS1q−1
0 S1vG0
0,
(A.35)
G−1 = G0
0vS1q−1
0 S1m2S1q−1
0 S1vG0
0
−G0
0v(S −S1q−1
0 S1m1)(m0 + S1)−1(S −m1S1q−1
0 S1)vG0
0.
(A.36)
The last step is to check that (A.35) and (A.36) equal (A.22) and (A.23) respectively.
As always in perturbation theory, there are a lot of identities originating in the resolvent
equation which can be used to put the expansion coeﬃcients in a simpler form. The one
relevant here is given in Lemma A.5 below. We also include the proof from [18, Lemma
2.6].
Lemma A.5. Assume that f, g ∈L2,s(R3) for some s > 5/3, and that ⟨f, 1⟩= 0, ⟨g, 1⟩=
