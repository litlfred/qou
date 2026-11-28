---
doc_id: jensen-nenciu2006b
doc_title: "ON THE FERMI GOLDEN RULE: DEGENERATE EIGENVALUES"
section_id: page-001
section_title: "Page 1"
section_number: null
pages: 1-1
source_pdf: jensen-nenciu2006b.pdf
source_sha256: e167aa00d301a375
toc_source: undetermined
doc_brief: "ON THE FERMI GOLDEN RULE: DEGENERATE EIGENVALUES — We review and further develop the framework in [10] of the sta- tionary theory of resonances, arising by perturbation of either threshold, or"
---
ON THE FERMI GOLDEN RULE: DEGENERATE
EIGENVALUES
ARNE JENSEN AND GHEORGHE NENCIU
Abstract. We review and further develop the framework in [10] of the sta-
tionary theory of resonances, arising by perturbation of either threshold, or
embedded in the continuum, eigenvalues. While in [10] only non-degenerate
eigenvalues were considered, here we add some results for the degenerate case.
1. Introduction
In this paper we consider the following question. Given a Schr¨odinger operator
H on a Hilbert space H with an eigenvalue either at a threshold or embedded in
the continuum. We add a perturbation and consider the family H(ε) = H + εW
for ε small. We ask what happens to this eigenvalue. This question was considered
in detail in [10] in the case, where the eigenvalue is non-degenerate. In this paper
we consider the case of a degenerate eigenvalue.
We assume that the eigenvalue is located at E0. We denote the projection onto
the eigenspace for eigenvalue E0 of H by P0. We assume Rank P0 = N < ∞. We
also use Q0 = I −P0. The problem we consider can be formulated as follows. We
want to ﬁnd an eﬀective Hamiltonian h(ε) on P0H and an error term δ(ε, t), such
that
P0e−itH(ε)P0 = e−ith(ε)P0 + δ(ε, t).
(1.1)
Furthermore, we want to have an estimate uniform in time of the form
sup
t>0
∥δ(ε, t)∥≤Cεp,
p > 0.
(1.2)
This time-dependent approach to resonance behavior of the time evolution, with-
out analyticity assumptions, has its origin in the work by Orth [13].
See the
remarks in the introduction in [10], the recent review [4], and the remarks at the
end of this section.
We use a stationary approach to the problem, based on Stone’s formula
P0e−itH(ε)P0 = lim
η→0
1
π
Z
σ(H(ε))
dx e−itx Im P0(H(ε) −x −iη)−1P0.
(1.3)
A central idea is then to localize close to the energy E0. We choose an interval
Iε = (e0(ε)−d(ε), e0(ε)+d(ε)), and take the characteristic function gε(x) = χIε(x)
as the cut-oﬀfunction. In some cases one may prefer to take a smoothed out
2000 Mathematics Subject Classiﬁcation. 81Q15.
Key words and phrases. Embedded eigenvalue, Fermi Golden Rule.
1
