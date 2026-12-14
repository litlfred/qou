---
doc_id: anderson1992-variational-bicomplex
doc_title: "Introduction to the variational bicomplex"
section_id: sec-002-pages-11-15
section_title: "pages 11-15"
pages: 11-15
source_file: Introduction_to_the_Variational_Bicomplex.pdf
source_sha256: c613523b8001addf
toc_source: none (split by page, agent manual ingest)
text_source: embedded
doc_brief: "Introduction to the variational bicomplex — 5 sections: pages 1-5; pages 6-10; pages 11-15"
---
INTRODUCTION TO THE VARIATIONAL BICOMPLEX                             61


   DEFINITION 2.6. The Euler-Lagrange complex £*(Joo(E)) for the fiber bun-
dle 7r: E ---+ M is the edge complex of the augmented variational bicomplex on
Joo(E):

                                                                                (2.14)



   This complex is the full and proper generalization of the model sequence (1.7)
which we introduced in section one.
   With the operations pr, tot, dH , d v , I, and 7r r ,3 in hand, as well as the usual
operations on vectors fields and forms (bracket, hook, Lie differentiation, .. . )
one can develop a very effective variational calculus. One result used repeatedly
in this calculus is the fact that if X is a vertical vector field on E and w is any
type (r,s) form, then

                                                                                (2 .15)

iFrom this result it then follows that

                    .cprx(W) = dv(pr X --l w) + pr X -.J dv(w).                 (2.16)

This formula generalizes (2 .3).
   THEOREM 2.7.   Let E be the trivial bundle R n+m ---+ R n. Then the rows and
columns of the augmented variational bicomplex (2.13) are exact. The E1.tler-
Lagrange complex (2.14) is also exact.
   One way to prove the exactness of (2.13) is to construct homotopy operators.
The homotopy operators for the columns of the variational bicomplex can be
easily constructed from (2.16), as applied to the radial, vertical vector field




The homotopy operators for the horizontal differential dH have been constructed
by Anderson [2], [3], Thlczyjew [27] and Olver [20] and are considerably more
complicated. Let us simply remark here that this complexity is borne of ne-
cessity since the usual de Rham type homotopy operators cannot work. We
illustrate this fact by observing that the vector field V = (u xx , u xy , u xz ) on R3
is Curl free and is in fact the Grad of the function f[u] = ux . But f cannot be
reconstructed from V using the standard line integral formula from the vector
calculus. In fact, the horizontal homotopy operators for (2.16) are more closely
related to the algebraic homotopy operators associated to certain Koszul com-
plexes. An alternative proof of the horizontal exactness of (2.13), valid in the
important special case where the coefficient functions are polynomials, is given
using the transform method described by Professor L. Dickey elsewhere in these
Proceedings.

62                               IAN M. ANDERSON

   We remark that if w E nr,3(J oo (E)) and dHw = 0 if r < n or lew) = 0
if r = n, then by local exactness there is a type (r - 1, s) form TJ such that
w = dHTJ. But if the differential order of w is k, Theorem (2.7) says nothing
about the differential order of TJ. In [2] a rather precise method of undetermined
coefficients is presented for solving the equation w = dHTJ for TJ. This method
implies, among other things, that if w is of order k, then the order of TJ need not
be more that k.
   In summary, given the fiber bundle 7f': E - t M, that is, the first item on the list
of mathematic data given at the beginning of this section, we can construct in a
canonical fashion the infinite jet bundle Joo (E), the variational bicomplex of dif-
ferential forms n*'*(JOO(E)) and its edge complex, the Euler-Lagrange complex
£*(JOO(E)). At this point, the cohomology groups of the variational bicomplex
and the Euler-Lagrange complex are well understood and will be described in
the next section. The remaining data, namely the transformation group G and
the differential relations n are used to enhance this basic step-up.
   The role of the group G is easily described. In many situations we are inter-
ested only in currents, Lagrangians, differential equations (that is, source forms)
etc. with certain prescribed symmetries. It is then natural to restrict our atten-
tion to the variational bicomplex (n~( (J oo (E)), dH, dv ) and the Euler-Lagrange
complex £(;(JOO(E)) of G invariant forms. For example, if ~ is a source form
which is invariant under the group G and if ~ is the Euler-Lagrange form for
some Lagrangian A, that is if ~ = E(A), one can ask whether ~ is the Euler-
Lagrange form of a G invariant Lagrangian. This is the G invariant version of
the inverse problem to the calculus of variations. The obstructions to finding G
invariant Lagrangians are given by the elements of

     Hn+l(£* (JOO(E))) = {locally variational, ~ inv~riant source .forms} .
              G                {source forms of G InvarIant Lagranglans}

Of particular interest to differential geometry and classical field theory are sit-
uations where E is some product of tensor bundles over M and the group G
includes the diffeomorphism group of the base manifold /111. Although the coho-
mology of the invariant variational bicomplex has been computed in some special
cases, which we shall summarize in §4, it is fair to say that there are few , if any,
general results. This can be a difficult problem.
   The differential relations n may represent open conditions on the jets of lo-
cal sections of E or they may represent systems of differential equations. These
equations may "be classical deterministic (well-posed) systems or they may be the
kind of under-determined or over-determined systems that are often encountered
in differential geometry. We prolong n to a set of differential equations n°o on
JOO(E) and then restrict (or pullback) the variational bicomplex on JOO(E) to
n 00. One immediate consequence of this construction is that the cohomology
group Hn-l(£*(n)) can now be identified with the vector space of conservation
laws for n. Tsujishita [23] has emphasized the role that the variational bicom-
plex can play in determining deformation invariants on the solution space of n
and in detecting obstructions to Gromov's h principle for differential equations.
Other interpretations and applications of the cohomology of the variational bi-

                   INTRODUCTION TO THE VARIATIONAL BICOMPLEX                    63


complex for differential equations continue to arise. In §5 we shall discuss a few
recent developments in this area.
   Because of the ability to make these modifications to the free variational
bicomplex (2.4) on Joo(E), a surprising diversity of phenomena from geometry
and topology, differential equations, and mathematical physics, including many
topics not directly related to the calculus of variations, can be studied in terms
of the cohomological properties of the variational bicomplex. The basic goals of
current research in this area is to develop better general methods for computIng
the cohomology of these variational bicomplexes and to seek new interpretations
and applications of these cohomology classes.

  §3. Global Properties of the Free Variational Bicomplex.
   The most important result concerning the variational bicomplex for the fiber
bundle 7r: E ---+ M, in the absence of a group action G on E and a system of
differential equations n, is the following.
  THEOREM 3.1. For any fiber bundle 7r: E ---+ M, the interior rows of the
augmented variational bicomplex

    o   ----t   no,3(J oo (E)) ~nl,3(Joo(E)) ~ n2,3(J oo (E)) ~ . . .
                                                                             (3 .1)
                                 ~ nn,3(J oo (E)) ~ FS(Joo(E)) ----t 0,

where s ~ I, are exact.
   This theorem is easily proved using standard techniques from global analy-
sis together with the fact that the interior rows of the variational bicomplex
are locally exact. One proof based upon partition of unity arguments and the
generalized Mayer- Vietoris sequence (see Bott and Tu [7]) is given in [2].
   COROLLARY 3.2. There always exists a global first variational formula for
any variational problem on E. If A E nn,O(Joo(E)) is any Lagrangian, then
there exists a type (n - 1, 1) form 1] such that

                                                                            (3.2)

If X is a vertical vector field on E, then there exists a type (n - 1,0) form (7
such that
                                                                           (3.3)

    We have presented enough of the variational calculus to be able to prove
this corollary. From the properties of the interior Euler operator I listed in
Theorem (2.6) we have that I(dvA) = E(A) and I(E(A)) = E(A) and hence
I(dvA - E(A)) = O. By the exactness of (3.1), with s = 1, there is a form 1] E
nn-l,l(Joo(E)) such that (3.2) holds. Equation (3.3) now follows immediately
from (2.15), (2.16) and (3.2).
    Equation (3.3) is a full and proper differential-geometric formulation of the
first variational formula (1.2) given in the introduction.

64                              IAN M. ANDERSON

   As Kuperschmidt [17] and Krupka [16] have emphasized, this Corollary truly
requires the use of Theorem 3.1. The local first variational formula for an ar-
bitrary order Lagrangian gives a local formula for TJ in terms of the Lagrangian
and its derivatives but this local formula does not patch together under changes
of coordinates (except in special circumstances such as n = 1, where TJ is· unique)
to give a globally well-defined form TJ.
   One can generalize equation (3.3) to the case where X is an arbitrary gener-
alized vector field on E. This then furnishes us with a global Noether's theorem.
Every global generalized symmetry of the Lagrangian A gives rise to a conserved
global n - 1 form u but once again it needs be remarked that the usual local
formula for this conserved form (T does not necessarily patch together to give the
global result.
   The general theory of Cartan forms in the calculus of variations (Krupka [15])
can also be readily developed using the variational bicomplex. Let us simply
remark here that the n form e = A - TJ provides us with a global Cartan form
for the Lagrangian A.
   Now define a map W from the de Rham complex n*(JOO(E)) to the Euler-
Lagrange complex £* (J oo (E)) by projection and if necessary, by integrating by
                                                    l


parts:
                                  7rP'O(w)        for p ~ n
                       w(w) = {                                                (3.4)
                                   J(7rn ,p-n(w)) for p ~ n.
A standard exercise in homological algebra then proves the following.
     THEOREM 3.4.   The map W induces an isomorphism in cohomology:



   Since E is a strong deformation retract of Joo (E), the de Rham cohomology
of these spaces coincide and we have the following solution to the global inverse
problem of the calculus of variations cite3, [23].
   COROLLARY 3.5. The obstructions to the construction of global Lagrangians
for source forms which satisfy the Helmholtz conditions lie in H n + 1 (E).
EXAMPLE    3.6. Suppose that M and N are compact oriented n manifolds and
that
                              h = h o{3( u) duo ® du/3
is a Riemannian metric on N. Let E : M x N -+ M. Then the volume form



on N pulls back to a closed form on E which represents a nontrivial cohomology
class in Hn(E). The associated Lagrangian A = w(v) on JOO(E) is found to be

                                                                              (3.5)

Our general theory implies that E(A) = O. (It is an amusing exercise to verify
this directly for any metric h.) Since v is not exact on E, the Lagrangian A

              INTRODUCTION TO THE VARIATIONAL BICOMPLEX                           65


is not a global divergence and represents a non-trivial cohomology class in the
Euler-Lagrange complex. The corresponding fundamental integral, defined on
sections of E, or equivalently on maps s: M - t N, is

                       F [s] =   1M (/'0 (s»)* (A) = 1M s* (v),
and coincides, apart from a numerical factor, with the topological degree of the
map s. This example illustrates how cohomology classes in Hn(£*(Joo(E»)) may
lead to topological invariants for the sections s of E. Other familiar invariants
such as the rotation index for regular closed curves in the plane and Gauss'
linking number for non-intersecting space curves in R3 may be uncovered in this
way.
   Consider now the special case where M is the two sphere S2 and N is the two
torus Sl x Sl. Let v = du A dv, where (u, v) are the standard angular coordinates
on N. The Lagrangian (3.5) becomes

                                                                               (3.6)

and, on sections s on E,

                  (jOO(S»*(A) = s*(du A dv) = s*(du) A s*(dv).
But s*(du) is a closed one form on S2 and is hence exact on S2. If we write

                                     s*(a)=dJ,
where J is a smooth real-valued function on S2, then

                            (jOO (s»)* (A) = d (J s* (13».
This proves that A is exact on all sections s of E. This example underscores
an important point - that the cohomology of the variational bicomplex is local
cohomology. Even though the Lagrangian (3.6) is an exact two form on all sec-
tions, A nevertheless defines a nontrivial cohomology class in the Euler-Lagrange
complex because it cannot be expressed as the horizontal derivative of a one
form whose value on a section s can be computed pointwise from the jets of s.
EXAMPLE 3 :7. Let U be an open region in R 3 , with coordinates (u l ,u 2 ,u 3 ) and
let E: R x U - t R. Let w be a closed two form on U pulled back to E and let

                   w= J( 7r 1.I (w» = (aIel + a 2 e2 + a 3 (}3) dx.
Then the system of ordinary differential equations

                                   ita = aa(uf3, uP)                           (3.7)

always satisfies the Helmholtz conditions. Equation (3.7) admits a global vari-
ational principle if and only if the form w is exact on U. In particular, if
U = R3 - {(O, 0, O)} and
