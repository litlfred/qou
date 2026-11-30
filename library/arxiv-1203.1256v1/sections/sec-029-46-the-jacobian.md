---
doc_id: arxiv-1203.1256v1
doc_title: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗"
section_id: sec-029-46-the-jacobian
section_title: "The Jacobian"
section_number: 4.6
pages: 37-38
source_pdf: arxiv-1203.1256v1.pdf
source_sha256: 12517b72c995e96b
toc_source: outline
doc_brief: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗ — 54 sections: Front matter; Introduction; Background"
---
A remarkable property of the birational map from conductances t o the (ap-
propriate set of) L matrix minors for minimal networks is that the Jacobian
is ±1:
Theorem 4.13 ([21]).
det
( ∂ logMi
∂ logcj
)
= ±1.
In other words the volume form ∏
e
dce
ce
on the space of conductances is
mapped to ±1 times the volume form∏
i
dMi
Mi
on the space ofL-matrix minors.
Note that the matrix entries have a probabilistic interpretation: ea chMi can
be written Mi = Pr(π)/Pr(unc) for some noninterlaced pairing π. Thus
∂ logMi
∂ logcj
= cj
Z(π)
∂Z (π)
∂cj
− cj
Zunc
∂Zunc
∂cj
is the diﬀerence in the probability that edge ej is in a random π-pairing,
minus the probability that ej is in a random uncrossing.
37
The proof of this theorem relies of techniques developed in [29] and [3 0]
and is too long to give here. Let us just give an example, for a well-con nected
network on 3 nodes, the Y of Figure 1. The central minors in terms o f the
conductances are Lij = cicj
c1+c2+c3
. The above Jacobian matrix (with columns
in the order L12,L 13,L 23) is


1 − 1
c1+c2+c3
1 − 1
c1+c2+c3
− 1
c1+c2+c3
1 − 1
c1+c2+c3
− 1
c1+c2+c3
1 − 1
c1+c2+c3
− 1
c1+c2+c3
1 − 1
c1+c2+c3
1 − 1
c1+c2+c3


whose determinant is 1.
