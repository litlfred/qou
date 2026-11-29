---
doc_id: arxiv-alg-geom-9512001v2
doc_title: "arXiv:alg-geom/9512001v2 18 Jul 1996"
section_id: sec-007-8-the-lower-central-series-quotients-of-a-surfac
section_title: "The Lower Central Series Quotients of a Surface Group"
section_number: 8
pages: 26-27
source_pdf: 9512001v2.pdf
source_sha256: 557bc957152df9ea
toc_source: inferred
doc_brief: "arXiv:alg-geom/9512001v2 18 Jul 1996 — 17 sections: Front matter; Introduction; Braid Groups in Positive Genus"
---
In this section we gather some information about Gr p1
g that will be useful when
computing relations in Gr tg and Gr t1
g. Our basic tool, once again, is continuous
cohomology.
A group is called pseudo-nilpotent if θ is an isomorphism. A proof of the following
result is sketched by Kohno and Oda in [30, (4.1)].
Theorem 8.1. If g ≥1, then π1
g is pseudo-nilpotent.
Even though we will not be needing it, we record the following result which is
stated by Kohno and Oda [30, (4.1)]. Their proof is incorrect — cf. (2.2). Nonethe-
less, the result follows directly from (8.1) and [15, (5.7)].
Corollary 8.2. If g = 0 and r ≥1, or if g ≥1, then, for all n ≥0, each of the
decorated pure braid groups F n
g,r is pseudo-nilpotent.
Since H1(p1
g) is the fundamental representation of spg, GrW
• p1
g is a graded Lie
algebra in R(spg), and its complex of chains Λ• GrW
• p1
g is a complex in R(spg).
We shall write pg instead of p1
g, and πg instead of π1
g. We shall denote the lth
weight graded quotient of a Hodge Lie algebra g by g(l). In particular, we shall
denote GrW
−l p1
g by pg(l).
Corollary 8.3. If g ≥1, then, for each l ≥3, the complex
GrW
−l Λ• GrW
• pg
is an acyclic complex of spg modules. When l = 2, we have an exact sequence
0 →Q(1) →Λ2pg(1) →pg(2) →0
of spg modules.
INFINITESIMAL PRESENTATIONS OF THE TORELLI GROUPS
27
This result allows us to compute the pg(l) inductively as elements of R(spg). As
before, we ﬁx a set λ1, . . . , λg of fundamental weights of spg.
Proposition 8.4. For all g ≥3, the highest weight decomposition of pg(l) when
1 ≤l ≤4 is given by
pg(l) =









V (λ1)
when l = 1;
V (λ2)
when l = 2;
V (λ1 + λ2)
when l = 3;
V (2λ1) + V (2λ1 + λ2) + V (λ1 + λ3)
when l = 4.
Proof. This is a straightforward consequence of (8.3). To show how this works, we
prove the case where l = 3. In this case, we have the exact sequence
0 →Λ3pg(1) →pg(1) ⊗pg(2) →pg(3) →0
in R(spg). Taking euler characteristics and applying the result for l = 2 and g ≥3,
we see that
pg(3) = V (λ1) ⊗V (λ2) −Λ3V (λ1) = V (λ1 + λ2).
Since the kth exterior power is the Schur functor corresponding to the Young
diagram with k rows and one box in each row, and since pg(1) = H1(πg) is the
fundamental representation of spg, we obtain the following stability result for the
graded quotients of the lower central series of πg.
Corollary 8.5. The highest weight decomposition of pg(l) is independent of g when
l ≥g.
