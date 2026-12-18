---
doc_id: arxiv-hep-th-0002245v3
doc_title: "arXiv:hep-th/0002245v3 13 Nov 2000"
section_id: sec-046-81-eliminating-the-derivatives-of-the-ghosts
section_title: "Eliminating the derivatives of the ghosts"
section_number: 8.1
pages: 62-63
source_pdf: 0002245v3.pdf
source_sha256: 5ee9e6cfdd557a06
toc_source: inferred
---
Our ﬁrst task in the computation of H(s) for gauge theories of the Yang-Mills type is
to get rid of the derivatives of the ghosts. This can be achiev ed for every Lagrangian
L fulﬁlling the conditions of the introduction; it is perform ed by making a change of
jet-space coordinates adapted to the problem at hand (see [6 2, 101]).
We consider subsets W k (k = −1, 0, 1,... ) of jet coordinates where W −1 contains
only the undiﬀerentiated ghosts C I, while W k for k ≥ 0 contains
AI
µ|(ν1...νl), ψi
(ν1...νl), CI
(ν1...νl+1),
A∗µ
I(ν1...νl−2), ψ∗
i(ν1...νl−m), C∗
I(ν1...νl−3) (8.1)
for l = 0,...,k and m = 1, 2, for matter ﬁelds with ﬁrst and second order ﬁeld
equations respectively. [These deﬁnitions are in fact tayl ored to the standard model;
if the gauge ﬁelds obey equations of motion of order k, νl−2 should be replaced by
νl−k and νl−3 by νl−k−1 in (8.1); similarly, m is generally the derivative order of the
matter ﬁeld equations.]
We can take as new coordinates on W k the following functions of the old ones:
∂(ν1...νlAI
µ), ∂(ν1...νlDµ)C I, (8.2)
C I, (8.3)
D(ν1...D νl−1F I
νl)µ, D(ν1...D νl)ψi, (8.4)
D(ν1...D νl−2)A∗µ
I , D(ν1...D νl−3)C ∗
I, D(ν1...D νl−m)ψ∗
i, (8.5)
for l = 0 ,...,k and m = 1 , 2. This change of coordinates is invertible because
∂ν1...νlAI
µ =∂(ν1...νlAI
µ) + l
l+1D(ν1...D νl−1F I
νl)µ +O(l − 1) where O(l − 1) collects terms
with less than l derivatives. There are no algebraic relations between the ∂(ν1...νlAa
µ)
and the D(ν1...D νl−1F a
νl)µ, which correspond to the independent irreducible compo-
nents of ∂ν1...νlAI
µ. Similarly, one has D(ν1...D νl)ψi =∂ν1...νlψi +O(l − 1).
The new coordinates can be grouped into two sets : contractib le pairs (8.2) on the
one hand, and gauge covariant coordinates (8.4), (8.5) plus undiﬀerentiated ghosts
(8.3) on the other hand. These sets transform among themselv es under s. Indeed we
haves∂(ν1...νlAI
µ) =∂(ν1...νlDµ)C I and s∂(ν1...νlDµ)C I = 0. Similarly, if we collectively
denote by χu
∆ the coordinates (8.4) and (8.5), we have γχu
∆ = −eC IT u
Ivχv
∆ where the
T u
Iv are the entries of representation matrices of G and ∆ labels the various multiplets
of G formed by the χ’s. For instance, for every ﬁxed set of spacetime indices, th e
D(ν1...D νl−1F K
νl)µ (K = 1,..., dim(G)) form a multiplet χK
∆ (with ﬁxed ∆) of the
coadjoint representation with T u
Iv given by fIJ
K.8
8 Our notation is slightly sloppy because the index u (and in particular its range) really depends
on the given multiplet and thus should carry a subindex ∆. The substitution u − →u∆ should thus
be understood in the formulas below.
Finally, sC I is a function of the ghosts alone, and δ on the antiﬁelds (8.5)
only involves the coordinates (8.5) and (8.4). The latter st atement about the δ-
transformations is equivalent to the gauge covariance of th e equations of motion.
It can be inferred from γδ +δγ = 0, without referring to a particular Lagrangian.
Namely (γδ +δγ)A∗µ
I = 0 gives γLµ
I = eC JfJ I
KLµ
K while (γδ +δγ)ψ∗
i = 0 gives
γLi = eC IT j
IiLj, see Eq. (2.8). The absence of derivatives of the ghosts in γLµ
I and
γLi implies that Lµ
I and Li can be expressed solely in terms of the variables (8.4)
(and the xµ when the Lagrangian involves xµ explicitly) because γ is stable in the
subspaces of local functions with deﬁnite degree in the vari ables (8.2).
The coordinates (8.2) form thus indeed contractible pairs a nd do not contribute
to the cohomology of s according to a reasoning analogous to the one followed in
section 2.7.
Note that the removal of the vector potential, its symmetriz ed derivatives, and
the derivatives of the ghosts, works both for H(s) and H(γ) since s and γ coincide
in this sector.
