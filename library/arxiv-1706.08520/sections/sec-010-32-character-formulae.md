---
doc_id: arxiv-1706.08520v1
doc_title: "Typeset in JHEP format IPMU17-0083"
section_id: sec-010-32-character-formulae
section_title: "Character formulae"
section_number: 3.2
pages: 18-23
source_pdf: 1706.08520v1.pdf
source_sha256: e54cd4b54826eea8
toc_source: outline
---
In this section we reproduce character formulae [41] for unitary irreps of the conformal
group. The character for a representationR is the trace of a group element in that rep-
resentation, χR(g) = TrR(g) for g∈ G. For a connected Lie group G, any g∈ G can
be conjugated into the maximal torusT = U(1)rank(G), i.e. there existsh∈ G such that
this convention, for integer values ofli, (l1,...,l r) corresponds to the usual Young diagrams used to label
representations withl1 boxes in ﬁrst row,l2 boxes in the second row,etc.
– 16 –
h−1gh∈ T. This is simply a diagonalization theorem, generalizing the familiar statement
for G = U(N) that any unitary matrix can be diagonalized by another unitary matrix.
Since the trace is conjugation invariant, it depends only on the rank(G) = dim(T ) pa-
rameters of the torus. For SO(d + 2, C) we parameterize the (r + 1)-dimensional torus
(recall, r =⌊d
2⌋) by the following variables:q, associated with the scaling dimension, and
x = (x1,...,x r) for the parameters of theSO(d) torus, i.e. q = eiθq and xi = eiθi, with
θq∈ C and θi∈ R.
Long representations
Consider a unitary irrepR[∆;l] of scaling dimension∆ and spinl = (l1,··· ,lr). If the irrep
does not saturate a unitarity bound,i.e. ∆> ∆l, then it takes the form
R[∆;l] =
scaling dim spin
Ol ∆ l
∂µ1Ol ∆ + 1 sym1( )⊗l
∂µ1∂µ2Ol ∆ + 2 sym2( )⊗l
... ... ...
, (3.4)
where symn( ) is the representation formed by thenth symmetric product of the vector
representation, ↔l = (1, 0,..., 0), ofSO(d) (the derivative is aSO(d) vector and sym-
metrization comes because partial derivatives commute). A group elementg∈SO(d+2, C)
acting on the above representation is an inﬁnite dimensional matrix with block diagonal
components acting on the primary and descendants. Evidently, upon tracing over such a
matrix the characterχ(d)
[∆;l](q;x) is
χ(d)
[∆;l](q;x) =
∞∑
n=0
q∆+nχ(d)
symn(□)(x)χ(d)
l (x) =q∆χ(d)
l (x)P (d)(q;x), (3.5)
where χ(d)
l (x) denotes the character of the spinl representation ofSO(d) (see app. A for
general formulae), and we have used the factχR1⊗R2 = χR1χR2. In the second equality
above, we have deﬁned a quantity
P (d)(q;x)≡
∞∑
n=0
qnχ(d)
symn(□)(x), (3.6)
which can be thought of as the momentum generating function:q∆χ(d)
l (x) is the contri-
bution from the primary block, whileP (d)(q;x) generates the contributions from all the
descendants. This function can be computed as follows. In even dimensions,d = 2r, a
group elementh∈SO(2r) in the vector representation has eigenvalues
h(2r)
□ ↦→ diag(x1,x−1
1 ,··· ,xr,x−1
r ).
Because the representation symn(□) is formed by the nth fully symmetric products of
the vector components, each distinct degree-n monomial formed by the above eigenvalues
– 17 –
should show up precisely once inχ(2r)
symn(□)(x). Therefore
χ(2r)
symn(□)(x) =
∑
a1+¯a1+···+ar+¯ar=n
(
x1
)a1(
x−1
1
)¯a1
···
(
xr
)ar(
x−1
r
)¯ar
.
Plugging this in and performing the sum in eq. (3.6) we get
P (2r)(q;x) =
r∏
i=1
1
(1−qxi)(1−q/xi). (3.7)
Similarly, in odd dimensions,d = 2r + 1, we have
h(2r+1)
□ ↦→ diag(1,x 1,x−1
1 ,··· ,xr,x−1
r ),
χ(2r+1)
symn(□)(x) =
∑
a0+a1+¯a1+···+ar+¯ar=n
(
1
)a0(
x1
)a1(
x−1
1
)¯a1
···
(
xr
)ar(
x−1
r
)¯ar
,
and
P (2r+1)(q;x) = 1
1−q
r∏
i=1
1
(1−qxi)(1−q/xi). (3.8)
From the above, we note that for both even and odd dimension cases
P (d)(q;x) =
∞∑
n=0
qnχ(d)
symn(□)(x) = 1
det□ (1−qh(x)). (3.9)
This identity is central to many of the calculations in this work: a generating function for
symmetric tensor products of a representationV under a groupG is given by
∞∑
n=0
unχsymn(V )(g) = 1
detV (1−ug), (3.10)
for g∈ G. Using log det = Trlog, the above can be rewritten into an object called the
plethystic exponential,
1
detV (1−ug) = exp
( ∞∑
m=1
1
mumTrV (gm)
)
≡ PE[uχV (g)]. (3.11)
With the plethystic exponential, one can deﬁne thenth symmetric product of functions,
i.e. objects like symn[f(x)]: it is theun coeﬃcient of
PE[uf(x)] = exp[
∞∑
m=1
um
mf(xm)]. (3.12)
For example, one readily ﬁnds
sym2[
f(x)
]
= 1
2
[
f(x)2 +f(x2)
]
,
sym3[
f(x)
]
= 1
6
[
f(x)3 + 3f(x)f(x2) + 2f(x3)
]
,
– 18 –
and so forth. With this deﬁnition, we see from eqs. (3.10) and (3.11) thatχsymn(V )(x) is
the same as symn[χV (x)].17
For anti-symmetric (exterior) tensor products,∧n(V ), a similar identity holds:
∞∑
n=0
unχ∧n(V )(g) = detV (1 +ug). (3.13)
Note that the sum truncates since the antisymmetric product∧n(V ) vanishes for n >
dim(V ). In physics language, the diﬀerence compared to the symmetric case is a reﬂection
of the statistics—it simply generalizes the familiar case of the fermionic/bosonic partition
function given by(1±u)±1 respectively, withu =e−β. This fermionic generating function
can again be written into a (fermionic) plethystic exponential
detV (1 +ug) = exp
( ∞∑
m=1
(−1)m+1
m umTrV (gm)
)
≡ PEf[uχV (g)]. (3.14)
Similarly to the deﬁnition of symn[f(x)], one can deﬁne the antisymmetric product of
functions∧n[f(x)] as theun coeﬃcient of PEf[uf(x)]. With this deﬁnition, we obviously
have∧n[χV (x)] = χ∧n(V )(x). Frequently we omit the subscript on PEf, as it is usually
clear by context what is meant.
Short representations
The character formulae are modiﬁed when a unitarity bound is saturated,i.e. when ∆ = ∆l
in eq. (3.2). Let us ﬁrst look at some examples. Consider the short representation formed
by the free scalar ﬁeldφ, with ∆ = ∆0≡ (d− 2)/2 andl = 0≡ (0,··· , 0). The shortening
condition comes from the EOM ∂2φ = 0, as a result of which there are only traceless
symmetric components ∂{µ1··· ∂µn}φ in the descendants. Thus the representation looks
like
R[∆0;0] =
scaling dim spin
φ ∆0 0
∂µ1φ ∆0 + 1
∂{µ1∂µ2}φ ∆0 + 2
∂{µ1∂µ2∂µ3}φ ∆0 + 3
... ... ...
, (3.15)
with □··· □| {z }
n
the Young diagram labeling the traceless symmetric representation ofSO(d)
with n indices, corresponding tol = (n, 0,··· , 0). The set of components∂{µ1··· ∂µn}φ is
obtained from∂µ1··· ∂µnφ by contracting two of the indices while leaving the others fully
symmetric. Therefore, we have
χ(d)
(n,0,···,0)(x) =



χ(d)
symn(□)(x) n< 2
χ(d)
symn(□)(x)−χ(d)
symn−2(□)(x) n≥ 2
. (3.16)
17A simple exercise to familiarize these operations is to work out some examples forSU (2). The doublet
character isχ2(α) =α +α−1. Check familiar statements like2× 2 = 3 + 1, sym2(2) = 3, etc.
– 19 –
Using this, as well as eq. (3.6), we obtain the character for the short representation in
eq. (3.15) as
~χ(d)
[∆0;0](q;x) =
∞∑
n=0
q∆0+nχ(d)
(n,0,···,0)(x) =q∆0(1−q2)P (d)(q;x), (3.17)
where we have used a tilde to emphasize that this is a short representation. This result is
rather simple to interpret. Using eq. (3.5) we can write it as
free φ : ~χ(d)
[∆0;0] =χ(d)
[∆0;0]−χ(d)
[∆0+2;0], (3.18)
which clearly reﬂects subtracting oﬀ the states(∂2φ,∂µ∂2φ,∂µ1∂µ2∂2φ,··· ) from the long
multiplet (φ,∂µφ,∂µ1∂µ2φ,··· ).
Similar interpretations can be given to other short representations. For example, a
conserved currentjµ has ∆ = d− 1 and l = (1, 0,··· , 0). Current conservation dictates
∂µjµ = 0, where∂µjµ itself is an operator with∆ = d, l = 0. Thus the character is given
by
conservedjµ : ~χ(d)
[d−1;(1,0,···,0)] =χ(d)
[d−1;(1,0,···,0)]−χ(d)
[d;0]. (3.19)
In some instances, we must subtract oﬀ another short representation, as opposed to
a long representation. An example of this is the left-handed ﬁeld strength in four dimen-
sions, FLµν = Fµν + ˜Fµν with ∆ = 2 and l = (1, 1). The EOM and Bianchi identity
imply ∂µFLµν = 0, so that descendant states proportional to(∂·FL)ν should be removed.
However, the operator(∂·FL)ν has ∆ = 3 andl = (1, 0), which is the same as a conserved
current, and therefore saturates a unitarity bound itself. Manifestly one can see this because
∂µ(∂·FL)µ vanishes automatically by anti-symmetry. Hence, the character is obtained by
subtracting theshort representation ~χ(4)
[3;(1,0)] from χ(4)
[2;(1,1)]:
4d ﬁeld strengthFLµν : ~χ(4)
[2;(1,1)] =χ(4)
[2;(1,1)]−~χ(4)
[3;(1,0)] (3.20a)
=χ(4)
[2;(1,1)]−χ(4)
[3;(1,0)] +χ(4)
[4;(0,0)]. (3.20b)
The general shortening rule and notation for conformal characters
Let us make some clariﬁcation about our notations on conformal characters. We will always
use χ(d)
[∆;l](q;x), without a tilde, to denote the function in eq. (3.5). That is
χ(d)
[∆;l](q;x)≡q∆χ(d)
l (x)P (d)(q;x). (3.21)
On the other hand, we will use~χ(d)
[∆;l](q;x), with the tilde, to denote the actual conformal
character of the conformal representation labeled by[∆;l]. For long representations,~χ is
just given byχ:
~χ(d)
[∆;l](q;x) =χ(d)
[∆;l](q;x) , for ∆> ∆l. (3.22)
For short representations (∆ = ∆l), ~χ is diﬀerent fromχ. As in the above examples,~χ(d)
[∆l;l]
is obtained from χ(d)
[∆l;l] by subtracting oﬀ another conformal character~χ. The general
– 20 –
shortening rule is18
~χ(d)
[∆l;l] =



χ(d)
[∆l;l]−~χ(d)
[∆l+2;l−] for l = 0
χ(d)
[∆l;l]−~χ(d)
[∆l+1;l−] for l⁄= 0
, (3.23)
with the lowered spinl− obtained froml by a simple replacement:
l−≡



l for l = ( 1
2,··· , 1
2) in oddd
l with lpl→lpl−sgn
(
lpl
)
for all other cases
, (3.24)
where we recall from eq. (3.2) thatlpl is deﬁned as the last component inl that has the
same absolute value asl1, and sgn is the standard signum function:
sgn(x)≡



1 for x> 0
0 for x = 0
−1 for x< 0
.
Explicit examples of eq. (3.23) are given in eqs. (3.18), (3.19), and (3.20). For any~χ, one
can use eq. (3.23) iteratively until the character being subtracted oﬀ corresponds to a long
representation. So it is clear that any~χ is a linear combination of theχ. Note that in
this iteration, generically the~χ being subtracted in eq. (3.23) is a short irrep itself. This is
because generically eq. (3.24) reducespl by 1,i.e. pl− = pl− 1; since ∆l− = ∆l + 1, the
values for∆l− andpl− generically saturate the bound in eq. (3.2). The only exceptions are
when l = 0 and ( 1
2,··· , 1
2,± 1
2), or whenpl = 1; in these cases the~χ being subtracted is a
long representation and the iteration terminates.
