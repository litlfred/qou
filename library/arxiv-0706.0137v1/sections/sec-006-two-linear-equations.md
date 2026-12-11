---
doc_id: arxiv-0706.0137v1
doc_title: "Resurgent functions and splitting problems"
section_id: sec-006-two-linear-equations
section_title: "Two linear equations"
section_number: null
pages: 6-8
source_pdf: 0706.0137v1.pdf
source_sha256: 8cc1fa123896c2c9
toc_source: inferred
doc_brief: "Resurgent functions and splitting problems — The present text is an introduction to ´Ecalle’s theory of resurgent functions and alien calculus, in connection with problems of exponentially small"
---
Let us illustrate this on two simple equations:
˜ϕ(z + 1) −˜ϕ(z) = a(z),
a(z) ∈z−2C{z−1} given,
(5)
˜ψ(z + 1) −2 ˜ψ(z) + ˜ψ(z −1) = b(z),
b(z) ∈z−3C{z−1} given.
(6)
The corresponding equations for the formal Borel transforms are
(e−ζ −1) ˆϕ(ζ) = ˆa(ζ),

4 sinh2 ζ
2

ˆψ(ζ) = ˆb(ζ).
Figure 4: Borel-Laplace summation for the diﬀerence equation (5).
Here the power series ˆa(ζ) and ˆb(ζ) converge to entire functions of bounded exponential type
in every direction, vanishing at the origin; moreover ˆb′(0) = 0. We thus get in C[[ζ]] unique
solutions ˆϕ(ζ) = ˆa(ζ)/(e−ζ −1) and ˆψ(ζ) = ˆb(ζ)/

4 sinh2 ζ
2

, which converge near the origin
and deﬁne meromorphic functions, the possible poles being located in 2πi Z∗.
The original equations thus admit unique solutions ˜ϕ = B−1 ˆϕ and ˜ψ = B−1 ˆψ in z−1C[[z−1]].
For each of them, Borel-Laplace summation is possible and we get two natural sums, associated
with two sectors:
ϕ+(z) = Lθ ˆϕ(z),
θ ∈

−π
2 , π
2

,
ϕ−(z) = Lθ′ ˆϕ(z),
θ′ ∈
π
2 , 3π
2

,
and similarly ˆψ(ζ) gives rise to ψ+(z) and ψ−(z).
The functions ϕ+ and ψ+ are solutions of (5) and (6), analytic in a domain of the form
D+ = C \ { dist(z, R−) ≤τ }. The solutions ϕ−and ψ−are deﬁned in a symmetric domain D−
(see Figure 4). The intersection D+ ∩D−has two connected components, { ℑm z < −τ } and
{ ℑm z > τ }. In the case of equation (5) for instance, the exponentially small diﬀerence ϕ+−ϕ−
in the lower component is related to the singularities of ˆϕ in 2πi N∗; it can be exactly computed
by the resiuduum formula: the singularity at ω = 2πim yields a contribution
Aω e−ωz,
with Aω = −2πi ˆa(ω)
(the modulus of which is |Aω|e2πm ℑm z, which is exponentially small for ℑm z →−∞); the
diﬀerence (ϕ+ −ϕ−)(z) =
R eiθ∞
eiθ′∞ˆϕ(ζ) e−zζ dζ is simply the sum of these contributions:
ϕ+(z) −ϕ−(z) =
X
ω∈2πi N∗
Aω e−ωz,
ℑm z < −τ
(7)
as is easily seen by deforming the contour of integration (choose θ and θ′ close enough to π/2
according to the precise location of z, and push the contour of integration upwards). Symmetri-
cally, the diﬀerence in the upper component can be computed from the singularities in −2πi N∗.
Note: ϕ+(z) is the unique solution of (5) which tends to 0 when ℜe z →+∞and can be written
as −P
k≥0 a(z + k), and ϕ−(z) = P
k≥1 a(z −k) is the unique solution which tends to 0 when
ℜe z →−∞; the diﬀerence deﬁnes two 1-periodic functions, the Fourier coeﬃcients of which
can be expressed in term of the Fourier transform of a(±iρ + z) (take ρ > 0 large enough).
One recovers the previous formula for the diﬀerence by using the integral representation for the
Borel transform to compute the numbers ˆa(ω).
