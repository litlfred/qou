---
doc_id: arxiv-1609.03550v3
doc_title: "MATHEMATICAL STUDY OF SCATTERING RESONANCES"
section_id: sec-006-21-the-free-resolvent
section_title: "The free resolvent"
section_number: 2.1
pages: 14-16
source_pdf: 1609.03550v3.pdf
source_sha256: d9b63faf88f4c84d
toc_source: outline
doc_brief: "MATHEMATICAL STUDY OF SCATTERING RESONANCES — 25 sections: Front matter; Introduction; Motivation from quantum mechanics"
---
L2(R3). We consider its resolvent, writing the spectral parameter as λ2. For Im λ > 0,
R0(λ)f(x) =
Z
R3 R0(λ, x, y)f(y)dy,
f ∈L2(R3),
(2.1)
and we have an explicit formula for the Schwartz kernel of R0(λ):
R0(λ, x, y) =
eiλ|x−y|
4π|x −y|.
(2.2)
(Since R0(λ, x, y) depends only on |x−y| due to translation and rotation invariance of
−∆, this can be seen using polar coordinates; see see [DZ, Theorem 3.3] for a diﬀerent
derivation.)
From this we see that (2.1) makes sense for any λ ∈C and any compactly supported
f (for instance f ∈L2
comp(R3)) and R0(λ)f is then a function locally in L2, R0(λ)f ∈
L2
loc(R3). In other words,
R0(λ) : L2(R3) →L2(R3),
Im λ > 0,
(2.3)
has a holomorphic continuation,
R0(λ) : L2
comp(R3) →L2
loc(R3),
λ ∈C.
(2.4)
This, and the connection to the wave equation, explains why we took λ as our param-
eter. The mapping property (2.4) remains valid in all odd dimensions while in even
dimensions continuation has to be made to the inﬁnitely sheeted logarithmic plane.
In quantum scattering (as opposed to scattering of classical waves) the usual spectral
parameter z = λ2 is more natural in which case the continuation is from C \ [0, ∞)
through the cut [0, ∞).
We have the following formula which will be useful later:
R0(λ) −R0(−λ) = iλ
2 E(¯λ)∗E(λ),
λ ∈C,
E(λ) : L2(R3) →L2
loc(S2),
E(λ)g(ω) := 1
2π
Z
R3 e−iλ⟨x,ω⟩g(x)dx,
(2.5)
where L2(S2) is deﬁned using the standard measure on the sphere. This follows from
(2.2) and the elementary identity
R
S2 e−i⟨y,ω⟩dω = −2iπ(ei|y| −e−i|y|)/|y|, see [DZ,
Lemma 3.2]. In view of the spectral decomposition based on the Fourier transform,
f = 1
2π
Z ∞
0
E(λ)∗E(λ)fλ2dλ,
−∆f = 1
2π
Z ∞
0
λ2E(λ)∗E(λ)fλ2dλ,
(2.6)
f ∈C∞
c (R3), formula (2.5) is a special case of the Stone formula relating resolvents
and spectral measures [DZ, (B.1.12)].
SCATTERING RESONANCES
15
The spectral decomposition (2.6) and (2.5) is one way to see the relation of R0(λ)
with the wave equation: for f ∈C∞
c (R3)
sin t
√
−∆
√
−∆
f = 1
2π
Z ∞
0
sin tλ E(λ)∗E(λ)f λ dλ
= 1
πi
Z ∞
0
sin tλ (R0(λ) −R0(−λ))f dλ
= 1
πi
Z ∞
0
eitλ −e−itλ
2i
(R0(λ) −R0(−λ))f dλ
= 1
2π
Z
R
e−itλR0(λ)f dλ −1
2π
Z
R
e−itλR0(−λ))f dλ.
(2.7)
For t > 0 we can deform R in the second integral to the contour R −iγ, γ > 0. By
letting γ →+∞we then see that
sin t
√
−∆
√
−∆
f = 1
2π
Z
R
e−iλtR0(λ)fdλ,
t > 0,
f ∈C∞
c (R3).
(2.8)
(The integrals above converge only in the distributional sense and hence one should
ﬁrst “integrate” both sides against ϕ(t) ∈C∞
c ((0, ∞)) and then deform the contour.)
When combined with (2.2) we obtain the Schwartz kernel of sin(t
√
−∆)/
√
−∆,
sin t
√
−∆
√
−∆
(x, y) = δ(t −|x −y|)
4πt
,
t > 0.
(2.9)
which gives Kirchhoﬀ’s formula
sin t
√
−∆
√
−∆
f(x) =
1
4πt
Z
∂B(x,t)
f(y)dσ(y),
t > 0.
The important feature of (2.9) is the support property of the Schwartz kernel: it
vanishes outside of the light cone |x −y| = t. That is the sharp Huyghens principle
valid in all odd dimensions greater than one and violated in even dimensions.
We conclude this section with
Theorem 1. Let ∆= P3
j=1 ∂2
xj be the Laplacian in R3. Then the resolvent
R0(λ) := (−∆−λ2)−1 : L2(R3) →L2(R3),
Im λ > 0,
extends holomorphically to C as an operator
R0(λ) : L2
comp(R3) →L2
loc(R3).
Moreover, for any ρ ∈C∞
c (B(0, R); [0, 1]) we have
∥ρR0(λ)ρ∥L2→Hj ≤Ce2R(Im λ)−(1 + |λ|)j−1,
j = 0, 1,
(2.10)
where C depends only on ρ.
16
MACIEJ ZWORSKI
Proof. To see (2.10) we apply the (distributional) Fourier inversion formula to (2.8).
That gives
R0(λ) =
Z ∞
0
eiλtU(t)dt,
U(t) := sin t
√
−∆
√
−∆
.
Since the Schwartz kernel (2.9) is supported on |x −y| = t and ρ is supported in
|x| < R we can also have
ρR0(λ)ρ =
Z 2R
0
eiλtρU(t)ρdt.
(2.11)
To use this to prove (2.10), we note that
∥U(t)∥L2→H1 ≃∥U(t)∥L2→L2 + ∥
√
−∆U(t)∥L2→L2 = sup
λ∈R
| sin tλ|
|λ|
+ sup
λ∈R
| sin tλ|
= 1 + |t|.
This and (2.11) give the bound (2.10) for j = 1. For j = 0 we write (noting that
U(0) = 0)
λρR0(λ)ρ =1
i
Z 2R
0
∂t(eiλt)ρU(t)ρdt = −1
i
Z 2R
0
eiλtρ∂tU(t)ρdt .
Since ∂tU(t) = cos t
√
−∆is uniformly bounded on L2, the bound (2.10) for j = 0
follows.
□
