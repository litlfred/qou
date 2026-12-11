---
doc_id: jensen-nenciu2006b
doc_title: "ON THE FERMI GOLDEN RULE: DEGENERATE EIGENVALUES"
section_id: page-006
section_title: "Page 6"
section_number: null
pages: 6-6
source_pdf: jensen-nenciu2006b.pdf
source_sha256: e167aa00d301a375
toc_source: undetermined
doc_brief: "ON THE FERMI GOLDEN RULE: DEGENERATE EIGENVALUES — We review and further develop the framework in [10] of the sta- tionary theory of resonances, arising by perturbation of either threshold, or"
---
6
ARNE JENSEN AND GHEORGHE NENCIU
Theorem 3 ([10, Theorem 3.7]). Suppose (A1)–(A5) in Assumption 2 hold true.
Then for suﬃciently small ε > 0 we have
|⟨Ψ0, e−itH(ε)Ψ0⟩−e−it(x0(ε)−iΓ(ε))| ≤Cεp(ν).
(2.18)
Here p(ν) = min{2, (2 + ν)/2}, and
Γ(ε) = −iν−1gνbν/2ε2+ν/2(1 + O(ε)),
(2.19)
x0(ε) = bε(1 + O(ε)).
(2.20)
We send the reader to [10] for application of the above theorem to odd dimen-
sional Schr¨odinger operators.
Next we present two new results for degenerate embedded eigenvalues. The
ﬁrst one concerns eigenvalues embedded in the continuum. The error estimate in
the following result is optimal, when one considers P0H. By modifying this space
one may obtain better results, see [6].
Theorem 4. Assume N ≥2 and G(z) ∈Cn,θ(Da(E0)) with n + θ ≥2. Assume
there exists γ > 0 such that
Im P0A∗DG(E0 + i0)DAP0 ≥γP0.
(2.21)
Then there exists a function δ(ε, t) satisfying (1.2) with p = 2, such that
P0e−itH(ε)P0 = e−ith(ε)P0 + δ(ε, t).
(2.22)
Here h(ε) on P0H is given by
h(ε) = E0P0 + εP0WP0 −ε2P0WQ0(H −E0 −i0)−1Q0WP0
−ε3

P0WQ0(H −E0 −i0)−1Q0WQ0(H −E0 −i0)−1Q0WP0
+ 1
2
h
P0WP0W d
dE Q0(H −E −i0)−1Q0

E=E0WP0
+ P0W d
dE Q0(H −E −i0)−1Q0

E=E0WP0WP0
i
.
(2.23)
The condition (2.21) is the usual Fermi Golden Rule condition for an embedded
eigenvalue.
We turn now to the case, when the Fermi Golden Rule (2.21) does not hold
true. We believe that by reﬁning the proof of Theorem 4 one can replace the
Fermi Golden Rule condition (2.21) by a weaker one (see (1.11) for the deﬁnition
of S(z, ε)):
Im S(x + i0, ε) > 0,
(2.24)
sup
x∈(E0−a,E0+a)
|ε|≤c0
∥Im S(x + i0, ε)∥· ∥(Im S(x + i0, ε))−1∥< ∞.
(2.25)
Recall that ∥Im S(x + i0, ε)∥·∥(Im S(x + i0, ε))−1∥is the condition number of the
matrix Im S(x + i0, ε).
Unfortunately (2.24) does not cover the case, when by perturbation of a degen-
erate eigenvalue one obtains both eigenvalues and resonances, which is the generic
