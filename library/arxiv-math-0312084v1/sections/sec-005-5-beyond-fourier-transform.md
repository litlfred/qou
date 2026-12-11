---
doc_id: arxiv-math-0312084v1
doc_title: "Noncommutative Hypergeometry"
section_id: sec-005-5-beyond-fourier-transform
section_title: "Beyond Fourier transform"
section_number: 5
pages: 5-6
source_pdf: 0312084.pdf
source_sha256: c075407b261434de
toc_source: outline
doc_brief: "Noncommutative Hypergeometry — A certain special function of the generalized hypergeometric vari- ety is shown to fulﬁll a host of useful noncommutative identities."
---
Write
γ(z −ζ)
γ(1 + τ −ζ) = γ(y + z −ζ)
γ(1 + τ −ζ)
γ(z −ζ)
γ(y + z −ζ)
and take Fourier transform of both sides (using the tau-binomial theorem (7) twice
directly and once in reverse, and the fact that Fourier transform of a product is a
convolution of Fourier transforms of its factors) to obtain
γ(x)γ(y)γ(z)
γ(x + z)γ(y + z) = γ(1)
Z
SE
NW
dζ
e 2iπζz/τ γ(x −ζ)γ(y −ζ)
γ(x + y + z −ζ)γ(1 + τ −ζ) .
This looks very like the τ-binomial theorem (7) and obviously reduces to the latter
as either x or y go southeast – yet the right hand side is no longer a Fourier integral
of course. So, the longer answer to the question of the previous section is that
extension of the tau-binomial theorem (7) is possible after all, but it turns out to
be an ‘addition theorem’ rather than Fourier integral. How about another extension
then?
Use the reﬂection formula (5) a few times and change variables so that the above
formula takes a more transparent form
(10)
γ(ν + µ)γ(ν + κ)γ(µ)γ(κ)
γ(ν + µ + κ)
= −
1
τ γ(1)
Z
SE
NW
dζ e 2iπζ(ν+ζ)/τ γ(ν + ζ)γ(µ −ζ)γ(κ −ζ)γ(ζ) ,
in which it unmistakably resembles the addition theorem for binomial coeﬃcients3
(n + m + k)!
(n + m)!(n + k)!m!k! =
X
j
1
(n + j)!(m −j)!(k −j)!j! .
Then, since the latter is known to have exactly one extension in the shape of Pfaﬀ-
Saalsch¨utz’s sum
(n + l + k)!(n + m + k)!(n + m + l)!
(n + m)!(n + l)!(n + k)!m!l!k!
=
X
j
(n + m + l + k −j)!
(n + j)!(m −j)!(l −j)!(k −j)!j! .
it is a safe educated guess that the γ-function satisﬁes a similar ‘ultimate integral
identity’
(11)
γ(ν + µ)γ(ν + λ)γ(ν + κ)γ(µ)γ(λ)γ(κ)
γ(ν + λ + κ)γ(ν + µ + κ)γ(ν + µ + λ)
= −
1
τ γ(1)
Z
SE
NW
dζ e 2iπζ(ν+ζ)/τ γ(ν + ζ)γ(µ −ζ)γ(λ −ζ)γ(κ −ζ)γ(ζ)
γ(ν + µ + λ + κ −ζ)
– at least safe enough not to bother verifying it just yet. We will do it anyway in
the noncommutative part, which now begins.
3Just in case, this expresses equality of coeﬃcients of wm in both hand sides of the formula
(1 + w)n+m+k = (1 + w)n+m(1 + w)k.
6
A. YU. VOLKOV
