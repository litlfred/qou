---
doc_id: arxiv-math-9804015v2
doc_title: "arXiv:math/9804015v2 [math.QA] 28 Oct 1998"
section_id: sec-000-introduction
section_title: "Introduction"
section_number: null
pages: 1-6
source_pdf: 9804015v2.pdf
source_sha256: 005691aece0a9e69
toc_source: inferred
---
In this paper we investigate the relationship between representat ions of com-
pact quantum groups and standard invariants of subfactors. We construct
and study three operations connecting these objects (see the a bstract) and
we discuss the notion of amenability. In a certain sense, these are t he only
universal operations connecting representations of compact qu antum groups
and Popa systems (see the concluding remarks in the end of this sec tion).
A few words on the terminology. The paper is written using the forma lism
of Woronowicz algebras, which are the Hopf C∗-algebras which correspond
to both notions of “algebras of continuous functions on compact q uantum
groups” and “ C∗-algebras of discrete quantum groups”. Part of the results
are better understood in terms of compact quantum groups, and the other
part in terms of discrete quantum groups, so we have written this in tro-
ductory section by using the more suggestive formalism of quantum groups
associated with Woronowicz algebras.
It has to be mentioned that the locally compact quantum groups ([1])
are known to be related to the irreducible depth 2 subfactors by a c rossed
product construction (cf. Ocneanu’s theorem and its extensions ; see [8] and
the references therein). The point of view in this paper is diﬀerent - in fact
1
we relate the “theory of a single representation of compact quant um groups”
with the “theory of the standard invariants of subfactors”.
We recall that if N ⊂M is a ﬁnite index inclusion of II 1 factors, its lattice
of higher relative commutants is by deﬁnition the lattice {M ′
i ∩Mj}0≤i≤j<∞,
where {Mi}i≥0 denotes the sequence of algebras in the Jones tower. Here by
lattice of C∗-algebras (or just lattice) we will mean a collection of C∗-algebras
{Aij}0≤i≤j<∞, together with given inclusions between them, as follows:
A00 ⊂ A01 ⊂ A02 ⊂ A03 ⊂ · · ·
∪ ∪ ∪
A11 ⊂ A12 ⊂ A13 ⊂ · · ·
∪ ∪
A22 ⊂ A23 ⊂ · · ·
∪
· · · · · ·
The lattice of higher relative commutants, together with its addition al struc-
ture coming from traces and Jones projections is called the standard invariant
of the subfactor. It is a complete invariant under amenability assum ptions
(see [19]). When regarded as an abstract object satisfying the ax ioms in [20],
it will be called Popa system.
We start from the general principle that if π is a “representation of a
quantum group” then the following lattice L(π) of algebras
C ⊂ End(π) ⊂ End(π ⊗ ˆπ) ⊂ End(π ⊗ ˆπ ⊗π) ⊂ · · ·
∪ ∪ ∪
C ⊂ End(ˆπ) ⊂ End(ˆπ ⊗π) ⊂ · · ·
∪ ∪
C ⊂ End(π) ⊂ · · ·
∪
· · · · · ·
should be the standard invariant of a subfactor. A heuristic explan ation
for this fact is provided for instance by Ocneanu’s bimodule picture o f the
standard invariant: the standard invariant of any subfactor N ⊂ M is “of
the above form”, with π replaced by the bimodule NL2(M)M (see e.g. [4]).
This general fact was intensively investigated for the quantum gro ups
at roots of unity (which of course are not compact quantum group s), and
2
a whole series of interesting subfactors was constructed in this wa y, see
[30],[31],[32],[36] and also [11],[29],[24].
The above general statement holds also when π is a representation of a
deformation Gq of a compact group (with q > 0) [36]. Also Wassermann’s
subfactors associated to representations of compact groups ( [28]) and the
locally trivial subfactors of Jones and Popa (see [17]) have higher re lative
commutants of the form L(π), with π a representation of a compact group
G (resp. of a “dual” ˆΓ of a discrete group). These objects Gq (q >0),G and
ˆΓ are compact quantum groups in the sense of Woronowicz [33],[34],[35] (for
Gq, see [23]), and in fact the following general result holds.
Theorem A. Ifπ is a ﬁnite dimensional unitary representation of a compact
quantum group G, then the lattice L(π) is a Popa system.
That is, L(π) has to be the lattice of higher relative commutants of a
subfactor (by [20]). The veriﬁcation of Popa’s axioms is very easy wh en the
Haar measure h ∈ C(G)∗ is a trace; in the general case one has to perturb
everything by using the characters fz ∈ R(G)∗ describing the modular theory
of the Haar measure [33]. The resulting index is the square of the qua ntum
dimension of π.
There are several restrictions on the Popa systems arising in this w ay,
and the most obvious one is that if H is the Hilbert space where π acts, then
ˆπ acts on H, π ⊗ ˆπ acts on H ⊗H etc., so L(π) has to be a sublattice of the
following lattice L(H):
C ⊂ L (H) ⊂ L (H ⊗H) ⊂ L (H ⊗H ⊗H) ⊂ · · ·
∪ ∪ ∪
C ⊂ L (H) ⊂ L (H ⊗H) ⊂ · · ·
∪ ∪
C ⊂ L (H) ⊂ · · ·
∪
· · · · · ·
Theorem B. For any Popa system (Aij)0≤i≤j<∞ the following are equivalent:
(i) there exists a compact quantum group G and a ﬁnite dimensional repre-
sentation π of G such that (Aij)0≤i≤j<∞ is equal to L(π).
(ii) there exists a ﬁnite dimensional Hilbert space H such that (Aij)0≤i≤j<∞ is
a sublattice of L(H), and such that the Jones projection e2 ∈A02 corresponds
in this way to a rank one projection in L(H ⊗H).
3
The part (i) =⇒ (ii) is trivial, and the proof of the converse is based on
the following observation. Associated to any compact quantum gro up G is
its monoidal category of representations rep(G), together with the forgetful
functor FG : rep(G) → vectC. The Tannakian duality [34] says that the
compact quantum groups are in one-to-one correspondence with the pairs
(monoidal category, monoidal functor) satisfying a certain list of axioms.
Now if π is a representation of G, the algebras in L(π) could be thought of as
a “piece of rep(G)”; and the embedding of L(π) into L(H) could be thought
of as the “corresponding piece of FG”. Thus what we have to do for proving
(ii) =⇒ (i) is to construct a monoidal category and a monoidal functor when
knowing “pieces” of them; and this kind of problem (see also [34],[13],[2],[3])
is well-known to be usually a combinatorial one.
The construction is not unique, and in fact we ﬁnd the “universal” pa ir
(G,π ) such that (Aij)0≤i≤j<∞ is equal to L(π) (as sublattices of L(H)). The
following question arises naturally: if ( Aij)0≤i≤j<∞ itself is the Popa system
associated to a pair ( G,π ), who is the universal pair that we construct ?
Theorem C. If π is a representation of G on H and if ( ˜G, ˜π) is the univer-
sal pair satisfying L(˜π) = L(π) as sublattices of L(H) then there exists an
(explicit) embedding ˆ˜֒→ Z ∗ ˆπ(G).
Here ∗ is the free product of discrete quantum groups [27] (see section
5 for the rigorous statement, in terms of Hopf algebras). The pro of uses an
isomorphism criterion which relies on a result of free probability theor y of
Nica and Speicher [15] and on the following idea from [3]: the dimensions
of the linear spaces Hom(r,p ) with r,p = tensor products between π and ˆπ
are exactly the ∗-moments of the character χ(π) ∈C(G) with respect to the
Haar measure h ∈C(G)∗.
The above considerations give also a more conceptual proof for th e result
Au(F )red֒→C∗(Z) ∗red Ao(F ) from [3]. In fact there are also other results
from [3] on Au(F ) which extend to the algebras of the form C( ˜G).
The last result is about amenability. For locally compact quantum grou ps
the basic results on amenability were established by Blanchard [5], and in
the discrete case a Kesten type result could be deduced from his wo rk (this
was explained to us by Skandalis). This result has several application s (see
section 6), one of them being:
Theorem D. If π is a representation of G then L(π) is amenable in the
sense of [19] if and only if K = (π ⊗ ˆπ)(G) has the following properties: the
4
dual ˆK is amenable, and the Haar measure h ∈C(K)∗ is a trace.
This generalises some known results, and also shows that the index o f an
amenable lattice of the form L(π) has to be the square of an integer.
Concluding remarks. The theorems A,B,C could be interpreted in the
following way. Fix H and let X be the category of pairs (compact quan-
tum group, representation on H) and Y be the set of pairs (Popa system,
embedding into L(H)). Then A,B,C (and their proofs) give respectively:
a surjection X → Y ; the universal section Y → X; a description of the
corresponding projection X → X. It follows that the elements of Y are in
one-to-one correspondence with the elements in the image of the p rojection.
One remaining problem on the relationship between X and Popa systems
is to ﬁnd the relationship between Y and Popa systems.
One can show that the universal construction in section 4 makes se nse
for any Popa system ( Aij)0≤i≤j<∞, by giving abstract meanings to the op-
erators i and p (e.g. small semicircles when working with planar diagrams
[12]). If R(Aij )0≤i≤j<∞ is the monoidal category constructed in this way, then
the above question of existence, uniqueness, classiﬁcation of emb eddings of
(Aij)0≤i≤j<∞ into L(H)’s is equivalent to the question of existence, unique-
ness, classiﬁcation of ﬁber functors on R(Aij )0≤i≤j<∞. While this can be done
in certain cases, in general this is related to an unsolved problem, na mely
the generalisation of the theorems of Doplicher-Roberts [7] and De ligne [6].
The paper is organised as follows. In the ﬁrst section we recall Woro no-
wicz’ formalism, we discuss the notion of duality for unitary represe ntations,
and we give a list of relevant examples. In the second section we prov e the
theorem A and we give some examples. In the third and the fourth se ction we
prove the theorem B. In the ﬁfth and the sixth section we prove th e theorems
C, respectively D.
Part of this work was done during my stay at UCLA and the University
of Gen` eve; I would like to thank these institutions and Sorin Popa fo r their
warm hospitality. I am also grateful to Dietmar Bisch and Georges Sk andalis
for useful discussions.
5
