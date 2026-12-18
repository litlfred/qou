---
doc_id: arxiv-1706.08520v1
doc_title: "Typeset in JHEP format IPMU17-0083"
section_id: sec-044-b2-the-measures-for-the-classical-lie-groups
section_title: "B.2 The measures for the classical Lie groups"
section_number: null
pages: 86-88
source_pdf: 1706.08520v1.pdf
source_sha256: e54cd4b54826eea8
toc_source: outline
---
The root systems for classical Lie groups are contained in any group theory textbook, so it
is very simple to write down the Haar measures when restricted to the torus. For reference,
we record these measures here. First we record them as the the product over all roots (with
an overall|W|−1 factor), and then as a product only over the positive roots (without the
|W|−1 factor). We use that the measure on the torus,dµT, is as in eq. (B.4); we omit the
measure dµG/T below since it is never necessary for our analyses (since we only ever deal
with class functions).
When restricted to the torus, the group measure is given as the measure on the torus
times a product of the roots of the group.
∫
dµG = 1
|W|
∮
|xi|=1
r∏
i=1
dxi
2πixi
∏
α∈rt(G)
(
1−xα)
(B.12)
SU (r + 1): The Weyl group isSr+1 and the measure is
dµSU (r+1) = 1
(r + 1)!
r∏
i=1
dxi
2πixi
∏
1≤i<j≤r+1
(
1− xi
xj
)(
1− xj
xi
)
(B.13)
where xr+1≡
r∏
i=1
1
xi
.
SO(2r + 1): The Weyl group isSr ⋉Zr
2 and the measure is
dµSO(2r+1) = 1
r!2r
r∏
i=1
dxi
2πixi
r∏
i=1
(
1−xi
)(
1− 1
xi
)
×
∏
1≤i<j≤r
(
1−xixj
)(
1− xi
xj
)(
1− 1
xixj
)(
1− xj
xi
)
(B.14)
Sp(2r): The Weyl group isSr ⋉Zr
2 and the measure is
dµSp(2r) = 1
r!2r
r∏
i=1
dxi
2πixi
r∏
i=1
(
1−x2
i
)(
1− 1
x2
i
)
×
∏
1≤i<j≤r
(
1−xixj
)(
1− xi
xj
)(
1− 1
xixj
)(
1− xj
xi
)
(B.15)
SO(2r): The Weyl group isSr ⋉ (Zr
2/Z2) and the measure is
dµSO(2r) = 1
r!2r−1
r∏
i=1
dxi
2πixi
×
∏
1≤i<j≤r
(
1−xixj
)(
1− xi
xj
)(
1− 1
xixj
)(
1− xj
xi
)
(B.16)
– 84 –
Restricting only to the positive roots, as in eq. (B.11), the measures for the classical
groups are
dµSU (r+1) =
r∏
i=1
dxi
2πixi
∏
1≤i<j≤r+1
(
1− xi
xj
)
, (B.17a)
dµSO(2r+1) =
r∏
i=1
dxi
2πixi
r∏
i=1
(
1−xi
) ∏
1≤i<j≤r
(
1−xixj
)(
1− xi
xj
)
, (B.17b)
dµSp(2r) =
r∏
i=1
dxi
2πixi
r∏
i=1
(
1−x2
i
) ∏
1≤i<j≤r
(
1−xixj
)(
1− xi
xj
)
, (B.17c)
dµSO(2r) =
r∏
i=1
dxi
2πixi
∏
1≤i<j≤r
(
1−xixj
)(
1− xi
xj
)
, (B.17d)
where, as above, forSU (r + 1) we deﬁnexr+1≡∏r
i=1x−1
i .
– 85 –
