---
doc_id: anderson1992-variational-bicomplex
doc_title: "Introduction to the variational bicomplex"
section_id: sec-003-pages-16-20
section_title: "pages 16-20"
pages: 16-20
source_file: Introduction_to_the_Variational_Bicomplex.pdf
source_sha256: c613523b8001addf
toc_source: none (split by page, agent manual ingest)
text_source: embedded
doc_brief: "Introduction to the variational bicomplex — 5 sections: pages 1-5; pages 6-10; pages 11-15"
---
66                              IAN M. ANDERSON

then (3.7) becomes, in vector notation,

                                 ..       1       .
                                 u    = Ilull u x u.
These are the Lorentz force equations for the motion of a charged particle in the
field of a magnetic monopole. No global variational principle exists on JOO(E).
(Although one may be constructed if the electromagnetic field is re-interpreted
as a connection on S3.)
    Other applications and examples of cohomology classes for the free variational
bicomplex will be found in [2].

   §4. Cohomology Groups for Some Invariant Variational Bicom-
plexes.
   Given a transformation group G acting on the fiber bundle 7r: E ---+ M, we
now turn to the problem of computing the cohomology of the G invariant Euler-
Lagrange complex £a(JOO(E)). Unlike the case of the free Euler-Lagrange com-
plex there are no general results in this area comparable to Theorem 3.4 and one
must, at least for the present, address each individual situation directly.
   The methods of homological algebra provide us with an overall approach.
First, we try to show that the interior rows of the invariant augmented variational
bicomplex

     o - + n~3(JOO(E)) ~n~:J(JOO(E)) ~ n~:J(JOO(E)) ~ ...
                                                                              (4.1)
                              ~ n~/(JOO(E)) ~ Fl;(JOO(E)) - + 0,
are exact. The methods used to prove Theorem 3.4 cannot be used directly for,
in genera.l, the local homotopy operators are not G invariant and, in addition,
the pa.rtition of unity arguments which are essential to the generalized Mayer-
Vietoris principle fail. Still, the exactness of (4.1) can often be established by
constructing G invariant homotopy operators. Indeed, I know of no situation
where (4.1) fails to be exact. An obvious open problem therefore is to establish
the exactness of the interior rows of the G invariant variational bicomplex in
some degree of generality or, alternatively, to give examples of group actions
where exactness fails.
   Once the exactness of (4.1) is established, we have that



and the problem now becomes that of computing the cohomology of the G in-
variant de Rham complex on JOO(E). This can be done by using the second
spectral sequence for the variational bicomplex - that is, we first compute the
dv cohomology. This calculation seems to be the heart of the matter. The sub-
sequent terms in the spectral sequence are then computed, usually without much
difficulty, to arrive at H*(£a(JOO(E))).
   We now give four examples. With the exception of the first example, the
results presented here are all new. Details will appear elsewhere.

                       INTRODUCTION TO THE VARIATIONAL BICOMPLEX                       67


  EXAMPLE. The Inverse Problem of the Calculus of Variations for Autono-
mous Ordinary Differential Equations.
   Let N be a manifold, let E be the trivial bundle R x N -+ R, and let G
be the group of translations in the base. A form w on Joo (E) is G invariant if
and only if the coefficients of w do not explicitly depend upon the independent
variable x . In particular, a source form Ll E Fb(Joo(E)) defines an autonomous
system of ordinary differential equations.
      THEOREM          4.1. The cohomology of the G invariant Euler-Lagrange complex
zs
                              HP(£c(Joo(E))) ~ HP-l(N) EB HP(N).
   This theorem was first established by Thlczyjew [28]. Another proof, which
illustrates well the use of homological methods in our subject, can be briefly
sketched as follows. Since n = 1, the variational bicomplex consists of just two
columns. Any double complex with just two columns always leads to a long
exact sequence called the Wang sequence (see McCleary [18]). In the present
context the Wa ng sequence is
             HO ,p-l     dH     H1,P-l           i
                                                                           H~ 'p ...
      .. .     dv      -----+       d         -----+
                                        v                                     v
                                                                                  (4.2)
It is not too difficult to prove that
     H~ ,p-l(nd*(Joo(E))) ~ HP-l(N)                     and
        v

and that the induced map dH in (4.2) is zero. The result now follows from the
exactness of (4.2) .
   For example, with N = R2 - {(a,                   on,
                                        the system of equations
                             vit = -  and     v= 2 U 2
                         u 2 + v2                 u +v
are the Euler-Lagrange equations for the x dependent Lagrangian

                                    L -__ ~(·2   .2)
                                          2 'U +v +x
                                                               vu-uv
                                                                2  2
                                                               U   +v
but there does not exist a G invariant Lagrangian for this system.
     EXAMPLE.          The Natural Variational Bicomplex for Regular Plane Curves.
   For this example we let E be the trivial bundle R x R 2 -+ R and we let
n2 be the open subset of Joo(E) consisting of jets (x, 'U, V, it, V, u, v, ... ) with
u + v2 :f. O. Sections s of E with joo(s) E n define regular (immersed) plane
curves. The natural variational bicomplex for regular plane curves is the vari-
ational bicomplex on            n
                          consisting of those forms which are invariant under
the group G of arbitrary orientation preserving diffeomorphisms of the base R
(reparametrizations of the curve) and Euclidean motions in the fiber. For exam-
ple, Lagrangians A E n~o(n) assume the form
                                            A=L(K:,K:',K:", ... )ds,              (4.3)
where K: is the curvature of the curve and a prime denotes differentiation with
respect to arc-length s.

68                                    IAN M. ANDERSON

     THEOREM    4 .2. The cohomology of the natural Euler-Lagrange complex
HP(E(;(n)) is one dimensional for p = 0, 1, 2, two dimensional for p = 3,
one dimensional for p= 4, 5, 6, and zero dimensional for p > 6.
   Explicit generators for these cohomology classes can be given . For p = 1, the
cohomology is generated by the Lagrangian
                                            A = ",ds,                         ( 4.4)
a result first proved by Cheung [8] using the Griffiths formalism [14] for the
calculus of variations. For p = 2, the cohomology is generated by the source
form
                                  ~     = (vdu - udv) /\ dx
for which we have the Lagrangian

                                      A = ~(uv - vu) dx

but no Lagrangian of the form (4.3).
   The cohomology of the natural variational bicomplex for space curves has
also been computed [2] . Note that the functional defined by the Lagrangian
(4.4) determines , at least in the case of closed curves, the rotation index of the
curve. The interpretation of other cohomology classes in these Euler-Lagrange
complexes for plane and space curves as topological invariants is under current
investigation.
     EXAMPLE.   The Natural Variational Bicomplex for Riemannian Structures.
   Let M be a manifold and let Q --+ M be the fiber bundle of positive-definite
quadratic forms on the tangent bundle 6f M. A section g of Q gives a choice
of Riemannian metric on M . Let G be the diffeomorphism group on M . The
G invariant variational bicomplex on ]':;0 (Q) is called the natural variational
bicomplex for Riemannian structures. Lagrangians in this bicomplex include
those defined by complete contractions of indices of polynomials in the curvature
tensor and its covariant derivatives.
   THEOREM 4.3. The interior rows of the augmented nat'ural variational bi-
complex for Riemmanian structures are exact. The vertical cohomology groups
are generated by the forms
                                         P(w) /\ Q(,),
where P and Q are gl(n) invariant polynomials and wand, are the matrices of
one and two forms
                    i
                 • Wj   = gih d v gjh       and

where   r;h are the Christoffel symbols of the metric g.
   With these results in hand the cohomology HP(E(;(JOO(Q))) of the natural
Euler-Lagrange complex can be computed. In particular, for p ::; n the coho-
mology is generated by the Pontryagin forms and for p = n + 1 by the Euler-
Lagrange forms of the Chern-Simons Lagrangians. Thus Theorem 4.3 provides
us with generalizations of the work of Gilkey [12] and Anderson [1].

               INTRODUCTION TO THE VARIATIONAL BICOMPLEX                             69


   EXAMPLE.     Gelfand Fuks Cohomology
   Let E be the trivial bundle R n x R n -+ R n and let n be the open set in Joo (E)
defined by det( uf) -# O. A section s of E with jOO (s) E n corresponds to a local
diffeomorphism of Rn. Let G be the diffeomorphism group of the base space
Rn. Then it is not too difficult to prove a priori that the cohomology of the G
invariant Euler-Lagrange complex Ec(JOO(E)) is isomorphic to the Gelfand-Fuks
cohomology of formal vector fields on Rn. The variational bicomplex thereby
naturally provides us with a method to compute this Gelfand-Fuks cohomology.

   Finally; we remark that there seems to be close similarities between the coho-
mology of certain G invariant variational bicomplexes and BRST cohomology in
classical field theory although the precise relationships between these cohomol-
ogy groups have yet to be uncovered.

   §5. The Variational Bicomplex for Differential Equations.
    Every system of k-th order differential equations on E defines a subbundle
n -+ M of the finite jet bundle Jk(E) -+ M.          A solution to the differential
equation is a section s : M -+ E such that jk (s) E n. If we differentiate the
equations defining n we obtain a new system of equations n 1 -+ M called the
first prolongation of n. This process can be repeated. A basic assumption in
this geometric theory of differential equations is that for each I = 0, 1, 2, . .. , the
prolongation nl+1 fibers over nl. This assumption always holds for systems of
equations of Cauchy-Kowalevsky type . The integrability criteria of Goldschmidt
[6] enables us to check this assumption . When this assumption holds we can pull
the variational bicomplex on JOO(E) back to the infinite prolongation n°o of n
and so define the variational bicomplex (o*,*(n OO ), dH , d v ) of the differential
equations n.
    For example, with E : R2 x R -+ R2 and n an evolution equation defined by

                            Ut   = ]{(t , X, u, u x, U xx , . .. ),
forms a E 01,O(n oo ) and f3 E 00,1(n OO ) assume the form

                       a = A[u] dx + B[u] dy
and
                       f3 = A[u] 0 + B[u]Ox + C[u] Oxx + ... ,
where the coefficients A[u], B[u], C[u] are functions of t, X, u, and "spatial"
derivatives u x , U xx , ... only. The local formulas for the vertical differential
d v remain unchanged (and so the columns of this variational bicomplex remain
exact) but now

                   dH u = K[u] dt + U x dx,
                    dH 0 = dH(d v u) = dt 1\ (d v K[u]) + dx 1\ Ox,
                  dH U x = Dx(K[u]) dt + U xx dx,

70                              IAN M. ANDERSON

and so on. The rows of the variational bicomplex are no longer even locally
exact. In particular the elements of H;-l,O(n*'*(R oo ) are represented by type
                                           H
(n - 1,0) forms ( ie. currents) which are dH closed by virtue of the equations
and are therefore the classical differential conservation laws of R. In the case
of a system of ordinary differential equations (n = 1) the elements of HO,O(R oo )
are precisely the first integrals of the system.
   The first general result concerning the dH cohomology of the variational bi-
complex for differential equations is the Vinogradov two-line theorem (Vino-
gradov [29]), a restricted case of which we state as follows.
   THEOREM 5.1. Suppose R is a system of equations of Cauchy-I( owalevsky
type. Then for all s

                                                  for r < n.

    For completely integrable scalar evolution equations, H;-l,O(n* '*(R) is infi-
                                                             H
nite dimensional. There is an algorithm for directly computing all the conser-
vation laws for R which is very similar to that used to compute the generalized
symmetries of R. See Vinogradov [30]. The effectiveness of this algorithm is
still problematic if one considers the complexities involved in computing the
conservation laws for the BBM equation ( Duzhin [10], Olver [19]). To find all
the conservation laws for a given system of equations, it seems that this algo-
rithm works best in .conjunction with other methods such as that provided by
the theory of bi-Hamiltonian systems.
    If w E nn-l,O(R oo ) is a conserved form, then dvw E nn-l,l(Roo) is also dH
closed and therefore defines an element of H;-l.l(R oo ). If the form dvw is dH
                                                H
exact, then it may be that there is a d closed form w E nn-l(R) such that
  n 1
7r - ,O(w) = w. Conservation laws for R which arise in this fashion from the

topology of R (ie, from the total de Rham complex (0.* (R), d)) are called rigid
conservation laws. For example, for the equation u; + u; = 1 the conserved form



is rigid. Likewise the one form a dx + b dy, where a and b are constants, is a
rigid conservation law for Laplace's equation U xx + U yy = 0 on the torus. Thus,
in some sense, the essential conservation laws for R are those defined by classes
[w] E H;-l,O(R oo ) for which the class [dvw] E H;-l ,l(Roo) is non-trivial.
         H                                          H
   Elements [w] E H;-l,2(R oo ) detect the possible existence of variational princi-
                       H
pIes for R. Indeed, if the system of equations R are the Euler-Lagrange equations
for some Lagrangian A, then the first variational formula (3.1), when pulled back
to Roo, becomes


and thus the form
                                    w=dv(TJ)
is a dH closed type (n - 1,2) form. Zuckerman [31] calls w the universal con-
served current for A. It follows from the Vinogradov two-line theorem that w
