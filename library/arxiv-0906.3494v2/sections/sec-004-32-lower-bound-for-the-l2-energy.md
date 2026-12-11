---
doc_id: arxiv-0906.3494v2
doc_title: "THE THIRD ORDER HELICITY OF MAGNETIC FIELDS VIA LINK MAPS II"
section_id: sec-004-32-lower-bound-for-the-l2-energy
section_title: "Lower bound for the L2-energy"
section_number: 3.2
pages: 10-10
source_pdf: 0906.3494v2.pdf
source_sha256: 293479db6f86a30f
toc_source: outline
doc_brief: "THE THIRD ORDER HELICITY OF MAGNETIC FIELDS VIA LINK MAPS II — In this sequel we extend the derivation of the third order helicity to magnetic ﬁelds supported on unlinked domains in 3-space."
---
Proof of Theorem 2.8. From the Cauchy inequality (where ∗is the Hodge star operator) and
derivation in [21, p. 22], we estimate
|H123(B; T )| = |⟨∗ω1,2,3, ιBν⟩2| ≤∥ω1,2,3∥2∥ιBν∥2 ≤∥ω1,2,3∥2 E2(B)
3
2,
The norm ∥ω1,2,3∥2 can be bounded using geometry of R3 (rather than the round metric of S3
as in [21]) as follows. Let d−1 := δ∆−1
N , where ∆N is the Neumann Laplacian on diﬀerential
1-forms on T ⊂(R3)3, then the 3-form φ123 in (2.6) is given by φ123 := d−1P3
i=1 ωi,i+1 ∧
ωi+1,i+2

. We obtain
∥ω1,2,3∥2 = ∥ω1,2 ∧d−1ω2,3 + ω2,3 ∧d−1ω3,1 + ω3,1 ∧d−1ω1,2 −φ123∥2
≤∥d−1∥∥ωrT ∥∞

3
X
i=1
∥ωi,i−1 ∧ωi,i+1∥2 + ∥ωi,i+1∥2

,
where ωr = ω|R
3−B(r) denotes the restriction of ω deﬁned in (2.4) to the complement of a
radius r ball B(r) ⊂R3, and rT is a lower bound for the minimum distance between pairs
of handlebodies Ti in R3. Clearly, ∥ωr∥∞grows like
1
r2 as r →0 thus ∥ωrT ∥∞≥C−1 r−2
T
for
some universal constant C. Since ∥d−1∥≤
1
√
λ1,N (c.f [36]) where λ1,N is the ﬁrst eigenvalue
of the Neumann Laplacian on T , we obtain the estimate as claimed.
□
We expect that the presented method will lead to a hierarchy of helicities deﬁned on
invariant n-component unlinked domains together with associated energy bounds [9].
