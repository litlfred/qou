---
doc_id: anderson1992-variational-bicomplex
doc_title: "Introduction to the variational bicomplex"
section_id: sec-001-pages-6-10
section_title: "pages 6-10"
pages: 6-10
source_file: Introduction_to_the_Variational_Bicomplex.pdf
source_sha256: c613523b8001addf
toc_source: none (split by page, agent manual ingest)
text_source: embedded
doc_brief: "Introduction to the variational bicomplex — 5 sections: pages 1-5; pages 6-10; pages 11-15"
---
56                                             IAN M. ANDERSON

   DEFINITION 2.1. A differential form w on JOO (E) is called a contact form if,
for every local section s of E,
                                                   [joo(s)]*(w) = o.

   The set of all contact forms on JOO (E) define a differential ideal C( Joo (E)) in
the ring n* (J oo (E)) of all differential forms on Joo (E). This ideal is generated
locally by the contact one forms
                        ()?    . = du? ·     . - u? · .. dx i
                            ~l'l .. · ~k              t l ' l .. · lk    ' l l l .. ·l kJ

for all k = 0, 1, 2, .... The exterior derivative of these contact one forms is
given by
                          d ()?    .       . = dx i /\ ()?         ".     (2.1)
                              ' l ' l .. · lk            '1'2 .. · ~kJ

A local basis for the full exterior algebra n*(Joo(E)) is given by the forms
                                               dx i , ()Q , ()f, ()ij , ....
It is often very advantageous in specific applications to introduce adapted basis
for the ideal of contact forms; this is one way of introducing the method of
moving frames into the calculus of variations.
   The important concepts of prolonged vector fields and total vector fields may
be defined in terms of the contact ideal.
    DEFINITION 2.2. Let X be a vector field on E. Then there is a unique vector
field on Joo (E) I called the prolongation of X and denoted by pr X , such that
   (i) X and pr X agree on functions on E, and
  (ii) pr X preserves the contact ideal: .LprX C(Joo(E)) C C(Joo(E)).

    DEFINITION 2.3. Let X be a vector field on M. Then there is a unique vector
field on Joo (E), called the total vector field of X and denoted by tot X, such that
   (i) X and tot X agree on functions on M I and
  (ii) tot X annihilates all contact one forms, that is, if w is a contact one form,
       then      totX - l w = O.
   There are other more geometric and less formal definitions of pr X and tot X
but the definitions given here have the advantage that they apply equally well
to generalized vector fields on E and on M. Explicit local formulas for pr X can
be found in any text on symmetry group methods for differential equations. See,
for example, Olver [20], p. 113. If a vector field X on M is given locally by

                    X -_Xi~        ~ then  .   ,

                           ux'
where Di is the total derivative vector field

                      D· = ~ + u? ~  + u?· ~ + .. . .                                       (2.2)
                        ,         OX'
                                   a                 'ou                IJ ou~
                                                                             J
Thus Definition 2.3 provides with an intrinsic definition of the total derivative
operators used in the introduction. Note that the vector fields tot X are not
defined on any finite jet bundle.
   To define the variational bicomplex, we bi-grade the forms on Joo(E) as fol-
lows.

              INTRODUCTION TO THE VARIATIONAL BICOMPLEX                            57


   DEFINITION 2.4. A p form w on J CXJ (E) is said to be of type (r, s), where
r + s = p, if at each point u = j CXJ (s) of J CXJ (E),



  whenever either
    (i) more than s of the vectors Xl, X 2 , .. • , Xp are 7fM vertical, or
   (ii) more than r of the vectors Xl, X 2 , .•. , Xp annihilate all contact one
        forms .
Denote the' space of type (r,s) forms on J CXJ (E) by or,s(JCXJ (E)) .

  In local coordinates, a type (r , s) form is a sum of terms of the form



where the coefficient f[u] is a function of the coordinates xi, u Q , and finitely
many derivatives .
  We have the direct sum decomposition

                       OP(JOO(E)) =     EB or,s(J OO (E)) .
                                       r+s =p
It should be emphasized that this decomposition is not possible on any fi-
nite dimensional jet bundle. Let 7f r ,s be the proj ection from OP(JOO (E)) to
or,s(Joo (E)), where p = r + s.
   The exterior derivative



now splits into horizontal and vertical differentials



where


and



Since d 2 = 0, we have that

                                                        d~ = O.

In local coordinates the horizontal and vertical differentials of a function f[u]
are

            dH f = [-af . +u · --+u
                              Qf) f      o f ] d x i = (D i f) d X i
                                      ·· --+···
                                        Q

                     ax'      l   auQ
                                        'J   auC!J

58                               IAN M. ANDERSON

and




We also have that

                                         and

and, by virtue of (2 .1),

                                               and    d y ()J = o.

Thus the familiar process of total differentiation determines the horizontal differ-
ential dH . The vertical differential d y can be viewed as a general "infinitesimal
field variation" . Specifically, if s£ is a one parameter family of local sections of
E and f is a smooth function on Joo (E), then

                                                                                  (2.3)

where X is the vertical vector field




    DEFINITION 2.5. The variational bicomplex for the fiber bundle 7r: E ~ M
is the double complex (n* '* (Joo(E)) , dH , dy ) of differential forms on the infinite
jet bundle Joo(E) of E:



                       Idv                                                        Idv
           o   - - + nO,3                                                       nn,3

                       Idv         I d I d                           I     dH
                                                                                  Idv
           o - - + nO,2 ~ n 1,2 - - + n 2,2 - - +
                                          H            H         nn-1,2 - - + nn,2


                    Idv     Idv         Idv                          Idv       Idv
                                                                          d
           o - - + nO,l ~ n 1,l ~ n 2,l ~                        nn-1,1 - -H+ nn,l

                    Idv     Idv         Idv                          Idv          Idv
                                                                           dH
 o - - + R - - + nO,O ~ n 1,O ~ n 2,O ~                          nn-1,O - - + nn,O
                                                                                 (2.4)
  The bottom edge of this complex (with n = 3) formalizes the first four terms of
our model sequence (1.7). In particular, a form ,\ E nn,O(Joo(E)) is a Lagrangian

              INTRODUCTION TO THE VARIATIONAL BICOMPLEX                         59


for a variational problem on E -      the corresponding functional F is defined on
smooth sections s: M ---+ E by




In local coordinates the form .A assumes the form



The Euler-Lagrange form for .A is the type (n, 1) form defined by



where Ea(L) are the components of the classical Euler-Lagrange operator

                            8L      8L   8L
                    Ea(L) = ~ a - Di~ +Dij~ - ....                           (2.5)
                              uu         uuf        uU0

   Forms of type (n, s) are automatically dH closed but they are not always, even
locally, dH exact. (Contrast to the ordinary exterior derivative d on manifolds.)
To characterize those forms of maximum horizontal degree which are dH exact
we define, for s 2: 1, a co-augmentation map



in local coordinates by




Because of its formal similarities with the Euler-Lagrange operator, the map
1 is called the interior Euler operator (the partial differentiations in (2.5) are
replaced in (2.6) by interior products). The following theorem shows that this
operator 1 might also justifiably be called an «integration by parts" operator.
  THEOREM     2.6. The map 1 enjoys the following properties.
 (i) 1fT] E nn-l ,3(J OO (E)), then

                                                                             (2.7)

 (ii) Ifw E nn,3(J oo (E)), then there locally exists a form T] E nn-l ,3 (JOO(E))
      such that
                                                                             (2.8)
(iii) The operator 1 is a projection operator, that is

                                                                             (2.9)

60                              IAN M. ANDERSON

(iv) If A E nn,O(Joo(E)) is a Lagrangian, then

                                     E(A) = I(dvA).                             (2.10)

 (v) If Ll is a type (n, 1) form of the type

                                                                                (2.11)

     then the differential operator with components Lla satisfies the Helmholtz
     conditions (1.6) of the inverse problem of the calculus of variations if and
     only if
                                     I(dvLl) = o.                          (2.12)
   These properties are all easily proved [2]. Property (ii) holds globally but this
is a less trivial result which we shall discuss in the next section. Let



A form w E nn,3(J oo (E)) lies in F 3(JOO(E)) if and only if I(w) = w. The space
FI(JOO(E)) consists precisely of those forms which are given locally by (2.11) -
these forms are called source forms by Takens [22].
   Finally, let us define another differential



by
                                bv(w) = I(dv(w)).
A simple calculation shows that b~ = O. Then the augmented variational bicom-
plex on JOO(E) is the double complex



                    Idv                                       Idv         Ibv
         o - - + nO,3                                  nn,3 ~ F3 - - + 0

                   Idv                                  Idv       Ibv
                                 d H              d
         o - - + n O,2 ~ n l ,2 - - + ... nn-I,2 - - + nn, - - + F 2 - - + 0
                                                        H 2  I


                    Idv        Idv             Idv            Idv        Ibv
         o - - + nO,1 ~ nl,l ~ ... nn-l,l ~ nn,l ~ FI - - + 0
                    Idv        Idv             Idv            Idv
o - - + R - - + nO,O ~ nl,O ~ ... nn-I,O ~nn,o
                                                                                (2.13)
