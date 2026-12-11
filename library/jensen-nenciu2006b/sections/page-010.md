---
doc_id: jensen-nenciu2006b
doc_title: "ON THE FERMI GOLDEN RULE: DEGENERATE EIGENVALUES"
section_id: page-010
section_title: "Page 10"
section_number: null
pages: 10-10
source_pdf: jensen-nenciu2006b.pdf
source_sha256: e167aa00d301a375
toc_source: undetermined
doc_brief: "ON THE FERMI GOLDEN RULE: DEGENERATE EIGENVALUES — We review and further develop the framework in [10] of the sta- tionary theory of resonances, arising by perturbation of either threshold, or"
---
10
ARNE JENSEN AND GHEORGHE NENCIU
3.1. Proof of Theorem 4. From (1.11) and the smoothness assumption on G(z)
it follows that S(z, ε) has an extension as a C2 function to the closure Da(E0).
With a slight abuse of notation we write S(x, ε) instead of S(x + i0, ε) for x ∈
(E0 −a, E0 + a). We write out the Taylor expansion with remainder as follows
S(x, ε) = S(E0, ε) + S′(E0, ε)(x −E0) + 1
2S′′(˜x, ε)(x −E0)2.
(3.1)
Condition (2.21) implies, perhaps with a smaller a, that we have
Im S(x, ε) ≥γ
2P0,
x ∈(E0 −a, E0 + a).
(3.2)
This estimate implies that
−Im F(x, ε) ≥γ
2ε2P0.
(3.3)
We also note that for x ∈(E0 −a, E0 + a) we have
∥Im F(x, ε)∥≤Cε2.
(3.4)
We need the following lemma.
Lemma 7. For x ∈(E0 −a, E0 + a) we have
∥F(x, ε)−1∥≤
C
max{d(x, ε), ε2},
(3.5)
where
d(x, ε) = dist(x, σ(E0 + εP0WP0)).
(3.6)
Proof. Since F(z, ε) is an operator on the ﬁnite dimensional space P0H, it suﬃces
to prove that for all u ∈P0H, ∥u∥= 1, we have
∥F(z, ε)u∥≥C max{d(x, ε), ε2}.
(3.7)
Now (3.3) implies that
∥F(z, ε)u∥≥γ
2 ε2.
(3.8)
For x ∈(E0 −a, E0 + a) with d(x, ε) ≥Cε2 the spectral theorem and (3.4) imply
that
∥F(z, ε)u∥≥d(x, ε)
4
.
(3.9)
Combining these estimates we obtain the estimate (3.5).
□
We introduce the operator
˜L(x, ε) = E0P0 + εP0WP0 −ε2S(E0, ε) −ε2S′(E0, ε)(x −E0) −xP0.
(3.10)
As in [10] we estimate the error incurred by replacing F(x, ε) with ˜L(x, ε) in the
integral (1.12).
Lemma 8. We have the following estimate
Z E0+a
E0−a
∥F(x, ε)−1 −˜L(x, ε)−1∥dx ≤Cε2.
(3.11)
