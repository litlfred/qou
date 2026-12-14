---
doc_id: arxiv-math-0006074v1
doc_title: "Cohomology of the variational bicomplex on the infinite order jet space"
section_id: sec-002-pages-11-15
section_title: "pages 11-15"
pages: 11-15
source_file: 0006074v1.pdf
source_sha256: 3c991fada4b7d955
toc_source: none (split by page, agent manual ingest)
text_source: embedded
doc_brief: "Cohomology of the variational bicomplex on the infinite order jet space — 4 sections: pages 1-5; pages 6-10; pages 11-15"
---
then

                                φ = dH ξ,        ξ ∈ Qk,n−1
                                                      ∞     .

Since τ is a projection operator, there is the R-module decomposition

(18)                             Qk,n           k,n−1
                                  ∞ = Ek ⊕ dH (Q∞     ).

Remark 12. One can derive Proposition 11 from Theorem 4, without appealing to that
sheaves Ek are acyclic.
   Let us consider the exact sequence of sheaves
                                          d         d         d
                        0 → R → Q0∞ −→
                                     H
                                       Q0,1 H       H  0,n
                                        ∞ −→ · · · −→ Q∞


where all sheaves except R are fine. Then, from Theorem 4 and Lemma 5, we state the
following.
Proposition 13. Cohomology groups H r (dH ), r < n, of the complex
                                          d          d         d
(19)                     0 → R → Q0∞ −→
                                      H
                                        Q0,1 H       H  0,n
                                         ∞ −→ · · · −→ Q∞


are isomorphic to de Rham cohomology groups H r (Y ) of Y .
   This result recovers that of [16], but let us say something more.
Proposition 14. Any dH -closed form σ ∈ Q∗,<n
                                         ∞    is represented by the sum

(20)                          σ = h0 ϕ + dH ξ,           ξ ∈ Q∗∞ ,

where ϕ ∈ O0<n is a closed form on the fiber bundle Y .
Proof. Due to the relation
(21)                                    h0 d = dH h0 ,
the horizontal projection h0 provides a homomorphism of the de Rham complex (11) to
the complex
                                     dH      dH       dH 0,n dH
(22)                  0 → R → Q0∞ −→    Q0,1
                                          ∞ −→ · · · −→ Q∞ −→ 0.

Accordingly, there is a homomorphism

(23)                   h∗0 : H r (J ∞ Y ) → H r (dH ),       0 ≤ r ≤ n,

                                              11

of cohomology groups of these complexes. Proposition 8 and Proposition 13 show that,
for r < n, the homomorphism (23) is an isomorphism (see the relation (29) below for the
case r = n). It follows that a horizontal form ψ ∈ Q0,<n is dH -closed (resp. dH -exact) if
and only if ψ = h0 φ where φ is a closed (resp. exact) form. The decomposition (12) and
Proposition 11 complete the proof.                                                      ✷

Proposition 15. If φ ∈ Q0,<n is a dH -closed form, then dV φ = dφ is necessarily dH -exact.


Proof. Being nilpotent, the vertical differential dV defines a homomorphism of the complex
(22) to the complex
                                   d         d       d       d
                        0 → Q1,0 H 1,1 H       H  1,n H
                             ∞ −→ Q∞ −→ · · · −→ Q∞ −→ 0


and, accordingly, a homomorphism of cohomology groups H ∗ (dH ) → H ∗ (1, dH ) of these
complexes. Since H <n (1, dH ) = 0, the result follows.                             ✷
   Let us prolong the complex (19) to the variational complex
                             d         d         d       δ       δ
(24)         0 → R → Q0∞ −→
                          H
                            Q0,1 H       H  0,n
                             ∞ −→ · · · −→ Q∞ −→ E1 −→ E2 −→ · · ·


of the graded differential algebra Q∗∞ . In accordance with Lemma 3, the variational
complex (5) is a resolution of the constant sheaf R on J ∞ Y . Then, Theorem 4 and
Proposition 8 give immediately the following.
Proposition 16. There is an isomorphism
                                        ∗
(25)                                   Hvar = H ∗ (Y )
                     ∗
between cohomology Hvar of the variational complex (24) and de Rham cohomology of
the fiber bundle Y .
    The isomorphism (25) recovers the result of [16] and that of [1] at terms Q0,n
                                                                               ∞ , E1 , but
let us say something more. The relation (3) for τ and the relation (21) for h0 define a ho-
momorphisms of the de Rham complex (11) of the algebra Q∗∞ to the variational complex
(24). The corresponding homomorphism of their cohomology groups is an isomorphism.
Then, in accordance with the splitting (12), we come to the following assertion which
complete Proposition 14.

                                             12

Proposition 17. Any δ-closed form σ ∈ Qk,n
                                       ∞ , k ≥ 0, is represented by the sum


(26)                           σ = h0 ϕ + dH h0 ξ,     k = 0,
(27)                           σ = τ (ϕ) + δ(ξ),      k > 0,

where ϕ is a closed (n + k)-form on Y and ξ ∈ Q∗∞ .

                                                  ∗
                                5. Cohomology of O∞

    Thus, we have the whole cohomology of the graded differential algebra Q∗∞ . The
following theorem provide us with dH - and δ-cohomology of the graded differential algebra
  ∗
O∞  .
                                         ∗
Theorem 18. Graded differential algebra O∞ has the same dH - and δ-cohomology as
 ∗
Q∞ .

Proof. Let the common symbol D stand for the coboundary operators dH and δ of the
variational bicomplex. Bearing in mind the decompositions (20), (26) and (27), it suffices
                                       ∗
to show that, if an element φ ∈ O∞         is D-exact with respect to the algebra Q∗∞ (i.e.,
φ = Dϕ, ϕ ∈ Q∗∞ ), then it is D-exact in the algebra O∞        ∗
                                                                  (i.e., φ = Dϕ′, ϕ′ ∈ O∞ ∗
                                                                                            ).
                                                                                          ∞
Lemma 2 states that, if Y is a contractible fiber bundle and a D-exact form φ on J Y
                                        ∗                                         ∗
is of finite jet order [φ] (i.e., φ ∈ O∞  ), there exists an exterior form ϕ ∈ O∞    on J ∞ Y
such that φ = Dϕ. Moreover, a glance at the homotopy operators for dV , dH and δ [13]
shows that the jet order [ϕ] of ϕ is bounded for all exterior forms φ of fixed jet order.
Let us call this fact the finite exactness of the operator D. Given an arbitrary fiber
bundle Y , the finite exactness takes place on J ∞ Y |U over any open subset U of Y which
is homeomorphic to a convex open subset of Rdim Y . Now, we show the following.
    (i) Suppose that the finite exactness of the operator D takes place on J ∞ Y over open
subsets U, V of Y and their non-empty overlap U ∩ V . Then, it is also true on J ∞ Y |U ∪V .
    (ii) Given a family {Uα } of disjoint open subsets of Y , let us suppose that the finite
exactness takes place on J ∞ Y |Uα over every subset Uα from this family. Then, it is true
on J ∞ Y over the union ∪  α
                             Uα of these subsets.
If the assertions (i) and (ii) hold, the finite exactness of D on J ∞ Y takes place since one
can construct the corresponding covering of the manifold Y ([5], Lemma 9.5).

                                             13

                                    ∗
   Proof of (i). Let φ = Dϕ ∈ O∞       be a D-exact form on J ∞ Y . By assumption, it can be
brought into the form DϕU on (π0∞ )−1 (U) and DϕV on (π0∞ )−1 (V ), where ϕU and ϕV are
exterior forms of finite jet order. Due to the decompositions (20), (26) and (27), one can
choose the forms ϕU , ϕV such that ϕ − ϕU on (π0∞ )−1 (U) and ϕ − ϕV on (π0∞ )−1 (V ) are
D-exact forms. Let us consider the difference ϕU − ϕV on (π0∞ )−1 (U ∩ V ). It is a D-exact
form of finite jet order which, by assumption, can be written as ϕU − ϕV = Dσ where an
exterior form σ is also of finite jet order. Lemma 19 below shows that σ = σU + σV where
σU and σV are exterior forms of finite jet order on (π0∞ )−1 (U) and (π0∞ )−1 (V ), respectively.
Then, putting

                          ϕ′U = ϕU − DσU ,              ϕ′V = ϕV + DσV ,

we have the form φ equal to Dϕ′U on (π0∞ )−1 (U) and Dϕ′V on (π0∞ )−1 (V ), respectively.
Since the difference ϕ′U −ϕ′V on (π0∞ )−1 (U ∩V ) vanishes, we obtain φ = Dϕ′ on (π0∞ )−1 (U ∪
V ) where
                                               
                                                ϕ′ |      ′
                                       ′ def          U = ϕU ,
                                     ϕ =
                                                ϕ′ | V = ϕ′
                                                           V


is of finite jet order.
                                ∗
    Proof of (ii). Let φ ∈ O∞     be a D-exact form on J ∞ Y . The finite exactness on
(π0∞ )−1 (∪Uα ) holds since φ = Dϕα on every (π0∞ )−1 (Uα ) and, as was mentioned above,
the jet order [ϕα ] is bounded on the set of exterior forms Dϕα of fixed jet order [φ]. ✷

Lemma 19. Let U and V be open subsets of a fiber bundle Y and σ ∈ O∗∞ an exterior
form of finite jet order on the non-empty overlap (π0∞ )−1 (U ∩ V ) ⊂ J ∞ Y . Then, σ splits
into a sum σU + σV of exterior forms σU and σV of finite jet order on (π0∞ )−1 (U) and
(π0∞ )−1 (V ), respectively.
Proof. By taking a smooth partition of unity on U ∪ V subordinate to the cover {U, V }
and passing to the function with support in V , one gets a smooth real function f on U ∪V
which is 0 on a neighborhood of U − V and 1 on a neighborhood of V − U in U ∪ V . Let
(π0∞ )∗ f be the pull-back of f onto (π0∞ )−1 (U ∪ V ). The exterior form ((π0∞ )∗ f )σ is zero
on a neighborhood of (π0∞ )−1 (U) and, therefore, can be extended by 0 to (π0∞ )−1 (U). Let
us denote it σU . Accordingly, the exterior form (1 − (π0∞ )∗ f )σ has an extension σV by 0

                                                   14

to (π0∞ )−1 (V ). Then, σ = σU + σV is a desired decomposition because σU and σV are of
finite jet order which does not exceed that of σ.                                   ✷
                                                                                  ∗
  It is readily observed that Theorem 18 can be applied to de Rham cohomology of O∞
whose isomorphism (13) to that of Q∗∞ has been stated.

                            6. The global inverse problem

    The variational complex (24) provides the algebraic approach to the calculus of varia-
tions on fiber bundles in the class of exterior forms of locally finite jet order [3, 7, 17]. For
instance, the variational operator δ acting on Q0,n ∞ is the Euler–Lagrange map, while δ
                                                                                             ∞
acting on E1 is the Helmholtz–Sonin map. Let L ∈ Q0,n    ∞ be a horizontal density on J Y .
One can think of L as being a Lagrangian of local finite order. Then, the decomposition
(18) leads to the first variational formula

                                                                         1,n−1
               dL = τ (dL) + (Id − τ )(dL) = δ(L) + dH (φ),         φ ∈ Q∞     ,

where δ(L) is the Euler–Lagrange form associated with the Lagrangian L.
    Let us relate the cohomology isomorphism (25) to the global inverse problem of the
calculus of variations. As a particular repetition of Proposition 17, we come to its following
solution in the class of exterior forms of locally finite jet order.

Theorem 20. A Lagrangian L ∈ Q0,n
                              ∞ is variationally trivial, i.e., δ(L) = 0 if and only if


(28)                           L = h0 ϕ + dH h0 ξ,      ξ ∈ Q∗∞ ,

where ϕ is a closed n-form on Y (see the expression (26)).

Theorem 21. An Euler–Lagrange-type operator E ∈ E1 satisfies the Helmholtz condition
δ(E) = 0 if and only if

                               E = δ(L) + τ (φ),      L ∈ Q0,n
                                                           ∞ ,


where φ is a closed (n + 1)-form on Y (see the expression (27)).

   Theorem 21 contains the similar result of [1, 16].

                                               15
