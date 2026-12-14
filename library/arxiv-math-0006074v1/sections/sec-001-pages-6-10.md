---
doc_id: arxiv-math-0006074v1
doc_title: "Cohomology of the variational bicomplex on the infinite order jet space"
section_id: sec-001-pages-6-10
section_title: "pages 6-10"
pages: 6-10
source_file: 0006074v1.pdf
source_sha256: 3c991fada4b7d955
toc_source: none (split by page, agent manual ingest)
text_source: embedded
doc_brief: "Cohomology of the variational bicomplex on the infinite order jet space — 4 sections: pages 1-5; pages 6-10; pages 11-15"
---
of sheaves of differential forms on J ∞ Y :

                 dV ✻           dV ✻               dV ✻              dV ✻          −δ ✻
                         dH             dH                 dH                 τ
           0→       Qk,0
                     ∞ −→          Qk,1
                                    ∞ −→ · · ·        Qk,m
                                                       ∞ −→ · · ·        Qk,n
                                                                            ∞ −→     Ek → 0
                    ..             ..                 ..                 ..          ..
                     .              .                  .                  .           .
                 dV ✻           dV ✻               dV ✻              dV ✻          −δ ✻
                     1,0 dH             dH                 dH                 τ
           0→       Q∞  −→         Q1,1
                                    ∞ −→ · · ·        Q1,m
                                                       ∞ −→ · · ·        Q1,n
                                                                          ∞ −→       E1 → 0
(4)              dV ✻           dV ✻               dV ✻              dV ✻          −δ ✻
                          dH            dH                 dH
      0→R→          Q0∞ −→         Q0,1
                                    ∞ −→ · · ·        Q0,m
                                                       ∞ −→ · · ·        Q0,n
                                                                          ∞ ≡        Q0,n
                                                                                      ∞

                π ∞∗ ✻         π ∞∗ ✻             π ∞∗ ✻            π ∞∗ ✻
                           d             d                  d                 d
      0→R→          O0X −→         O1X −→ · · ·       Om
                                                       X −→ · · ·        OnX −→ 0
                    ✻              ✻                  ✻                  ✻
                    0              0                  0                  0

The second row and the last column of this bicomplex form the variational complex
                               d        d         d         δ        δ
(5)           0 → R → Q0∞ −→
                           H
                             Q0,1 H       H  0,n
                              ∞ −→ · · · −→ Q∞ −→ E1 −→ E2 −→ · · · .


The corresponding variational bicomplexes {Q∗∞ , Ek } and {O∞
                                                            ∗
                                                              , E k } of the differential
          ∗         ∗
calculus Q∞ and O∞ take place.
    There are the well-known statements summarized usually as the algebraic Poincaré
lemma (see, e.g., [13, 17]).
Lemma 2. If Y is a contractible fiber bundle Rn+p → Rn , the variational bicomplex
  ∗                                             ∗
{O∞ , E k } of the graded differential algebra O∞ is exact.
   It follows that the variational bicomplex of sheaves (4) is exact for any smooth fiber
bundle Y → X. Moreover, all sheaves Qk,m in this bicomplex are fine, and so are the
sheaves Ek in accordance with the following lemma.
Lemma 3. Sheaves Ek , k > 0, are fine.
Proof. Though R-modules Ek>1 fail to be Q0∞ -modules [17], one can use the fact that
the sheaves Ek>0 are projections τ (Qk,n                  0
                                       ∞ ) of sheaves of Q∞ -modules. Let U = {Ui }i∈I be
a locally finite open covering of J ∞ Y and {fi ∈ Q0∞ } the associated partition of unity.
For any open subset U ⊂ J ∞ Y and any section ϕ of the sheaf Qk,n  ∞ over U, let us put


                                                  6

hi (ϕ) = fi ϕ. Then, {hi } provide a family of endomorphisms of the sheaf Qk,n
                                                                           ∞ , required
for Qk,n                                     k,n
      ∞ to be fine. Endomorphisms hi of Q∞ also yield the R-module endomorphisms

                                                 in            h           τ
                            hi = τ ◦ hi : Ek −→ Qk,n i k,n
                                                 ∞ −→ Q∞ −→ Ek


of the sheaves Ek . They possess the properties required for Ek to be a fine sheaf. Indeed,
for each i ∈ I, there is a closed set supp fi ⊂ Ui such that hi is zero outside this set, while
the sum     hi is the identity morphism.
          P
                                                                                            ✷
           i∈I

   This Lemma simplify essentially our cohomology computation of the variational bi-
complex in comparison with that in [1, 16]. Since all sheaves except R and π ∞∗ O∗X in
the bicomplex (4) are fine, the abstract de Rham theorem ([6], Theorem 2.12.1) can be
applied to columns and rows of this bicomplex in a straightforward way. We will quote
the following variant of this theorem.
Theorem 4. Let
                            h     h0        h1        hp−1         hp
(6)                0 → S −→ S0 −→ S1 −→ · · · −→ Sp −→ Sp+1 ,                  p > 1,

be an exact sequence of sheaves on a paracompact topological space Z, where the sheaves
Sp and Sp+1 are not necessarily acyclic, and let

                        h              h0                 h1        hp−1        hp
(7)       0 → Γ(Z, S) −→
                       ∗
                         Γ(Z, S0 ) −→
                                    ∗
                                      Γ(Z, S1 ) −→
                                                 ∗
                                                   · · · −→
                                                          ∗
                                                            Γ(Z, Sp) −→
                                                                      ∗
                                                                        Γ(Z, Sp+1)

be the corresponding cochain complex of structure groups of these sheaves. The q-
cohomology groups of the cochain complex (7) for 0 ≤ q ≤ p are isomorphic to the
cohomology groups H q (Z, S) of Z with coefficients in the sheaf S.
    The dH - and δ-cohomology of the differential calculus Q∗∞ on J ∞ Y has been found
in [16]. Its δ-cohomology at terms Q0,n
                                     ∞ and E1 has been also obtained in [1] (several
statements without proof were announced in [2]). We recover this cohomology in a short
way due to Lemma 3, and complete it by the dV -cohomology of Q∗∞ corresponding to
columns of the bicomplex (4).

                                  4. Cohomology of Q∗∞

      We start from the following facts.

                                                      7

Lemma 5. There is an isomorphism

(8)                         H ∗ (J ∞ Y, R) = H ∗ (Y, R) = H ∗ (Y )

between cohomology H ∗ (J ∞ Y, R) of J ∞ Y with coefficients in the constant sheaf R, that
H ∗ (Y, R) of Y , and de Rham cohomology H ∗ (Y ) of Y .
Proof. A fiber bundle Y is a strong deformation retract of J ∞ Y . Then, the first isomor-
phism in (8) follows from the Vietoris–Begle theorem ([4], Theorem 11.4; [9], Corollary
2.7.7), while the second one is a consequence of the well-known de Rham theorem.       ✷

Lemma 6. There is an isomorphism

(9)                         H ∗ (J ∞ Y, π ∞∗ Om      ∗     ∗ m
                                              X ) = H (Y, π OX )

between cohomology H ∗ (J ∞ Y, π ∞∗ Om       ∞
                                     X ) of J Y with coefficients in the pull-back sheaf
π ∞∗ Om                                               ∗ m
      X and that of Y with coefficients in the sheaf π OX .

Proof. The isomorphism (9) also follows from the facts that Y is a strong deformation
retract of J ∞ Y and that π ∞∗ Om                        ∞                ∗ m
                                X is the pull-back onto J Y of the sheaf π OX on Y ([9],
Corollary 2.7.7).                                                                    ✷

Remark 7. Lemma 5 and Lemma 6 are corollary of Lemma 2 as follows. Let us consider
the open surjection π0∞ : J ∞ Y → Y and the direct images π0∗      ∞         ∞
                                                                     R and π0∗ (π ∞∗ OmX ) of
sheaves R and π ∞∗ Om         ∞                                                 ∗ m
                       X on J Y . They are isomorphic to the sheaves R and π OX on Y ,
respectively. Lemma 2 shows that, every point y ∈ Y has a base of open neighbourhoods
{Uy } whose inverse images (π0∞ )−1 (Uy ) are acyclic for the sheaves R and π ∞∗OmX . Then,
a weak version of the Leray theorem states the cohomology isomorphisms (8) and (9) [8].
Moreover, since other sheaves in the bicomplex (4) are acyclic on (π0∞ )−1 (Uy ) and the
bicomplexes of their sections over (π0∞ )−1 (Uy ) are exact, we have the exact direct image
   ∞ ∗     ∞
{π0∗ Q∞ , π0∗ Ek } on Y of the bicomplex (4), whose rows and columns are resolutions of
sheaves on Y . Due to the R-algebra isomorphism Q∗∞ = Γ(Y, π0∗       ∞ ∗
                                                                       Q∞ ), one can study
                                                      ∗
cohomology of the graded differential R-algebra Q∞ by use of this variational bicomplex
on Y . In particular, it follows that cohomology of Q∗∞ of degree q > dim Y vanishes.
    Turn to de Rham cohomology of the algebra Q∗∞ . Let us consider the de Rham complex
of sheaves
                                            d        d
(10)                       0 → R → Q0∞ −→ Q1∞ −→ · · ·

                                              8

on J ∞ Y and the de Rham complex of their structure algebras
                                                      d             d
(11)                            0 → R → Q0∞ −→ Q1∞ −→ · · · .


Proposition 8. There is an isomorphism

                                         H ∗ (Q∗∞ ) = H ∗ (Y )

of de Rham cohomology H ∗ (Q∗∞ ) of the graded differential algebra Q∗∞ to that H ∗ (Y ) of
the fiber bundle Y .
Proof. The proof is obvious. The complex (10) is exact due to the Poincaré lemma, and
is a resolution of the constant sheaf R on J ∞ Y since Q∗∞ are sheaves of Q0∞ -modules.
Then, Theorem 4 and Lemma 5 complete the proof.                                     ✷
   It follows that every closed form φ ∈ Q∗∞ splits into the sum

(12)                               φ = ϕ + dξ,            ξ ∈ Q∗∞ ,

where ϕ is a closed form on the fiber bundle Y . This splitting plays an important role in
                                                     ∗
the sequel. Since the graded differential algebras O∞  and Q∗∞ have the same de Rham
cohomology, we further agree to call
                                            def
(13)                           H ∗ (J ∞ Y ) = H ∗ (Q∗∞ ) = H ∗ (O∞
                                                                 ∗
                                                                   )

the de Rham cohomology of J ∞ Y .
   Let us consider the vertical exact sequence of sheaves
                        π ∞∗         d            d         d
(14)           0 → Om     0,m V       V  k,m V
                    X −→ Q∞ −→ · · · −→ Q∞ −→ · · · ,                       0 ≤ m ≤ n,

in the variational bicomplex (4) and the complex of their structure algebras
                                     π ∞∗             d         d       d
(15)                 0 → Om (X) −→ Q0,m V       V  k,m V
                                    ∞ −→ · · · −→ Q∞ −→ · · · .



Proposition 9. There is an isomorphism

(16)                              H ∗ (m, dV ) = H ∗ (Y, π ∗ Om
                                                              X)


                                                      9

of the cohomology groups H ∗ (m, dV ) of the complex (15) to the cohomology groups
H ∗ (Y, π ∗ Om                                                  ∗ m
             X ) of Y with coefficients in the pull-back sheaf π OX on Y .

Proof. The exact sequence (14) is a resolution of the pull-back sheaf π ∞∗ Om     ∞
                                                                            X on J Y .
Then, by virtue of Theorem 4, we have a cohomology isomorphism

                              H ∗ (m, dV ) = H ∗(J ∞ Y, π ∞∗ Om
                                                              X ).


Lemma 6 completes the proof.                                                             ✷

Corollary 10. Cohomology groups H >dim Y (m, dV ) vanish.
   The cohomology groups H ∗ (m, dV ) have a C ∞ (X)-module structure. For instance, let

                                         Y ∼
                                           =X ×V →X

be a trivial fiber bundle with a typical fiber V . There is an obvious isomorphism of
R-modules

                                H ∗ (m, dV ) = Om    ∗
                                                X ⊗ H (V ).


    Turn now to the rows of the variational bicomplex (4). We have the exact sequence
of sheaves
                          d         d        d           τ
               0 → Qk,0 H k,1 H       H  k,n
                    ∞ −→ Q∞ −→ · · · −→ Q∞ −→ Ek → 0,                k > 0.

Since the sheaves Qk,0                                                         k,0
                    ∞ and Ek are fine, this is a resolution of the fine sheaf Q∞ . It states
immediately the following.
Proposition 11. The cohomology groups H ∗ (k, dH ) of the complex
                          d          d       d           τ
(17)           0 → Qk,0 H k,1 H       H  k,n
                    ∞ −→ Q∞ −→ · · · −→ Q∞ −→ Ek → 0,                k > 0,

are trivial.
   This result at terms Qk,<n
                         ∞    recovers that of [16]. The exactness of the complex (17) at
           k,n
the term Q∞ means that, if

                                  τ (φ) = 0,          φ ∈ Qk,n
                                                           ∞ ,


                                                 10
