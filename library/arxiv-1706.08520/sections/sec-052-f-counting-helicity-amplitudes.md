---
doc_id: arxiv-1706.08520v1
doc_title: "Typeset in JHEP format IPMU17-0083"
section_id: sec-052-f-counting-helicity-amplitudes
section_title: "F Counting helicity amplitudes"
section_number: null
pages: 101-107
source_pdf: 1706.08520v1.pdf
source_sha256: e54cd4b54826eea8
toc_source: outline
---
In this appendix we re-derive the results of reference [32] for determining the number of
independent tensor structures in the amplitude decomposition eq. (2.15) (= number of
helicity amplitudes [54]).
The basic setup is described in section 6.3, where we considern-point conﬁgurations
from ﬁeldsΦ1,..., Φn. We recall that polarization tensors are transverse and are speciﬁed
by the little groupSO(d− 2) for massless particles andSO(d− 1) for massive particles.
For a given set of ﬁeldsΦ1,..., Φn, we lethi be the number of allowed helicity states for
the ith particle and useN (n)
h to denote the number of independent tensor structures.
Following the logic of [32], we ﬁrst ﬁx a scattering frame by using the Poincaré symme-
try to bring the momentapµ
1,...,p µ
n to some conﬁguration, and then examine the helicity
conﬁgurations in this frame. If there is some remaining symmetry which does not change
the momenta,i.e. stabilizes the scattering frame, then this may relate various helicity con-
ﬁgurations. If no such symmetry exists, then the number of independent helicity amplitudes
is simplyN (n)
h =N (n)
h,max≡∏n
i=1hi. Otherwise, this number may be reduced.
We go case-by-case, beginning with the situation where there is no remaining symmetry
and work our way up in complexity. Forn≥d we can obtain explicit formulas forN (n)
h in
terms of thehi. Forn<d there is no general expression in terms of thehi, butN (n)
h can
be easily computed from a group integral, see eq. (F.9).
n>d> 4: no symmetry
We begin with the casen>d> 4. Becausen>d , one uses all the Poincaré generators to
adjust the momenta of particles. For example, if we consider2→n− 2 scattering, we can
rotate to the following scattering conﬁguration54


p0
1
p
0
...
0


+


p0
2
−p
0
...
0


=


p0
3
p1
3
p2
3
0
...
0


+··· +


p0
d−1
p1
d−1
...
pd−1
d−1
0


+


p0
d
p1
d
...
pd
d


+··· +


p0
n
p1
n
...
pd
n


. (F.1)
Because we have used all of the Poincaré symmetry to achieve this conﬁguration, there are
no further operations that can be done to relate the various external polarization tensors.
Hence, the number of helicity amplitudes is justN (n)
h,max =∏n
i=1hi.
n>d> 4 : N (n)
h =
n∏
i=1
hi (F.2)
54In words the steps are (Mµν are Lorentz generators): (1) use translation generators to set momentum
conservation (pµ
1 +pµ
2 = pµ
3 +··· +pµ
n); (2) use boostsM0µ to get to the COM frame (pµ
1 +pµ
2 = (p0
1 +
p0
2, 0,··· , 0)); (3) useM1i, i >1, to rotatepµ
3 into (12) plane; (4) useM2i, i >2, to rotatepµ
4 into (123)
plane; etc. Note that this procedure leaves us withn(d− 1)−d(d + 1)/2 independent variables, eq. (5.14).
– 99 –
n =d> 4: parity
When parity is a symmetry of the theory it can relate helicity conﬁgurations whenn≤d.
Here we explain the case forn = d, where parity is the only spacetime symmetry which
stabilizes the scattering frame. The case ofn < dis covered below (whenn < dparity is
part of a larger spacetime symmetryO(m) that stabilizes the scattering frame).
When n = d > 4, the last component of pµ
d in eq. (F.1) vanishes by momentum
conservation. If the theory possessesO(d) symmetry, the parity element diag(1,..., 1,−1)
actstriviallyontheconﬁguration, 55 andthereforecanbeusedtorelatediﬀerentpolarization
states. In the invariant description, we can formϵµ1...µdpµ1
i1··· pµd
id only forn > d(when
n = d these vanish by momentum conservation). Therefore, forn≤ d, contractions with
the ϵ-tensor necessarily involve polarization tensors.
To determine independent amplitudes, we take orbits of the polarization conﬁgurations
under the action of parity. As parity is aZ2 action, these orbits involve at most two diﬀerent
helicity conﬁgurations, so the number ofO(d) invariant tensor structures is essentially
N (n)
h,max/2.
More precisely, parity acts trivially only if the conﬁguration is all spin-0 helicity states;
moreover, there is at most one such conﬁguration, and it exists if and only ifN (n)
h,max is odd
(i.e. all hi odd). Hence, forn = d >4, the number ofO(d) invariant tensor structures is
N (n)
h,max/2 or (N (n)
h,max + 1)/2 if N (n)
h,max is even or odd, respectively.
n≤ 4: permutation symmetry
If we have a permutation groupΣn⊆ Sn, there can be permutations that stabilize the
momenta conﬁguration and therefore can be used to relate polarization conﬁgurations.
Call this permutation subgroup Σkin
n ⊆ Σn. Recall that the Mandelstam invariants sij,
when subject to on-shell and momentum conservation, ﬁll out theV(n−2,2) representation
of Sn, eq. (5.16). The various cases to consider are:
n≤ 3: On-shell and momentum conservation ﬁx all Mandelstam invariants (V(n−2,2) does not
exist forn≤ 3), so allσ∈Sn stabilize the conﬁguration. Hence,Σkin
n = Σn⊆Sn for
n≤ 3.
n = 4: The V(2,2) representation ofS4 is isomorphic to theV(2,1) representation ofS3; this
is just a fancy way of saying the usual(s,t,u ), s +t +u = ∑
im2
i, are permuted
according toS3. In particular, the permutations
Skin
4 ≡{ (e), (12)(34), (13)(24), (14)(23)}∈ S4 (F.3)
stabilizethekinematics. Anynontrivialsubgroupof Skin
4 isa Z2 group,e.g.{(e), (13)(24)}.
Therefore, Σkin
4 matters only if all four particles are identical,Σkin
4 = Skin
4 , or if we
have two pairs of identical particles.
55We are working back in Euclidean space, as we have done throughout this paper. In Minkowski space,
the following results hold for applying both parity and time-reversal symmetry.
– 100 –
n> 4: After ﬁxing a momentum conﬁguration, there are noσ ∈ Sn which stabilize this
conﬁguration. In other words, allσ∈Sn act non-trivially onV(n−2,2), and therefore
Σkin
n = 1 is trivial forn> 4.
We determine the independent helicity conﬁgurations from the distinct orbits underΣkin
n .
For example, for n = 4 identical gauge bosons in d = 4 , the orbit of (+ +−−) is∑
σ∈Skin
4
σ◦ (+ +−−) = 2(+ +−−) + 2(−− ++); in this way one ﬁnds seven distinct or-
bits forSO(4) and ﬁve orbits forO(4) when we include parity, as in table 2. Below we give
a concrete formula for counting these orbits in general.
n<d : leftover rotational symmetry
When n<d , we can bring all the momenta into some hyperplane, leaving rotations in the
orthogonal submanifold. It is not hard to see this is a(d−n + 1)-dimensional submanifold
for n≥ 3, e.g. from ﬁxing a scattering frame as in eq. (F.1). Hence, there is a remaining
SO(m) symmetry,m≡d−n + 1.56
As polarizations are transverse to momenta, thisSO(m) symmetry acts non-trivially
on some of the polarization states. For example, picking a scattering frame forn = 4 the
remaining SO(d− 3) acts as:


p0
1
p
0
0
...
0


+


p0
2
−p
0
0
...
0


=


p0
3
k1
k2
0
...
0


+


p0
4
−k1
−k2
0
...
0


SO(d− 3) acts
on polarizations
living here
polarizations
living here are
SO(d− 3) singlets (F.4)
In order for the amplitude to be Lorentz invariant, the polarization conﬁgurations need to
be invariant underSO(m) (and a possibleΣkin
n ).
The number of such invariants is counted with our favorite routine: character orthogo-
nality. The idea is to take the representation of a particle under its little group, restrict to
the subgroup ofSO(m) rotations—as visualized in the above equation—and imposeSO(m)
invariance for then particles tensored together.
Let Glit
i be the relevant little group for theith particle, Vi its representation under
Glit
i , and ζi≡ TrVi(g) the character ofVi. We will typically denote this asζi(x) where
x = (x1,...,x s) parameterize the torus ofGlit
i , s = rank(Glit
i ). Note thathi =ζi(1).
For example, ind = 5 the characters for a graviton and a massive vector—little groups
SO(3) and SO(4), respectively—are
d = 5 graviton: ζ(x1) = χ(3)
(2)(x1) = x2
1 +x1 + 1 +x−1
1 +x−2
1 , (F.5a)
d = 5 massive vector: ζ(x1,x 2) =χ(4)
(1,0)(x1,x 2) =x1 +x−1
1 +x2 +x−1
2 . (F.5b)
56Forn = 2 it is a remainingSO(d− 2) symmetry; forn = 1 it is the little group for the particle.
– 101 –
We remind the reader thatχ(n)
l (x) is our usual notation forSO(n) characters, app. A (also,
if needed,O(n) characters are explained in app. C and sec. 4.3).
SO(m) only acts on a subspace of Vi, e.g. eq. (F.4). Let Vi denote the SO(m)
representation obtained by restricting the group action to this subspace,
Vi≡ ResGlit
i
SO(m)Vi. (F.6)
The character TrVi(g) is readily obtained fromζi(x1,...,x s) by setting the appropriate
xi = 1. Speciﬁcally, embeddingSO(m) into Glit
i so that x1,...,x r are coordinates for
the torus of SO(m), then the restriction is obtained by setting xr+1 = ··· = xs = 1
(i.e. setting θi = 0 in xi = eiθi, i = r + 1,...,s ). Introducing the shorthand notation
x≡ (x1,...,x r, 1,..., 1), the relevant character is given by
ζi(x)≡ζi(x1,...,x r, 1,..., 1). (F.7)
For example, ifd = 5 andn = 4 then restricting the characters in eq. (F.5) toSO(2) gives
Restrict d = 5 graviton toSO(2) : ζ(x) =x2
1 +x1 + 1 +x−1
1 +x−2
1 , (F.8a)
Restrict d = 5 massive vector toSO(2) : ζ(x) =x1 + 2 +x−1
1 . (F.8b)
We are now in a position to write down the number of independent polarization con-
ﬁgurations. If the kinematic permutation groupΣkin
n is trivial, then we simply multiply all
the restricted characters, eq. (F.7), together and average overSO(m):
N (n)
h =
∫
dµSO(d−n+1)ζ1(x)··· ζn(x). (F.9)
(See eq. 5.8 in [32].) If parity is a symmetry, then the group integral is overO(m).
In fact, as is hopefully clear, the present discussion actually applies to all cases, not
justn<d . Whenn≥d there is no remaining rotational symmetry,i.e. SO(m) is trivial.57
In particular, the restricted characters in eq. (F.7) becomeζi(1) = hi and the integral in
eq. (F.9) becomes trivial,
∫
dµSO(m)ζ1(x)··· ζn(x)→ζ1(1)··· ζn(1) =
n∏
i=1
hi,
up to a possible average over the parity action whenn =d.
If Σkin
n is non-trivial we do the following. Recall that taking the symmetric product
of a representation, symnV, is a recipe for symmetrizing indices. For example, if ρ(g),
g∈ G, is the representation matrix acting onV as vi→ ρij(g)vj, then the appropriate
representation acting on sym2V is 1
2!
∑
σ∈S2ρi1jσ(1)ρi2jσ(2) = 1
2(ρi1j1ρi2j2 +ρi1j2ρi2j1). Tak-
ing the trace by contracting withδi1j1δi2j2, we obtain the familiar formula Trsym2V (g) =
57In a very particle physics language, the momentum conﬁguration in eq. (F.1) “higgses” or “breaks”
the entire Poincaré symmetry, while whenn < dthe scattering frame, e.g. eq (F.4), breaks Poincaré=
SO(d− 1, 1) ⋉Td→SO(d−n + 1).
– 102 –
1
2
(
TrV (g)2 + TrV (g2)
)
, which has usually been phrased in this work as an action on the
character sym2[χ(x)] = 1
2
(
χ(x)2 +χ(x2)
)
.
The point of reviewing the symmetric products is that it is the exact same procedure
to take tensor products with any type of permutation symmetry. In particular, forn = 4
the possible non-trivial permutation groups areSkin
4 in eq. (F.3) if all particles are identical
or Σkin,pairs
4 ≡{ (e), (13)(24)} if two pairs of particles are identical (here we picked the pairs
to be 1,3 and 2,4). Taking the tensor product with, for example,Skin
4 gives the character
δi1j1··· δi4j4 1
4
∑
σ∈Skin
4
ρi1jσ(1)··· ρi4jσ(4) = 1
4
(
Tr(ρ)4 + 3Tr(ρ2)2
)
. (F.10)
Extending this to an action on functions,Skin
4 [f(x)], we have for the characters
Skin
4
[
ζ(x)
]
= 1
4
(
ζ(x)4 + 3ζ(x2)2
)
. (F.11)
(One may wish to compare this to formula for the fourth symmetric product, eq. (6.2).)
Similarly, forΣkin,pairs
4 :
Σkin,pairs
4
[
ζ1(x),ζ 2(x)
]
= 1
2
(
ζ1(x)2ζ2(x)2 +ζ1(x2)ζ2(x2)
)
. (F.12)
To obtain the appropriate counting for these cases, we average eqs. (F.11) and (F.12)
overSO(d− 3), as in eq. (F.9). That is,
n = 4, all identical:N (h)
4 =
∫
dµSO(d−3)
1
4
(
ζ(x)4 + 3ζ(x2)2
)
, (F.13)
and
n = 4,two pairs identical:N (h)
4 =
∫
dµSO(d−3)
1
2
(
ζ1(x)2ζ2(x)2 +ζ1(x2)ζ2(x2)
)
. (F.14)
We have been a bit cavalier in the above by ignoring the underlying statistics of the
particles. For n = 4 this turns out to okay and the results in eqs. (F.13) and (F.14) hold
whether the particles are bosons or fermions, but forn = 3 one has to be more careful. We
refer to [32] for details.
d = 4 cases
Let us enumerate the cases ind = 4. We assume that Φ1,..., Φn contains at least one
particle with spin (if they are all scalars, then trivially the number of tensor structures is
just one). The little group for massless particles isSO(2), so that all masslessΦi have two
polarization states.58 The little group for massive particles isSO(3), so that a massiveΦi
with spinli has hi = 2li + 1. Ifn> 4 we simply have
N (h)
n>4 =
n∏
i=1
hi. (F.15)
If n = 4, we need to distinguish the cases when parity and/orΣkin
4 is non-trivial:
58Really, it is the covering groupU(1), but CPT ensures that all one-dimensional representations come
in pairs.
– 103 –
(1) No parity,Σkin
4 = 1: N (h)
4 =N (h)
4,max =∏4
i=1hi.
(2) With parity,Σkin
4 = 1: Asdiscussedabove, theanswerissimply N (h)
4,max/2or (N (h)
4,max+
1)/2 depending on whetherN (h)
4,max is even or odd. We can also derive this result from
eq. (F.9) withO(n−d + 1) =O(1) ={1,P}. Here,{1,P} are the identity and parity
elements restricted from their representations in the little groupsO(2) or O(3). The
integral in eq. (F.9) simply becomes a sum over these two elements,
1
2
∑
g∈{1,P}
ζ1(g)··· ζ4(g) = 1
2
( 4∏
i=1
hi +ζ1(P)··· ζ4(P)
)
. (F.16)
For all massless particles with spin, parity inO(2) represents as diag(1,−1), which is
remains the same upon restricting toO(1). ForO(3) we can take parity to represent
on the vector as diag(−1,−1,−1) (whose restriction to O(1) is diag(1, 1,−1)). It
is easy to see that for any integer spinζi(P) = 1 , while for any half-integer spin
ζi(P) = 0. Therefore, the second term in eq. (F.16) is non-zero only if all particles
with spin are massive and have integer spin, in which caseζ1(P)··· ζ4(P) = 1 and we
recover the stated result.
(3) No parity,Skin
4 : We use eq. (F.13) with the integral being trivial. We haveζ(1) =
ζ(12) =h (recall thatζi(x2) means TrVi(g2)). Therefore we obtainN (h)
4 = h2
4 (h2+3).
If the four particles are massless this givesN (h)
4 = 7, as in table 2.
(4) With Parity,Skin
4 : Analogous to cases (2) and (3) above, we obtainN (h)
4 = h2
8 (h2 +
6), which reproduces the entry in table 2.
(5) No parity,Σkin,pairs
4 : N (h)
4 = 1
2h1h2(h1h2 + 1).
(6) With parity,Σkin,pairs
4 : N (h)
4 = 1
4h1h2(h1h2 + 2).
– 104 –
