---
doc_id: arxiv-1405.0356v1
doc_title: "Introduction to 1 -summability and resurgence"
section_id: sec-017-14-germs-of-holomorphic-diffeomorphisms
section_title: "Germs of holomorphic diffeomorphisms"
section_number: 14
pages: 37-38
source_pdf: 1405.0356v1.pdf
source_sha256: 7b317d0f45080113
toc_source: outline
doc_brief: "Introduction to 1 -summability and resurgence — This text is about the mathematical use of certain divergent power series. The ﬁrst part is an introduction to 1-summability."
---
Germs of holomorphic diﬀeomorphisms
A holomorphic local diﬀeomorphism around 0 is a holomorphic map F : U →C, where U is an
open neighbourhood of 0 in C, such that F(0) = 0 and F ′(0)̸ = 0. The local inversion theorem
shows that there is an open neighbourhood V of 0 contained in U such that F(V ) is open and F
induces a biholomorphism from V to F(V ). When we are not too much interested in the precise
domains U or V but are ready to replace them by smaller neighrbouhoods of 0, we may consider
the germ of F at 0. This means that we consider the equivalence class of F for the following
equivalence relation: two holomorphic local diﬀeomorphisms are equivalent if there exists an
open neighbourhood of 0 on which their restrictions coincide.
It is easy to see that a germ of holomorphic diﬀeomorphism at 0 can be identiﬁed with the
Taylor series at 0 of any of its representatives. Moreover, our equivalence relation is compatible
with the composition and the inversion of holomorphic local diﬀeomorphisms. Consequently,
the germs of holomorphic diﬀeomorphisms at 0 make up a (nonabelian) group, isomorphic to
{ F(t) ∈tC{t} | F ′(0)̸ = 0 } =
n
F(t) =
X
n≥1
cntn ∈C{t} | c1̸ = 0
o
.
The coeﬃcient c1 = F ′(0) is called the “multiplier” of F. Obviously, for two germs of holo-
morphic diﬀeomorphisms F and G, (F ◦G)′(0) = F ′(0)G′(0).
Therefore, the germs F of
holomorphic diﬀeomorphisms at 0 such that F ′(0) = 1 make up a subgroup; such germs are
said to be “tangent-to-identity”.
Germs of holomorphic diﬀeomorphisms can also be considered at ∞: via the inversion t 7→
z = 1/t, a germ F(t) at 0 is conjugate to f(z) = 1/F(1/z). From now on, we focus on the
tangent-to-identity case
F(t) = t −σt2 −τt3 + · · · = t(1 −σt −τt2 + · · · ) ∈C{t}
(σ, τ ∈C).
(83)
This amounts to considering germs of holomorphic diﬀeomorphisms at ∞of the form
f(z) = z(1 −σz−1 −τz−2 + · · · )−1 = z + σ + (τ + σ2)z−1 + · · · ∈id +C{z−1}.
(84)
For such a germ f, there exists c > 0 large enough and a representative which is an injective
holomorphic function in { |z| > c }. We use the notations
G := id +C{z−1}
for the group of tangent-to-identity germs of holomorphic diﬀeomorphisms at ∞, and
Gσ := id +σ + z−1C{z−1}
when we want to keep track of the coeﬃcient σ in (84). Notice that, if f1 ∈Gσ1 and f2 ∈Gσ2,
then f1 ◦f2 ∈Gσ1+σ2.
37
