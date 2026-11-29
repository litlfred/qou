---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-092-c6-exercises
section_title: "C.6. Exercises"
section_number: null
pages: 532-535
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
1. Find the decomposition of Lemma C.13 for the following matrices:
A(λ) =
λ
1
0
λ

,
A(λ) =
1
λ−1
0
1

.
2. Assume that A(λ) : X →X is a holomorphic family of Fredholm oper-
ators of index zero on a Banach space X depending on λ ∈Ω⊂C, 0 ∈Ω.
Assume also that there exist u1, . . . , uN ∈X, v1, . . . , vN ∈X∗such that
ker A(0) = span {uj}N
j=1,
A(0)∗vj = 0,
vj(A′(0)uk) = δjk.
Show that near λ = 0, A(λ)−1 has the expansion
A(λ)−1 =
N
X
j=1
uj ⊗vj
λ
+ A0(λ),
(f ⊗g)(u) := g(u)f,
f ∈X, g ∈X∗.
where A0(λ) is holomorphic at 0. Hint: Set up a Grushin problem for A(0)
(use the procedure in Step 1 of the proof of Theorem C.4 with x∗
j(ui) = δij
and vj(yi) = δij) and then apply Lemma C.3 with P = A(0) and A =
A(λ) −A(0).
3. Assume that A(λ) : X →X is a holomorphic family of Fredholm oper-
ators of index zero on a Banach space X depending on λ ∈Ω, 0 ∈Ω. For
ℓ∈N0, deﬁne the space Vℓof polynomials p(λ) : C →X in λ of order no
more than ℓsuch that A(λ)p(λ) = O(λℓ+1)X near λ = 0. In particular, V0
is the kernel of A(0).
(a) Let Tℓ: Vℓ→Vℓ−1 be the homomorphism erasing the λℓterm; here
V−1 := 0. Show that the kernel of Tℓis isomorphic to V0. Consider also the
injective homomorphism Sℓ: Vℓ→Vℓ+1 deﬁned by multiplication by λ.
(b) Show that all the spaces Vℓare ﬁnite dimensional and Sℓis an isomor-
phism for ℓlarge enough. Hint: Use Theorem C.10.
C.6. EXERCISES
533
(c) Show that the algebraic multiplicity of 0 as a pole of A(λ)−1 is equal to
the limit limℓ→∞dim Vℓ.
Appendix D
