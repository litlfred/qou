---
doc_id: arxiv-math-9804015v2
doc_title: "arXiv:math/9804015v2 [math.QA] 28 Oct 1998"
section_id: sec-002-2-algebras-of-symmetries
section_title: "Algebras of symmetries"
section_number: 2
pages: 12-16
source_pdf: 9804015v2.pdf
source_sha256: 005691aece0a9e69
toc_source: inferred
---
We use the following notation for tensor products and related lattic es (we re-
call that in this paper the word lattice will always mean system of inclusions ;
see the introduction).
Notations. Let N∗2 =< α,β >be the free monoid consisting of words in
α,β , plus the empty word denoted by e. We deﬁne an involution ˆ on N∗2
by ˆα =β, ˆβ =α and antimultiplicativity.
If ( C, ⊗, 1, ˆ) is an involutive monoid, and if A ∈ C , x ∈ N∗2 we denote
byA⊗x the image of x by the unique morphism N∗2 → C sending α ↦→A.
12
If 0 ≤i ≤j are integers we deﬁne [i,j ] ∈ N∗2 to be (αβ)
j−i
2 ifi,j are even,
(βα)
j−i
2 ifi,j are odd, (αβ)
j−i−1
2 α ifi is even and j is odd, and β(αβ)
j−i−1
2 if
i is odd and j is even.
Examples: [2 , 6] = αβαβ , [1, 4] = βαβ , [3, 3] = e, so that A[2, 6] = A ⊗
ˆA ⊗A ⊗ ˆA, B[1, 4] = ˆB ⊗B ⊗ ˆB and C [3, 3] = 1 if A,B,C are elements of an
involutive monoid ( C, ⊗, 1, ˆ).
We will use these notations when ( C, ⊗, 1) is the monoidal category of uni-
tary corepresentations of a Woronowicz algebra, with ˆ = the canonical dual,
or when ( C, ⊗, 1) is the monoidal category of complex vector spaces, with ˆ =
complex conjugation. Thus the lattices L(π) and L(H) in the Introduction
are equal to End(π⊗[i,j ])0≤i≤j<∞ and End(H ⊗[i,j ])0≤i≤j<∞ respectively.
Recall that a standard λ-lattice of commuting squares (or Popa system )
is a system ( Aij)0≤i≤j<∞ of ﬁnite dimensional C∗-algebras with Aii = C,
Aij ⊂ Akl for k ≤ i,j ≤ l, and with a given faithful trace τ on ∪i,jAij
satisfying the following properties (see section 1 of [20]):
The commuting square condition. EAijEAkl =EAklEAij =EArs wherer =
max{i,k },s =min{j,l } andEB is the τ -preserving conditional expectation
ontoB.
Jones conditions. There exists a representation of the λ-sequence of Jones
projections {ei}i≥2 in ∪i,jAij such that ej ∈Ai−2,k , ∀ 2 ≤i ≤j ≤k and
ej+1xej+1 =EAi,j−1(x)ej+1, ∀i ≤j − 1 and x ∈Aij.
ei+1xei+1 =EAi+1,j(x)ei+1, ∀i + 1 ≤j and x ∈Aij.
Markov conditions.
λ−1EAi,j+1(xej+2)ej+2 =xej+2, ∀j ≥i and x ∈Ai,j +2.
λ−1EAi+1,j(xei+2)ei+2 =xei+2, ∀j ≥i + 2 and x ∈Ai,j .
Commutation relations. [Aij,A kl] = 0, ∀i ≤j ≤k ≤l.
More precisely, by Popa system we mean the triple consisting of the
lattice, the trace, and the sequence of Jones projections, which satisﬁes
the above four axioms. Two Popa systems (( Aij)0≤i≤j<∞,τ, (ek)k≥2) and
((Bij)0≤i≤j<∞,ϕ, (fk)k≥2) are said to be equal if there exists a system of
trace-preserving, Jones projections-preserving and inclusion- preserving C∗-
isomorphisms Aij →Bij.
Theorem 2.1 Ifv is a ﬁnite dimensional unitary corepresentation of a Wo-
ronowicz algebra then the lattice End(v⊗[i,j ])0≤i≤j<∞ (together with the canon-
13
ical traces from the deﬁnition 1.1 and with the Jones project ions given by
e2k :=d(v)−1ivpˆv ∈End(v ⊗ ˆv), e 2k+1 :=d(v)−1iˆvpv ∈End(ˆv ⊗v).
for any k ≥ 1) is a Popa λ-system, with λ =d(v)−2.
Proof. We have to verify the above four axioms. The Commutation
relations are clear. Note that all the inclusions between the algebra s in the
lattice are of the form
End(a)֒→End(r ⊗a ⊗w), x ↦→idr ⊗x ⊗idw
Let us deﬁne a linear map Er,a,w :End(r ⊗a ⊗w) →End(a) by
x ↦→d(r)−1d(w)−1(pr ⊗ida ⊗p ˆw)(idˆr ⊗x ⊗id ˆw)(iˆr ⊗ida ⊗iw)
By using (d4) we get
Er,a,w Er′,r ⊗a⊗w,w ′ =Er′⊗r,a,w ⊗w′ ∀r′,r,a,w,w ′ (⋆)
We verify now that Er,a,w is the conditional expectation, i.e. that
Er,a,w (idr ⊗x ⊗idw) = x
Er,a,w [(idr ⊗x ⊗idw)y(idr ⊗z ⊗idw)] = xEr,a,w (y)z
τr⊗a⊗w =τaEr,a,w
∀x,z ∈ End(a) and y ∈ End(r ⊗a ⊗w). Indeed, the ﬁrst formula follows
from (d3), the second one is clear by deﬁnition of Er,a,w , and the third one
follows from τv = E1, 1,v = Ev, 1, 1 for any v and from ( ⋆). The commuting
square axiom follows now from ( ⋆).
By (d3), the es’s are selfadjoint projections. Using (d2) it’s easy to see
that {e2,e 3,... } is a representation of the λ-sequence of Jones projections,
with λ := d(v)−2. We will prove the other two axioms for the horizontal
inclusions (same proof for the vertical ones). Note that every pa ir of consec-
utive horizontal inclusions is of the form
End(a)֒→End(a ⊗w)֒→End(a ⊗w ⊗ ˆw)
14
with w = v or ˆv, and the Jones projection in End(a ⊗ w ⊗ ˆw) is e :=
d(w)−1ida ⊗iwp ˆw. The Jones condition, namely
e(x ⊗id ˆw)e = (E1,a,w (x) ⊗idw⊗ ˆw)e, ∀x ∈End(a ⊗w)
is trivial from the deﬁnitions of e and E1,a,w . The Markov condition follows
by applying (d2,d3) several times - if x ∈End(a ⊗w ⊗ ˆw) then
d(w)2(E1,a ⊗w, ˆw(xe) ⊗id ˆw)e =
[(ida⊗w ⊗pw)(x ⊗idw)(ida ⊗iw ⊗idw) ⊗id ˆw]e =
d(w)−1(ida⊗w ⊗pw ⊗id ˆw)(x ⊗idw⊗ ˆw)(ida ⊗iw ⊗iwp ˆw) =
d(w)−1(ida⊗w ⊗ [(pw ⊗id ˆw)(id ˆw ⊗iwp ˆw)])([x(ida ⊗iw)] ⊗idw⊗ ˆw) =
d(w)−1(ida⊗w⊗ ˆw ⊗p ˆw)([x(ida ⊗iw)] ⊗idw⊗ ˆw) =
d(w)−1(x ⊗idw⊗ ˆw)(ida ⊗iw ⊗p ˆw) = xe. ✷
The Popa systems are exactly the lattices of C∗-algebras (with traces)
which can arise as lattices of higher relative commutants of extrema l inclu-
sions of ﬁnite index II 1 factors [20]. There are at least two kind of examples
when the Popa system End(v⊗[i,j ])0≤i≤j<∞ is the one corresponding to some
“nice” subfactor associated to ( A,v ):
Example 2.1 (cf. [28]) LetG →Aut(P ) be a minimal action of a compact
group G on a II 1 factor P . If π :G → L (H) is a ﬁnite dimensional unitary
representation of G then the lattice of higher relative commutants of the
inclusion of ﬁxed point algebras
P G ⊂ (P ⊗ L(H))G
isEnd(v⊗[i,j ])0≤i≤j<∞, where v is the corepresentation corresponding to π of
the Woronowicz algebra A =C(G).
Example 2.2 (cf. [17]) Let Γ ⊂ Aut(P ) be an outer (discrete) group of
automorphisms of a II 1 factor P . If Γ is generated by g1,...,g n then the
lattice of higher relative commutants of the inclusion
P ⊂Mn(P )
given by x ↦→diag(g1(x),...,g n(x)) is End(v⊗[i,j ])0≤i≤j<∞, where v is the
corepresentationdiag(ug1,...,u gn) of the Woronowicz algebra A = C∗(Γ).
It is possible to extend the above results to coactions/actions of m ore
general Woronowicz algebras (see for instance [21]), and in fact th is quantum
15
group formalism shows that the above two constructions are of th e same
nature (i.e. one can pass from each of them to the other one by con sidering
dual coactions/actions; I owe this observation from E. Blanchard ). In the
general case Popa’s universal construction is available:
Example 2.3 Let µ ∈ (0, 1) and consider the fundamental representation
v of Sµ U(2). As d(v) = µ2 +µ−2 and End(v) ≃ C (see example 1.2), any
inclusion having End(v⊗[i,j ])0≤i≤j<∞ as lattice of higher relative commutants
has to be irreducible and of index λ−1 = (µ2 +µ−2)2 > 4.
The algebras End(v⊗[i,j ]) being generated by the Jones projections (cf.
the representation theory of Sµ U(2), see [34]), End(v⊗[i,j ])0≤i≤j<∞ is the
lattice of higher relative commutants of the subfactors construc ted in [18].
