---
doc_id: arxiv-math-0006074v1
doc_title: "Cohomology of the variational bicomplex on the infinite order jet space"
section_id: sec-000-pages-1-5
section_title: "pages 1-5"
pages: 1-5
source_file: 0006074v1.pdf
source_sha256: 3c991fada4b7d955
toc_source: none (split by page, agent manual ingest)
text_source: embedded
doc_brief: "Cohomology of the variational bicomplex on the infinite order jet space — 4 sections: pages 1-5; pages 6-10; pages 11-15"
---
Cohomology of the variational bicomplex on the
                                                          infinite order jet space
arXiv:math/0006074v1 [math.DG] 9 Jun 2000




                                                 GIOVANNI GIACHETTA, LUIGI MANGIAROTTI, AND GENNADI
                                                                  SARDANASHVILY



                                            Abstract. We obtain the cohomology of the variational bicomplex on the infinite order jet
                                            space of a smooth fiber bundle in the class of exterior forms of finite jet order. This provides a
                                            solution of the global inverse problem of the calculus of variations of finite order on fiber bundles.



                                            2000 Mathematics subject classification. Primary 58A20, 58E30; Secondary 55N30.

                                            Key words and phrases. Jet manifolds, infinite order jet space, differential graded algebra,
                                            variational complex, cohomology of sheaves.


                                                                                    1. Introduction

                                                Let Y → X be a smooth fiber bundle. We obtain cohomology of the variational
                                            bicomplex on the infinite order jet space J ∞ Y of Y → X in the class of exterior forms
                                            of finite jet order. This is cohomology of the vertical differential dV , the horizontal (or
                                            total) differential dH and the variational operator δ.
                                                                                                     ∗
                                                The two differential calculus of exterior forms O∞      and Q∗∞ are usually considered on
                                            J ∞ Y . The O∞ ∗
                                                             is the direct limit of graded differential algebras of exterior forms on finite
                                            order jet manifolds. Its cohomology, except de Rham cohomology and a particular result
                                                                                                                  ∗
                                            of [18] on δ-cohomology, remains unknown. At the same time, O∞           is most interesting for
                                            applications because it consists of exterior forms on finite order jet manifolds. The Q∗∞ is
                                            the structure algebra of the sheaf of germs of exterior forms on finite order jet manifolds.
                                                                                        ∗
                                            There is the R-algebra monomorphism O∞         → Q∗∞ . The dH - and δ-cohomology of Q∗∞ has
                                            been investigated in [1, 16]. Due to Lemma 3 below, we simplify this investigation and
                                            complete it by the study of dV -cohomology of Q∗∞ . We prove that the graded differential

                                                                                              1

           ∗
algebra O∞    has the same dH - and δ-cohomology as Q∗∞ (see Theorem 18 below). This
provides a solution of the global inverse problem of the calculus of variations in the class
of exterior forms of finite jet order.
    Note that the local exactness of the calculus of variations has been proved in the class
of exterior forms of finite order by use of homotopy operators which do not minimize the
order of Lagrangians (see, e.g., [13, 17]). The infinite variational complex of such exterior
forms on J ∞ Y has been studied by many authors (see, e.g., [3, 7, 13, 15, 17]). However,
these forms on J ∞ Y fail to constitute a sheaf. Therefore, the cohomology obstruction
to the exactness of the calculus of variations has been obtained in the class of exterior
forms of locally finite order which make up the above mentioned algebra Q∗∞ [2, 16]. A
solution of the global inverse problem in the calculus of variations in the class of exterior
forms of a fixed jet order has been suggested in [1] by a computation of cohomology of
the fixed order variational sequence (see [10, 19] for another variant of such a variational
sequence). The key point of this computation lies in the local exactness of the finite
order variational sequence which however requires rather sophisticated ad hoc technique
in order to be reproduced (see also [11]). We show that the obstruction to the exactness
of the finite order calculus of variations is the same as for exterior forms of locally finite
order, without minimizing an order of Lagrangians. The main point for applications is
that this obstruction is given by closed forms on the fiber bundle Y , and is of first order.
                                                                                   ∗
    The article is organized as follows. In Section 2, the differential calculus O∞    and Q∗∞
on J ∞ Y are introduced in an algebraic way. In Section 3, the variational bicomplex on
J ∞ Y is set. Section 4 is devoted to cohomology of the differential calculus Q∗∞ on J ∞ Y .
In Section 5, the isomorphism of dH - and δ-cohomology of Q∗∞ to that of O∞      ∗
                                                                                     is proved.
In Sections 6, a solution of the global inverse problem in the calculus of variations in
different classes of exterior forms is provided.


                       2. The differential calculus on J ∞ Y


   Smooth manifolds throughout are assumed to be real, finite-dimensional, Hausdorff,
paracompact, and connected. Put further dimX = n ≥ 1. We follow the standard
terminology of jet formalism [7, 12, 14].
   Recall that the infinite order jet space J ∞ Y of a smooth fiber bundle Y → X is defined

                                              2

as a projective limit (J ∞ Y, πr∞ ) of the inverse system
                                                                  r
                            π        π1                          πr−1
(1)                             0
                        X ←− Y ←− · · · ←− J r−1 Y ←− J r Y ←− · · ·

of finite order jet manifolds J r Y of Y → X, where πr−1 r
                                                             are affine bundles. Bearing in
                                           ∞
mind Borel’s theorem, one can say that J Y consists of the equivalence classes of sections
of Y → X identified by their Taylor series at points of X. Endowed with the projective
limit topology, J ∞ Y is a paracompact Fréchet manifold [16]. A bundle coordinate atlas
{UY , (xλ , y i )} of Y → X yields the manifold coordinate atlas

                            {(π0∞ )−1 (UY ), (xλ , yΛi )},              0 ≤ |Λ|,

of J ∞ Y , together with the transition functions

                                            i         ∂xµ
(2)                                       y ′ λ+Λ =        dµ yΛ′i ,
                                                      ∂x′λ
where Λ = (λk . . . λ1 ), λ + Λ = (λλk . . . λ1 ) are multi-indices and dλ denotes the total
derivative

                                                               i
                                                                   ∂iΛ .
                                                      X
                                     dλ = ∂λ +                yλ+Λ
                                                      |Λ|≥0


      With the inverse system (1), one has the direct system
                                                                   r
                                π∗         π1 ∗        π2 ∗       πr−1 ∗
                       O∗ (X) −→ O0∗ −→
                                      0
                                        O1∗ −→
                                             1
                                               · · · −→ Or∗ −→ · · ·

of graded differential R-algebras Or∗ of exterior forms on finite order jet manifolds J r Y ,
         r ∗
where πr−1    are pull-back monomorphisms. The direct limit of this direct system is the
                                                    ∗
above mentioned graded differential R-algebra (O∞     , πr∞∗) of exterior forms on finite order
                                                              ∗
jet manifolds modulo the pull-back identification. The O∞        is a differential calculus over
              0                                     ∞
the R-ring O∞ of continuous real functions on J Y which are the pull-back of smooth
real functions on finite order jet manifolds by surjections πr∞ . Passing to the direct
limit of the de Rham complexes of exterior forms on finite order jet manifolds, de Rham
                                                  ∗
cohomology of the graded differential algebra O∞      has been found, and coincides with de
Rham cohomology of the fiber bundle Y [2, 3]. However, this is not a way of studying
                                   ∗
other cohomology of the algebra O∞    .

                                                      3

                                           0
    To solve this problem, let us enlarge O∞ to the R-ring Q0∞ of continuous real functions
on J ∞ Y such that, given f ∈ Q0∞ and any point q ∈ J ∞ Y , there exists a neighborhood
of q where f coincides with the pull-back of a smooth function on some finite order jet
manifold. The reason lies in the fact that the paracompact space J ∞ Y admits a partition
of unity by elements of the ring Q0∞ [16]. Therefore, sheaves of Q0∞ -modules on J ∞ Y are
fine and, consequently, acyclic. Then, the abstract de Rham theorem on cohomology of a
sheaf resolution can be called into play.
Remark 1. Throughout, we follow the terminology of [6] where by a sheaf S over a
topological space Z is meant a sheaf bundle S → Z. Accordingly, Γ(S) denotes the
canonical presheaf of sections of the sheaf S, and Γ(Z, S) is the group of global sections
of S. All sheaves below are ringed spaces, but we omit this terminology if there is no
danger of confusion.
    Let us define a differential calculus over the ring Q0∞ . Let O∗r be a sheaf of germs of
exterior forms on the r-order jet manifold J r Y and Γ(O∗r ) its canonical presheaf. There
is the direct system of canonical presheaves
                                                            r
                         π∗            π1 ∗         π2 ∗   πr−1 ∗
                 Γ(O∗X ) −→ Γ(O∗0 ) −→
                                     0
                                       Γ(O∗1 ) −→
                                                1
                                                  · · · −→ Γ(O∗r ) −→ · · · ,
         r ∗                                                                         r
where πr−1    are pull-back monomorphisms with respect to open surjections πr−1          . Its
               ∗                                                          ∞            ∗
direct limit O∞ is a presheaf of graded differential R-algebras on J Y . Let Q∞ be a
sheaf constructed from O∗∞ and Γ(Q∗∞ ) its canonical presheaf. There is the R-algebra
monomorphism of presheaves O∗∞ → Γ(Q∗∞ ). The structure algebra Q∗∞ = Γ(J ∞ Y, Q∗∞ )
of the sheaf Q∗∞ is a desired differential calculus over the R-ring Q∗∞ .
    For short, we agree to call elements of Q∗∞ the exterior forms on J ∞ Y . Restricted to
a coordinate chart (π0∞ )−1 (UY ) of J ∞ Y , they can be written in a coordinate form, where
horizontal forms {dxλ } and contact 1-forms {θΛi = dyΛi − yλ+Λ i
                                                                   dxλ } constitute the set of
generators of the algebra Q∗∞ . There is the canonical splitting

                         Q∗∞ = ⊕ Qk,s
                                  ∞,           0 ≤ k,        0 ≤ s ≤ n,
                                k,s

of Q∗∞ into Q0∞ -modules Qk,s
                          ∞ of k-contact and s-horizontal forms, together with the
corresponding projections

               hk : Q∗∞ → Qk,∗
                           ∞ ,        0 ≤ k,    hs : Q∗∞ → Q∗,s
                                                            ∞,        0 ≤ s ≤ n.

                                                4

Accordingly, the exterior differential on Q∗∞ is decomposed into the sum d = dH + dV of
horizontal and vertical differentials such that

              dH ◦ hk = hk ◦ d ◦ hk ,          dH (φ) = dxλ ∧ dλ (φ),           φ ∈ Q∗∞ ,
              dV ◦ hs = hs ◦ d ◦ hs ,          dV (φ) = θΛi ∧ ∂Λi φ.


                               3. The variational bicomplex

    Being nilpotent, the differentials dV and dH provide the natural bicomplex {Qk,m∞ }
of the sheaf Q∗∞ on J ∞ Y . To complete it to the variational bicomplex, one defines the
projection R-module endomorphism
                   X1
             τ=            τ ◦ hk ◦ hn ,
                   k>0 k

             τ (φ) = (−1)|Λ| θi ∧ [dΛ (∂iΛ ⌋φ)],         0 ≤| Λ |,       φ ∈ Γ(Q>0,n
                                                                                ∞ ),


of Q∗∞ such that

                             τ ◦ dH = 0,         τ ◦ d ◦ τ − τ ◦ d = 0.

Introduced on elements of the presheaf O∗∞ (see, e.g., [3, 7, 17]), this endomorphism is
induced on the sheaf Q∗∞ and its structure algebra Q∗∞ . Put

                       Ek = τ (Qk,n
                                ∞ ),            Ek = τ (Qk,n
                                                         ∞ ),          k > 0.

Since τ is a projection operator, we have isomorphisms

                       Γ(Ek ) = τ (Γ(Qk,n
                                      ∞ )),            Ek = Γ(J ∞ Y, Ek ).

The variational operator on Q∗,n
                             ∞ is defined as the morphism δ = τ ◦ d. It is nilpotent,
and obeys the relation
(3)                                        δ ◦ τ − τ ◦ d = 0.

   Let R and O∗X denote the constant sheaf on J ∞ Y and the sheaf of exterior forms on
X, respectively. The operators dV , dH , τ and δ give the following variational bicomplex

                                                   5
