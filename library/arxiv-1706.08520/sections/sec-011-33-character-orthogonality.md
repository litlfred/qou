---
doc_id: arxiv-1706.08520v1
doc_title: "Typeset in JHEP format IPMU17-0083"
section_id: sec-011-33-character-orthogonality
section_title: "Character orthogonality"
section_number: 3.3
pages: 23-24
source_pdf: 1706.08520v1.pdf
source_sha256: e54cd4b54826eea8
toc_source: outline
---
For a compact Lie group, the characters of the irreps are orthonormal with respect to
integration over the group:
∫
dµGχ∗
R1(g)χR2(g) =δR1R2, (3.25)
where dµG is the invariant measure (Haar measure) onG. When the integrand is a class
function (conjugation invariant)—as clearly is the case for characters—the Haar measure
can be restricted to the torus and is given by the Weyl integration formula (see appendix B):
∫
dµG→ 1
|W|
∮ ∏
i
dxi
2πixi
∏
α∈rt(G)
(1−xα). (3.26)
The product over α ∈ rt(G) is taken over all the roots of G, |W| is the order of the
Weyl group, and the contours are taken along|xi| = 1. We use the shorthand notation
18The characters for all short unitary conformal irreps are given in eqs. (3.25)-(3.27) and (3.32)-(3.34)
of [41]. Here we only summarize the results, and refer the reader to [41] for the proof.
– 21 –
xα≡xα1
1 ··· xαr
r for α = (α1,··· ,αr). The above can be simpliﬁed to a product over only
the positive roots, see eq. (B.11), which is quite useful for practical calculations. The Haar
measures for the classical groups are tabulated in appendix B.
The above results do not immediately generalize to non-compact groups, such as the
conformal group. However, for the speciﬁc representations ofSO(d + 2, C) we use in this
work, there is a notion of character orthogonality that we can make use of. As we work in a
free ﬁeld limit, the scaling dimension of operators coincides with the canonical dimension.
Ind≥ 2 dimensions, this implies that all values of∆ are positive, half-integer. In this case,
the charactersχ(d)
[∆;l] deﬁned in eq. (3.21) with∆∈ Z/2 are orthonormal with respect to
integration over the maximal compact subgroup ofSO(d + 2, C), namelySO(d + 2):
∫
dµ χ(d)∗
[∆;l](q;x)χ(d)
[∆′;l′](q;x) =
∫
dµ χ(d)
[∆;l]
(
q−1;x−1)
χ(d)
[∆′;l′](q;x) =δ∆∆′δll′, (3.27)
where the Haar measuredµ (restricted to the torus) is given by19
∫
dµ =
∮ dq
2πiq
∫
dµSO(d)(x) 1
P (d)(q;x)P (d)(q−1;x−1). (3.28)
With the explicit expression of the character in eq. (3.21), it is trivial to check that
eq. (3.27) holds (using eq. (3.25) for theSO(d) characters). We emphasize that the modiﬁed
characters ~χ for short irreps arenot orthonormal with respect to this measure, as can be
seen from the fact that the~χ are linear combinations of theχ. We will have to carefully
account for this non-orthonormality.
As a technical matter, one has to keep in mind the covering groupSpin(d + 2, C) in
applying the contour integrals of eqs. (3.26) and (3.28). In particular, if the theory under
consideration has either half-integer scaling dimensions or spinors, then we are in the double
cover Spin(d + 2, C) of SO(d + 2, C). In the characters, this appears as possible square
roots of the argumentsq and x. For simplicity of discussion, let us focus on half-integer
scaling dimensions. Then the integral overq = eiθq, needs to be extended to the double
cover:
∮
|q|=1
dq
2πiqf(q) =
∫ 2π
0
dθq
2πf(q) →
∫ 4π
0
dθq
4πf(q) =
∮
|q|=1
dq
2πiqf(q2), (3.29)
that is, one leaves thedq/(2πiq) piece alone and replacesq→ q2 everywhere else in the
integrand.
