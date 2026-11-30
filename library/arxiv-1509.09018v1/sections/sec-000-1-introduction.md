---
doc_id: arxiv-1509.09018v1
doc_title: "MULTISPECIES TASEP AND THE TETRAHEDRON EQUATION"
section_id: sec-000-1-introduction
section_title: "Introduction"
section_number: 1
pages: 1-2
source_pdf: arxiv-1509.09018v1.pdf
source_sha256: bc43f190e332f638
toc_source: outline
---
Totally asymmetric simple exclusion process (TASEP) is a model of non -equilibrium stochastic
dynamics in physical, biological and many other systems. It has been studied extensively in the last
few decades especially in one-dimension, which has led to numerous ge neralizations and analytical
results. See for example [4, 5] and references therein.
By n-species TASEP or n-TASEP for short we mean in this paper the TASEP on a one-
dimensional periodic chain ZL with L-sites in which local states σi take values in {0, 1, . . . , n }
and neighboring pairs ( σi, σ i+1) = ( α, β ) with α > β are interchanged to ( β, α ) with a uniform
transition rate.
The main theme of the present paper, which is a continuation of [10], is the 3D integrability of
the n-TASEP connected to the tetrahedron equation [14], a 3D generalization of the Yang-Baxter
equation [2]. It becomes visible and natural for the multispecies case n≥ 2.
In [10], combinatorial construction of the steady state probability P(σ1, . . . , σ L) of the n-TASEP
by Ferrari-Martin [8] was identiﬁed with a composition of the combinatorial R [12]. It is a quantum
R matrix of Uq( ˆslL) at q = 0 where the original periodic chain ZL has been incorporated into the
Dynkin diagram of the relevant quantum group. It has led to a new ma trix product formula
P(σ1, . . . , σ L) = Tr(Xσ 1··· Xσ L ) (1.1)
by applying the recent matrix product construction of the R matrix based on the tetrahedron
equation [11]. The result in [10] possesses distinct features from th e other ones [7, 13, 6]. The
operator Xσ itself is expressed as a conﬁguration sum for a corner transfer matrix [2] of the q = 0-
oscillator valued ﬁve-vertex model. See (2.7). It serves as a layer t o layer transfer matrix to
constitute Tr(Xσ 1··· Xσ L ) as a partition function of a 3D lattice model.
Our aim in this paper is to elucidate a further 3D integrability concernin g an alternative ap-
proach to establish (1.1). It is by the so called hat relation
∑
0≤γ,δ ≤n
hα,β
γ,δ Xγ Xδ = Xα ˆXβ− ˆXα Xβ (0≤ α, β ≤ n), (1.2)
where hα,β
γ,δ is an element of the local Markov matrix deﬁned in (2.2) and (2.5). Con struction of such
companion operators ˆX0, . . . , ˆXn is a suﬃcient task to prove (1.1) 1 as is well known [4]. See also
1 as long as the right hand side is convergent
2 ATSUO KUNIBA, SHOUYA MARUYAMA, AND MASATO OKADO
section 2.3. We construct ˆXi similarly to Xi as a weighted conﬁguration sum as in (2.7) and present
a self-contained proof of the hat relation (1.2). Our strategy is to upgrade the statement ultimately
by introducing q-deformation, spectral parameters and embedding into a 3D lattic e model until
the point where all the nonlocal commutation relations can be under stood most naturally as a
consequence of the single and local tetrahedron equation. The an alysis fully demonstrates the 3D
integrable aspect of the steady state in the n-TASEP as promised in [10].
The paper is organized as follows. In section 2 we recall the n-TASEP and the steady state
result in [10]. The operators Xi and ˆXi are deﬁned and the main statement, the hat relation, is
formulated (theorem 2.2). In section 3 we introduce the deformat ion parameter q and deﬁne the
3D L and M operators. Eigenvectors of the latter and the tetrahedron equ ation among L and
M (theorem 3.4) are described. These contents serve as the local in formation controlling more
involved nonlocal objects considered in the subsequent sections. In section 4 we consider the 3D
lattice model associated with the 3D L operator. A family of layer to layer transfer matrices
labeled with mixed boundary conditions S(z)a
j are introduced. It is shown that each of them form
a commuting family by invoking the tetrahedron equation and the eige nvectors of M (proposition
4.5). In section 5 we extend the method in section 4 further to gene rate a family of bilinear
relations involving the layer to layer transfer matrices with various b oundary labels (theorem 5.1).
They form the most general relations in this paper (see remark 5.4) , which ultimately specialize
to the hat relation. In section 6 we explain how the q = 0 case of the results in section 5 yield the
diﬀerence analogue of the hat relation (proposition 6.5). The origina l hat relation is an immediate
consequence of it as mentioned in the end. Section 7 is devoted to a s ummary and an outlook.
