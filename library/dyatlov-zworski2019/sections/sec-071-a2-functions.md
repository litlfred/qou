---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-071-a2-functions
section_title: "A.2. Functions"
section_number: null
pages: 484-485
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
The support of a function is denoted “supp”, and a subscript “c” on a space
of functions means those with compact support.
• Partial derivatives:
∂xj :=
∂
∂xj
,
Dxj := 1
i
∂
∂xj
,
ϕxj = ∂xjϕ.
• Multiindex notation: A multiindex is a vector α = (α1, . . . , αn), the
entries of which are nonnegative integers. The size of α is
|α| := α1 + · · · + αn.
We then write for x ∈Rn:
xα := x1α1 . . . xnαn,
where x = (x1, . . . , xn). Also
∂α := ∂α1
x1 . . . ∂αn
xn ,
Dα := 1
i|α| ∂α1
x1 . . . ∂αn
xn .
If ϕ : Rn →R, then we write
∇ϕ = ∂ϕ := (ϕx1, . . . , ϕxn) = gradient.
• Poisson bracket: If f, g : R2n →R are C1 functions,
(A.2.1)
{f, g} := ⟨∂ξf, ∂xg⟩−⟨∂xf, ∂ξg⟩=
n
X
j=1
∂f
∂ξj
∂g
∂xj
−∂f
∂xj
∂g
∂ξj
.
