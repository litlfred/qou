---
doc_id: arxiv-1706.08520v1
doc_title: "Typeset in JHEP format IPMU17-0083"
section_id: sec-047-c2-understanding-the-parity-odd-character-foldin
section_title: "C.2 Understanding the parity odd character: folding so2r"
section_number: null
pages: 89-93
source_pdf: 1706.08520v1.pdf
source_sha256: e54cd4b54826eea8
toc_source: outline
---
At ﬁrst glance it is rather surprising that the symplectic group shows up in the character
formulae for O−(2r), especially considering that Sp(2r− 2) is not a subgroup ofO(2r)
except forr≤ 2. In this subsection, we provide an understanding of this.
– 87 –
Computing characters from the weights
Consider the parity even characterχ+
l (x), which is the trace ofg+ in theO(2r) represen-
tationRl. In the basis with the Cartan generatorsHk (k = 1, 2,...,r ) diagonal, each state
|µ⟩ is labeled by its eigenvaluesµk underHk, called theweight µ = (µ1,µ 2,...,µ r), namely
Hk|µ⟩ =µk|µ⟩. (C.6)
The character is given by a sum over all the weightsµ in the representationRl:
χ+
l (x) = Trl(g+) =
∑
µ∈Rl
⟨µ|ei ∑r
k=1θkHk|µ⟩ =
∑
µ∈Rl
xµ, (C.7)
with xµ≡ xµ1
1 ··· xµr
r and xk = eiθk as usual. Using g− = g+P, the parity odd character
χ−
l (˜x) is
χ−
l (˜x) = Trl(g+P) =
∑
µ∈Rl
⟨µ|ei ∑r
k=1θkHkP|µ⟩. (C.8)
As aZ2 action, parity either acts trivially on a state, or exchanges two diﬀerent|µ⟩. Since
⟨µ|µ′⟩ =δµµ′, only states invariant underP contribute to the characterχ−
l (˜x):
χ−
l (˜x) =
∑
µ∈RP
l
⟨µ|ei ∑r
k=1θkHk|µ⟩ =
∑
µ∈RP
l
xµ, (C.9)
where RP
l denotes the set of states invariant underP.
In order to computeχ−
l (˜x), we therefore need to identify all the states invariant under
parity. Forlr > 0 this is fairly easy: becauseRl is a direct sum of two chiral spaces (see
eq. (C.4)) that get exchanged under parity, there is simply no state invariant under parity.
Hence,χ−
l (˜x) = 0 forO(2r) irreps withlr > 0. The case oflr = 0 is more complicated and
requires a closer check on how the states inRl transform under parity. This is achieved by
studying the action of parity on the root system ofso2r, which we explain below.
Root system ofso2r and the parity outer automorphism
We adopt the following convention. The simple roots for so2r are αi = ei− ei+1 for
i = 1,...,r − 1 and αr =er−1 +er, i.e.
α1 = (1,−1, 0,..., 0, 0, 0)
α2 = (0, 1,−1,..., 0, 0, 0)
...
αr−2 = (0, 0, 0,..., 1,−1, 0)
αr−1 = (0, 0, 0,..., 0, 1,−1)
αr = (0, 0, 0,..., 0, 1, +1), (C.10)
with the complete set of roots given by±ei±ej and±ei∓ej, i⁄=j. Parity exchanges the
last two simple roots, which corresponds to the reﬂection of the Dynkin diagramDr around
the horizontal axis (see ﬁg. 3(a)), an outer automorphism of the Lie algebraso2r:
P :αr−1↔αr. (C.11)
– 88 –
···Dr
(a)
···Br−1
(b)
···Cr−1
(c)
Figure 3. Relevant Dynkin diagrams: (a) TheDr Dynkin diagram possesses a reﬂection symmetry
about the horizontal axis. This symmetry corresponds to the outer automorphism of theso2r Lie
algebra under the parity transformation. (b) The Dynkin diagram Br−1 (corresponding to Lie
algebra so2r−1) obtained by folding theroots of so2r by the outer automorphism. (c) The Dynkin
diagram ofCr−1 (corresponding to Lie algebrasp2r−2) obtained by folding theco-roots of so2r by
the outer automorphism.
Strings of lowering operators and foldingso2r
In anO(2r) irrep withlr = 0, the highest weight statel = (l1,...,l r−1, 0) is invariant under
parity,P|l⟩ =|l⟩. Starting from this highest weight state, all the other states are obtained
by applying a string of lowering operatorsEi associated with the simple rootsαi:
|µ⟩ =Em1
1 Em2
2 ··· Emr
r |l⟩. (C.12)
We wish to determine ifP|µ⟩ =|µ⟩. SinceP|l⟩ =|l⟩, this amounts to studying if the string
of lowering operator is invariant under the conjugation:
PEm1
1 Em2
2 ··· Emr
r P−1. (C.13)
From the action of parity on the simple roots, we have
PEiP−1 =Ei, i = 1, 2,...,r − 2, (C.14a)
PEr−1P−1 =Er, (C.14b)
PErP−1 =Er−1. (C.14c)
Note that Er−1 and Er commute with each other, and they both commute with allEi
exceptEr−2, as is obvious from the Dynkin diagram. It then follows that a parity invariant
string must contain an equal number ofEr−1 and Er in betweenEr−2. Namely Er−1 and
Er pair up
··· (Er−1Er)s1Et1
r−2··· (Er−1Er)s2Et2
r−2··· . (C.15)
The crucial feature is thatEr−1 andEr only ever enter in the combination(Er−1Er). They
therefore act together, eﬀectively giving the combined lowering operator˜Er−1 associated
to the new simple root
˜αr−1 =αr−1 +αr = (0,..., 0, 2, 0). (C.16)
– 89 –
So in the procedure of ﬁnding the parity invariant states from the highest weight state, we
eﬀectively work with a new set ofparity symmetrizedsimple rootsα1,...,α r−2, ˜αr−1. This
is precisely the root system forsp2r−2 shown in ﬁg. 3(c) (note that˜αr−1 is long relative to
the other roots). Pictorially, we “fold” the Dynkin diagram forso2r (ﬁg. 3(a)) and obtain
the diagram forsp2r−2. This is why we haveχ−
(l1,...,lr−1,0)(˜x) =χSp(2r−2)
(l1,...,lr−1)(˜x).
Two deﬁnitions of folding
The folding of a Dynkin diagram is a procedure to use an outer automorphism of a Dynkin
diagram and hence its root system to obtain a new root system. It is discussed, for example,
in the Wikipedia page. However, it is probably less known in the community that there are
two kinds of folding one can deﬁne [91].50 Operationally, the two versions correspond to
averaging over an outer automorphism versus taking orbits of the automorphism. The two
procedures are dual to each other: doing one on the roots is equivalent to doing the other
on the co-roots.
The version in Wikipedia is to ﬁnd a Lie subalgebra that is invariant under the outer
automorphism. Therefore we are looking for a smaller group invariant under the outer
automorphism. For the root system, it corresponds to taking theaverage of the orbit of
the roots under the outer automorphism,
˜αi = 1
n
n∑
i′=1
αi′, (C.17)
where αi′ denote all the simple roots thatαi can transform into under the outer automor-
phism, and n is the total number of them. Note that root vectors that are transformed
among each other by the outer automorphism are supposed to be orthogonal to each other.
The nontrivial new simple root hasn = 2 for most cases (An,Dn⁄=4,E6), andn = 3 forD4.
In our case of so2r, the subalgebra invariant under parity is obviouslyso2r−1. The
outer automorphism ﬂips the sign of the last component of the root vectors. Indeed, the
averaging aﬀects the simple rootsαr−1 andαr in eq. (C.10) and we ﬁnd a new simple root
˜αr−1 = 1
2(αr−1 +αr) = (0,..., 0, 1, 0). (C.18)
This is a short root. ˜αr−1 together withα1,...,α r−2 form the basis for the root lattice
of so2r−1, namely Br−1 shown in ﬁg. 3(b). Note that this is anew root system, not a
sublattice of the original root lattice because of the non-integer coeﬃcients.
There is an alternative way to deﬁne the folded Dynkin diagram and the corresponding
root (weight) lattice. We take the sublattice of the root and weight lattices that consist
of vectors invariant under the outer automorphism. This is what we need if we want to
include the outer automorphism as a part of the group, namely the group is extended by the
outer automorphism, and we want to identify the weights that contribute to the characters.
For this purpose, we introduce the new set of simple roots by the sum, without averaging:
˜αi =
n∑
i′=1
αi′. (C.19)
50We additionally found some math.stackexchange posts helpful (one, two) as well as a set of notes [92].
We point out that Kostant [93] generalized Weyl’s character formula to disconnected groups.
– 90 –
Obviously they are on the original root lattice because the coeﬃcients are integers. Namely
all vectors generated by the new set of simple roots˜α are subset of the original root lattice,
and these vectors are invariant under the outer automorphism. Correspondingly, all the
weights in the new sublattice are invariant.
This second procedure picks up all the weights in a given representation that are in-
variant under the outer automorphism and hence contribute to the character. Therefore,
this is the correct version of folding relevant to our discussions. The new simple root is
then along root, andDr folds toCr−1 shown in ﬁg. 3(c), namelysp2r−2. Note thatsp2r−2
is not a subalgebra ofso2r. Yet the characters are given by the weights of thesp2r−2 weight
lattice. This is whyχ−
(l1,...,lr−1,0)(˜x) =χSp(2r−2)
(l1,...,lr−1)(˜x).
It is easy to see that two deﬁnitions of folding lead to dual lattices. Using the convention
that every roots are normalized to length two for simply-laced root latticesAr,Dr andEr,
the ﬁrst deﬁnition of folding leads to a new root with squared length2/n, hence short roots,
while the second deﬁnition leads to a long root with squared length2n. They are related
by roots and co-roots. Therefore, it is natural that the ﬁrst folding ofDr leads toBr−1,
while the second toCr−1.
