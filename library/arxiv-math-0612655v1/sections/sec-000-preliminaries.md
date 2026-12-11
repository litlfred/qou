---
doc_id: arxiv-math-0612655v1
doc_title: "Homogeneous nearly Kähler manifolds"
section_id: sec-000-preliminaries
section_title: "Preliminaries"
section_number: null
pages: 4-13
source_pdf: 0612655v1.pdf
source_sha256: fc7aebfdbb133283
toc_source: outline
doc_brief: "Homogeneous nearly Kähler manifolds — We classify six-dimensional homogeneous nearly Kahler manifolds and give a positive answer to Gray and Wolf’s conjecture: every homogeneous nearly Kahler"
---
symmetric spaces

Nearly Kahler manifolds are a type of almost Hermitian manifolds i.e. 2n-
dimensional real manifolds with a U(n)-structure (a U(n)-reduction of the frame
bundle) or equivalently, with a pair of tensors (g,J) or (g,w), where g is a
Riemannian metric, J an almost complex structure compatible with g in the
sense that

VX,Y ETM, g(JX, JY) =9(X,Y)

(J is orthogonal with respect to g pointwise) and w is a differential 2-form,
called the Kahler form, related to g, J by

VX,Y ETM, w(X,Y)=g(JX,Y)

Associated with g there is the well-known Levi-Civita connection, V, met-
ric preserving and torsion-free. But nearly Kahler manifolds, as every almost
Hermitian manifolds, have another natural connection V, called the intrinsic
connection or the canonical Hermitian connection, which shall be of consider-
able importance in the sequel. Let so(M) be the bundle of skew-symmetric
endomorphisms of the tangent spaces (the adjoint bundle of the metric struc-
ture). The set of metric connections of (M,g) is an affine space SO modelled
on the space of sections of T*M @so(M). Then, the set U of Hermitian connec-
tions (i.e. connections which preserve both the metric and the almost complex
structure or the Kahler form) is an affine subspace of SO with vector space
T(T*M @u(M)), where u(M) is the subbundle of so(M/) formed by the endo-
morphisms which commute with J (or in other words, the adjoint bundle of the
U(n)-structure). Finally, we denote by u(/)+ the orthogonal complement of
u(M) in so(M), identified with the bundle of skew-symmetric endomorphisms
of TM, anti-commuting with J.

Definition 1.1. The canonical Hermitian connection V is the projection of
Vv € SO onU. Equivalently, it is the unique Hermitian connection such that
V—V is a 1-form with values in u(M)+.

The difference 7 = V — V is known explicitely:
1
VX €TM, nx= 57° (VxJ)

It measures the failure of the U(n)-structure to admit a torsion-free connection,
in other words its torsion or its 1-jet (see [12]). Thus, it can be used (or
Vw, or VJ) to classify almost Hermitian manifolds as in [26]. For example,
Kahler manifolds are defined by V itself being a Hermitian connection: V = V.
Equivalently, because 7 determines dw and the Nijenhuis tensor N, w is closed
and J is integrable.

Definition 1.2. Let M be an almost Hermitian manifold. The following con-
ditions are equivalent and define a nearly Kahler manifold:
(i) the torsion of V is totally skew-symmetric.

(ti) VX ETM, (VxJ)X =0

(iii) VX ETM, Vxw = hixdw

(iv) dw is of type (3,0)+(0,3) and N is totally skew-symmetric.

The following result, due to Kirichenko [32], is the base of the partial clas-
sification by Nagy in of nearly Kahler manifolds.

Proposition 1.3 (Kirichenko). For a nearly Kahler manifold, the torsion of
the intrinsic connection is totally skew-symmetric (by definition) and parallel:

V7 =0

Moreover, this is equivalent to VVw = 0 or Vdw = 0 because V is Hermitian.

Now, suppose that the curvature of V is also parallel: VR = 0. Then,
M is locally homogeneous or an Ambrose-Singer manifold. Besides, the asso-
ciated infinitesimal model is always regular (for a definition of these notions,
see [15], citing [42]) and thus, if it is simply connected, M is an homogeneous
space. Examples obtained in this way belong to a particular class of homo-
geneous manifolds: the 3-symmetric spaces, defined by Gray [24], which shall
interest us in the rest of this section. As expected, the 3-symmetric spaces are
a generalization of the well-known symmetric spaces:

Definition 1.4. A 3-symmetric space is a homogeneous space M = G/H, where
G has an automorphism s of order 3 (instead of an involution, for a symmetric
space) such that

Go C HCG (1)

where G* = {g € G | s(g) = g} is the fized points set of s and G6 is the identity
component of G*.

Let g, 6 be the Lie algebras of G, H, respectively. For a symmetric space,
the eigenspace m for the eigenvalue —1 of ds : g + g (the derivative of s) is
an Ad(H)-invariant complement of § in g, so that symmetric spaces are always
reductive. Conversely, for a reductive homogeneous space, we define an endor-
morphism f of g by f|y) = Id|) and f|m = —Id|m, which integrates into a Lie
group automorphism of G if and only if

[mm] Ch (2)
For a 3-symmetric space, things are slightly more complicated because ds
has now three eigenvalues, 1, j7 = 3 + ig and j? =j = -3 - iQ, two of

which are complex. The corresponding eigenspaces decomposition is

9 =H Om; mp.
Setting m = (m; @mj2) Ng, we get
g=bem, Ad(A)mcm (3)

so 3-symmetric spaces are also reductive. As a consequence, invariant tensors,
for the left action of G on M, are represented by constant, Ad(H)-invariant ten-
sors on m. For example, an invariant almost complex structure is identified, first
with the subbundle T+ M c T©M of (1,0)-vectors, then with a decomposition

m°=m*+@m- where Ad(H)m*t cmt and m =m*. (4)

Definition 1.5. The canonical almost complex structure of a 8-symmetric space
is the invariant almost complex structure associated to m; © mj2.

In other words, the restriction ds : m + m represents an invariant tensor S
of M satisfying:
(i) S° = Id.
(ii) For all « € M, 1 is not an eigenvalue of S,.
One can then write S as for a (non trivial) third root of unity:

3

ye gy BB 5
S= gla t me (5)

where J is the canonical almost complex structure of M.

Similarly, an Ad(H)-invariant scalar product g on m defines an invariant
metric on M, also denoted by g, and the pair (M,g) is called a Riemannian
3-symmetric space if and only g, J are compatible.

Conversely a decomposition like comes from an automorphism of order
3 if and only if h, m*, m~ satisfy

fmt mt] com>, [m>,m™] cmt and [mt,m-] c 9°. (6)

instead of (2). Now, conditions involving the Lie bracket might be interpreted,
on a reductive homogeneous space, as conditions on the torsion and the curva-
ture of the normal connection V. The latter is defined as the H-connection on
G whose horizontal distribution is Gx mC TG2YG xg.

Lemma 1.6. The torsion T and the curvature R of the normal connection vy,
viewed as constant tensors, are respectively the m-valued 2-form and the b-valued
2-form on m given by

vX,Yem, T(X,Y)=—-[X,Y]™", Rxy =[X.y])

Proposition 1.7. A reductive almost Hermitian homogeneous space M = G'/H
is a 3-symmetric space if and only if it is quasi-Kahler and the intrinsic con-
nection V coincides with V.
An almost Hermitian manifold is said quasi-Kahler or (2,1)-symplectic iff
dw has type (3,0)+(0,3) or equivalently 7 (or VJ) is a section of At @u(M)+9
[A?°] @TM where [A] C A? is the bundle of real 2-forms of type (2,0) +-(0,2).

Proof. By lemma[L.6] (6) is equivalent to
T(mt,mt) cm, F(m-,m-) cmt, F(mt,m-) = {0}
Rom*, mt) = R(m-,m-) = {0}

The first line implies that 7 = V — Vere u(M)+ (for a metric connection,
the torsion and the difference with the Levi-Civita connection are in one-to-
one correspondance), i.e. V is the canonical Hermitian connection. It also
implies that 1 = 7 € [A*°] @ TM (note that the bundles u(M)+ ~ [A”"] are
isomorphic through the operation of raising, or lowering, indices). The second
line is automatically satisfied for a quasi-Kahler manifold, see [17]. Oo

There is also a local version of proposition [I.7] announced in the middle of

this section.

Theorem 1.8. An almost Hermitian manifold M is locally 3-symmetric if and
only if it is quasi-Kéhler and the torsion and the curvature of the intrinsic
connection V satisfy

VT=0 and VR=0

The definition of a locally 3-symmetric space given in relates to the
existence of a family of local cubic isometries (8x)cem such that, for all « € M,
zx is an isolated fixed point of s, (for a 3-symmetric space, the automorphism s
provides such a family, moreover the isometries are globally defined).

Then, the requirement that M, the Riemannian 3-symmetric space, is a
nearly Kahler manifold (which is more restrictive than quasi-Kahler) translates
to a structural condition on the homogeneous space.

Definition 1.9. A reductive Riemannian homogeneous space is called naturally
reductive iff the scalar product g on m representing the metric satisfies

VX,Y,Zem, g([X,Y],Z) = —g([X, Z],Y)

Equivalently, the torsion T of the normal connection is totally skew-symmetric.
Now, for a 3-symmetric space, the intrinsic connection coincides with the normal
connection, by proposition

Proposition 1.10. A Riemannian 3-symmetric space equipped with its canon-
ical almost complex structure is nearly Kahler if and only if it is naturally re-
ductive.

Remark. Let M = G/H be a compact, inner 3-symmetric space such that G
is compact, simple. The Killing form B of G is negative definite so it induces
a scalar product q= —B ong. Then, the summand m, associated to the eigen-
decomposition of ds = Ad(h), is orthogonal to h and the restriction of q to m
defines a naturally reductive metric that makes M a nearly Kahler manifold.
2 The case of S? x S*: the natural reduction to
SU(3)

In [83], Ledger and Obata gave a procedure to construct a nearly Kahler 3-
symmetric space for each compact Lie group G. The Riemannian product G x
Gx G has an obvious automorphism of order 3, given by the cyclic permutation,
whose fixed point set is the diagonal subgroup AG = {(x,2,x) | x € G} ~G.
The resulting homogeneous space is naturally isomorphic to G x G: to fix things,
we shall identify (x,y) with [z,y,1]. In other words, we get a 3-symmetric
structure on G x G, invariant for the action:

(hi, ho, hs), (a, y)) + (Iaxhs', hoyhs*)

Now, let g be an Ad(G)-invariant scalar product on g, representing a biinvariant
metric on G. We choose, for the Ad(AG)-invariant complement of 6g (the
Lie algebra of AG) in gg @g, m = {0} ®g Gg, the sum of the last two
factors, so that the restriction of q®q@q to m defines a naturally reductive
metric g which is not the biinvariant metric of G x G. Indeed, the vector
(X,Y) €g9@g~T.(G x G) is identified with (0, Y — X,X) € m so we have the
explicit formula ge((X,Y), (X’,Y’)) = q(¥ — X,Y’ — X') + q(X, X’).
Following this procedure and setting G = SU(2) ~ S°, we obtain a 6-
dimensional example: S$? x S*. In this section we will look for nearly Kahler

structures on S® x S$? invariant for the smaller group

SU(2) x SU(2) <= SU(2) x SU(2) x SU(2)
(hi, ha) ad (hi, ha, 1)

or for the left. action of SU(2) x SU(2) on itself. Such a structure is then simply
given by constant tensors on the Lie algebra su(2) @ su(2). The latter is a 6-
dimensional vector space so, for example, the candidates for the metric belong
to a 21-dimensional space S?(2su(2)). Thus, the calculations involving the Levi-
Civita connection as in definition [I.2]are too hard and we shall look for another
strategy.

Nearly Kahler manifolds in dimension 6 are special. In particular they’re
always Einstein [25] and possess a Killing spinor [27]. But the most important
feature, for us, is a natural reduction to SU(3). Indeed, an SU(3)-structure in
dimension 6, unlike an almost Hermitian structure, may be defined, without the
metric, only by means of differential forms. This should be compared to the
fact that a G2-structure is determined by a differential 3-form on a 7-manifold.

In first approach, an SU(3)-manifold is an almost Hermitian manifold with
a complex volume form (a complex 3-form of type (3,0) and constant norm)
W. This complex 3-form can be decomposed into real and imaginary parts:
WwW =7y+i¢ where

VX ETM, ixb=usrxd (7)
As a consequence, one of the real 3-forms w or ¢, together with J, determines
the reduction of the manifold to SU(3). Now, for a nearly Kahler manifold,
such a form is naturally given by the differential of the Kahler form. Indeed,
because of our preliminaries, dw has type (3,0)+(0,3) (see definition [L2) and
constant norm, since it is parallel for the metric connection V.

Definition 2.1. The natural SU(3)-structure of a 6-dimensional nearly Kahler
manifold is defined by

1
where w is the Kahler form.

There is more. Hitchin has observed in that a differential 2-form w and
a differential 3-form w, satisfying algebraic properties, are enough to define a
reduction of the manifold to SU(3). In particular they determine the metric
g and the almost complex structure J. Indeed, SU(3) may be seen as the
intersection of two groups, Sp(3,R) and SL(3,C), which are themselves the
stabilizers of two exteriors forms on R°. For the symplectic group Sp(3, R), it is
a non-degenerate 2-form of course. As for the second group, GL(6,R) has two
open orbits O; and Oy on A®R°. The stabilizer of the forms in the first. orbit
is SL(3,C). To define the action of the latter, we must see R® as the complex
vector space C*. Consequently, if a differential 3-form ~ belongs to O; at each
point, it determines an almost complex structure J on M. Then, w, J determine
g under certain conditions.

We need to write this explicitly (after [31]). For ~ € A°, we define
K € End(I'M) ® A® by

K(X) =A(uxv Av)

where A: A> + TM @ A’ is the isomorphism induced by the exterior product.
Then, r(w) = tt K? is a section of (A°)? and it can be shown that

K? =Id@r(v)
The 3-form w belongs to O; at each point if and only if
T(w) <0 (8)

Then, for « = \/—7(w),

1
J=-K
K

is an almost complex structure on M. Moreover, the 2-form w is of type (1,1)
with respect to J if and only if

whp=0 (9)
Finally, w has to be non degenerate

wiwhw #0 (10)
and g has to be positive:
(X,Y) 4 o( X,Y) =u(X, JY) > 0 (11)

This is at the algebraic level. At the geometric level, Salamon and Chiossi
have shown that the 1-jet of the SU(3)-structure (or the intrinsic torsion)
is completely determined by the differentials of w, w, ¢. In particular, nearly
Kahler manifolds are viewed, in this section, as SU (3)-manifolds satisfying a first
order condition. Thus, they’re characterized by a differential system involving
these three forms:

{ yp = 3dw

dp = -2pwAw (12)

where pz € R. This differential system was first written by Reyes Carrion in

As a consequence, looking for a nearly Kahler structure on a manifold is
as same as looking for a pair of forms (w, 7) satisfying (8)-(L) together with
[12) or, considering the particular form of (12! 2), for a 2-form w only, satisfying a
highly non linear second order differential equation. We shall resolve this system
on the space of invariant 2-forms of S® x S$°.

We work with a class of co-frames (e1,€2,e3, fi, f2, f3), called cyclic co-
frames, satisfying:
(i) (e1, €2, €3, fi, fa, fg) is invariant for the action of SU(2) x SU(2) on itself.
(ii) the 1-forms e; (resp. f;), i = 1,2,3 vanish on the tangent space of the first
(resp. the second) factor.
(iii) de; = ei41 A ei42 where the subscripts are viewed as elements of Z3. Simi-

larly, dfi = fiti A fi+2-

The group of isometries of the sphere $? ~ SU(2), equipped with its round
biinvariant metric is SO(4), with isotropy subgroup SO(3). Moreover the
isotropy representation lifts to the adjoint representation of SU(2) ~ Spin(3).
We denote (u,1) ++ u.l the action of SO(3) on the dual su(2)* of the Lie algebra.
Then, SO(3) x SO(3) acts transitively on the set of cyclic co-frames by

(u, v).(e1, €2, e3, fi, fa, f3)  (u-e1, U-e2, U.e3, U-f'1, U- fo, U-f3) (13)

In other words, two such co-frames are exchanged by a diffeomorphism of S* x S?
and more precisely by an isometry of the canonical metric.
Now, a generic invariant 2-form may be written in the form

3

3 3
w= SO aieiys A €i42 +30 bifisa A fitn + cigei A fj (14)

i=1 i=l ij=l

Let A be the column vector of the a;, B the column vector of the b; and C the
square matrix (¢,j)i,j=1,2,3- The latter is subject to the following transformation
rule in a change of cyclic co-frame (13):

C+ MCN, (15)

10
where the 3 x 3 matrices M (resp. N) represent u (resp. v) in the old base.
We have the first essential simplification of (14):

Lemma 2.2. Let w be a non degenerate invariant 2-form on S° x S°. Then, w,
v= $dw satisfy (Q) if and only if there exists a cyclic co-frame (e1, €2, €3, fi, f2, f3)
such that

w=rAre1 A fi trA2€2 A fa tAze3 A fs (16)
where Vi = 1,2,3, i € R*.

Proof. Starting from (14), we calculate wAwAw. The 2-form w is non degenerate
if and only if
‘ACB + detC 40 (17)

Then, we calculate ~ = adu using the relations (iii), in the definition of a
cyclic co-frame. We find that w A ~ = 0 is equivalent to ‘AC = CB = 0.
Reintroducing these equations in (17), we get det C = 0, ie. C is nonsingular,
andso A= B=0.

Secondly, we can always suppose that C is diagonal. Indeed, we write C' as
the product of a symmetric matrix S' and an orthogonal matrix O € SO(3). We
diagonalize S: there exists an orthogonal matrix P such that S = ‘PDP where
D is diagonal. Thus C = ‘PD(PO) and by (15), w can always be written in
the form (16) where D = diag(A1, A2, A3). Oo

This is a key lemma that will constitute the base of our next calculations.

Lemma 2.3. Let w be the invariant 2-form given by (16) in a cyclic co-frame.
Then, w, y = zdu define an SU(3) structure on S° x S° if and only if:

(i) (M1 — Ao — 03) (—Ar + Av — Ag)(— At — Ag + AZ)(At + AQ + As) <0

(ii) A1A2A3 > 0

Proof. The first condition is simply (8). Indeed,
3W = Ar (E23 A fi — e1 A fa3) + A2(es1 A fo — €2 A fai) + As (e12 A f3 — 3 A fiz)
and we calculate

817 (a) = AE FAS + AS — DAZAZ — 2A3.43 — 27.3) @ vol? (18)

where vol = e123 A fi23. Now, the polynomial of degree 4 on the \; in (8)
factors into (i) of lemma [2.3]

The second condition comes from the positivity of the metric. Note that
the product A1A2A3. = detC is independent on the choice of the co-frame
(e1, €2, 3, fi, fo, f3), the determinant of the matrices M, N, in (15), being
equal to 1. First, we compute the almost complex structure in the dual frame
(X1, X2, X3, Vi, Yo, Y3):

IX; =aiXi+BiYi, JY =—B:Xi— aiY; (19)

where

: 2
a = (A? — Naa - Niv2) and A= ~ Zin rin2

ale

11
9K = kvol

Now, X +> w(X, JX) is the sum of three quadratic forms of degree 2:

a

2 .
Gi: (i, Yi) ; (Aiparspoa? — (AP = AZ 1 — AP po) ays + Arp dAL2Y?)

The discriminant of these forms is k? > 0 so they are definite and their sign is
given by A1A2A3. Oo

Using (19) it is easy to compute ¢, by (@, and translate the second line of
into a system of equations on the ;. We refer to [8] for a detailed proof.

Lemma 2.4. Let w be the invariant 2-form given by (16) in a cyclic co-frame.
Then w, y= zdw induce a nearly Kéhler structure on S® x S® if and only if
there exists 4 € R such that, for all i = 1,2,3,

c= NAF ~ Net ~ Xj'+2) (20)

where
c= —2pk det C.

Finally we can conclude:

Proposition 2.5. There exists a unique (up to homothety, up to a sign) left-
invariant nearly Kahler structure on S® x S°, corresponding to Ledger and
Obata’s construction of a 3-symmetric space.

Proof. Thanks to the preparatory work, we only need to solve the system (20)
of equations of degree 4 on the \;. Let A = \7 + A3 + AZ. For all i = 1,2,3, A?
is a solution of the unique equation of degree 2:

2a? — Ar —c=0 (21)

Suppose that \7, 3 are two distinct solutions of @I) and \3 = A3, for example.

A ;
The sum of the roots \? +3 equals > But then, we also have A = A? +.2A3, by

definition of A. We immediatly get 1 = 0, i.e. w is degenerate, a contradiction.
Thus, the A; must be equal, up to a sign. The positivity of the metric, or
(ii), implies that the three signs are positive, or only one of them. These
two solutions are in fact the same: one is obtained from the other by a rotation
of angle z in the first factor. Finally, one can always write w, for a left-invariant
nearly Kahler structure,

w= A(ey A fi ter A fo +e3 A fs)

where \ = Ay = Ax = Az € R™.
We also have k = \?/3,

1 1
IX = -Xi+2Yi), JYi= —2Xi + Yi). 22
at ) | . (2)

12
Now, coincides with the canonical almost complex structure of SU(2) x
SU (2)x SU(2)/ASU(2). Indeed, the automorphism of order 3, s : (hi, h2,h3)
(h2,h3,h1), induces the endomorphism S : (X,Y) + (Y — X,-X) onm ~
su(2) @ su(2). Then, by (), J is identified with

Ji(XY)4 Ley — X,-2X +Y)

V3
This is no more than with \ = 1 for an appropriate choice of base.
1
NB : c = 2ud°V3 so by (Q0), pw =
pd° V3 so by (20), 1 ava
of w. Oo

is inversely proportional to the norm
