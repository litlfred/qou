---
doc_id: arxiv-math-0611399v4
doc_title: "6j-SYMBOLS, HYPERBOLIC STRUCTURES AND THE VOLUME CONJECTURE"
section_id: sec-006-32-the-asymptotic-behavior-in-the-hyperbolic-cas
section_title: "The asymptotic behavior in the hyperbolic case"
section_number: 3.2
pages: 8-13
source_pdf: arxiv-math-0611399v4.pdf
source_sha256: 591ec433e81b4746
toc_source: outline
doc_brief: "6j-SYMBOLS, HYPERBOLIC STRUCTURES AND THE VOLUME CONJECTURE — W e compute the asymptotical growth rate of a large family of Uq(sl2) 6j-symbols and we interpret our results in geometric terms by"
---
classical results and deﬁnitions. For each x ∈ R let us deﬁne the Lobatchevskji function Λ( x) =
−
∫ x
0 Log(|2sin(s)|)ds; Λ( x) is analytic out of {πk, k ∈ Z} and π-periodic. The Lobatchevskji
function is crucial to compute the volume of an ideal hyperbolic tetr ahedron:
Theorem 3.6 (Milnor, [14]) . Let T be an ideal hyperbolic tetrahedron having moduli z0, z1, z2.
Then V ol(T ) = Λ( arg(z0)) + Λ( arg(z1)) + Λ( arg(z2)).
6j-SYMBOLS, HYPERBOLIC STRUCTURES AND THE VOLUME CONJECTURE 9
The following lemma is the ﬁrst contact point between hyperbolic geom etry and quantum topol-
ogy: roughly speaking it states that the “asymptotical behavior o f quantum factorials is controlled
by the function Λ”.
Lemma 3.7. Let α ∈ [0, 1] and bn, n ∈ N be a sequence such that limn→∞ bn
n = α. The following
holds:
lim
n→∞
− π
n Log|evn{bn}!| = Λ( πα)
lim
n→∞
− π
n Log|evn((−1)bn
{n + bn}!)| = Λ( πα)
Proof of 3.7. The ﬁrst statement was proved by Garoufalidis and Le ([9], Propos ition 8.2). The
latter equality is a consequence of the former. Indeed, let us ﬁrst note that
lim
n→∞
− π
n Log(evn{n + bn}!) = lim
n→∞
− π
n Log(evn
{n + bn}!
{n} )
Moreover, evn(n + j) = −evn(j), ∀j ≤ n and so the above limit equals:
lim
n→∞
− π
n Log((−1)bn
evn({n − 1}!)evn({bn}!))
Then, we apply the ﬁrst equality both to {n − 1}! and to {bn}! and we conclude since Λ( x) is
π-periodic and Λ(0) = Λ( π) = 0. 3.7
The following result gives a ﬁrst taste of how the asymptotical beha vior of quantum objects is
related to geometrical ones. Let ( θ0, θ1, θ2) ∈ [0, 1]3 be an admissible triple satisfying the condition
of point 3) of Deﬁnition 3.1 and, without loss of generality, let us supp ose θ0 ≤ θ1 ≤ θ2; let also
(bn
0 , bn
1 , bn
2 ), n ∈ N be a sequence of admissible 3-tuples of half integers such that lim n→∞
bn
i
n = θi.
Proposition 3.8. For suﬃciently large n ∈ N the function (∆( bn
0 , bn
1 , bn
2 ))2 has a pole of order 1
in q = Exp( 2π√−1
n ). Moreover, it holds:
lim
n→∞
2π
n Log(|evn([n]∆ 2(bn
0 , bn
1 , bn
2 )|) = 2 v(θ0, θ1, θ2)
Where v(θ0, θ1, θ2) is given by:
v(θ0, θ1, θ2) = Λ( π(θ0 + θ1 + θ2)) − Λ( π(θ0 + θ1 − θ2)) − Λ( π(θ0 + θ2 − θ1)) − Λ( π(θ1 + θ2 − θ0))
Proof of 3.8. For n large enough, the 3-tuple ⃗bn .= ( bn
0 , bn
1 , bn
2 ) is admissible and
⃗bn
n satisﬁes
condition 3) of Deﬁnition 3.1. So, for n large enough, all the three factors in the numerator of
∆ 2(bn
0 , bn
1 , bn
2 ) are quantum factorials whose argument is strictly less than n and their evaluation
in q = Exp( 2π√−1
n ) is non zero. In contrast, for n large enough, the denominator is a quantum
factorial whose argument is in the interval ( n, 2n) and hence is a polynomial in q having a root of
multiplicity 1 in qn = Exp( 2π√−1
n ).
Consequently, the function [n]∆ 2(bn
0 , bn
1 , bn
2 ) has no poles in qn: we will now calculate the asymp-
totical behavior of its evaluation there when n → ∞. First of all let us note the following:
[n]∆ 2(bn
0 , bn
1 , bn
2 ) = {n} {bn
0 + bn
1 − bn
2 }!{bn
0 + bn
2 − bn
1 }!{bn
1 + bn
2 − bn
0 }!
{bn
0 + bn
1 + bn
2 + 1}! .
Now evaluating the r.h.s. in qn and applying Lemma 3.7 once per each factor in the numerator
and once for the denominator divided by {n}, we get the thesis. 3.8
10 F. COSTANTINO
We are now ready to calculate the full asymptotics of hyperbolic typ e 6 j-symbol. For this, let
us ﬁx some notation: let ⃗θ ∈ [0, 1]6 be a 6-tuple of hyperbolic type. Let the “squares” of ⃗θ be
Q1 = π(θ0 + θ1 + θ3 + θ4), Q2 = π(θ0 + θ3 + θ2 + θ5), Q3 = π(θ1 + θ4 + θ2 + θ5) and the “triangles”
of ⃗θ be T0 = π(θ0 + θ1 + θ2), T1 = π(θ0 + θ4 + θ5), T2 = π(θ3 + θ1 + θ5) and T3 = π(θ3 + θ4 + θ2).
Let also T = M ax(T0, T1, T2, T3). Up to permuting the indices of θ by acting through the group of
symmetries of a 6 j-symbol (the symmetries of a tetrahedron), we will suppose w.l.o.g t hat Qi ≤ Qj
if i < j . Let now ⃗bn = ( bn
0 , bn
1 , bn
2 , bn
3 , bn
4 , bn
5 ) ∈ N
2
6
, n ∈ N be a sequence of admissible 6-tuples
of half integers such that lim n→∞
bn
i
n = θi and let ⃗ u∈ R6 be the vector whose ith component is
4π(θi − 1
2 ). The following holds:
Theorem 3.9. There exists a unique z0 ∈ [T, min(2π, Q0)] satisfying :
g(z0) .= sin(2π − z0)sin(Q1 − z0)sin(Q2 − z0)sin(Q3 − z0)
sin(z0 − T0)sin(z0 − T1)sin(z0 − T2)sin(z0 − T3) = 1
For suﬃciently large n, the 6j-symbol associated to ⃗bn has a pole of order 1 in qn = Exp( 2π√−1
n ),
and the following holds:
(4) lim
n→∞
2π
n Log(|evn([n]
(
bn
0 b1
n bn
2
bn
3 bn
4 bn
5
)
)|) = V ol(D(⃗ u))
Proof of 3.9. Let us ﬁrst note that by hypothesis π < T i < 2π, ∀i and 0 < Q j − Ti < π, ∀i, j. It is
clear that g(x) > 0, ∀x ∈ (T, min(2π, Q0)), that lim x→T + g(x) = ∞ and lim x→min(Q0,2π)− g(x) =
0. Hence, since g is continuous on ( T, min(Q0, 2π)), there exists z0 ∈ (T, min(2π, Q0)) such that
g(z0) = 1. Moreover, it holds:
g′(x) = −g(x)(
i=3∑
i=0
Ctg (x − Ti) +
i=3∑
i=1
Ctg (Qi − x) + Ctg (2π − x))
and, since Ctg (x − α) +Ctg (β − x) > 0, ∀x ∈ (α, β) whenever 0 < β − α < π , then g′(x) < 0, ∀x ∈
(T, min(2π, Q0)). This implies that the solution z0 is indeed unique.
Let us now recall that the 6 j-symbol associated to ⃗bn is the product of four ∆( bn
i , bn
j , bn
k ) (for
suitable choices of i, j and k) and of a sum of fractions whose numerator and denominator are
quantum factorials. Moreover, for n big enough, Proposition 3.8 shows that each of the ∆ ′s is the
square root of a rational function having a pole of order 1 in qn
.= Exp( 2π√−1
n ) and then the product
of the four ∆ ′s has a pole of order 2 in qn. The same proposition proves that the asymptotical
behavior of the product of the four ∆ ′s is given by the summand V in the r.h.s of the formula in
the statement. To simplify the notation we set Rn
1 = bn
0 + bn
3 + bn
1 + bn
4 , Rn
2 = bn
0 + bn
3 + bn
2 + bn
5 ,
Rn
3 = bn
1 + bn
4 + bn
2 + bn
5 , U n
0 = bn
0 + bn
1 + bn
2 , U n
1 = bn
0 + bn
4 + bn
5 , U n
2 = bn
3 + bn
1 + bn
5 , U n
3 = bn
3 + bn
4 + bn
2
and let U n = M ax(U0, U1, U2, U3). Observe that bn
i , R n
i , U n
i represent the integer counterpart
respectively of the entries, the squares and the triangles of ⃗θ, and that Rn
i ≤ Rn
j and U n
i ≤ U n
j if
i < j . The remaining part of the 6 j-symbol, let us call it Σ n, can be expressed as follows:
Σ n = (√−1)−2(P
i bn
i )
{1} ×
×
z≤Rn
1∑
z≥U n
(−1)z{z + 1}!
{z− U n
0 }!{z− U n
1 }!{z− U n
2 }!{z− U n
3 }!{Rn
1 −z}!{Rn
2 −z}!{Rn
3 −z}!
where z varies in the interval [ U n, Rn
0 ] ∩ N. Since by hypothesis π < T and Qi − Tj < π, ∀i, j, for
n big enough, it holds n < U n and Rn
i − U n
j < n, ∀i, j. Hence, in particular, the argument of the
6j-SYMBOLS, HYPERBOLIC STRUCTURES AND THE VOLUME CONJECTURE 11
quantum factorials in the denominator are all contained in the open in terval (0, n) ∩ N. Moreover,
for the same reasons, for n big enough, z + 1 > n, ∀z ∈ [U n, Rn
0 ]. This implies that, when we
evaluate in qn = Exp( 2π√−1
n ), we get no zeros in the quantum factorials in the denominator and
at least one in {z + 1}!; moreover, since by hypothesis T < 2π, then for n big enough, U n < 2n
and hence at least one of the summands has a zero of multiplicity exac tly 1 at qn.
To summarize, for n large enough Σ n has a zero of order 1 at qn, and so, the whole 6 j-symbol
has a pole of order 2 − 1 = 1 at qn. Hence, taking into account Proposition 3.8 we are left to
compute:
lim
n→∞
2π
n Log(|evn( Σ n
[n] )|)
To do it, let us ﬁrst concentrate on the signs of the evaluation of th e summands of Σ n in qn: we
claim that they are constant. Indeed, since the argument of the d enominator of each summand of
Σ n is less than n, its evaluation in qn is a positive real number. On contrast, if n < z + 1 < 2n,
then evn((−1)z {z+1}!
[n] ) = ( −1)z(−1)z+1−n{z + 1− n}! = ( −1)(1−n){z + 1− n}!; if instead z + 1 ≥ 2n
then evn( {z+1}!
[n] ) = 0. Hence, to summarize, the sign of each of the summands compo sing evn( Σ n
[n] )
is ( −1)1−n.
Since the signs are constant, in order to estimate the above limit, we will ﬁnd the maximal term
of the sum. This term has ratio bigger than 1 with the two adjacent t erms, it is straightforward
to check that it corresponds to the solution of the equation:
−evn( [z + 1][Rn
1 − z][Rn
2 − z][Rn
3 − z]
[z − U n
0 ][z − U n
1 ][z − U n
2 ][z − U n
3 ] ) = 1
Setting y = πz/n, this can be rewritten as:
Sin(2π − y − 1
n )Sin(π Rn
1
n − y)Sin(π Rn
2
n − y)Sin(π Rn
3
n − y)
Sin(y − π U n
0
n )Sin(y − π U n
1
n )Sin(y − π U n
2
n )Sin(y − π U n
3
n )
= 1
Arguing as for the ﬁrst equation of the proof, we can prove that t here exists a unique real yn
solving the above equation and belonging to the interval ( π U n
n , π min(Rn
0 ,2n−1)
n ). Moreover, for n
big enough |yn − nz0| < 1
4 and hence the maximal term is that corresponding the integer part of
nz0.
By Lemma 3.7, each summand of Σ n, is of the form Exp(nF (x)) with:
(5) F (x) = 2(Λ(2 π −x) + Λ(Q1 −x) + Λ(Q2 −x) + Λ(Q3 −x) + Λ(x−T0) + Λ(x−T1) + Λ(x−T2) + Λ(x−T3))
where F (x) is deﬁned on [ T, min(2π, Q1)] and attains its only maximum in z0. By Lemma 3.11
we then conclude that Exp(nF (z0)) is the dominating summand of Σ n. Then, summing up the
contribution of the ∆ ′s and using Proposition 3.8 we have that the left hand side of formula 4
equals
(6) F (z0) + v(θ0, θ1, θ2) + v(θ0, θ4, θ5) + v(θ3, θ1, θ5) + v(θ3, θ4, θ2)
Note that the factor 2 in the deﬁnition of F (x) comes from the fact that in the statement of the
Theorem the limit considered has a factor of 2π
n in front of the logarithm in contrast with the
factor π
n used in Lemmas 3.7 and 3.11; on contrast, in the case of the summand s coming from the
∆ ′s , the factor 2 is annihilated by the square roots (compare with Prop osition 3.8).
Let us for the moment suppose that θi ≥ 1
2 . Converting Formula (6) through the identity
Λ( x
2 ) = 1
2 Im(Li2(Exp(√−1x))), we obtain the double of the imaginary part of Murakamy-Yano’s
formula (3) applied to a tetrahedron whose angles are αi = 2 π(θi − 1
2 ) with z = Exp(−√−1z0).
12 F. COSTANTINO
PSfrag replacements
0
0
0
Figure 3.
Indeed z = Exp(−√−1z0) is a solution of Equation (1): replacing z = Exp(−√−1x) into it and
simplifying on gets
(7) d
dx (U (e
√−1x, T )) = πk, k ∈ Z
and so putting x = z0 solves the above equation with k = 0 because z0 is a maximum for
2Im(U (e−√−1x, T )) = F (x).
To conclude, let us remark that in our case the inequalities satisﬁed b y ⃗θ imply that the angles
αi satisfy the hypotheses of Theorem 2.3 and so by Ushijima’s Theorem 2.5 the value of (6) is
2V ol(T (⃗ α)) = V ol(D(⃗ u)).
If for some j it holds θj < 1
2 and so αj < 0, consider the fundamental shadow link with 6 compo-
nents depicted in Figure 3. It is known ([22]) that in a neighborhood of the complete structure, the
space of hyperbolic structures on the link complement is an analytic c omplex manifold and that,
ﬁxing a meridian mi, i = 0, . . .5 on each cusp one can locally parametrize it around the complete
structure by considering the logarithms ui, i = 0 . . .5 of the linear parts of the holonomies around
mi. Moreover, in this parametrization, the volume is a real analytic eve n function with respect to
each ui i.e. V (u0, . . . , ui, . . . , u5) = V (u0, . . . ,−ui, . . . u5), ∀i. By Proposition 2.8, we just proved
that, when αi are positive, the imaginary part of Murakamy-Yano’s formula provid es the volume of
the hyperbolic structures such that the holonomies around the me ridians of the link are conjugated
to upper-triangular matrices whose eigenvalues are Exp(±√−1αi). But then, being both V and
the imaginary part of Murakamy-Yano’s formula real analytic and be ing identical on the set of
positive αj, then they coincide also when αj < 1. 3.9
Remark 3.10. The analysis in the end of the proof of the preceding theorem is similar in spirit
to what is done in Section 4.2 of [21], the main diﬀerence is that in our cas e the saddle point ( z0
in the proof) belongs to the summation interval so that saddle point method applies rigorously. It
is also important to stress that in our case ⃗θ is of hyperbolic type and this, through Theorem 2.3,
allows us to associate to it a truncated tetrahedron whose angles a re αi = 2π(θi − 1
2 ); by contrast,
Murakamy-Yano’s analysis is inspired by the case of a proper (non tr uncated) tetrahedron and this
would rather correspond to ⃗θ of Reshetikhin-Turaev type.
Lemma 3.11. Let f (x) : [ a, b] → R+ be a continuous function whose maximum is attained in
x0 ∈ [a, b]. For each n ∈ N and each i ∈ [na, nb] ∩ N, let an
i = Exp( n
π f (i/n)). The following holds:
lim
n→∞
π
n Log(
∑
i∈[na,nb]∩N
an
i ) = f (x0)
6j-SYMBOLS, HYPERBOLIC STRUCTURES AND THE VOLUME CONJECTURE 13
Proof of 3.11. It is clear that ∑ an
i ≤ n(b − a)Exp( n
π f (x0)) and hence that
lim sup
n→∞
π
n Log(
∑
i∈[na,nb]
an
i ) ≤ f (x0)
For each ǫ > 0 there exists a δ > 1 such that for each x ∈ [ 1
δ x0, δx0], it holds f (x) ≥ f (x0) − ǫ.
Now, it is evident that:
n(δ − 1
δ )Exp( n
π (f (x0) − ǫ)) ≤
∑
i∈[ nx0
δ ,nδx0]∩N
an
i ≤
∑
i∈[na,nb]∩N
an
i
This easily implies that:
lim inf
n→∞
π
n Log(
∑
i∈[na,nb]
an
i ) ≥ f (x0) − ǫ
but since ǫ was arbitrary, the thesis follows. 3.11
