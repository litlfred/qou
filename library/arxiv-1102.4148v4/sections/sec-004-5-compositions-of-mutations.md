---
doc_id: arxiv-1102.4148v4
doc_title: "On cluster theory and quantum dilogarithm identities"
section_id: sec-004-5-compositions-of-mutations
section_title: "Compositions of mutations"
section_number: 5
pages: 20-32
source_pdf: arxiv-1102.4148v4.pdf
source_sha256: 9ea5263756e61a42
toc_source: outline
doc_brief: "On cluster theory and quantum dilogarithm identities — These are expanded notes from three survey lectures given at the 14th In- ternational Conference on Representations of Algebras (IC RA XIV) held"
---
5.1. The groupoid of cluster collections. To state identities between longer
compositions of intertwiners (4.9), we now introduce a suitable grou poid (a cate-
gory where all morphisms are invertible). We ﬁx a quiver with potentia l ( Q, W )
and work in the setup of section 4.2. A cluster collection [51] is a sequence of
objects S′
1, . . . , S′
n ofDf dΓ such that
a) the S′
i are spherical;
b) for i⁄= j, the graded space Ext∗(S′
i, S′
j) vanishes or is concentrated either in
degree 1 or in degree 2;
c) the S′
i generate the triangulated category Df dΓ.
One can show [58] [44] that in this case, the closure A′ of the S′
i under iterated
extensions is the heart of a non degenerate bounded t-structure onDf dΓ and that
the simples of A′ are the S′
i (up to isomorphism). On the other hand, if A′ is
the heart of a non degenerate bounded t-structure on Df dΓ, then the simples
(S′
1, . . . , S′
n) will satisfy c) but not necessarily a) and b). If they do, we call A′
a cluster heart . In this way, we obtain a bijection between cluster hearts and
permutation classes of cluster collections, cf. [44].
The groupoid of cluster collections Ccl = CclQ has as objects the cluster collec-
tions S′ reachable from the sequence S = (S1, . . . , Sn) of the simples of the initial
cluster heartA by a sequence
S = S(0) /d47/d47 S(1) /d47/d47 . . . /d47/d47 S(N ) = S′
of (positive and negative) mutations and permutations, where all t he intermedi-
ate sequences S(i) are cluster collections. The morphisms of Ccl are the formal
On cluster theory and quantum dilogarithm identities 21
compositions of mutations and permutations subject to the relatio ns valid in the
symmetric group and the relations
σ◦ µε
k = µε
σ (k)◦ σ
for all permutations σ and mutations µε
k. For example, for the quiver Q : 1→ 2,
with the notations of section 1.3, it is easy to check that we have the following two
morphisms from ( S1, S2) to (Σ −1S2, Σ −1S1) in Ccl:
(S1, S2)
µ +
1 /d47/d47 (Σ −1S1, S2)
µ +
2 /d47/d47 (Σ −1S1, Σ −1S2)
τ /d47/d47 (Σ −1S2, Σ −1S1) (5.1)
(S1, S2)
µ +
2 /d47/d47 (P2, Σ −1S2)
µ +
1 /d47/d47 (Σ −1P2, S1)
µ +
2 /d47/d47 (Σ −1S2, Σ −1S1) (5.2)
Given a cluster collection S′ = ( S′
1, . . . , S′
n) its quiver QS′ has the vertex
set {1, . . . , n} and the number of arrows from i to j equals the dimension of
Ext1(S′
j, S′
i). Using the intertwiners (4.9) and the natural action of the permu -
tation groups, we clearly obtain a functor
FG : Cclop→ Sf ,
to the groupoid Sf of skew ﬁelds which takes a cluster collection S′ to Frac(AQS′ ).
The following theorem is a corollary of the theory of cluster algebras and their
(additive) categoriﬁcation as developed by Fomin-Zelevinsky, Bere nstein-Fomin-
Zelevinsky, Fock-Goncharov, Derksen-Weyman-Zelevinsky . . . .
Theorem 5.2. The image of a morphism α : S→ S′ of the groupoid of cluster
collections under the functor FG only depends on the orbit of S′ under the braid
group Braid(Q).
We will sketch a proof in section 5.13 below. Notice that already the st atement
that the image of α only depends on S′ is very strong. By the easy Lemma 4.9,
it implies the statement of the theorem. As an example, consider the two mor-
phisms (5.1) and (5.2). By the theorem, they yield the equality
Ad(E(y1))ϕ1 Ad(E(y2))ϕ2 τ = Ad(E(y2))ϕ2 Ad(E(y1))ϕ1 Ad(E(y2))ϕ2 (5.3)
in the groupoid Sf. Notice that the symbols ϕ1 and ϕ2 denote diﬀerent maps de-
pending on the source and target ﬁelds. They are given, in the orde r of occurrence
above, by the matrices
[
−1 0
0 1
]
,
[
1 0
0 −1
]
,
[
1 0
1 −1
]
,
[
−1 1
0 1
]
,
[
1 0
1 −1
]
.
Thus, we have
Ad(E(y1))ϕ1 Ad(E(y2))ϕ2τ = Ad(E(y1)E(y2))ϕ1ϕ2τ and (5.4)
Ad(E(y2))ϕ2 Ad(E(y1))ϕ1 Ad(E(y2))ϕ2 = Ad(E(y1)E(q−1/ 2y1y2)E(y1))ϕ2ϕ1ϕ2.
(5.5)
Since we have ϕ1ϕ2τ = ϕ2ϕ1ϕ2, the equality (5.3) is in fact a consequence of the
pentagon identity (1.3)
E(y1)E(y2) = E(y2)E(q−1/ 2y1y2)E(y1).
22 Bernhard Keller
5.3. Action of autoequivalences of the derived category . Let F :Df dΓ→
Df dΓ be a triangle equivalence such that F is reachable, i.e. there is a sequence of
(per-)mutations linking the initial cluster collection S = (S1, . . . , Sn) to F S. Thus,
the collection F S still belongs to Ccl and of course, so does F S′ for any other cluster
collection S′ in Ccl. With F , we will associate a canonical automorphism ζ(F ) of
the functor
FG : Cclop→ Sf .
Indeed, for any cluster collection S′, we have an isomorphism of quivers QF S′ =
QS′ given by the bijection F S′
i ↦→S′
i on the set of vertices. Thus, we have a
canonical isomorphism of skew ﬁelds
FG(F S′)
∼
→ FG(S′).
We deﬁne ζ(F )(S′) : FG(S′)→ FG(S′) to be the composition of this isomorphism
with FG(α) for any morphism α : S′→ F S′. It is immediate from Theorem 5.2,
that ζ(F ) is indeed an automorphism of FG(S′), and that ζ deﬁnes a homomor-
phism from the group of (isomorphism classes of) reachable autoeq uivalences of
Df dΓ to the group of automorphisms of the functor FG. The following theorem is
based on Nagao’s ideas [52].
Theorem 5.4. Suppose that the inverse suspension functor Σ −1 :Df dΓ→D f dΓ
is reachable. Then (Q, W ) is Jacobi-ﬁnite. If moreover conjecture 3.2 holds for
(Q, W ) so that the reﬁned DT-invariant EQ,W is well-deﬁned, then it is rational
and DTQ,W equals ζ(Σ −1).
For example, consider the quiver Q : 1→ 2. Then the morphism α = µ+
2 µ+
1 of
(5.1) shows that Σ −1 is reachable. Now we use the equality (5.4) and the fact that
the composition ϕ1ϕ2 of ϕ1 with ϕ2 in (5.4) equals Σ to deduce that, in accordance
with the theorem, we have
DTQ,W = Ad(E(y1)E(y2))◦ Σ = FG(α) = ζ(Σ −1).
5.5. The groupoid of cluster tilting sequences. In view of Theorem 5.2, it
is natural to try and ‘factor out’ the braid group action on the cat egoryDf dΓ.
This is, in a certain sense, what is achieved by the passage to the clus ter category.
For simplicity, let us assume that ( Q, W ) is Jacobi-ﬁnite (the general case can
be treated using Plamondon’s results [55] [54]). The cluster catego ryCQ,W is
deﬁned [1] as the triangle quotient per(Γ) /Df d(Γ). It is a triangulated category
with ﬁnite-dimensional morphism spaces which is 2-Calabi-Yau and adm its the
image T of Γ as a cluster-tilting object, i.e. we have Ext1(T, T ) = 0 and any object
X such that Ext1(T, X ) = 0 belongs to the category add(T ) of direct summands
of ﬁnite direct sums of copies of T . For a cluster tilting object T ′ the quiver
QT ′ is the quiver of the endomorphism algebra of T ′. A cluster tilting sequence
is a sequence ( T ′
1, . . . , T′
n) of pairwise non isomorphic indecomposables of CQ,W
whose direct sum is a cluster tilting object T ′ whose associated quiver QT ′ does
not have loops or 2-cycles. There is a canonical mutation operation on all cluster
tilting objects, cf. [32]. It yields a partially deﬁned mutation operation on the
On cluster theory and quantum dilogarithm identities 23
cluster-tilting sequences. The groupoid of cluster-tilting sequences Clt = CltQ has
as objects the cluster-tilting sequences of CQ,W which are reachable from the image
T = (T1, . . . , Tn) of the sequence of the dg modules eiΓ, i∈ Q0. Its morphisms are
deﬁned as formal compositions of mutations and permutations as f or the groupoid
of cluster collections. The following theorem proved in [43] yields a link b etween
the groupoids Clt and Ccl.
Theorem 5.6 (Keller-Nicol´ as [43]).There is a canonical bijection from the set of
Braid(Q)-orbits of cluster collections in Df dΓ to the set of cluster tilting sequences
in CQ,W . It is compatible with mutations and permutations and prese rves the
quivers.
The bijection is based on the exact sequence of triangulated categ ories
0 /d47/d47Df dΓ /d47/d47 per(Γ) /d47/d47CQ,W /d47/d47 0
Namely, we deﬁne a silting sequence to be a sequence ( P ′
1, . . . , P′
n) of objects in
per(Γ) such that
a) Hom(P ′
i , Σ pP ′
j ) vanishes for all p > 0,
b) the P ′
i generate per(Γ) as a triangulated category and
c) the quiver of the subcategory whose objects are the P ′
i does not have loops
nor 2-cycles.
For such a sequence, the subcategory A′ ofDf dΓ formed by the objects X such
that Hom(P ′
i , Σ pX) = 0 for all i and all p⁄= 0 is the heart A′ of a non degenerate
bounded t-structure whose simples form a cluster collection. The m ap from silting
sequences to cluster collections thus deﬁned is a bijection. We obta in the bijection
of the theorem by composing its inverse with the map taking a silting se quence to
its image in the cluster category, which one shows to be a cluster tiltin g sequence
using Theorem 2.1 of [1].
Thanks to the theorem, we can deﬁne a functor
FG : Cltop→ Sf
by sending a cluster-tilting sequence T ′ to the image under FG : Cclop→ Sf of the
corresponding cluster collection S′.
5.7. Action of autoequivalences of the cluster category . In analogy with
section 5.3, if ( Q, W ) is Jacobi-ﬁnite, one obtains a homomorphism, still denoted
by ζ, from the group of reachable autoequivalences of the cluster cat egoryCQ,W
to the automorphism group of the induced functor
FG : CltQ→ Sf .
Again, if the suspension functor Σ −1 of the cluster category is reachable, we ﬁnd
that ζ(Σ −1) equals DTQ,W . In particular, if Σ is of ﬁnite order N as an autoequiv-
alence of the cluster category, then the automorphism DTQ,W of Frac(AQ) is of
24 Bernhard Keller
ﬁnite order dividing N . Applications of these ideas include the (quantum version of
the) periodicity theorem for the Y -systems (and T -systems) associated with pairs
of simply laced Dynkin diagrams [38] [42] [39]. Indeed, let ⃗∆ and ⃗∆ ′ be alternating
orientations of simply laced Dynkin diagrams, Q the triangle product ⃗∆ ⊠ ⃗∆ ′ and
W the canonical potential on Q deﬁned in Proposition 5.12 of [39]. Then the clus-
ter categoryCQ,W is equivalent to the cluster category CA⊗kA′ associated [1] with
the tensor product of the path algebras A = k ⃗∆ and A′ = ⃗∆ ′, by Proposition 5.12
of [loc. cit.]. Let µ⊠ be the sequence of mutations of Q deﬁned in (3.6.1) of [loc.
cit.]. Then by section 7.4 of [loc. cit.], the Zamolodchikov autoequivalenc e
Za = τ −1⊗ 1 :CA⊗kA′→C A⊗kA′ (5.6)
is reachable and its image under ζ is µ⊠. Moreover, if h and h′ are the Coxeter
numbers of ∆ and ∆ ′, then we have
Zah = τ −h⊗ 1 = Σ 2⊗ 1 = Σ 2. (5.7)
Since we also have ( cf. the proof of Theorem 8.4 in [loc. cit.])
Za = 1⊗ τ , (5.8)
we ﬁnd that
Zah′
= 1⊗ τ h′
= 1⊗ Σ −2 = Σ −2. (5.9)
Notice that this implies in particular that Σ −2 is reachable and yields a sequence of
mutations whose composition is the square of the non commutative D T-invariant
DTQ,W . Equation (5.9) conﬁrms equation (8.19) of [12]. In fact, it is not har d to
show that Σ −1 is also reachable. By combining equations (5.7) and (5.9) we obtain
Zah+h′
= 1 and thus µh+h′
⊠ = 1. By applying the functor FG to this last equation,
we obtain a statement equivalent to the quantum version of the per iodicity for the
Y -system associated with (∆ , ∆ ′). Notice that in the course of this reasoning, we
have also found that
Σ −2 = Zah′
= Za−h .
This implies that the non commutative DT-invariant DTQ,W is of order dividing
2 h + h′
gcd(h, h′) ,
a fact already present in section 8.3.2 of [12].
5.8. Nearby cluster collections. Let S′ be a cluster collection and A′ the
associated heart. We deﬁne A′ to be a nearby heart and S′ to be a nearby cluster
collection if there is a torsion pair ( U,V) inA (cf. section 1.3) such that A′ is the
full subcategory formed by the objects X ofDf dΓ such that the object H 0(X) lies
inV, the object H 1(X) inU and H p(X) vanishes for all p⁄= 0, 1.
Theorem 5.9 (Nagao [52]). a) LetA be the initial heart andA′ a nearby heart.
Then each simple S′
k ofA′ either lies in A or in Σ −1A.
On cluster theory and quantum dilogarithm identities 25
b) Each nearby cluster collection S′ is determined by the classes [S′
i] of its objects
in K0(Df dΓ) .
Part a) of the theorem is equivalent to the ‘sign-coherence’ of the classes [P ′
i ]∈
K0(per Γ), where the P ′
i form the silting sequence associated with S′. The ‘sign-
coherence’ is also proved in [55] and, in another language, in [14]. Par t b) is an
easy consequence.
The following theorem goes back to the insight of Nagao [52]. In this fo rm,
it follows [40] from the proof of Theorem 2.18 in [55] and the generaliz ation of
theorem 5.6 to quivers with potential which are not necessarily Jaco bi-ﬁnite, cf.
[43].
Theorem 5.10. a) Each cluster collection S′ belongs to the Braid(Q)-orbit of
a unique nearby cluster collection ρ(S′).
b) If S′ and S′′ are cluster collections related by a mutation, then ρ(S′) and
ρ(S′′) are related by a mutation. More precisely, if S′′ = µ±
k (S′) for some
sign± and some 1≤ k≤ n, then ρ(S′′) = µε
k(ρ(S′)), where ε = +1 if the
object S′
k of S′ lies in A and ε =−1 if S′
k lies in Σ −1A.
Clearly, a cluster collection is reachable iﬀ each cluster collection in its Braid(Q)-
orbit is reachable. Thus, the reachable nearby cluster collections f orm a system of
representatives for the Braid(Q)-orbits in Ccl. Let Ncc denote the full subgroupoid
of Ccl formed by the reachable nearby cluster collections. Then the proj ection
restricts to a functor
Ncc /d47/d47 /d47/d47 Ccl / Braid(Q)
which is full and yields a bijection between the sets of objects. The m ap S′↦→ρ(S′)
yields a (non functorial!) section. We have the following diagram of gro upoids and
functors
Ncc
/d41/d41 /d41/d41/d82/d82/d82/d82/d82/d82/d82/d82/d82/d82/d82/d82/d82/d82/d82 /d47/d47 Ccl
/d15/d15 /d38/d38/d78/d78/d78/d78/d78/d78/d78/d78/d78/d78/d78/d78
Ccl / Braid(Q) /d47/d47 Sfop .
The resulting functor Nccop→ Sf can be reﬁned so as to yield identities between
products of series in ˆAQ (rather than just in the automorphism group of Frac(AQ)):
LetU ⊂A be a torsion subcategory associated with a reachable nearby clust er
heartA′ (so that an object X ofDf dΓ belongs to A′ iﬀ the object H 1(X) belongs
toU, the object H 0(X) belongs to U ⊥ and H p(X) vanishes for all p⁄= 0). Let
α : S→ S′ be a morphism of Ncc, where S is the initial cluster collection and S′
a cluster collection whose associated heart is A′. After permuting the elements of
S′ we may assume that no permutations occur in α so that α is a composition of
mutations of nearby cluster collections
S = S(0)
µ k1 /d47/d47 S(1)
µ k2 /d47/d47···
µ kN /d47/d47 S(N ).
26 Bernhard Keller
For 1≤ i≤ N , let βi be the class ki-th object of S(i) in K0(Df dΓ). By theorem 5.9,
either βi belongs to the positive cone determined by A or to its opposite. We put
εi = +1 in the ﬁrst case and εi =−1 in the second. Then εiβi is a positive integer
linear combination of the classes [ Sj]. We write E(εiβi) for E(yv), where v∈ Nn
is the vector of the coeﬃcients of the decomposition of εiβi in the basis given by
the [ Sj]. Deﬁne the invertible element EU ,α of AQ by
EU ,α = E(ε1β1)ε1 E(ε2β2)ε2··· E(εN βN )εN .
Theorem 5.11 ([40]). The element EU ,α does not depend on the choice of α.
The proof of the theorem is independent of conjecture 3.2. It is ba sed on the
work of Nagao [52], Plamondon [55] [54], Derksen-Weyman-Zelevinsky [13] [14],
Berenstein-Zelevinsky [7], . . . . We put EU = EU ,α for any α. Notice that if the
cluster heart Σ −1A is reachable, the corresponding torsion subcategory is U =A.
Theorem 5.12 ([40]). Suppose that the ground ﬁeld equals C and that conjec-
ture 3.2 holds for (Q, W ) so that the reﬁned DT-invariant EQ,W of (3.1) is well-
deﬁned. If the cluster heart Σ −1A is reachable, then EA equals EQ,W .
5.13. On the proof of the main theorem. To prove theorem 5.2, by lemma 4.9,
it suﬃces to show that if α : S→ S′ is a morphism of Ccl to a reachable nearby
cluster collection, then FG(α) only depends on S′. The proof [40] of this fact uses
1) the technique of the ‘double torus’ ( cf. e.g. [17]) to reduce the statement to
a statement about seeds in quantum cluster algebras;
2) Berenstein-Zelevinsky’s theorem which states that the exchan ge graph of the
quantum cluster algebra of a quiver is canonically isomorphic to the ex change
graph of its cluster algebra (Theorem 6.18 of [7]);
3) the expression of the (classical) cluster variables in terms of quiv er Grass-
mannians ﬁrst obtained in this generality by Derksen-Weyman-Zelev insky
[14], cf. also [52] [55].
Among these three ingredients, the third one is perhaps the deepe st. Let us
make it explicit: Let S′ be a reachable nearby cluster collection. After permuting
its objects, we may assume that there is a sequence of mutations t ransforming
the initial cluster collection S to the given cluster collection S′. This sequence
determines a vertex t in the n-regular tree and thus a cluster ( Xi(t), 1≤ i≤ n)
in the cluster algebra associated with Q, cf. [22]. Following [52] and [54], we can
express the cluster variables Xj(t) in terms of the cluster collection S′ as follows:
Let ( T ′
1, . . . , T′
n) be the silting sequence associated with S′ and ( T1, . . . , Tn) the
initial silting sequence. Deﬁne the integers gij, 1≤ i, j≤ n, by the equality
[T ′
j] =
n∑
i=1
gij[Ti]
On cluster theory and quantum dilogarithm identities 27
in K0(per Γ). Then we have
Xj(t) =
n∏
i=1
xgij
i
∑
e
χ(Gre(H 1(T ′
j)))
n∏
i=1
x⟨Si,e ⟩
i ,
where Gre is the Grassmannian of submodules of dimension vector e and χ the Euler
characteristic (for singular cohomology with rational coeﬃcients o f the underlying
topological space).
5.14. The tropical groupoid. We will exhibit a groupoid deﬁned in purely
combinatorial terms which, if the potential W is generic, is isomorphic to the
groupoid of nearby cluster collections (and thus admits a full surje ctive functor to
the groupoid of reachable cluster collections modulo the braid group action and
to the groupoid of tilting sequences in the cluster category). Let ~Q be the quiver
obtained from Q by adding a new vertex i′ and a new arrow i→ i′ for each vertex
i of Q. The new vertices i′ are called frozen because we never mutate at them.
The tropical groupoid Trp = TrpQ has as objects all the quivers obtained from ~Q by
mutating at the non frozen vertices 1 , . . . , n. Its morphisms are formal compositions
of mutations at the non frozen vertices and permutations of thes e vertices as in
the deﬁnition of the groupoid of cluster tilting sequences in section 5 .7.
We construct a morphism of groupoids Ncc→ Trp as follows: For a reachable
nearby cluster collection S′, deﬁne the quiver q(S′) to have the same vertices as ~Q,
such that the full subquiver on 1 , . . . , n is the Ext-quiver of S′, there are no arrows
between frozen vertices, and for each old vertex i, the number of arrows from i to
a frozen vertex j′ is the integer bij deﬁned by the equality
[S′
i] =
n∑
j=1
bij[Sj]
in K0(Df dΓ). Here, if bij is negative, we draw −bij arrows from j′ to i. From
theorem 5.9, we deduce the following corollary.
Corollary 5.15. a) The quiver q(S′) uniquely determines S′.
b) The map S′↦→q(S′) underlies a unique isomorphism of groupoids Ncc
∼
→ Trp.
Now we can give a purely combinatorial version of theorem 5.11: Let k =
(k1, . . . , kN ) be a sequence of vertices of Q (no frozen vertices are allowed to occur).
Let µk( ~Q) be the quiver
µkN µkN −1 . . . µk1 ( ~Q) ,
and, more generally, for each 1 ≤ s≤ N , let ~Q(k, s) be the quiver
µks−1 µks−2 . . . µk1 ( ~Q).
Let B ~Q(k,s ) be the antisymmetric matrix associated with this quiver and let βs be
the vector
βs =
n∑
j=1
b
~Q(k,s )
ks,j ′ ej
28 Bernhard Keller
in Zn. We know from theorem 5.9 that either all components of βs are non negative
or all are non positive. We put εs = +1 in the ﬁrst case and εs =−1 in the second.
Now we deﬁne
E(k) = E(ε1β1)ε1 E(ε2β2)ε2··· E(εN βN )εN .
Let k′ be another sequence of vertices of Q.
Theorem 5.16. If there is an isomorphism of quivers
µk( ~Q)
∼
→ µk′( ~Q)
which is the identity on the frozen vertices j′, 1≤ j≤ n, then we have
E(k) = E(k′)
in ˆAQ.
For example, if we apply the theorem to Q : 1→ 2 and the sequences k = (1, 2)
and k′ = (2, 1, 2), cf. ﬁgure 5, then all the βs are positive and we ﬁnd the pentagon
identity (1.3). If we use k = (1, 2, 1) and k′ = (2, 1) instead, then for k, the vector
β3 is negative and we ﬁnd the identity
E(y1)E(y2)E(y1)−1 = E(y2)E(q−1/ 2y1y2) ,
which is of course equivalent to (1.3).
Let ~Q′ be a quiver of the tropical groupoid TrpQ. Deﬁne a non frozen vertex i
of ~Q′ to be green if there are no arrows from frozen vertices to i and red otherwise.
Deﬁne a sequence k of green vertices of ~Q′ to be maximal if all non frozen vertices
of µk( ~Q′) are red. In many cases, the following proposition allows one to cons truct
the reﬁned DT-invariant combinatorially ( cf. also section 5.2, page 49 of [24]).
Proposition 5.17. Suppose the ~Q admits a maximal green sequence k. Then the
cluster heart Σ −1A is reachable and, if the reﬁned DT-invariant EQ,W is well-
deﬁned, it equals E(k).
In ﬁgure 5, the two maximal green sequences for the quiver ⃗A2 are given (green
vertices are encircled). Examples of classes of quivers Q to which the proposition
applies include those enumerated in section 4.5. The quiver mutation a pplet [41]
makes it easy to search for maximal green sequences. They exist f or acyclic quivers,
for square products of acyclic quivers and also for the quivers ass ociated in [5] with
each pair consisting of an ayclic quiver and a reduced expression of a n element in
the Coxeter group associated with its underlying graph. For this ca se, a maximal
green sequence is constructed in section 12 of [27].
References
[1] Claire Amiot, Cluster categories for algebras of global dimension 2 and quivers with
potential, Annales de l’institut Fourier 59 (2009), no. 6, 2525–2590.
On cluster theory and quantum dilogarithm identities 29
/d39/d38/d37/d36 /d32/d33/d34/d351 /d47/d47
/d15/d15
/d39/d38/d37/d36 /d32/d33/d34/d352
/d15/d15
/d39/d38/d37/d36 /d32/d33/d34/d351
/d15/d15 /d31/d31/d64/d64/d64/d64/d64/d64/d64/d64 2/d111/d111
1′ 2′ 1′ 2′
/d79/d79
1 /d39/d38/d37/d36 /d32/d33/d34/d352/d111/d111
/d15/d15
1 /d47/d47/d39/d38/d37/d36 /d32/d33/d34/d352
/d127/d127/d126/d126/d126/d126/d126/d126/d126/d126
1′
/d79/d79
2′ 1′
/d79/d79
2′
/d95/d95/d64/d64/d64/d64/d64/d64/d64/d64
1 /d47/d47 2 1 2 /d111/d111
1′
/d79/d79
2′
/d79/d79
1′
/d63/d63/d126/d126/d126/d126/d126/d126/d126/d126
2′
/d95/d95/d64/d64/d64/d64/d64/d64/d64/d64
µ 2 /d47/d47
µ 1
/d127/d127/d126/d126/d126/d126 µ 1
/d31/d31/d64/d64/d64/d64
µ 2 /d31/d31/d64/d64/d64/d64
µ 2/d127/d127/d126/d126/d126/d126
isom
µ 12
/d15/d15
µ 212
/d26/d26/d54/d54/d54/d54/d54/d54/d54/d54/d54/d54/d54/d54/d54/d54/d54/d54/d54/d54/d54/d54/d54/d54
Figure 5. The two maximal green sequences for A2
[2] Claire Amiot, Idun Reiten, and Gordana Todorov, The ubiquity of generalized cluster
categories, Advances in Mathematics 226 (2011), no. 4, 3813 – 3849.
[3] Ibrahim Assem, Daniel Simson, and Andrzej Skowro´ nski, Elements of the represen-
tation theory of associative algebras. Vol. 1 , London Mathematical Society Student
Texts, vol. 65, Cambridge University Press, Cambridge, 200 6, Techniques of repre-
sentation theory.
[4] M. Auslander, I. Reiten, and S. Smalø, Representation theory of Artin algebras ,
Cambridge Studies in Advanced Mathematics, vol. 36, Cambri dge University Press,
1995 (English).
[5] Aslak Bakke Buan, Osamu Iyama, Idun Reiten, and Jeanne Sc ott, Cluster structures
for 2-Calabi-Yau categories and unipotent groups , Compos. Math. 145 (2009), no. 4,
1035–1079.
[6] Arkady Berenstein, Sergey Fomin, and Andrei Zelevinsky , Cluster algebras. III. Up-
per bounds and double Bruhat cells , Duke Math. J. 126 (2005), no. 1, 1–52.
[7] Arkady Berenstein and Andrei Zelevinsky, Quantum cluster algebras , Adv. Math.
195 (2005), no. 2, 405–455.
[8] Tom Bridgeland, An introduction to motivic Hall algebras , arXiv:1002.4372
[math.AG].
[9] , Stability conditions and Hall algebras , Talk at the meeting ‘Recent develop-
ments in Hall algebras’, Luminy, November 2006.
[10] , t-structures on some local Calabi-Yau varieties , J. Algebra 289 (2005), no. 2,
453–483.
30 Bernhard Keller
[11] Tom Bridgeland and David Stern, Helices on del Pezzo surfaces and tilting Calabi-
Yau algebras , Adv. Math. 224 (2010), no. 4, 1672–1716.
[12] Sergio Cecotti, Andrew Neitzke, and Cumrun Vafa, R-twisting and 4d/2d-
Correspondences, arXiv:10063435 [physics.hep-th].
[13] Harm Derksen, Jerzy Weyman, and Andrei Zelevinsky, Quivers with potentials and
their representations I: Mutations , Selecta Mathematica 14 (2008), 59–119.
[14] , Quivers with potentials and their representations II: Appl ications to cluster
algebras, J. Amer. Math. Soc. 23 (2010), 749–790.
[15] L. Faddeev and A. Yu. Volkov, Abelian current algebra and the Virasoro algebra on
the lattice , Phys. Lett. B 315 (1993), no. 3-4, 311–318.
[16] L. D. Faddeev and R. M. Kashaev, Quantum dilogarithm , Modern Phys. Lett. A 9
(1994), no. 5, 427–434.
[17] V. V. Fock and A. B. Goncharov, The quantum dilogarithm and representations of
quantum cluster varieties , Invent. Math. 175 (2009), no. 2, 223–286.
[18] Vladimir V. Fock and Alexander B. Goncharov, Cluster ensembles, quantization and
the dilogarithm , Annales scientiﬁques de l’ENS 42 (2009), no. 6, 865–930.
[19] Sergey Fomin and Andrei Zelevinsky, Cluster algebras. I. Foundations , J. Amer.
Math. Soc. 15 (2002), no. 2, 497–529 (electronic).
[20] , Cluster algebras. II. Finite type classiﬁcation , Invent. Math. 154 (2003),
no. 1, 63–121.
[21] , Y -systems and generalized associahedra , Ann. of Math. (2) 158 (2003),
no. 3, 977–1018.
[22] , Cluster algebras IV: Coeﬃcients , Compositio Mathematica 143 (2007), 112–
164.
[23] P. Gabriel and A.V. Roiter, Representations of ﬁnite-dimensional algebras , Ency-
clopaedia Math. Sci., vol. 73, Springer–Verlag, 1992.
[24] Davide Gaiotto, Gregory W. Moore, and Andrew Neitzke, Framed BPS States ,
arXiv:1006.0146 [physics.hep-th].
[25] , Wall-crossing, Hitchin systems, and the WKB approximation ,
arXiv:0907.3987 [physics.hep-th].
[26] , Four-dimensional wall-crossing via three-dimensional ﬁe ld theory , Comm.
Math. Phys. 299 (2010), no. 1, 163–224.
[27] Christof Geiß, Bernard Leclerc, and Jan Schr¨ oer, Kac-Moody groups and cluster
algebras, arXiv:1001.3545v1 [math.RT].
[28] , Preprojective algebras and cluster algebras , Trends in representation theory
of algebras and related topics, EMS Ser. Congr. Rep., Eur. Ma th. Soc., Z¨ urich, 2008,
pp. 253–283.
[29] Victor Ginzburg, Calabi-Yau algebras, arXiv:math/0612139v3 [math.AG].
[30] Dieter Happel, Idun Reiten, and Sverre O. Smalø, Tilting in abelian categories and
quasitilted algebras, Mem. Amer. Math. Soc. 120 (1996), no. 575, viii+ 88.
[31] Colin Ingalls and Hugh Thomas, Noncrossing partitions and representations of quiv-
ers, Compos. Math. 145 (2009), no. 6, 1533–1562.
On cluster theory and quantum dilogarithm identities 31
[32] Osamu Iyama and Yuji Yoshino, Mutations in triangulated categories and rigid
Cohen-Macaulay modules, Inv. Math. 172 (2008), 117–168.
[33] Dominic Joyce, Conﬁgurations in abelian categories. I. Basic properties a nd moduli
stacks, Adv. Math. 203 (2006), no. 1, 194–255.
[34] , Conﬁgurations in abelian categories. II. Ringel-Hall alge bras, Adv. Math.
210 (2007), no. 2, 635–706.
[35] , Motivic invariants of Artin stacks and ‘stack functions’ , Q. J. Math. 58
(2007), no. 3, 345–392.
[36] , Conﬁgurations in abelian categories. IV. Invariants and ch anging stability
conditions, Adv. Math. 217 (2008), no. 1, 125–204.
[37] Dominic Joyce and Yinan Song, A theory of generalized Donaldson-Thomas invari-
ants, arXiv:0810.5645 [math.AG].
[38] Bernhard Keller, Cluster algebras, quiver representations and triangulate d categories,
arXive:0807.1960 [math.RT].
[39] , The periodicity conjecture for pairs of Dynkin diagrams , arXiv:1001.1531.
[40] , Quantum dilogarithm identities from quiver mutations , in preparation.
[41] , Quiver mutation in Java , Java applet available at the author’s home page.
[42] , Cluster algebras, quiver representations and triangulate d categories, Trian-
gulated categories (Thorsten Holm, Peter Jørgensen, and Ra pha¨ el Rouquier, eds.),
London Mathematical Society Lecture Note Series, vol. 375, Cambridge University
Press, 2010, pp. 76–160.
[43] Bernhard Keller and Pedro Nicol´ as, Cluster hearts and cluster tilting objects , in
preparation.
[44] , Simple dg modules for positive dg algebras , arXiv:1009.5904 [math.RT].
[45] Bernhard Keller and Dong Yang, Derived equivalences from mutations of quivers
with potential , Advances in Mathematics 26 (2011), 2118–2168.
[46] Bernhard Keller, Dong Yang, and Guodong Zhou, The Hall algebra of a spherical
object, J. Lond. Math. Soc. (2) 80 (2009), no. 3, 771–784.
[47] A. D. King, Moduli of representations of ﬁnite-dimensional algebras , Quart. J. Math.
Oxford Ser. (2) 45 (1994), no. 180, 515–530.
[48] Maxim Kontsevich, Master class on wall-crossing , lectures at the Centre for quan-
tum geometry of moduli spaces, Aarhus University, August 20 10, available at
qgm.au.dk/calendar/video-recordings.
[49] , Private communication, February 2, 2011.
[50] Maxim Kontsevich and Yan Soibelman, Cohomological Hall algebra, exponential
Hodge structures and motivic Donaldson-Thomas invariants , arXiv:1006.2706.
[51] , Stability structures, Donaldson-Thomas invariants and cl uster transforma-
tions, arXiv:0811.2435.
[52] Kentaro Nagao, Donaldson-Thomas theory and cluster algebras , arXive:1002.4884
[math.AG].
[53] Tomoki Nakanishi, Periodicities in cluster algebras and dilogarithm identit ies, to
appear in the Proceedings of the ICRA XIV, Tokyo 2010.
32 Bernhard Keller
[54] Pierre-Guy Plamondon, Cluster algebras via cluster categories with inﬁnite-
dimensional morphism spaces , arXiv:1004.0830 [math.RT], to appear in Advances.
[55] , Cluster characters for cluster categories with inﬁnite-di mensional morphism
spaces, arXiv:1002.4956 [math.RT], to appear in Compositio.
[56] Markus Reineke, The Harder-Narasimhan system in quantum groups and cohomol ogy
of quiver moduli , Invent. Math. 152 (2003), no. 2, 349–368.
[57] , Poisson automorphisms and quiver moduli , J. Inst. Math. Jussieu 9 (2010),
no. 3, 653–667.
[58] Jeremy Rickard and Rapha¨ el Rouquier, Stable categories and reconstruction ,
arXiv:1008.1976v1 [math.RT].
[59] C.M. Ringel, Tame algebras and integral quadratic forms , Lecture Notes in Mathe-
matics, vol. 1099, Springer Verlag, 1984.
[60] Olivier Schiﬀmann, Lectures on Hall algebras , math.RT/0611617.
[61] Marcel Paul Sch¨ utzenberger, Une interpr´ etation de certaines solutions de l’´ equation
fonctionnelle: F (x + y) = F (x)F (y), C. R. Acad. Sci. Paris 236 (1953), 352–353.
[62] Paul Seidel and Richard Thomas, Braid group actions on derived categories of co-
herent sheaves, Duke Math. J. 108 (2001), no. 1, 37–108.
[63] Bal´ azs Szendr˝ oi,Non-commutative Donaldson-Thomas invariants and the coni fold,
Geom. Topol. 12 (2008), no. 2, 1171–1202.
[64] Don Zagier, The dilogarithm function , Frontiers in number theory, physics, and ge-
ometry. II, Springer, Berlin, 2007, pp. 3–65.
[65] Al. B. Zamolodchikov, On the thermodynamic Bethe ansatz equations for reﬂection-
less ADE scattering theories, Phys. Lett. B 253 (1991), no. 3-4, 391–394.
Bernhard Keller, Universit´ e Denis Diderot – Paris 7, Insti tut universitaire de France,
U.F.R. de math´ ematiques, Institut de math´ ematiques de Ju ssieu, U.M.R. 7586 du
CNRS, Case 7012, Bˆ atiment Chevaleret, 75205 Paris, France
E-mail: keller@math.jussieu.fr
