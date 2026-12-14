---
doc_id: introduction-to-the-variational-bicomplex
doc_title: "Contemporary Mathematics"
section_id: sec-001-ax
section_title: "ax'"
section_number: null
pages: 7-17
source_pdf: Introduction_to_the_Variational_Bicomplex.pdf
source_sha256: c613523b8001addf
toc_source: none
---
DEFINITION 2.4. A p form w on JCXJ (E) is said to be of type (r, s), where 
r + s = p, if at each point u = jCXJ (s) of JCXJ (E), 
whenever either 
(i) more than s of the vectors Xl, X 2 , .. • , Xp are 7fM vert ical, or 
(ii) more than r of the vectors Xl, X 2 , .•. , Xp annihilate all contact one 
forms . 
Denote the' space of type (r,s) forms on JCXJ (E) by or,s(J CXJ (E)) . 
In local coordinates, a type (r, s) form is a sum of terms of th e form 
where the coefficient f[u] is a function of the coordinat es xi, u
Q
, and finit ely 
many derivatives . 
We have the direct sum decomposition 
OP(JOO(E)) = EB or,s (J OO (E)) . 
r+s=p 
It should be emphasized that this decomposition is not possibl e on any finite dimensional jet bundle. Let 7fr ,s be the proj ection from OP(JOO (E)) to 
or,s(J oo (E)), where p = r + s. 
The exterior derivative 
now splits into horizontal and vertical differentials 
where 
and 
Since d2 = 0, we have that 
d~ = O. 
In local coordinates the horizontal and vertical differentials of a function f[u] 
are 
d f [a f Q f) f Q of] d i (D f) d i 
H = - . +u · --+u ·· --+··· x = i X ax' l auQ ' J auC! J 
58 IAN M. ANDERSON 
and 
We also have that 
and 
and, by virtue of (2.1), 
and dy ()J = o. 
Thus the familiar process of total differentiation determines the horizontal differential dH . The vertical differential dy can be viewed as a general "infinitesimal 
field variation " . Specifically, if s£ is a one parameter family of local sections of 
E and f is a smooth function on Joo (E), then 
(2.3) 
where X is the vertical vector field 
DEFINITION 2.5. The variational bicomplex for the fiber bundle 7r: E ~ M 
is the double complex (n* '* (Joo(E)), dH , dy ) of differential forms on the infinite 
jet bundle Joo(E) of E: 
Idv Idv 
o --+ nO,3 nn,3 
Idv I I I Idv 
o --+ nO,2 ~ n 1,2 dH n 2,2 dH nn-1,2 dH nn,2 --+ --+ --+ 
Idv Idv Idv Idv Idv 
o --+ nO,l ~ n 1,l ~ n 2,l ~ nn-1,1 dH nn,l --+ 
Idv Idv Idv Idv Idv 
o --+ R--+ nO,O ~ n 1,O ~ n 2,O ~ nn-1,O dH nn,O --+ 
(2.4) 
The bottom edge of this complex (with n = 3) formalizes the first four terms of 
our model sequence (1.7). In particular, a form ,\ E nn,O(Joo(E)) is a Lagrangian 
INTRODUCTION TO THE VARIATIONAL BICOMPLEX 59 
for a variational problem on E - the corresponding functional F is defined on 
smooth sections s: M ---+ E by 
In local coordinates the form .A assumes the form 
The Euler-Lagrange form for .A is the type (n, 1) form defined by 
where Ea(L) are the components of the classical Euler-Lagrange operator 
8L 8L 8L Ea(L) = ~ - Di~ +Dij~ - .... uu a uuf uU0 (2.5) 
Forms of type (n, s) are automatically dH closed but they are not always, even 
locally, dH exact. (Contrast to the ordinary exterior derivative d on manifolds.) 
To characterize those forms of maximum horizontal degree which are d H exact 
we define, for s 2: 1, a co-augmentation map 
in local coordinates by 
Because of its formal similarities with the Euler-Lagrange operator, the map 
1 is called the interior Euler operator (the partial differentiations in (2.5) are 
replaced in (2.6) by interior products). The following theorem shows that this 
operator 1 might also justifiably be called an «integration by parts" operator. 
THEOREM 2.6. The map 1 enjoys the following properties. 
(i) 1fT] E nn-l ,3(JOO (E)), then 
(2.7) 
(ii) Ifw E nn,3(J oo (E)), then there locally exists a form T] E nn-l ,3 (JOO(E)) 
such that 
(2.8) 
(iii) The operator 1 is a projection operator, that is 
(2.9) 
60 IAN M. ANDERSON 
(iv) If A E nn,O(Joo(E)) is a Lagrangian, then 
E(A) = I(dvA). (2.10) 
(v) If Ll is a type (n, 1) form of the type 
(2.11) 
then the differential operator with components Lla satisfies the Helmholtz 
conditions (1.6) of the inverse problem of the calculus of variations if and 
only if 
I(dvLl) = o. (2.12) 
These properties are all easily proved [2]. Property (ii) holds globally but this 
is a less trivial result which we shall discuss in the next section. Let 
A form w E nn,3(J oo (E)) lies in F 3(JOO(E)) if and only if I(w) = w. The space 
FI(JOO(E)) consists precisely of those forms which are given locally by (2.11) -
these forms are called source forms by Takens [22]. 
Finally, let us define another differential 
by 
bv(w) = I(dv(w)). 
A simple calculation shows that b~ = O. Then the augmented variational bicomplex on JOO(E) is the double complex 
Idv Idv Ibv 
o --+ nO,3 nn,3 ~ F3 --+ 0 
Idv Idv Ibv 
o --+ n O,2 ~ n l ,2 dH ... nn-I,2 dH 2 I 2 --+ --+ nn, --+ F --+ 0 
Idv Idv Idv Idv Ibv 
o --+ nO,1 ~ nl,l ~ ... nn-l,l ~ nn,l ~ FI --+ 0 
Idv Idv Idv Idv 
o --+ R --+ nO,O ~ nl,O ~ ... nn-I,O ~nn,o 
(2.13) 
INTRODUCTION TO THE VARIATIONAL BICOMPLEX 61 
DEFINITION 2.6. The Euler-Lagrange complex £*(Joo(E)) for the fiber bundle 7r: E ---+ M is the edge complex of the augmented variational bicomplex on 
Joo(E): 
(2.14) 
This complex is the full and proper generalization of the model sequence (1.7) 
which we introduced in section one. 
With the operations pr, tot, dH , dv , I, and 7rr ,3 in hand, as well as the usual 
operations on vectors fields and forms (bracket, hook, Lie differentiation, .. . ) 
one can develop a very effective variational calculus. One result used repeatedly 
in this calculus is the fact that if X is a vertical vector field on E and w is any 
type (r,s) form, then 
(2.15) 
iFrom this result it then follows that 
.cprx(W) = dv(pr X --l w) + pr X -.J dv(w). (2.16) 
This formula generalizes (2.3). 
THEOREM 2.7. Let E be the trivial bundle R n+m ---+ R n. Then the rows and 
columns of the augmented variational bicomplex (2.13) are exact. The E1.tlerLagrange complex (2.14) is also exact. 
One way to prove the exactness of (2.13) is to construct homotopy operators. 
The homotopy operators for the columns of the variational bicomplex can be 
easily constructed from (2.16), as applied to the radial, vertical vector field 
The homotopy operators for the horizontal differential d H have been constructed 
by Anderson [2], [3], Thlczyjew [27] and Olver [20] and are considerably more 
complicated. Let us simply remark here that this complexity is borne of necessity since the usual de Rham type homotopy operators cannot work. We 
illustrate this fact by observing that the vector field V = (uxx , uxy , uxz ) on R3 
is Curl free and is in fact the Grad of the function f[u] = ux . But f cannot be 
reconstructed from V using the standard line integral formula from the vector 
calculus. In fact, the horizontal homotopy operators for (2.16) are more closely 
related to the algebraic homotopy operators associated to certain Koszul complexes. An alternative proof of the horizontal exactness of (2.13), valid in the 
important special case where the coefficient functions are polynomials, is given 
using the transform method described by Professor L. Dickey elsewhere in these 
Proceedings. 
62 IAN M. ANDERSON 
We remark that if w E nr,3(Joo (E)) and dHw = 0 if r < n or lew) = 0 
if r = n, then by local exactness there is a type (r - 1, s) form TJ such that 
w = dHTJ. But if the differential order of w is k, Theorem (2.7) says nothing 
about the differential order of TJ. In [2] a rather precise method of undetermined 
coefficients is presented for solving the equation w = dHTJ for TJ. This method 
implies, among other things, that if w is of order k, then the order of TJ need not 
be more that k. 
In summary, given the fiber bundle 7f': E -t M, that is, the first item on the list 
of mathematic data given at the beginning of this section, we can construct in a 
canonical fashion the infinite jet bundle Joo (E), the variational bicomplex of differential forms n*'*(JOO(E)) and its edge complex, the Euler-Lagrange complex 
£*(JOO(E)). At this point, the cohomology groups of the variational bicomplex 
and the Euler-Lagrange complex are well understood and will be described in 
the next section. The remaining data, namely the transformation group G and 
the differential relations n are used to enhance this basic step-up. 
The role of the group G is easily described. In many situations we are interested only in currents, Lagrangians, differential equations (that is, source forms) 
etc. with certain prescribed symmetries. It is then natural to restrict our attention to the variational bicomplex (n~( (J oo (E)), d H, dv ) and the Euler-Lagrange 
complex £(;(JOO(E)) of G invariant forms. For example, if ~ is a source form 
which is invariant under the group G and if ~ is the Euler-Lagrange form for 
some Lagrangian A, that is if ~ = E(A), one can ask whether ~ is the EulerLagrange form of a G invariant Lagrangian. This is the G invariant version of 
the inverse problem to the calculus of variations. The obstructions to finding G 
invariant Lagrangians are given by the elements of 
Hn+l(£* (JOO(E))) = {locally variational, ~ inv~riant source .forms} . 
G {source forms of G InvarIant Lagranglans} 
Of particular interest to differential geometry and classical field theory are situations where E is some product of tensor bundles over M and the group G 
includes the diffeomorphism group of the base manifold /111. Although the cohomology of the invariant variational bicomplex has been computed in some special 
cases, which we shall summarize in §4, it is fair to say that there are few, if any, 
general results. This can be a difficult problem. 
The differential relations n may represent open conditions on the jets of local sections of E or they may represent systems of differential equations. These 
equations may "be classical deterministic (well-posed) systems or they may be the 
kind of under-determined or over-determined systems that are often encountered 
in differential geometry. We prolong n to a set of differential equations n°o on 
JOO(E) and then restrict (or pullback) the variational bicomplex on JOO(E) to 
n 00. One immediate consequence of this construction is that the cohomology 
group Hn-l(£*(n)) can now be identified with the vector space of conservation 
laws for n. Tsujishita [23] has emphasized the role that the variational bicomplex can play in determining deformation invariants on the solution space of n 
and in detecting obstructions to Gromov's h principle for differential equations. 
Other interpretations and applications of the cohomology of the variational bi-
INTRODUCTION TO THE VARIATIONAL BICOMPLEX 63 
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
o ----t no,3(J oo (E)) ~nl,3(Joo(E)) ~ n2,3(Joo (E)) ~ . . . 
~ nn,3(J oo (E)) ~ FS(Joo(E)) ----t 0, 
where s ~ I, are exact. 
(3.1 ) 
This theorem is easily proved using standard techniques from global analysis together with the fact that the interior rows of the variational bicomplex 
are locally exact. One proof based upon partition of unity arguments and the 
generalized Mayer- Vietoris sequence (see Bott and Tu [7]) is given in [2]. 
COROLLARY 3.2. There always exists a global first variational formula for 
any variational problem on E. If A E nn,O(Joo(E)) is any Lagrangian, then 
there exists a type (n - 1, 1) form 1] such that 
(3.2) 
If X is a vertica l vector field on E, then there exists a type (n - 1,0) form (7 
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
64 IAN M. ANDERSON 
As Kuperschmidt [17] and Krupka [16] have emphasized, this Corollary truly 
requires the use of Theorem 3.1. The local first variational formula for an arbitrary order Lagrangian gives a local formula for TJ in terms of the Lagrangian 
and its derivatives but this local formula does not patch together under changes 
of coordinates (except in special circumstances such as n = 1, where TJ is· unique) 
to give a globally well-defined form TJ. 
One can generalize equation (3.3) to the case where X is an arbitrary generalized vector field on E. This then furnishes us with a global Noether's theorem. 
Every global generalized symmetry of the Lagrangian A gives rise to a conserved 
global n - 1 form u but once again it needs be remarked that the usual local 
formula for this conserved form (T does not necessarily patch together to give the 
global result. 
The general theory of Cartan forms in the calculus of variations (Krupka [15]) 
can also be readily developed using the variational bicomplex. Let us simply 
remark here that the n form e = A - TJ provides us with a global Cartan form 
for the Lagrangian A. 
Now define a map W from the de Rham complex n*(JOO(E)) to the EulerLagrange complex £* (J oo (E)) by projection and l if necessary, by integrating by 
parts: 
w(w) = { 
7rP'O(w) for p ~ n 
J(7rn,p-n(w)) for p ~ n. 
(3.4) 
A standard exercise in homological algebra then proves the following. 
THEOREM 3.4. The map W induces an isomorphism in cohomology: 
Since E is a strong deformation retract of Joo (E), the de Rham cohomology 
of these spaces coincide and we have the following solution to the global inverse 
problem of the calculus of variations cite3, [23]. 
COROLLARY 3.5. The obstructions to the construction of global Lagrangians 
for source forms which satisfy the Helmholtz conditions lie in H n +1 (E). 
EXAMPLE 3.6. Suppose that M and N are compact oriented n manifolds and 
that 
h = ho{3( u) duo ® du/3 
is a Riemannian metric on N. Let E : M x N -+ M. Then the volume form 
on N pulls back to a closed form on E which represents a nontrivial cohomology 
class in Hn(E). The associated Lagrangian A = w(v) on JOO(E) is found to be 
(3.5) 
Our general theory implies that E(A) = O. (It is an amusing exercise to verify 
this directly for any metric h.) Since v is not exact on E, the Lagrangian A 
INTRODUCTION TO THE VARIATIONAL BICOMPLEX 65 
is not a global divergence and represents a non-trivial cohomology class in the 
Euler-Lagrange complex. The corresponding fundamental integral, defined on 
sections of E, or equivalently on maps s: M -t N, is 
F [s] = 1M (/'0 (s»)* (A) = 1M s* (v), 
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
cohomology. Even though the Lagrangian (3.6) is an exact two form on all sections, A nevertheless defines a nontrivial cohomology class in the Euler-Lagrange 
complex because it cannot be expressed as the horizontal derivative of a one 
form whose value on a section s can be computed pointwise from the jets of s. 
EXAMPLE 3:7. Let U be an open region in R 3 , with coordinates (ul ,u2 ,u3 ) and 
let E: R x U -t R. Let w be a closed two form on U pulled back to E and let 
w = J( 7r1.I(w» = (aIel + a2e2 + a3 (}3) dx. 
Then the system of ordinary differential equations 
ita = aa(uf3, uP) (3.7) 
always satisfies the Helmholtz conditions. Equation (3.7) admits a global variational principle if and only if the form w is exact on U. In particular, if 
U = R3 - {(O, 0, O)} and 
66 IAN M. ANDERSON 
then (3.7) becomes, in vector notation, 
.. 1 . 
u = Ilull u x u. 
These are the Lorentz force equations for the motion of a charged particle in the 
field of a magnetic monopole. No global variational principle exists on JOO(E). 
(Although one may be constructed if the electromagnetic field is re-interpreted 
as a connection on S3.) 
Other applications and examples of cohomology classes for the free variational 
bicomplex will be found in [2]. 
§4. Cohomology Groups for Some Invariant Variational Bicomplexes. 
Given a transformation group G acting on the fiber bundle 7r: E ---+ M, we 
now turn to the problem of computing the cohomology of the G invariant EulerLagrange complex £a(JOO(E)). Unlike the case of the free Euler-Lagrange complex there are no general results in this area comparable to Theorem 3.4 and one 
must, at least for the present, address each individual situation directly. 
The methods of homological algebra provide us with an overall approach. 
First, we try to show that the interior rows of the invariant augmented variational 
bicomplex 
o -+ n~3(JOO(E)) ~n~:J(JOO(E)) ~ n~:J(JOO(E)) ~ ... 
~ n~/(JOO(E)) ~ Fl;(JOO(E)) -+ 0, 
(4.1) 
are exact. The methods used to prove Theorem 3.4 cannot be used directly for, 
in genera.l, the local homotopy operators are not G invariant and, in addition, 
the pa.rtition of unity arguments which are essential to the generalized MayerVietoris principle fail. Still, the exactness of (4.1) can often be established by 
constructing G invariant homotopy operators. Indeed, I know of no situation 
where (4.1) fails to be exact. An obvious open problem therefore is to establish 
the exactness of the interior rows of the G invariant variational bicomplex in 
some degree of generality or, alternatively, to give examples of group actions 
where exactness fails. 
Once the exactness of (4.1) is established, we have that 
and the problem now becomes that of computing the cohomology of the G invariant de Rham complex on JOO(E). This can be done by using the second 
spectral sequence for the variational bicomplex - that is, we first compute the 
dv cohomology. This calculation seems to be the heart of the matter. The subsequent terms in the spectral sequence are then computed, usually without much 
difficulty, to arrive at H*(£a(JOO(E))). 
We now give four examples. With the exception of the first example, the 
results presented here are all new. Details will appear elsewhere. 
INTRODUCTION TO THE VARIATIONAL BICOMPLEX 67 
EXAMPLE. The Inverse Problem of the Calculus of Variations for Autonomous Ordinary Differential Equations. 
Let N be a manifold, let E be the trivial bundle R x N -+ R, and let G 
be the group of translations in the base. A form w on Joo (E) is G invariant if 
and only if the coefficients of w do not explicitly depend upon the independent 
variable x. In particular, a source form Ll E Fb(Joo(E)) defines an autonomous 
system of ordinary differential equations. 
THEOREM 4.1. The cohomology of the G invariant Euler-Lagrange complex 
zs 
HP(£c(Joo(E))) ~ HP-l(N) EB HP(N). 
This theorem was first established by Thlczyjew [28]. Another proof, which 
illustrates well the use of homological methods in our subject, can be briefly 
sketched as follows. Since n = 1, the variational bicomplex consists of just two 
columns. Any double complex with just two columns always leads to a long 
exact sequence called the Wang sequence (see McCleary [18]). In the present 
context the Wa ng sequence is 
HO ,p-l d H H1,P-l i 
. . . d v -----+ d v -----+ 
It is not too difficult to prove that 
H~ , p-l(nd*(Joo(E))) ~ HP-l(N) 
v 
H~ ' p ... v 
(4.2) 
and 
and that the induced map dH in (4.2) is zero. The result now follows from the 
exactness of (4.2). 
For example, with N = R2 - {(a, on, the system of equations 
it = - v and v = U 
u2 + v2 u2 + v2 
are the Euler-Lagrange equations for the x dependent Lagrangian
