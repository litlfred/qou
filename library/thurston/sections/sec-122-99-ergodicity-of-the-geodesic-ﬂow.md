---
doc_id: thurston
doc_title: "The Geometry and Topology of Three-Manifolds"
section_id: sec-122-99-ergodicity-of-the-geodesic-ﬂow
section_title: "Ergodicity of the geodesic ﬂow"
section_number: 9.9
pages: 293-299
source_pdf: Thurston.pdf
source_sha256: 33a111aea30336d9
toc_source: inferred
doc_brief: "The Geometry and Topology of Three-Manifolds — 128 sections: Front matter; Thurston — The Geometry and Topolo; Thurston — The Geometry and Topolo"
---
The closures all contain the element α; hence the closure of the union is starlike:
9.9-1
9.9. Ergodicity of the geodesic ﬂow
We will prove a theorem of Sullivan (1979):
There is no §9.8
Theorem 9.9.1. Let M n be a complete hyperbolic manifold (of not necessarily
ﬁnite volume). Then these four conditions are equivalent:
(a) The series
X
γ∈π1Mn
exp
−(n −1) d(x0, γx0)

diverges. (Here, x0 ∈Hn is an arbitrary point, γx0 is the image of x0 under
a covering transformation, and d( , ) is hyperbolic distance).
(b) The geodesic ﬂow is not dissipative. (A ﬂow φt on a measure space (X, µ)
is dissipative if there exists a measurable set A ⊂X and a T > 0 such that
µ(A ∩φt(A)) = 0 for t > T, and X = ∪tφt(A).)
(c) The geodesic ﬂow on T1(M) is recurrent. (A ﬂow φt on a measure space
(X, µ) is recurrent when for every measure set A ⊂X of positive measure
and every T > 0 there is a t ≥T such that µ(A ∩φt(A)) > 0.)
(d) The geodesic ﬂow on T1(M) is ergodic.
Note that in the case M has ﬁnite volume, recurrence of the geodesic ﬂow is
immediate (from the Poincar´e recurrence lemma). The ergodicity of the geodesic
ﬂow in this case was proved by Eberhard Hopf, in ??. The idea of (c) →(d) goes
back to Hopf, and has been developed more generally in the theory of Anosov ﬂows
??.
9.9-2
Thurston — The Geometry and Topology of 3-Manifolds
277
9. ALGEBRAIC CONVERGENCE
Corollary 9.9.2. If the geodesic ﬂow is not ergodic, there is a non-constant
bounded superharmonic function on M.
Proof of 9.9.2. Consider the Green’s function g(x) =
R ∞
d(x,x0) sin h1−nt dt for
hyperbolic space. (This is a harmonic function which blows up at x0.) By (a), the
series P
γ∈π1M g ◦γ converges to a function, invariant by γ, which projects to a
Green’s function G for M. The function f = arctan G (where arctan ∞= π/2 ) is a
bounded superharmonic function, since arctan is convex.
□
Remark. The convergence of the series (a) is actually equivalent to the existence
of a Green’s function on M, and also equivalent to the existence of a bounded super-
harmonic function. See (Ahlfors, Sario) for the case n = 2, and [ ] for the general
case.
Corollary 9.9.3. If Γ is a geometrically tame Kleinian group, the geodesic ﬂow
on T1(Hn/Γ) is ergodic if and only if LΓ = S2.
Proof of 9.9.3. From 9.9.2 and 8.12.3.
□
Proof of 9.9.1. Sullivan’s proof of 9.9.1 makes use of the theory of Brownian
motion on M n. This approach is conceptually simple, but takes a certain amount
of technical background (or faith). Our proof will be phrased directly in terms of
geodesics, but a basic underlying idea is that a geodesic behaves like a random
path: its future is “nearly” independent of its past.
9.9-2a
9.9-3
(d) →(c). This is a general fact. If a ﬂow φt is not recurrent, there is some set A
of positive measure such that only for t in some bounded interval is µ(A∩φt(A)) > 0.
278
Thurston — The Geometry and Topology of 3-Manifolds
9.9. ERGODICITY OF THE GEODESIC FLOW
Then for any subset B ⊂A of small enough measure, ∪tφt(B) is an invariant subset
which is proper, since its intersection with A is proper.
(c) →(b). Immediate.
(b) →(a). Let B be any ball in Hn, and consider its orbit ΓB where Γ = π1M.
For the series of (a) to diverge means precisely that the total apparent area of ΓG as
seen from a point x0 ∈Hn, (measured with multiplicity) is inﬁnite.
In general, the underlying space of a ﬂow is decomposed into two measurable
parts, X = D ∪R, where φt is dissipative on D (the union of all subsets of X which
eventually do not return) and recurrent on R. The reader may check this elementary
fact. If the recurrent part of the geodesic ﬂow is non-empty, there is some ball B in
M n such that a set of positive measure of tangent vectors to points of B give rise to
geodesics that intersect B inﬁnitely often. This clearly implies that the series of (a)
diverges.
The idea of the reverse implication (a) →(b) is this: if the geodesic ﬂow is
dissipative there are points x0 such that a positive proportion of the visual sphere
is not covered inﬁnitely often by images of some ball.
Then for each “group” of
geodesics that return to B, a deﬁnite proportion must eventually escape ΓB, because
future and past are nearly independent. The series of (a) can be regrouped as a
geometric progression, so it converges. We now make this more precise.
Recall that the term “visual sphere” at x0 is a synonym to the “set of rays”
emanating from x0. It has a metric and a measure obtained from its identiﬁcation
with the unit sphere in the tangent space at x0.
9.9-4
Let x0 ∈M n be any point and B ⊂M n any ball. If a positive proportion of the
rays emanating from x0 pass inﬁnitely often through B, then for a slightly larger ball
B′, a deﬁnite proportion of the rays emanating from any point x ∈M n spend an
inﬁnite amount of time in B′, since the rays through x are parallel to rays through
x0. Consequently, a subset of T1(B′) of positive measure consists of vectors whose
geodesics spend an inﬁnite total time in T1(B′); by the Poincar´e recurrence lemma,
the set of such vectors is a recurrent set for the geodesic ﬂow. (b) holds so (a) →(b)
is valid in this case. To prove (a) →(b), it remains to consider the case that almost
every ray from x0 eventually escapes B; we will prove that (a) fails, i.e., the series of
(a) converges.
Replace B by a slightly smaller ball. Now almost every ray from almost every
point x ∈M eventually escapes the ball. Equivalently, we have a ball B ⊂Hn such
that for every point x ∈Hn, almost no geodesic through x intersects ΓB, or even
Γ(Nǫ(B)), more than a ﬁnite number of times.
Let x0 be the center of B and let α be the inﬁmum, for y ∈Hn, of the diameter
of the set of rays from x0 which are parallel to rays from y which intersect B. This
inﬁmum is positive, and very rapidly approached as y moves away from x0.
Thurston — The Geometry and Topology of 3-Manifolds
279
9. ALGEBRAIC CONVERGENCE
9.9-5
Let R be large enough so that for every ball of diameter greater than α in the
visual sphere at x0, at most (say) half of the rays in this ball intersect ΓN∈(B) at a
distance greater than R from x0. R should also be reasonably large in absolute terms
and in comparison to the diameter of B.
Let x0 be the center of B. Choose a subset Γ′ ⊂Γ of elements such that: (i) for
every γ ∈Γ there is a γ′ ∈Γ′ with d(γ′x0, γx0) < R. (ii) For any γ1 and γ2 in Γ′,
d(γ1x0, γ2x0) ≥R.
Any subset of Γ maximal with respect to (ii) satisﬁes (i).
We will show that P
γ′∈Γ′ exp(−(n −1) d(x0, γ′x0)) converges. Since for any γ′
there are a bounded number of elements γ ∈Γ so that d(γx0, γ′x0) < R, this will
imply that the series of (a) converges.
Let < be the partial ordering on the elements of Γ′ generated by the relation
γ1 < γ2 when γ2B eclipses γ1B (partially or totally) as viewed from x0; extend < to
be transitive.
Let us denote the image of γB in the visual sphere of x0 by Bγ. Note that when
γ′ < γ, the ratio diam(Bγ′)/ diam(Bγ) is fairly small, less than 1/10, say. Therefore
∪γ′<γBγ′ is contained in a ball concentric with Bγ of radius 10/9 that of Bγ.
Choose a maximal independent subset ∆1 ⊂Γ′ (this means there is no rela-
tion δ1 < δ2 for any δ1, δ2 ∈∆1 ). Do this by successively adjoining any γ whose
Bγ has largest size among elements not less than any previously chosen member.
Note that area (∪δ∈∆Bδ)/ area(∪γ∈Γ′Bγ) is greater than some deﬁnite (a priori) con-
stant: (9/10)n−1 in our example. Inductively deﬁne Γ′
0 = Γ′, γ′
i+1 = Γ′
i −∆i+1 and
deﬁne ∆i+1 ⊂Γi similarly to ∆1. Then Γ′ = ∪∞
i=1∆i.
9.9-6
For any γ ∈Γ′, we can compare the set Bγ of rays through x0 which intersect
γ(B) to the set Cγ of parallel rays through γX0.
Any ray of Bγ which re-enters Γ′(B) after passing through γ′(B), is within ǫ of
the parallel ray of Cγ by that time. At most half of the rays of Cγ ever enter Nǫ(Γ′B).
280
Thurston — The Geometry and Topology of 3-Manifolds
9.9. ERGODICITY OF THE GEODESIC FLOW
The distortion between the visual measure of Bγ and that of Cγ is modest, so we can
conclude that the set of reentering rays, Bγ ∩S
γ′<γ Bγ′, has measure less than 2/3
the measure of Bγ.
We conclude that, for each i,
area
 [
γ∈Γ′
i+1
Bγ

−area
 [
γ∈Γ′
i
Bγ

≥1/3 area
 [
δ∈∆i+1
Bδ

≥1/3 · (9/10)n−1 area
 [
γ∈Γ′
i
Bγ

.
The sequence {area(S
γ∈Γ′
i Bγ)} decreases geometrically. This sequence dominates
the terms of the series P
i area ∪δ∈∆iBδ = P
γ∈Γ′ area(Bγ), so the latter converges,
which completes the proof of (a) →(b).
9.9-7
(b) →(c). Suppose R ⊂T1(M n) is any recurrent set of positive measure for the
geodesic ﬂow φt. Let B be a ball such that R ∩T1(B) has positive measure. Almost
every forward geodesic of a vector in R spends an inﬁnite amount of time in B. Let
A ⊂T1(B) consist of all vectors whose forward geodesics spend an inﬁnite time in B
and let ψt, t ≥0, be the measurable ﬂow on A induced from φt which takes a point
leaving A immediately back to its next return to A.
Since ψt is measure preserving, almost every point of A is in the image of ψt for
all t and an inverse ﬂow ψ−t is deﬁned on almost all of A, so the deﬁnition of A is
unchanged under reversal of time. Every geodesic parallel in either direction to a
geodesic in A is also in A; it follows that A = T1(B). By the Poincar´e recurrence
lemma, ψt is recurrent, hence φt is also recurrent.
(c) →(d). It is convenient to prove this in the equivalent form, that if the action
of Γ on Sn−1
∞
× Sn−1
∞
is recurrent, it is ergodic. “Recurrent” in this context means
that for any set A ⊂Sn−1 ×Sn−1 of positive measure, there are an inﬁnite number of
elements γ ∈Γ such that µ(γA∩A) > 0. Let I ⊂Sn−1 ×Sn−1 be any measurable set
invariant by Γ. Let −B1 and B2 ⊂Sn−1 be small balls. Let us consider what I must
look like near a general point x = (x1, x2) ∈B1 × B2. If γ is a “large” element of Γ
such that γx is near x, then the preimage of γ of a product of small ǫ-ball around γx1
and γx2 is one of two types: it is a thin neighborhood of one of the factors, (x1 × B2)
or (B1 × x2). (γ must be a translation in one direction or the other along an axis
from approximately x1 to approximately x2.) Since Γ is recurrent, almost every point
x ∈B1 × B2 is the preimage of elements γ of both types, of an inﬁnite number of
9.9-8
Thurston — The Geometry and Topology of 3-Manifolds
281
9. ALGEBRAIC CONVERGENCE
points where I has density 0 or 1. Deﬁne
f(x1) =
Z
B2
χI(x1, x2) dx2,
where χI is the characteristic function of I, for x1 ∈B1 (using a probability measure
on B2 ).
By the above, for almost every x1 there are arbitrarily small intervals
around x1 such that the average of f in that interval is either 0 or 1. Therefore f is
a characteristic function, so I ∩B1 ×B2 is of the form S ×B2 (up to a set of measure
zero) for some set S ⊂B1.
Similarly, I is of the form B1 × R, so I is either ∅× ∅or B1 × B2 (up to a set of
measure zero).
□
282
Thurston — The Geometry and Topology of 3-Manifolds
William P. Thurston
The Geometry and Topology of Three-Manifolds
Electronic version 1.1 - March 2002
http://www.msri.org/publications/books/gt3m/
