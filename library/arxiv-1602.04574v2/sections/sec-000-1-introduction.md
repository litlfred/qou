---
doc_id: arxiv-1602.04574v2
doc_title: "MULTISPECIES TOTALLY ASYMMETRIC ZERO RANGE PROCESS: II. HA T RELATION AND TETRAHEDRON EQUATION"
section_id: sec-000-1-introduction
section_title: "Introduction"
section_number: 1
pages: 1-2
source_pdf: arxiv-1602.04574v2.pdf
source_sha256: 8d11e367a3ac9634
toc_source: outline
---
This is a continuation of the paper [15] hereafter called Part I, wher e an n-species totally asym-
metric zero range process ( n-TAZRP) was introduced. It is a Markov process on one-dimensiona l
periodic chain ZL in which n-species of particles occupying the sites without an exclusion rule ho p
to the adjacent sites only in one direction under the constraint tha t smaller species ones have the
priority. For a general background concerning zero range proce sses, see for example [5, 7, 9].
In Part I it was shown that the n-TAZRP is the image of a projection from another stochastic
system called multiline process. The latter has the uniform steady state measure, and by combinin g
these facts, the steady state probability of the conﬁguration ( σ1, . . . , σL) in the n-TAZRP has been
obtained in the matrix product form
P(σ1, . . . , σL) = Tr F ⊗n(n−1)/ 2(Xσ1 · · · XσL ). (1.1)
The operator Xσ has the structure of a corner transfer matrix [1] of a vertex model whose Boltz-
mann weights are linear operators on the Fock space F .
Mathematically, the multiline process is a Markov process on the crys tal [8] of a tensor product
of the symmetric tensor representation of the quantum aﬃne alge bra Uq( ˆslL). The projection to
the n-TAZRP is a composition of the combinatorial R [19] which is the quantum R matrix at
q = 0.
The theme of this paper is the 3D integrability of the n-TAZRP from the viewpoint of the
tetrahedron equation [22]. It is a 3D generalization of the Yang-Baxter equation [1] whose relevance
stands out for the multispecies case n ≥ 2. Our main result is a new proof of the matrix product
formula (1.1) by the so called cancellation mechanism or the hat relation
∑
γ,δ
hα,β
γ,δ XγXδ = ˆXαXβ − Xα ˆXβ, (1.2)
where hα,β
γ,δ is the element of the local Markov matrix deﬁned in (2.2) and (2.1). Co nstruction of
such companion operators ˆXα is a suﬃcient task to prove (1.1) as is well known. See for example [4].
In our setting of the n-TAZRP, the Xα and ˆXα are linear operators on the space of “internal degrees
of freedom” F ⊗n(n−1)/2 as depicted in the corner transfer matrix type diagram (2.7). As su ch,
the relation (1.2) is highly nonlocal in the internal space with numerou s summands, making the
2 ATSUO KUNIBA, SHOUYA MARUYAMA, AND MASATO OKADO
direct proof formidable. To tame them most elegantly is the highlight o f the paper. Our strategy
is to upgrade the statement by introducing q-melting1, spectral parameters and embedding into
a 3D lattice model until the point where all the nonlocal commutation relations are integrated
ultimately into a single local relation, and that turns out to be the tetrahedron equation .
The solution of the tetrahedron equation relevant to our problem is the 3D R-operator obtained
as the intertwiner of the quantized coordinate ring Aq(sl3) [10]. It was also given in [2] and the two
were identiﬁed in [16]. It deﬁnes a vertex model on a cubic lattice whos e edges are assigned with
spin variables in Z≥0 and vertices with polynomial Boltzmann weights in q. We introduce a family
of transfer matrices for m × n layers which depend on a spectral parameter and are labeled with
boundary conditions. By invoking the tetrahedron equation we est ablish their bilinear relations
mixing various boundary labels. Then the hat relation turns out to be a far-reaching consequence
of a special case of m = n and q = 0. We note that all these features are quite parallel with the
n-species totally asymmetric simple exclusion process ( n-TASEP) elucidated in [13, 14].
After the present work, new discrete and continuous time integra ble Markov process on n-
species of particles have been constructed in [12]. The continuous time model therein contains
