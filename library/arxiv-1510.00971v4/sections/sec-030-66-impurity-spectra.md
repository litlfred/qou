---
doc_id: arxiv-1510.00971v4
doc_title: "AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS"
section_id: sec-030-66-impurity-spectra
section_title: "Impurity spectra"
section_number: 6.6
pages: 57-58
source_pdf: 1510.00971v4.pdf
source_sha256: 456f1fff4cb8bf15
toc_source: outline
doc_brief: "AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS — The article surveys the main topics, techniques, and results of the theory of periodic operators arising in mathemati- cal physics and other areas."
---
operator H = −∆+ V (x). An important and frequently studied issue
is the existence and properties of the impurity spectrum arising
when a localized (compactly supported or suﬃciently fast decaying)
perturbation W(x) is added to the potential. The well known theorem
claims that only eigenvalues of ﬁnite multiplicity can appear, leaving
the otherwise absolutely continuous spectrum unchanged (see, e.g. [175,
Section 18 and references therein]).
Since V is periodic and thus has band-gap structure of the spectrum,
these eigenvalues have two options: to appear in the spectral gaps, or
embed into the AC spectrum (embedded eigenvalues), see Fig.20.
The general wisdom is that when the perturbation decays suﬃciently
Figure 20. Impurity eigenvalues on a band-gap struc-
tured spectrum.
fast, embedded eigenvalues cannot arise, while if the decay is not fast
enough, one can indeed have them. In the case when the background
potential V is equal to zero, starting with the famous work by von
Neumann and Wigner [391], many results of this nature have been
obtained, see e.g. a nice survey in [119].
If, however, the background periodic potential is present, the issue is
far from being resolved. The results conﬁrming the “general wisdom”
were obtained in the ODE case by Rofe-Beketov [335–338].
Although similar answers are expected in the higher dimensions,
proving them happens to be diﬃcult. Some results were obtained by
Vainberg and the author [258–260]. E.g.,
Theorem 6.23. [258,259] Let n ≤4 and the perturbation W(x) decay
exponentially. If for a given λ ∈σ(H) the Fermi surface at that level
is irreducible (modulo periodicity), then λ /∈σpp(H + W).
In particular, if all Fermi surfaces are irreducible, no embedded eigen-
values can arise.
58
PETER KUCHMENT
Remark 6.24. Notice that irreducibility of the Fermi surface at a level
does not depend on the impurity potential W.
As our previous discussion has indicated, it is hard to establish ir-
reducibility of the Fermi surface, although for a second order periodic
ODE it is automatic. One wonders whether the irreducibility condition
of this theorem is just an artifact of the techniques used in the proof.
It is possible, but does not seem to be very likely. The proof indi-
cated that reducibility could in principle lead to a situation similar to
the waveguide theory, where impurity eigenvalues can get embedded.
And indeed, there are examples of a periodic fourth order ODE [316]
(V. Papanicolaou) and of second order multi-periodic quantum graph
operators [346] (Shipman), where reducible Fermi surfaces arise and
impurity eigenvalues can be embedded.
In the graph case, due to non-trivial topology, embedded eigenvalues
can and do arise. However,
Theorem 6.25. [260] In the graph case, embedded eigenvalues might
arise, but if the relevant Fermi surface is irreducible, the corresponding
eigenfunction must be supported “close” to the support of the perturba-
tion. (See details in [260].)
It is interesting to note that in the reducible case, eigenfunctions can
spread and indeed have unbounded support (Shipman [346]).
