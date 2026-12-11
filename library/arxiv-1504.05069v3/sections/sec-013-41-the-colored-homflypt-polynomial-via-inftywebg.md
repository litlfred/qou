---
doc_id: arxiv-1504.05069v3
doc_title: "Super q-Howe duality and web categories"
section_id: sec-013-41-the-colored-homflypt-polynomial-via-inftywebg
section_title: "The colored HOMFLY–PT polynomial via inftywebgr"
section_number: 4.1
pages: 30-32
source_pdf: 1504.05069v3.pdf
source_sha256: a05a9557b19fadfa
toc_source: outline
---
over the ground ﬁeld Ca,q = Cq(a), with a being a generic parameter. We will use the Ca,q-
valued Jones–Ocneanu trace tr(·) on the direct sum of all Iwahori–Hecke algebras H∞(q) =⨁
K∈Z≥0HK(q). The deﬁnition of tr( ·) can be found in [13, Section 5] (which can be easily
adapted to our notation). We will use it in the form of the following lemma.
Lemma 4.1. Given a web u∈ End∞-Webgr(⃗K),
tr(u) = u
1
1
1
1
...
··· ···
...
··· ···
∈ Ca,q,
where the closed diagram can be evaluated by using the relations in ∞-Webgr and additionally
(4-1) 1 = a−a−1
q−q−1,
1
1
2
1
= aq−1−a−1q
q−q−1
1
1
Proof. By Proposition 2.15 and Corollary 2.13: any given web u∈ End∞-W ebgr(⃗K) can be
expressed using black or green edges with labels at most 2. Using Lemma 2.25 and additionally
[24, Section 4.2], where Rasmussen’s singular crossings correspond to green dumbbells with
label 2, provides the statement. Note that Rasmussen’s relations II and III are already part
of our diagrammatic calculus. □
Deﬁnition 4.2. (The colored HOMFLY–PT polynomial ) Let LD(⃗λ) = b
K
D(⃗λ) be a
diagram of a framed, oriented, labeled link L(⃗λ) given as a braid closure.
The colored HOMFLY–PT polynomial ofL(⃗λ), denoted byPa,q(L(⃗λ)), is deﬁned via
Pa,q(L(⃗λ)) = tr(pK′(˜bK′
D )eq(⃗λ))∈ Ca,q,
where eq(⃗λ) is a tensor product of eq(λi)’s, as described above. 3
This polynomial is independent of all choices involved and an invariant of framed, oriented,
colored links. Up to diﬀerent conventions, this is shown for example in [17, Corollary 4.5].
Remark 4.3. In fact, Deﬁnition 4.2 gives the framing dependent, unnormalized version of
the colored HOMFLY–PT polynomial. As usual, the polynomial can be normalized by ﬁxing
the value of the unknot to be 1 (instead of a−a−1
q−q−1 as in our convention) and one can get rid of
the framing dependence by scaling with a factor coming from Reidemeister 1 moves, see for
example [13, Deﬁnition 6.1]. We suppress these distinctions in the following.
SUPER q-HOWE DUALITY AND WEB CATEGORIES 31
Note that Lemma 4.1 provides a method to calculate the colored HOMFLY–PT polynomials
Pa,q(·) using the web category ∞-Webgr.
Proposition 4.4. (The colored HOMFLY–PT symmetry ) We have
Pa,q(L(⃗λ)) = ( −1)cPa,q−1
(L(⃗λ T)),
where⃗λ T = ((λ1)T,..., (λd)T) andc is the sum of the number of nodes in the λi for 1≤i≤d.
This symmetry is not new: it can be deduced from [19, Section 9] and has been studied in
[18] and [6, Proposition 4.4]. In our framework it follows directly from the green–red symmetry
in∞-Webgr.
Proof. We only give a proof for the case of knots K. The proof for links is analogous, but
the notation is more involved. We denote by Igr the involution on ∞-Webgr given by the
green–red symmetry, and by Iq the involution on Ca,q which inverts the variable q.
Claim. Foru∈ End∞-W ebgr(⃗K) we have
(4-2) tr( u) = (−1)KIq(tr(Iq(Igr(u)))).
It suﬃces to prove tr(u) = (−1)KIq(tr(Igr(u))) where u is a primitive web (a morphism that
consists of a single web with coeﬃcient 1, which is thus invariant under Iq). In Lemma 4.1
we have met evaluation relations for monochromatic green webs of edge label at most 2, but
clearly analogous relations can be derived for red and mixed webs. In fact, all necessary
evaluation relations are invariant under Igr and Iq, except the two relations in (4-1). The
circle relation is Igr invariant, but acquires a sign under Iq. The following computation shows
that the green and red bubble relations also respect (4-2):
1
1
2
1
(2-9)
= [2]
1
1
1
−
1
1
2
1
= aq−a−1q−1
q−q−1
1
1
q↔q−1
←−−−→ −
1
1
2
1
We note that in the computation of tr( u) via Lemma 4.1 strands can only be removed by
circle moves and bubble moves. Both of these acquire a sign under Iq, which causes the factor
(−1)K in (4-2). This proves the claim.
Let bK
D be a braid diagram that closes to a diagram of K and suppose thatK is labeled by
a Young diagram λ with L nodes. Let ˜bKL
D be the L-fold cable of the braid diagram bK
D.
Now we have
Pa,q(K(λ)) = tr(pKL(˜bKL
D )eq(λ)⊗K) = (−1)KLIq(tr(Iq(Igr(pKL(˜bKL
D )eq(λ)⊗K))))
= (−1)KL+crL2
Iq(tr(pKL(˜bKL
D )eq(λT)⊗K))
= (−1)LPa,q−1
(K(λT)),
where cr is the number of crossings of bK
D. Here we have used (4-2) and that IqIgr acts as−1
on black crossings, see Example 2.18, while sending eq(λ) toeq(λT) plus a commutator (which
32 D. TUBBENHAUER, P. VAZ, AND P. WEDRICH
is zero in the trace), see Lemma 2.28. Moreover, (−1)KL+crL2
= (−1)L sincecr≡K−1 mod 2
as bK
D closes into a knot. □
