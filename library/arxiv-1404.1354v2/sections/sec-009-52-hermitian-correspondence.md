---
doc_id: arxiv-1404.1354v2
doc_title: "Principal minors and rhombus tilings"
section_id: sec-009-52-hermitian-correspondence
section_title: "Hermitian correspondence"
section_number: 5.2
pages: 15-17
source_pdf: arxiv-1404.1354v2.pdf
source_sha256: 09a117f125bf8364
toc_source: outline
doc_brief: "Principal minors and rhombus tilings — The algebraic relations between the principal minors of a generic n× n matrix are somewhat mysterious, see e.g. [LS09]."
---
We begin with a proof of Theorem 5.2. By Lemma 5.3 ( ii) and ( iii) are equivalent. It
remains to prove that (iii)⇒ (i)⇒ (ii).
(i)⇒ (ii): Let A be any Hermitian matrix and let ( T0,F ) = (T0,FT0,A) be the standard
network associated with A. It is immediate that F (v) is real for all vertices v ∈ U(T0)
because principal minors of Hermitian matrices are real. To check (6), let f be a face of T0
with vertices v,v +ei,v +ei +ej andv +ej. Let S⊆ [n] corresond to v. The values of F at
the vertices of f are respectively (using the notation Mj
i :=MS∪{j}
S∪{i} , etc.),
σ(v) detM, σ (v +ei) detMi
i, σ(v +ei +ej)Mij
ij , σ(v +ej)Mj
j ,
while the face value isF (f) =σ(v+ei)Mi
j. Observe that the signs satisfyσ(v)σ(v+ei+ej) =
−1. Dodgson’s condensation [Dod66] states that
detMij
ij detM = detMi
i detMj
j− detMi
j detMj
i.
Because M is Hermitian Mj
i =Mi
j. Thus we have
−F (v +e1 +e2)F (v) =F (v +e1)F (v +e2)−|F (f)|2 (12)
which means the network is Hermitian.
(iii)⇒ (i): Let T be any tiling and let f be a face incident to v0 with sides parallel to ei
and ej. The values of F on vertices of f are
1,Aii,AiiAjj−AijAji,Ajj
while F (f) =Aji. If (T,F A,T ) is Hermitian then applying (6) at f gives
AijAji =|Aji|2.
15
This means that Aij =Aji. For every i⁄=j there is at least one tiling T having such a face
f. We conclude that if each ( T,F A,T ) is Hermitian then so is A. □
Fixing a tiling T and assigning values of F onU(T ) arbitrarily (but generically) exactly
parametrizes generic n×n matrices. In the Hermitian case, the same is true if one restricts
to Hermitian networks (T,F ); however we would like a more explicit parametriation of this
subset of networks.
Proposition 5.4. Generic Hermitian n×n matrices are parameterized by their diagonal
entries and contiguous almost-principal minors.
Proof. We have seen that generic Hermitian matrices are parametrized by standard networks
(T0,F ) satisfying the Hermitian condition (6). It remains only to observe that these networks
are parametrized by the face variables {F (f)} together with the vertex variables {F (ej) :
1≤ j≤ n} along the lowest dotted path. (To see this note that the rhombi not adjacent
to v0 can be ordered so that each new rhombus has only one vertex not in the union of
the previous rhombi.) If A is the matrix corresonding to the network then the values F (ej)
are the diagonal elements of A and the face variables are the continguous minors Mi±1,...,j±1
i,...,j
where the sign choice in the ± is determined by the parity of j−i but does not matter
because the the two minors are conjugates of each other.
There are in fact many other choices of parameters. Take any shortest path γ in the
tiling from v0 to the opposite vertex. We claim that the variables on the vertices of γ, along
with all face variables, parameterize all networks. To see this it suﬃces to show that on
either side of γ, if there is a tile (that is, if γ is not the boundary path) there is a tile having
two consecutive sides, and thus three vertices, touching γ. The value at the fourth vertex is
then a function of its face value and the values at the vertices along the path; pushing the
path across this tile and continuing, we see that all vertex values are obtained in this way.
To ﬁnd such a tile to the left (say) of γ, take any tile left of γ and follow its train tracks
(continguous tiles sharing a set of parallel edges) until they cross γ; take any new tile in the
triangular region delimited by γ and these two train tracks. γ with the train tracks of this
new tile forms a strictly smaller triangular region. Conclude by induction.
Another interesting representation of the generic Hermitian matrix is the following Lau-
rent parametrization, where the initial conditions are taken to be an arbitrary network.
Proposition 5.5. The matrix entries for a standard Hermitian network are Laurent poly-
nomials in the interior entries (face values and interior vertex values).
Proof. This follows from the essentially same argument as in the proof of Theorem 4.2. We
work outwards from the diagonal. Inductively, each new entry Mij with i<j is deﬁned by
16
an equation detMB
A =c where MB
A is an odd almost-principal minor. This is a multilinear
linear equation in which Mij is the only unassigned variable; moreover the coeﬃcient of Mij
is a principal minor. Thus Mij is a Laurent polynomial, which is an actual polynomial in
the (previously assigned) other matrix entries, with a denominator which is the parameter
assigned to a principal minor, which is an interior vertex. Finally we can deﬁne Mji =
Mij.
Example 5.6. For the standard tiling, the 4× 4 example is easy to compute. The matrix M
is given in terms of the face and interior vertex variables as follows.
M =


a ¯x ¯x¯y+u
b
xyz
bc + ¯zu
bc + ¯xv
bc + yuv
bcf + ¯w
f
x b ¯y yz+v
cxy+¯u
b y c ¯z
xyz
bc + z¯u
bc + x¯v
bc + yuv
bcf + w
f
yz+¯v
c z d

. (13)
Examination of the matrix entries in (13) leads to the following conjecture, veriﬁed in
the 5× 5 case as well.
Conjecture 1. The matrix entries for a standard Hermitian network are Laurent polynomi-
als, with coeﬃcient 1, whose numerators are monomials in the face variables and denomina-
tors are monomials in the interior vertex variables. The terms are in bijection with Catalan
paths on the dual network. The purported bijection is illustrated in Figure 5.
z
v
w
y
u
xbc
f
Figure 5: This grid is the dual graph to the tiling. To a Catalan path on this grid, record
the variables at each local max and min. The vertex variables here (which are face variables
of the network) go in the numerator; the face variables in the denominator. The given path
has weight yuv
bcf .
