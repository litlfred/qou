---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-080-b3-singular-values
section_title: "B.3. Singular values"
section_number: null
pages: 496-500
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
Let H, H1, H2 be separable Hilbert spaces and L(H1, H2) denotes the space
of bounded linear operators H1 →H2.
For a compact self-adjoint operator A : H →H, the Hilbert–Schmidt
theorem (part (iv) of Theorem B.3 says that there exists a complete or-
thonormal basis of eigenvectors e0, e1, . . . of A with eigenvalues λj(A) →0.
B.3. SINGULAR VALUES
497
We can write
(B.3.1)
A =
∞
X
j=0
λj(A)(ej ⊗ej),
where for e ∈H1, f ∈H2, we deﬁne their tensor product e ⊗f ∈L(H1; H2)
by
(B.3.2)
(e ⊗f)u := ⟨u, e⟩f,
u ∈H1.
(Note that we use here a diﬀerent convention than in Chapters 2 and 3.) If
A is nonnegative, then we order λj(A) so that λj(A) ≥λj+1(A), and note
that ∥A∥= λ0(A).
For the case of a general (not necessarily self-adjoint) operator, the fol-
lowing decomposition holds:
PROPOSITION B.13. Assume that A : H1 →H2 is a compact operator.
Then we can write
(B.3.3)
A =
∞
X
j=0
sj(ej ⊗fj),
where s0 ≥s1 ≥. . . is a sequence converging to 0 and {ej | sj̸ = 0} ⊂H1
and {fj | sj̸ = 0} ⊂H2 are orthonormal systems.
Moreover, the numbers sj = sj(A), called the singular values of A, do
not depend on the choice of the decomposition (B.3.3), and in fact sj(A) =
λj(A∗A)1/2.
Proof. 1. We ﬁrst show the existence of the decomposition (B.3.3). The
operator A∗A : H1 →H1 is compact and self-adjoint, and nonnegative. Let
ej be an orthonormal basis of H1 composed of eigenvectors of A∗A with
eigenvalues sj(A)2 := λj(A∗A). Put fj := s−1
j Aej for sj̸ = 0 and fj = 0 for
sj = 0, so that (B.3.3) holds. It remains to note that for sj̸ = 0, sk̸ = 0, we
have
⟨fj, fk⟩= ⟨Aej, Aek⟩
sjsk
= ⟨A∗Aej, ek⟩
sjsk
= δjk.
2. If A admits the decomposition (B.3.3) for some sequence non-increasing
sequence sj ≥0 and orthonormal sets {ej}, {fj}, then
A∗A =
∞
X
j=0
s2
jej ⊗ej,
and it follows immediately that s2
j = λj(A∗A).
□
498
B. SINGULAR VALUES
We note that
sup
∥u∥=1
∥Au∥2
∥u∥2
= sup
∥u∥=1
⟨A∗Au, u⟩
∥u∥2
= λ0(A∗A),
in other words,
(B.3.4)
∥A∥H1→H2 = s0(A).
We also have sj(A) = sj(A∗) since the form of the decomposition (B.3.3)
persists under taking adjoints.
The singular values can also be characterized as follows:
PROPOSITION B.14. We have for each n,
sn(A) = min{∥A −K∥H1→H2 : K ∈L(H1; H2), rank K ≤n}.
Moreover, the minimum is achieved by an operator K such that sj(K) =
sj(A) for 0 ≤j < n and sj−n(A −K) = sj(A) for j ≥n.
Proof. 1.
Assume that K ∈L(H1; H2) and rank K ≤n.
We will show
that ∥A −K∥H1→H2 ≥sn(A) and for that take the decomposition (B.3.3)
of A. Since n + 1 vectors e0, . . . , en are linearly independent, there exists
a nontrivial linear combination u of these vectors such that K(u) = 0. We
then have
∥(A −K)u∥2 = ∥Au∥2 = ⟨A∗Au, u⟩≥s2
n∥u∥2
and thus ∥A −K∥≥sn(A) as needed.
2. Using the decomposition (B.3.3), for
K :=
n−1
X
j=0
sj(ej ⊗fj),
we have sj(K) = sj(A) for 0 ≤j < n, sj−n(A −K) = sj(A) for j ≥n, and
in particular ∥A −K∥= s0(A −K) = sn(A).
□
Proposition B.14 lets us prove the following inequalities:
PROPOSITION B.15. For compact operators A, B,
sj+k(A + B) ≤sj(A) + sk(B),
(B.3.5)
sj+k(AB) ≤sj(A)sk(B).
(B.3.6)
If A is compact and B is bounded then
(B.3.7)
sj(AB), sj(BA) ≤∥B∥sj(A).
B.3. THE TRACE CLASS
499
Proof. Using Proposition B.14, we write A = KA + RA, B = KB + RB,
where rank KA ≤j, rank KB ≤k, ∥RA∥≤sj(A), ∥RB∥≤sk(B). Then
A + B = (KA + KB) + (RA + RB),
AB = (KAB + RAKB) + RARB,
and rank(KA + KB), rank(KAB + RAKB) ≤j + k, ∥RA + RB∥≤sj(A) +
sk(B), ∥RARB∥≤sj(A)sk(B), so it remains to apply Proposition B.14 one
more time.
□
The singular values of an operator are continuous in the norm topology:
PROPOSITION B.16. For compact operators A, B : H1 →H2,
|sj(A) −sj(B)| ≤∥A −B∥H1→H2.
Proof. We have sj(A) ≤sj(B) + ∥A −B∥and sj(B) ≤sj(A) + ∥A −B∥by
Proposition B.15, with k = 0.
□
EXAMPLE. Suppose that (M, g) is compact manifold n dimensional Rie-
mannian manifold and that −∆M is the Laplace-Beltrami operator on M.
Then the Weyl law for eigenvalue asymptotics states that
|{λ ≥0 : λ2 ∈Spec(−∆M) , |λ| ≤r}| = cnvolg (M)rn(1 + o(1)) ,
cn = vol (BRn(0, 1))/(2π)n ,
see for instance [Zw12, Theorem 14.11, part (ii)]. If we order the eigenvalues
of −∆M as 0 = λ2
0 < λ2
1 ≤λ2
2 ≤· · · , it then follows that
(B.3.8)
λj ≥(cnvolg (M))−1
n j
1
n (1 −o(1)) ,
j →∞,
and
(B.3.9)
sj((−∆M + 1)−s/2) ≤CMj−s
n ,
s > 0.
Suppose now that A : L2(M) →Hs(M), s > 0. Then
sj(A) ≤sj((−∆M + 1)−s/2)∥(−∆M −1)s/2A∥L2→L2
≤sj((−∆M + 1)−s/2)∥A∥L2→Hs
≤CAj−s
n .
(B.3.10)
It follows that if s > n then P∞
j=0 sj(A) < ∞. In the notation of the next
section, A is of trace class, A ∈L1(L2(M)) – see (B.4.2).
500
B. THE TRACE CLASS
