---
doc_id: arxiv-1510.00971v4
doc_title: "AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS"
section_id: sec-011-52-dispersion-relation-and-the-spectrum
section_title: "Dispersion relation and the spectrum"
section_number: 5.2
pages: 26-28
source_pdf: 1510.00971v4.pdf
source_sha256: 456f1fff4cb8bf15
toc_source: outline
doc_brief: "AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS — The article surveys the main topics, techniques, and results of the theory of periodic operators arising in mathemati- cal physics and other areas."
---
k ∈Rn. The operator H(k) being a self-adjoint elliptic operator in
sections of a linear bundle on the torus, implies
Lemma 5.2. For any k ∈Rn, the operator H(k) is bounded below and
has a discrete (real) spectrum
(5.2)
σ(H(k)) = {λj(k)|λ1(k) ≤λ2(k) ≤... ≤λd(k) ≤. . . 7→∞}.
Deﬁnition 5.3. The function λj(k) is called the jth band function.
Remark 5.4. Notice that for complex quasimomenta k, the spectrum
of H = −∆(k) + V is also discrete [4, pp.180-190], although labeling
the band functions becomes an issue.
The following statements held, due to the direct integral expansion
(4.17) of the operator, perturbation theory [218], and standard prop-
erties of analytic Fredholm operator-functions (e.g., [245,395,405]):
Theorem 5.5.
(1) The band functions are continuous and piece-wise analytic.
(2) The graph of the multiple-valued mapping
(5.3)
k ∈Rn 7→σ(H(k))
coincides with the dispersion relation (Bloch variety) BH of H.
(3) The latter claim also holds in the complex case, i.e. the graph
of the multiple-valued mapping
(5.4)
k ∈Cn 7→σ(H(k))
coincides with the complex dispersion relation (complex Bloch
variety) of H.
(4) The dispersion relation is Γ∗-periodic with respect to k and thus
it is suﬃcient to consider it only over the Brillouin zone B.
(5) The dispersion relation is symmetric (even) with respect to the
mapping k 7→−k. (This fails if the potential is not real.)
(6) The spectrum σ(H) is the range of the (real) dispersion relation,
i.e.
σ(H) =
[
k∈B
σ(H(k))
(5.5)
= {λ ∈R | ∃k ∈Rn, such that λ ∈σ(H(k))}
(5.6)
= {λ ∈R | ∃k ∈Rn, j ∈Z+, such that λ = λj(k)}.
(5.7)
The last statement of the theorem is a very general claim about
spectra of direct integrals of operators (see, e.g., [245,333]).
AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS
27
Figure 12. The dispersion relation of a non-free oper-
ator, drawn over a Brillouin zone.
In Fig.
12 one ﬁnds an example of the dispersion relation for a
non-zero potential:
The following remark is often very useful:
Lemma 5.6. Let S be a dense subset of the Brillouin zone B. Then
(5.8)
σ(H) =
[
k∈S
σ(H(k)).
In other words, if for some reason one wants to avoid some excep-
tional values of k (e.g., k = 0 causes troubles for the Maxwell operator),
one can avoid them by choosing an appropriate dense subset of quasi-
momenta.
We can now deﬁne the spectral bands of the operator H:
Deﬁnition 5.7. The segment
(5.9)
Ij := range(λj) = {λ ∈R | ∃k ∈Rn such that λ = λj(k)}
is the jth band of the spectrum σ(H).
Due to Γ∗-periodicity with respect to k, one can also write
(5.10)
Ij = {λ ∈R | ∃k ∈B such that λ = λj(k)}.
Corollary 5.8.
(1) Each band Ij is a ﬁnite closed interval, both of whose endpoints
tend to inﬁnity when j →∞.
(2) The bands cover the whole spectrum:
(5.11)
σ(H) =
[
j∈Z+
Ij.
28
PETER KUCHMENT
(3) The bands can11 overlap.
As it was in 1D, it is easy to check that for the free operator H =
−∆, BH is the union of the paraboloid λ = k2 and its Γ∗-shifts. One
can deduce from this (which requires highly non-trivial work involving
number theory (e.g., [318,324,359])) the following two theorems:
Theorem 5.9. Consecutive spectral bands of the free operator
overlap, and thus the spectrum of the free operator has no
gaps.
This is in a stark contrast with 1D, where the bands do not overlap
(touching in the worst case).
To quantify the overlap of the bands Ij, Skriganov (see e.g. [359])
introduced the following continuous overlap function on R:
Deﬁnition 5.10.
(5.12)
ζ(λ) :=
(
max
j
max{t ≥0 | [λ −t, λ + t] ⊂Ij}, λ ∈σ(H)
0, λ /∈σ(H)
.
Theorem 5.11.
(1) In dimension n = 2, one has
(5.13)
lim
λ→∞ζ(λ) = ∞.
(2) When n = 3,
(5.14)
lim sup
λ→∞
ζ(λ) ≥c > 0.
(3) In dimensions n ≥4, the lower bounds for the overlap functions
are given by negative powers of λ (see for details and further
references [324]).
