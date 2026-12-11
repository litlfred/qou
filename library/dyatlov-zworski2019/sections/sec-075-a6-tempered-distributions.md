---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-075-a6-tempered-distributions
section_title: "A.6. Tempered distributions"
section_number: null
pages: 487-488
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
487
then
(A.5.1)
F(t) ≤A(t) +
Z t
0
B(s)A(s)e
R t
s B(σ)dσds.
• Young’s Inequality states that if
1
p + 1
q = 1
r + 1,
1 ≤p, q, r ≤∞.
then for f ∈Lp(Rn) and g ∈Lq(Rn),
(A.5.2)
∥f ∗g∥Lr ≤∥f∥Lp∥g∥Lq,
∥h∥Lm :=
Z
Rn |h(x)|mdx
 1
m
• Schur’s estimate states that if
Ku(x) :=
Z
Y
K(x, y)u(y)dy,
x ∈X
then
(A.5.3)
∥K∥2
L2→L2 ≤sup
x∈X
Z
|K(x, y)|dy × sup
y∈Y
Z
|K(x, y)|dx.
when the right hand side is ﬁnite.
• Interpolation estimate:
For m ≤ℓ≤p, there exists C such that
(A.5.4)
sup
|α|=ℓ
∥∂αf∥L∞≤C
 
sup
|α|=m
∥∂αf∥L∞
! p−ℓ
p−m 
sup
|α|=p
∥∂αf∥L∞
! ℓ−m
p−m
.
A.6. TEMPERED DISTRIBUTIONS
A standard reference for this section is [H¨oI, §7.1].
• The Schwartz space is deﬁned as
S = S (Rn) :=
{ϕ ∈C∞(Rn) | sup
Rn |xα∂βϕ| < ∞for all multiindices α, β}.
We say that
ϕj →ϕ
in S
if
sup
Rn |xα∂β(ϕj −ϕ)| →0
for all multiindices α, β
488A. DISTRIBUTIONS ON MANIFOLDS AND SCHWARTZ KERNELS
• We write S ′ = S ′(Rn) for the space of tempered distributions, which
is the dual of S = S (Rn). That is, u ∈S ′ if u : S →C is linear and
ϕj →ϕ in S implies u(ϕj) →u(ϕ).
Sometimes the distributional pairing is denoted by
(A.6.1)
u(ϕ) = ⟨u, ϕ⟩= ⟨u(x), ϕ(x)⟩.
We say
uj →u
in S ′
if
uj(ϕ) →u(ϕ)
for all ϕ ∈S .
• Fourier transform deﬁned by (A.2.2) is an continuous invertible oper-
ator on S and
F−1ϕ(x) =
1
(2π)n
Z
Rn ϕ(ξ)ei⟨x,ξ⟩dξ =
1
(2π)n Fϕ(−x).
The Fourier transform is deﬁned on S by duality:
for u ∈S ′ we deﬁne Fu ∈S by Fu(ϕ) := u(Fϕ).
