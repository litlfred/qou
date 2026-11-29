---
doc_id: arxiv-0706.0137v1
doc_title: "Resurgent functions and splitting problems"
section_id: sec-001-11-formal-borel-transform
section_title: "Formal Borel transform"
section_number: 1.1
pages: 3-3
source_pdf: 0706.0137v1.pdf
source_sha256: 8cc1fa123896c2c9
toc_source: inferred
doc_brief: "Resurgent functions and splitting problems — The present text is an introduction to ´Ecalle’s theory of resurgent functions and alien calculus, in connection with problems of exponentially small"
---
Formal Borel transform
A resurgent function can be viewed as a special kind of power series, the radius of convergence of
which is zero, but which can be given an analytical meaning through Borel-Laplace summation.
It is convenient to deal with formal series “at inﬁnity”, i.e. with elements of C[[z−1]]. We denote
by z−1C[[z−1]] the subset of formal series without constant term.
Deﬁnition 1 The formal Borel transform is the linear operator
B : ˜ϕ(z) =
X
n≥0
cnz−n−1 ∈z−1C[[z−1]] 7→
ˆϕ(ζ) =
X
n≥0
cn
ζn
n! ∈C[[ζ]].
(1)
Observe that if ˜ϕ(z) has nonzero radius of convergence, say if ˜ϕ(z) converges for |z−1| < ρ,
then ˆϕ(ζ) deﬁnes an entire function, of exponential type in every direction: if τ > ρ−1, then
| ˆϕ(ζ)| ≤const eτ|ζ| for all ζ ∈C.
Deﬁnition 2 For any θ ∈R, we deﬁne the Laplace transform in the direction θ as the linear
operator Lθ,
Lθ ˆϕ(z) =
Z eiθ∞
0
ˆϕ(ζ) e−zζ dζ.
(2)
Here, ˆϕ is assumed to be a function such that r 7→ˆϕ(r eiθ) is analytic on R+ and | ˆϕ(r eiθ)| ≤
const eτr. The function Lθ ˆϕ is thus analytic in the half-plane ℜe(z eiθ) > τ (see Figure 1).
Recall that z−n−1 =
R +∞
0
ζn
n! e−zζ dζ for ℜe z > 0, thus
z−n−1 = Lθ
ζn
n!

,
ℜe(z eiθ) > 0.
(3)
(For that reason, B is sometimes called “formal inverse Laplace transform”.) As a consequence,
if ˆϕ is an entire function of exponential type in every direction, that is if ˆϕ = B ˜ϕ with ˜ϕ(z) ∈
z−1C{z−1}, we recover ˜ϕ from ˆϕ by applying the Laplace transform: it can be shown1 that
Lθ ˆϕ(z) = ˜ϕ(z) for all z and θ such that ℜe(z eiθ) is large enough.
