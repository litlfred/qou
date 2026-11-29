---
doc_id: arxiv-1111.6565v4
doc_title: "THE (q, t)-GAUSSIAN PROCESS"
section_id: sec-009-42-joint-and-marginal-statistics-of-qt-gaussian
section_title: "Joint and marginal statistics of (q,t)-Gaussian elements"
section_number: 4.2
pages: 19-22
source_pdf: arxiv-1111.6565v4.pdf
source_sha256: c4292535b5f29889
toc_source: outline
doc_brief: "THE (q, t)-GAUSSIAN PROCESS — The (q, t)-Fock space Fq,t(H ), introduced in this paper, is a deformation of the q-Fock space of Bo˙zejko and Speicher."
---
and free probability and, more generally, to the non-commutative probability constructed over the
q-Fock space of [2], the so-called “Gaussian elements” will turn out to occupy a fundamental role
in the non-commutative probability built over the (q, t)-Fock space. More precisely, for h ∈H , the
(q, t)-Gaussian element sq,t(h) is deﬁned as the (self-adjoint) element of Gq,t given by a(h)+a(h)∗. In
[26], the (q, t)-Gaussian family will be tied to an extended non-commutative Central Limit Theorem
and, in particular, will be identiﬁed with the limit of certain normalized sums of random matrix
models. Meanwhile, note that the joint moments of the (q, t)-Gaussian elements come in a form
that is the (q, t)-analogue of the familiar Wick formula (e.g. [46]).
19
Deﬁnition 4. For h ∈H , let the (q, t)-Gaussian element sq,t(h) ∈Gq,t be given by sq,t(h) :=
a(h) + a(h)∗.
Lemma 9 (The q, t-Wick Formula). For all n ∈N and h1, . . . , h2n ∈H ,
ϕq,t(sq,t(h1) . . . sq,t(h2n−1))
=
0
ϕq,t(sq,t(h1) . . . sq,t(h2n))
=
X
V ={(w1,z1),...(wn,zn)}∈P2(2n)
qcross(V ) tnest(V )
n
Y
i=1
⟨hwi, hzi⟩H .
Proof. It suﬃces to note that
ϕq,t(sq,t(h1) . . . sq,t(hn)) =
X
ϵ(1),...,ϵ(n)∈{1,∗}
ϕq,t(a(h1)ϵ(1) . . . a(h2n)ϵ(2n)),
from which the result follows directly by Lemma 7 and (31).
□
Focusing on a single element sq,t(h), the corresponding moments can be expressed in a par-
ticularly elegant form. In particular, in light of Lemma 8, the moment ϕq,t(sq,t(h) . . . sq,t(h)) is
expressible via generating functions of weighted Dyck paths, which one can then interpret as a
continued fraction via a well-known correspondence (e.g. [40]). Note that the continued-fraction
formulation in the following lemma already features in [15], in a more general combinatorial context.
Lemma 10. The moments of the (q, t)-Gaussian element sq,t(h) are given by
ϕq,t(sq,t(h)2n−1)
=
0
ϕq,t(sq,t(h)2n)
=
∥h∥2n
H
X
V ∈P2(2n)
qcross(V ) tnest(V ) = ∥h∥2n
H [zn]
1
1 −
[1]q,tz
1 −
[2]q,tz
1 −[3]q,tz
. . .
,
where [zn](·) denotes the coeﬃcient of the zn term in the power series expansion of (·).
Proof.
Expanding the moment and applying Lemma 8,
ϕq,t(sq,t(h)2n)
=
X
ϵ(1),...,ϵ(n)∈{1,∗}
wt(ϵ(2n), . . . , ϵ(1); h, . . . , h)
=
X
(ϵ(k),...,ϵ(1))∈ψ−1(Dn)
f
wt(ϵ(k), . . . , ϵ(1); h).
The continued fraction expansion of P
n≥0 ϕq,t(sq,t(h)2n)zn is then obtained by the classic encoding
of weighted Dyck paths (see [40], also in a more relevant context [41] and [15]).
□
By the previous lemma, the ﬁrst four even moments of sq,t(h) are thus given by
ϕq,t(sq,t(h)0)
=
1
ϕq,t(sq,t(h)2)
=
∥h∥2
H
ϕq,t(sq,t(h)4)
=
∥h∥4
H (1 + q + t)
ϕq,t(sq,t(h)6)
=
∥h∥6
H (1 + 2q + 2t + 2qt + q2 + t2 + 2q2t + 2qt2 + q3 + t3),
may be veriﬁed by enumerating all chord-crossing diagrams with, respectively, between 0 and 3
chords and counting the corresponding crossings and nestings.
20
Remark 4. Choosing ∥e∥H = 1, ϕq,t(sq,t(e)2n) is equal to the generating function of crossings and
nestings in P2(2n), that is,
ϕq,t(sq,t(e)2n) =
X
V ∈P2(2n)
qcross(V ) tnest(V ),
whose continued-fraction encoding, as previously noted, already explicitly features in [15].
Since [n]q,t = [n]t,q, the continued-fraction expansion shows that the joint generating function is
in fact symmetric in the two variables, that is,
X
V ∈P2(2n)
qcross(V ) tnest(V ) =
X
V ∈P2(2n)
tcross(V ) qnest(V ).
Given the fundamental constraint |q| < t, necessary for the positivity of the sesquilinear form ⟨, ⟩q,t,
this symmetry is surprising. Indeed, let
Tq,t(n) :=
 P
V ∈P2(n) qcross(V ) tnest(V )
n even
0
n odd
and note that associating Tq,t(n) with the moments of a self-adjoint element (viz. sq,t(e)) in a C∗
probability space ensures the positivity of (Tq,t(n))n∈N (as a number sequence) in the range |q| < t
[47]. The above symmetry then yields the positivity of Tt,q(n) for |q| < t, which, in turn, guarantees
the existence of a real measure whose moments are given by Tt,q(n) [47]. This observation naturally
beckons the construction of spaces that would give rise to such “reﬂected” Gaussian algebras.
Remark 5. Letting t = 1 in the moment formulation of Lemma 10 yields an analogous contin-
ued fraction with [n]q playing the role of the coeﬃcients [n]q,t. What is more, the corresponding
generating function admits an interesting explicit (even if not closed-form) expression, namely
X
V ∈P2(2n)
qcross(V ) =
1
(1 −q)n
n
X
k=−n
(−1)kqk(k−1)/2
 2n
n + k

,
known as the Touchard-Riordan formula [42, 43, 44, 45].
The general form of continued fraction appearing in Lemma 10 is known as the Stieltjes-fraction
(S-fraction). Speciﬁcally, an S-fraction is written as 1|
|1 + λ1z|
|1
+ λ2z|
|1
+ λ3z|
|1
+ . . ., where, in the
present setting, λn = [n]q,t. In the combinatorial approach to orthogonal polynomials pioneered
by Flajolet and Viennot [40, 48], an S-fraction 1|
|1 + λ1z|
|1
+ λ2z|
|1
+ λ3z|
|1
+ . . . and the orthogonal
polynomial sequence {yn(z)}n≥0 given by y0(z) = 1, y1(z) = 1, and yn+1(z) = zyn(z) −λnyn−1(z)
can both be considered as encodings of a certain object. Namely, they both encode a collection
of Dyck paths with NE steps carrying unit weight and each SE step of height n 7→n −1 carrying
weight λn. Returning to the setting at hand, consider therefore the following (further) deformation
of the classical and quantum Hermite orthogonal polynomials.
Deﬁnition 5. The (q, t)-Hermite orthogonal polynomial sequence {Hn(z; q, t)}n≥0 is determined
by the following three-term recurrence:
zHn(z; q, t) = Hn+1(z; q, t) + [n]q,tHn−1(z; q, t),
with H0(z; q, t) = 1, H1(z; q, t) = z.
While the following Lemma 11 can also be deduced from the classical theory (e.g. [47]), the
combinatorial approach of [48] reveals the rich structure associated with orthogonal polynomial
sequences and provides a lucid link between continued fractions, moment sequences, and orthog-
onal polynomials. In particular, interpreting the underlying Hankel determinants as certain sums
of weighted paths, the S-type fraction 1|
|1 + λ1z|
|1
+ λ2z|
|1
+ λ3z|
|1
+ . . . is readily shown to be the
21
continued-fraction encoding of the generating function P
n≥0 mnzn, where (mn)n≥0 is the moment
sequence associated with an orthogonalizing linear functional for the polynomial sequence y0(z) = 1,
y1(z) = 1, yn+1(z) = zyn(z) −λnyn−1(z). In the present context, in the light of Lemma 10, this
correspondence yields that the (q, t)-Hermite polynomial sequence is orthogonal with respect to
the linear functional given as the integral against the measure of sq,t(e). In turn, since sq,t(e) is
bounded for |q| < t ≤1 (as the real part of a bounded operator, cf. Lemma 5), the corresponding
measure is compactly supported and is therefore uniquely determined by its moment sequence.
To summarize:
Lemma 11. The distribution of the (q, t)-Gaussian element sq,t(e), where ∥e∥H = 1, is the unique
real measure that orthogonalizes the (q, t)-Hermite orthogonal polynomial sequence.
4.3. The (Γq,t, ϕq,t) ∗-probability space. While the pair (Gq,t, ϕq,t) provides a natural setting in
which one can discuss the mixed moments of the creation operators and ﬁeld operators, it is not
an especially well-behaved non-commutative probability space. In particular, the functional ϕq,t
is neither faithful nor tracial, as ϕq,t(a(h)∗a(h)) = 0̸ = ϕq,t(a(h)a(h)∗) = ∥f∥H . As in the full
Fock space and, more generally, the q-Fock space, one may wish instead to focus on a subalgebra
of non-commutative random variables generated by the (q, t)-Gaussian elements of Deﬁnition 4.
In particular, consider the unital ∗-algebra generated by {sq,t(h) | h ∈H } and let Γq,t denote its
weak closure in B(Fq,t). In other words, Γq,t is the (q, t)-Gaussian von Neumann algebra. While
the vacuum expectation state on the corresponding algebra on the q-Fock space, corresponding to
the t = 1 case in the present setting, is tracial [3], the same does not hold in the more general case.
Proposition 1. For dim(H ) ≥2, Γq,t is tracial if and only if t = 1.
Proof. The forward direction is established in [3] in a more general setting. For the converse, it
suﬃces to consider some four vectors h1, h2, h3, h4 ∈Fq,t. Using Lemma 9,
ϕq,t(sq,t(h1)sq,t(h2)sq,t(h3)sq,t(h4))q,t = ⟨h1, h2⟩H ⟨h3, h4⟩H +t⟨h1, h4⟩H ⟨h2, h3⟩H +q⟨h1, h3⟩H ⟨h2, h4⟩H
and
ϕq,t(sq,t(h4)sq,t(h1)sq,t(h2)sq,t(h3))q,t = ⟨h4, h1⟩H ⟨h2, h3⟩H +t⟨h4, h3⟩H ⟨h1, h2⟩H +q⟨h4, h2⟩H ⟨h1, h3⟩H .
Since H is a real Hilbert space, the terms in q are equal in both of the above expressions, but the
terms in 1 and t are interchanged. Denoting by {ei} the basis of H and taking h1 = h2 = e1 and
h3 = h4 = e2, it follows that the two expressions are equal if and only if t = 1.
□
Remark 6. The fact that the term in q in the previous example remained the same for both
⟨sq,t(h1)sq,t(h2)sq,t(h3)sq,t(h4)Ω⟩q,t and ⟨Ω, sq,t(h4)sq,t(h1)sq,t(h2)sq,t(h3)Ω⟩q,t is not coincidental.
Indeed, from a combinatorial viewpoint, commuting two products of Gaussian elements is equivalent
to rotating (by a ﬁxed number of positions) the chord diagrams corresponding to each of the non-
vanishing products of the underlying creation and annihilation operators. The observed equality then
follows from the fact that the crossings in a chord diagram are preserved under diagram rotations.
The same is however not true of nestings, which is the combinatorial reason for the overall loss of
traciality of ϕ for t < 1.
