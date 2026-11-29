---
doc_id: arxiv-1510.00971v4
doc_title: "AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS"
section_id: sec-013-54-born-karman-approximation
section_title: "Born-Karman approximation"
section_number: 5.4
pages: 29-30
source_pdf: 1510.00971v4.pdf
source_sha256: 456f1fff4cb8bf15
toc_source: outline
doc_brief: "AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS — The article surveys the main topics, techniques, and results of the theory of periodic operators arising in mathemati- cal physics and other areas."
---
the dispersion relation (and thus the spectrum) of a periodic operator
is due to Born and Von Karman (see, e.g., [12]).
We will assume, as before, that Γ = Zn (although the approach
works for any lattice).
Theorem 5.12. Consider for an integer N the cube QN := [−N, N]n ∈
Rn and deﬁne the operator H(N) acting as the diﬀerential expression
of H on QN with periodic boundary conditions (i.e., on the cube QN
folded onto a large torus). Then
(5.15)
σ(H) = lim
N→∞σ(H(N)) =
[
N∈Z+
σ(H(N)),
where the limit is taken with respect to the Hausdorﬀdistance on any
bounded part of the real axis.
Indeed, let us denote by QB the subset of the Brillouin zone consist-
ing of all quasi-momenta with components that are rational multiples
of π. Then, it is a rather straightforward exercise to see that
[
N∈Z+
σ(H(N)) =
[
k∈QB
σ(H(k)).
Now, using Lemma 5.6, one proves Theorem 5.12.
Remark 5.13. Another important observation is that this theorem is
more than just the claim about Hausdorﬀconvergence of spectra, or
density of states convergence. Indeed, such claims hold also for other
“reasonable” choices of boundary conditions (e.g., Dirichlet), or other
choices of large domains instead of large cubes assembled from the
fundamental unit cubes [353]. In those cases, however, one can often
30
PETER KUCHMENT
see spurious spectra appearing outside σ(H), but disappearing in
the limit. In the Born-Karman case, though, this does not happen,
since σ(H(N)) ⊂σ(H) for any N.
