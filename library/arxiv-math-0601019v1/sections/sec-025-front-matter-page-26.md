---
doc_id: arxiv-math-0601019v1
doc_title: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006"
section_id: sec-025-front-matter-page-26
section_title: "Front matter (page 26)"
section_number: null
pages: 26-26
source_pdf: 0601019v1.pdf
source_sha256: c08f79d3b76a8398
toc_source: inferred
doc_brief: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006 — Periodic Schur process is a generalization of the Schur proc ess intro- duced in [OR1] (math.CO/0107056)."
---
26 ALEXEI BORODIN
Comments. 1. The limit correlation functions as functions on Z⊔· · · ⊔Z (N copies)
are invariant with respect to the simultaneous shifts of all variables .
2. It will be clear from the proof that a slightly more general statem ent is true:
For several groups of variables {x(m)
k (t)}nm
k=1,m = 1,...,M , such that rx(m)
k →γm,
the pairwise distances inside every group are independent of t, and the distances
between diﬀerent groups tend to inﬁnity:
x(m)
i (t) −x(m)
j (t) = x(m)
i −x(m)
j , min
i,j
⏐⏐x(m1)
i (t) −x(m2)
j (t)
⏐⏐ → ∞ for m1 ⁄=m2,
the limit of the dynamical correlation functions of the shift-mixed pr ocess is the
product of determinants:
lim
t→1
ρshift
n
(
{τ (m)
i ,x (m)
i (t)}1≤i≤nm, 1≤m≤M
)
=
M∏
m=1
det
[
K(z,γm)
τ (m)
i ,τ (m)
j
(x(m)
i −x(m)
j )
]nm
i,j=1
,
and the same is true for the correlation functions of the periodic Sc hur process with
z = 1 in the right-hand side of the formula above. Roughly speaking, th is means
that particles become independent as the distance between them g rows.
3. The global limit density function mentioned in the beginning of the se ction is
equal to
ρ(z)(γ) = 1
2πi
∮
|ζ|=1
1
1 +z−1eγ−∑
n≥1(Anζ−n+Bnζn)
dζ
ζ
for the shift-mixed process, and to ρ(1)(γ) for the unmixed process. This formula has
the following corollary: If one assumes the existence of the limit shap e, as t → 1,
of the random Young diagrams λ(τ ) distributed according to the periodic Schur
process, then this limit shape can be easily guessed. Denote by i andj the row and
column coordinates on the diagrams and introduce new coordinates u = r(j −i)
and v = r(i +j). Then the equation for the boundary of the hypothetical limit
shape has the form
v(u) = u + 2
∮
|ζ|=1
ln
(
1 +e−u+∑
n≥1(Anζ−n+Bnζn)
)dζ
ζ .
This formula follows from the relation ρ(u) = 1
2 (1 −v′(u)), see [BOO, Remark 1.7]
for an explanation.
4. In the case of the uniform measure on partitions, when the spec ializations
a[k],b [k] are trivial, Theorem 3.1 (or rather its extended version from Comm ent 1
above) coincides with Theorem 7 of [O1]. In this case the limit correlatio n kernel
degenerates:
K(z,γ )
σ,τ (d) =
{ δ0d · (1 +z−1eγ)−1, σ ≤τ,
−δ0d · (1 +ze−γ)−1, σ >τ.
For the uniform measure the limit shape does exist, see [V], and the fo rmula for
v(u) from the previous comment produces the correct answer: v(u) = u + 2 ln(1 +
e−u) or e
v−u
2 +e
u+v
2 = 1.
Proof of Theorem 3.1. (i) We start with the integral representation of the correla-
tion kernel for the shift-mixed process from Remark 2.4. Replacing the integration
variableη byξ =ζη we obtain
K(σ,x ;τ,y ) = −
∏
n≥1(1 −tn)3
θ3(z;t) (2πi)2
∮
|ζ|=1
∮
|ξ|=1±ǫ
F (σ,ζ )
F (τ,ζξ−1)
θ3(zξ;t)
θ3(−ξt− 1
2 ;t)
dζdξ
ζx−y+1ξy+ 1
2
,
