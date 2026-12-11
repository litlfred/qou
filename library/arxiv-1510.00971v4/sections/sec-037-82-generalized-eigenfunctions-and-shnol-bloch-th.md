---
doc_id: arxiv-1510.00971v4
doc_title: "AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS"
section_id: sec-037-82-generalized-eigenfunctions-and-shnol-bloch-th
section_title: "Generalized eigenfunctions and Shnol'-Bloch theorems"
section_number: 8.2
pages: 61-63
source_pdf: 1510.00971v4.pdf
source_sha256: 456f1fff4cb8bf15
toc_source: outline
doc_brief: "AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS — The article surveys the main topics, techniques, and results of the theory of periodic operators arising in mathemati- cal physics and other areas."
---
One of the consequences of the Floquet theory is that for periodic
elliptic operators H detecting whether λ is in the spectrum is equiv-
alent to existence of a non-trivial Bloch solution u with a real quasi-
momentum k of the equation Hu = λu. Since the solution is not square
integrable, we would call it a generalized eigenfunction. Since one
can easily come up with a generalized eigenfunction (just an exponent)
of Laplace operator for arbitrary λ ∈C, it is clear that existence of
a growing generalized eigenfunction does not mean being on the spec-
trum. However, Bloch solutions with real quasimomenta are bounded,
one can ask whether presence of a bounded generalized eigenfunction
detects the spectrum. This is indeed the case and the following Bloch
theorem (probably never proven by Bloch) holds:
Theorem 8.1.
[245, Section 4.3] Existence of a non-trivial bounded
solution of a periodic elliptic equation Hu = λu implies existence of a
Bloch solution with a real quasi-momentum, and thus λ ∈σ(H).
62
PETER KUCHMENT
Indeed, a stronger type of result is known, the so called Shnol’
Theorem [84,175,245,347,354], which holds also in non-periodic case.
Its simplest version is:
Theorem 8.2. If for any ϵ > 0 there exists a non-trivial generalized
eigenfunction uϵ with the estimate
(8.1)
|uϵ(x)| ≤eϵ|x|,
then λ ∈σ(H).
Moreover, the following stronger version holds:
Theorem 8.3. If for some a > 0 there exists a non-trivial generalized
eigenfunction u with the estimate
(8.2)
|u(x)| ≤ea|x|,
then dist (λ, σ(H)) ≤C
√
e2a −1, where C depends only on the operator
H.
The detailed (although somewhat outdated) discussion of the Shnol’
type can be found in [175, Section 54].
In the periodic elliptic case one can formulate a stronger version [245,
Theorem 4.3.1]:
Theorem 8.4. Let L(x, D) be a scalar periodic elliptic operator with
smooth coeﬃcients in Rn. If Lu = 0 has a non-zero solution satisfying
the inequality
(8.3)
|f(x)| ≤Cea P |xj|
for some a > o, then it also has a Bloch solution with a quasimomentum
k such that ℑkj ≤a for all j = l, ..., n, that is, a Bloch solution that
also satisﬁes (8.3).
In other words, there is a complex quasi-momentum vector, whose
distance to the unit torus (and thus dist (λ, σ(H))) can be estimated
from above.
Remark 8.5. The Shnol’ theorem stated with the point-wise estimates
like in (8.3) fails in non-euclidean situation. E.g., the hyperbolic Lapla-
cian has a bounded generalized eigenfunction for λ = 0, although 0
is not in the spectrum. Analogous situation occurs for operator on
trees. However, analysis of the proof (e.g., in [175]) shows that in fact
only an integrated (L2) estimate of growth is used, which implicitly
incorporates the rate of the ball volume growth. Thus, there is an L2-
version that holds even when the volume of the ball grows exponentially
(see [28, Section 3.2] for the graph case).
AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS
63
For further discussions of generalized eigenfunction expansions the
reader can refer to [25,26,227] and references therein.
