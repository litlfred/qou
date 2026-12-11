---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-076-a7-distributions-on-manifolds-and-schwartz-kerne
section_title: "A.7. Distributions on manifolds and Schwartz kernels"
section_number: null
pages: 488-491
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
SCHWARTZ KERNELS
• Homogeneous distribution on R: for s ∈C, Re s > −1,
xs
± :=
 |x|s
±x > 0 ,
0
±x ≤0 .
This family of distributions continues meromorphically to s ∈C – see [H¨oI,
§3.2].
• Smooth functions on a manifold M:
We denote by C∞(M) the space of smooth functions and by C∞
c (M)
the space of smooth compactly supported functions. The topology on C∞
is given by seminorms supK |∂αϕ|, α ∈Nn and K ⋐M. In other words
C∞(M) ∋ϕj →0 ⇐⇒∀α ∈Nn ∀K ⋐M
max
K |∂αϕj| →0.
The topology on C∞
c (M) is determine by demanding that
C∞
c (M) ∋ϕj →0 ⇐⇒
∃K ⋐M ∃J ∈N ∀α ∈Nn and j > J
supp ϕj ⋐K,
max |∂αϕj| →0.
• Distributions on a manifold M:
A.7. DISTRIBUTIONS ON MANIFOLDS AND SCHWARTZ KERNELS
489
We denote by D′(M) the space of distributions on M, that is the dual
space to C∞
c (M), and by E′(M) the space of compactly supported distribu-
tions.
We use the notation (A.6.1) for the distributional pairing. When there is
possibility of confusion with inner products on a Hilbert space H, we denote
that inner produce by ⟨u, v⟩H.
• Schwartz kernels:
Let M1, M2 be two manifolds and ﬁx some smooth density dy on M2.
Each sequentially continuous operator
A : C∞
c (M2) →D′(M1)
is given using a Schwartz kernel:
(A.7.1)
KA ∈D′(M1 × M2),
Af(x) =
Z
M2
KA(x, y)f(y) dy.
Formally speaking, (A.7.1) means that
⟨Af, g⟩= ⟨KA(x, y), g(x) ⊗f(y)⟩
for each f ∈C∞
c (M2), g ∈C∞
c (M1) – see [H¨oI, Theorem 5.2.1 and §6.3].
• Adjoint:
Fix smooth densities on M1, M2; this induces inner products on L2(M1),
L2(M2).
If A : C∞
c (M2) →D′(M1), then the adjoint A∗: C∞
c (M1) →
D′(M2) is deﬁned by the identity
⟨Au, v⟩L2(M1) = ⟨u, A∗v⟩L2(M2)
for all
u ∈C∞
c (M2), v ∈C∞
c (M1).
The Schwartz kernel of A∗is given by KA∗(y, x) = KA(x, y).
• Smoothing operators:
We say that A is smoothing if it is sequentially continuous E′(M2) →
C∞(M1). This is equivalent to
KA ∈C∞(M1 × M2).
• Regular operators:
We say that A is regular if it is sequentially continuous C∞
c (M2) →
C∞(M1) and the adjoint A∗is sequentially continuous C∞
c (M1) →C∞(M2);
note that such A maps E′(M2) →D′(M1).
• Compactly supported operators:
We say that A is compactly supported if KA is compactly supported, that
is A maps C∞(M2) →E′(M1).
490A. DISTRIBUTIONS ON MANIFOLDS AND SCHWARTZ KERNELS
• Properly supported operators:
We say that A is properly supported if for each χ1 ∈C∞
c (M1), there
exists χ2 ∈C∞
c (M2) such that
χ1A = χ1Aχ2
and same property holds for A∗.
If A is properly supported then A maps C∞(M2) →D′(M1) and C∞
c (M2) →
E′(M1).
Being properly supported can be formulated in terms of the support of
KA: if π1(x, y) = x, π2(x, y) = y, x ∈M1, y ∈M2 then A is properly
supported if
πj : supp KA →Mj, j = 1, 2, are proper maps.
(A map is proper if a pre-image of any compact set is compact.)
If A = A(h) is a family of operators depending on some parameter h,
then the support properties is understood in the sense independent of h.
If A : C∞
c (M2) →D′(M1), B : C∞
c (M3) →D′(M2) are two operators
and at least one of them is properly supported and regular, then the product
AB : C∞
c (M3) →D′(M1) is well-deﬁned. In particular, regular properly
supported operators on some manifold M form an algebra.
• Locally ﬁnite collections of sets
We say that a collection of open subsets {Uj ⊂M} is locally ﬁnite if
for each compact set K ⊂M, we have Uj ∩K = ∅for all but ﬁnitely many
indices j. We only work with paracompact manifolds, which implies that
any locally ﬁnite collection is at most countable.
Appendix B
