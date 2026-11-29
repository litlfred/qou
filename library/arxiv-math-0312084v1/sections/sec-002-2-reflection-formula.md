---
doc_id: arxiv-math-0312084v1
doc_title: "Noncommutative Hypergeometry"
section_id: sec-002-2-reflection-formula
section_title: "Reflection formula"
section_number: 2
pages: 2-3
source_pdf: 0312084.pdf
source_sha256: c075407b261434de
toc_source: outline
doc_brief: "Noncommutative Hypergeometry — A certain special function of the generalized hypergeometric vari- ety is shown to fulﬁll a host of useful noncommutative identities."
---
Recall the classical formula
Γ(z)Γ(1 −z) =
π
sin πz ,
which says that reﬂection about the point 1/2 reduces the Gamma function to an
elementary one. The same happens to be true of the γ-function except the natural
NONCOMMUTATIVE HYPERGEOMETRY
3
reﬂection point is now (1 + τ)/2. Indeed, since poles and zeros of the γ-function
are symmetric to each other about the said point, the product
G(z) = γ(z)γ(1 + τ −z)
has none of either. It might then equal a Gaussian exponential, and so it turns out.
By one of equations (2) we have
G(z + τ)
G(z)
= γ(z + τ)γ(1 −z)
γ(z)γ(1 + τ −z) =
1 −e −2iπz
1 −e −2iπ(τ−z) = −e −2iπz,
and by the other G(z + 1)/G(z) = · · · = −e 2iπz/τ. Since the same equations are
solved by e iπz(1+τ−z)/τ, we have
G(z) = e iπz(1+τ−z)/τ × an elliptic function with periods 1 and τ ,
but without zeros nor poles on either side, that elliptic factor can only be con-
stant. Set z = 1 to show that that constant equals −γ(1)γ(τ), then set z = 0 in
equations (2) to show that
γ(τ) = 2iπ Res γ(z)|z=0 = τ γ(1) .
Hence the anticipated ‘reﬂection formula’:
(5)
γ(z)γ(1 + τ −z) = −τ γ(1)2 e iπz(1+τ−z)/τ.
This is good enough in this context, yet the question remains whether γ(1) could
be evaluated in absolute terms. Those familiar with Dedekind’s eta function should
already know because
γ(1) =
(q 2; q 2)∞
(q −2/τ 2; q −2/τ 2)∞
=
e −iπτ/12 η(τ)
e iπ/12τ η(−1/τ) ,
but the rest of us will have to wait until Section 4.
