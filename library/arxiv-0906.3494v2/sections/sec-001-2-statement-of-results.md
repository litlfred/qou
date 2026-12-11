---
doc_id: arxiv-0906.3494v2
doc_title: "THE THIRD ORDER HELICITY OF MAGNETIC FIELDS VIA LINK MAPS II"
section_id: sec-001-2-statement-of-results
section_title: "Statement of results"
section_number: 2
pages: 2-8
source_pdf: 0906.3494v2.pdf
source_sha256: 293479db6f86a30f
toc_source: outline
doc_brief: "THE THIRD ORDER HELICITY OF MAGNETIC FIELDS VIA LINK MAPS II — In this sequel we extend the derivation of the third order helicity to magnetic ﬁelds supported on unlinked domains in 3-space."
---
Denote a parametrized n-component link in R3 (or S3) by L = {L1, L2, . . . , Ln}, (where
Li : S1 7→R3(or S3) such that Li(S1) ∩Lj(S1) = Ø, i̸ = j). Recall that link homotopy is a
deformation of a link which allows each component to pass through itself but not through a
diﬀerent component. The Milnor linking numbers also known as ¯µ-invariants are invariants
of n-component links up to link homotopy, we refer the reader to cf. [30] for their deﬁnition.
Here, we will work entirely in the realm of 2 or 3-component links.
For a 2-component
link L = {L1, L2} there is just one ¯µ-invariant, i.e. the linking number ¯µ12(L1, L2) (or ¯µ12
when L is known). In the language of intersection theory ¯µ12 is deﬁned as the intersection
number of one of the components of L with a Seifert surface spanning the second component.
Equivalently, we may deﬁne the linking number as the degree of a map from a 2-torus to the
conﬁguration space of two points in R3 (see Equation (4.16) and the discussion afterwards).
It is well known that ¯µ12 is a complete invariant of 2-component links up to link homotopy
[29]. For 3-component links the complete set of link homotopy invariants consists of the
pairwise linking numbers ¯µ12(L1, L2), ¯µ12(L2, L3), ¯µ12(L1, L3), and the triple linking number
¯µ123 ≡¯µ123(L1, L2, L3) as an element Zgcd(¯µ12(L1,L2),¯µ12(L2,L3),¯µ12(L1,L3)) expressed in terms of
the lower central series of the link group G = π1(S3 −L), cf. [29]. In [28] Mellor and Melvin
found a geometric reformulation of Milnor’s deﬁnition as follows: Choose Seifert surfaces
THE THIRD ORDER HELICITY OF MAGNETIC FIELDS VIA LINK MAPS II.
3
F1, F2 and F3 for the components of L = {L1, L2, L3} and move these into general position.
Starting at any point on L1,record its intersection with the Seifert surfaces for L2 and L3 by a
word w1 in 2 and 3. For example a 2 or 2−1 in w1 indicates a positive or negative intersection
point of L1 with F2. Set m1 := m23(w1) to be a signed number of occurrences of 2 and 3
in the word w1, for instance · · · 2 · · ·3 · · · or · · · 2−1 · · · 3−1 · · · contribute +1 to m1, while
· · · 2−1 · · ·3 · · · or · · · 2 · · ·3−1 · · · contribute −1 to m1. Similarly, we deﬁne m2 := m31(w2)
and m3 := m12(w3). We also let t be the signed count of the number of triple points of
intersection of the three Seifert surfaces. Then the triple linking number ¯µ123(L) equals [28]
¯µ123(L1, L2, L3) = (m1 + m2 + m3 −t)
mod gcd(¯µ12(L1, L2), ¯µ13(L1, L3), ¯µ23(L2, L3)).
Note that if L is Borromean, i.e. ¯µ12(Li, Lj) = 0, i̸ = j, the triple linking number is an
integer valued invariant.
So far the intersection theory approach to ¯µ-invariants and their Massey product interpre-
tation [33] was the main source of formulas for higher helicities cf. [7, 1, 39, 25] and [3] for
an overview. Here, we extend the methodology developed in [21] based on the interpretation
of ¯µ-invariants as homotopy invariants of associated link maps (see [24, 22, 23] and recently
in [12]).
Figure
1. Flux
tubes
{T1, T2, T3} modeled on the
Borromean rings.
Let us denote by (B, T∗), a smooth vector ﬁeld
deﬁned on the domain T∗which here we con-
sider to be either a closed manifold or a manifold
with boundary, in the former case we addition-
ally assume that B is tangent to ∂T∗. We will
generally consider ﬁnitely many B := {(Bi, Ti)},
i = 1, . . . , n where Ti are compact unless stated
otherwise and let T := Qr
i=1 Ti.
Recall [41, 3] that a system of short paths on
T∗is a collection of curves S = {σ(x, y)} in-
dexed by pairs of points (x, y) ∈T∗× T∗such
that for any pair (x, y) there is a connecting
curve σ(x, y) : I 7→T∗, σ(0) = x and σ(1) = y,
and the lengths of curves in S are bounded by
a common constant. Given T > 0 we introduce
the following notation for orbits(left) and the
closed up orbits(right) of a given Bi after time
T:
OBi
T (x) = {Φi(x, t) | 0 ≤t ≤T},
¯
OBi
T (x) := OBi
T (x) ∪σ(x, Φi(x, T)),
σ(x, Φi(x, T)) ∈S.
(2.1)
In order to better motivate the deﬁnition of H123(B; T ) we ﬁrst review the classical Woltjer’s
helicity which is deﬁned for a pair of volume preserving vector ﬁelds B = {(B1, T1), (B2, T2)},
n = 2. Here we denote Woltjer’s helicity by H12(B) ≡H12(B; T ), [43, 2]. The reader should
consult [43] for the original deﬁnition of H12(B). Arnold’s Helicity Theorem [2, 41] implies
4
R. KOMENDARCZYK
that Woltjer’s helicity is given by the following integral
(2.2)
H12(B; T ) =
Z
T1×T2

lim
T→∞
1
T 2 ¯µ12
 ¯
OB1
T (x), ¯
OB2
T (y)

ν1(x) ∧ν2(y),
where νi denote volume forms on each Ti factor of T = T1 × T2, and the function deﬁned
by the time average under the integral is referred to as as the asymptotic linking number
function. The quantity on the right hand side is known as the average asymptotic linking
number [2, 19] or asymptotic linking number for short. It is currently unknown [3] if H12(B)
can be sensibly deﬁned for vector ﬁelds not preserving the volume element, but we may
certainly assume the formula in (2.2) as a general deﬁnition of H12(B). In a similar spirit
we deﬁne the third order helicity as an average asymptotic Milnor ¯µ123-invariant of orbits
for triples {(Bi, Ti)}i=1,2,3, n = 3.
Deﬁnition 2.1. Let B := {(Bi, Ti)}i=1,2,3, be a triple of smooth vector ﬁelds deﬁned above,
then the third order helicity H123(B; T ) of B is given by
(2.3)
H123(B; T ) :=
Z
T

lim
T→∞
1
T 3 ¯µ123
 ¯
OB1
T (x), ¯
OB2
T (y), ¯
OB3
T (z)

ν1(x) ∧ν2(y) ∧ν3(z),
whenever the limit under the integral
¯mB : (x, y, z) 7→lim
T→∞
1
T 3 ¯µ123
 ¯
OB1
T (x), ¯
OB2
T (y), ¯
OB3
T (y)

,
exists almost everywhere and deﬁnes an integrable function ¯mB : T 7→R on T = Q3
i=1 Ti
independent of the short paths system S chosen. Here νi denotes a volume form on the Ti
factor of T . Subsequently, we refer to the function ¯mB as the asymptotic ¯µ123-invariant
function.
T1
T2
T3
Figure 2. Example of unlinked handlebodies T1 ∪T2 ∪T3.
THE THIRD ORDER HELICITY OF MAGNETIC FIELDS VIA LINK MAPS II.
5
In principle, the above deﬁnition extends to higher Milnor linking numbers or generally
to other link isotopy invariants [40, 15, 5].
The main question one needs to address in the above deﬁnition is existence of the integral.
In [25] Laurence and Stredulinsky show existence of the third order helicity for Borromean
ﬂux tubes, i.e. domains Ti which are disjoint solid tori with cores forming a 3-component
Borromean link such as well known Borromean rings pictured on Figure 1. This type of
domains are often referred to as domains modeled on a link.
The main theorem of the
current paper Theorem 2.2 shows that H123(B; T ) is deﬁned on unlinked invariant domains
of R3 such as handlebodies pictured on Figure 2, and more importantly introduces a new
formula for H123(B; T ). Before we state the main result we need to review several deﬁnitions.
Recall
Conf3(R3) = {(x1, x2, x3) ∈R3 × R3 × R3; xi̸ = xj, i̸ = j}.
Let x = (u, v, r) ∈R3 \ {0}, we deﬁne a closed diﬀerential 2-form
(2.4)
ω(x) := 1
4π
u dv ∧dr + v dr ∧du + r du ∧dv
|x|3
,
which restricts to the area form on the unit sphere in S2 ⊂R3, normalized so that
R
S2 ω(x) =
1. Deﬁne the Green form ωi,j by
(2.5)
ωi,j := ω(xi −xj),
i > j.
In the vector notation
ωi,j(x1, x2, x3)(X, Y ) = ⟨xi −xj, X, Y ⟩
|xi −xj|3
,
X, Y ∈T(R3)3,
where ⟨· , · , · ⟩denotes the triple product in R3. It is well known [11] that Green forms
represent generators of the cohomology H∗(Conf3(R3)) of the conﬁguration space Conf3(R3)
of three points in R3. (In Section 4, we provide necessary background on the conﬁguration
space Conf3(R3).)
Theorem 2.2. Suppose {Ti}i=1,2,3 are pairwise disjoint, compact, solid handlebodies Ti ⊂R3
with smooth boundary such that every pair of 1-cycles in H1(Ti) and H1(Tj), i̸ = j has linking
number zero. Let {(Bi, Ti)}i=1,2,3 be a triple of volume preserving vector ﬁelds as deﬁned
above. Consider the integral
J :=
Z
T
ω1,2 ∧d−1ω2,3 + ω2,3 ∧d−1ω3,1 + ω3,1 ∧d−1ω1,2 −φ1,2,3

∧
3^
i=1
ιBiνi,
φ123 = d−1(ω1,2 ∧ω2,3 + ω2,3 ∧ω3,1 + ω3,1 ∧ω1,2),
ιBiνi := νi(Bi, · , · ) .
(2.6)
Here νi’s are volume forms of each R3 factor of (R3)3. Then,
(i) H123(B; T ) exists and equals to J .
(ii) J is invariant of vector ﬁelds Bi under the action of SDiﬀ0(R3), and an invariant of
2-forms ιBiν under the action of Diﬀ0(R3).
Remark 2.3. The smooth boundary assumption in the above theorem is in general not
necessary cf. [21].
6
R. KOMENDARCZYK
In the following we will often abbreviate the sums under the integrals in Equation (2.6)
writing P3
i=1 ωi,i+1 ∧ωi+1,i+2 or P3
i=1 ωi,i+1 ∧d−1ωi+1,i+2 understanding that the indices are
taken modulo 3.
Remark 2.4. Since the domain T of integration in (2.6) is assumed to be a product of
disjoint compact solid handlebodies Ti ⊂R3 (as on Figure 2) such that every pair of 1-cycles
C ,C ′ in H1(Ti) and H1(Tj), i̸ = j has a linking number zero i.e.
Z
C ×C ′ ωi,j = 0 .
Poincare duality implies that the 2-forms ωi,j are exact on T = Q
i Ti.
Note that J is
independent of a choice of 1-forms ηij ∈d−1ωi,j which we refer to as potentials of ωi,j.
Indeed, denoting
ω1,2,3 = ω1,2 ∧η2,3 + ω2,3 ∧η3,1 + ω3,1 ∧η1,2 −φ1,2,3,
dηi,j = ωi,j,
on
Ti × Tj,
i̸ = j,
ιBν :=
3^
i=1
ιBiνi .
(2.7)
Observe that for any two potentials ηi,j, η′
i,j of ωi,j, the diﬀerence βi,j = ηi,j −η′
i,j is a closed
1-form on T and therefore
ω1,2,3 −ω′
1,2,3 =
3
X
i=1
ωi,i+1 ∧(ηi+1,i+2 −η′
i+1,i+2) = d

3
X
i=1
ηi,i+1 ∧(ηi+1,i+2 −η′
i+1,i+2)

=: dβ .
By Stokes Theorem
H123(B; T ) −H′
123(B; T ) =
Z
T
(ω1,2,3 −ω′
1,2,3) ∧ιBν =
Z
T
d
β ∧ιBν

=
Z
∂T
β ∧ιBν = 0,
where in the second identity we applied d(ιBiνi) = 0 as Bi’s are divergence free, and ιBiνi

∂Ti=
0 as each vector ﬁeld Bi is tangent to the boundary ∂Ti.
A crucial ingredient in the proof of Theorem 2.2 (as may be expected from Deﬁnition 2.1)
is the following
Key Lemma Given a parametrized 3-component Borromean link L = {L1, L2, L3} in R3
denote by FL the associated product map
L1 × L2 × L3 : S1 × S1 × S1 −→Conf3(R3).
Then,
¯µ123(L) = ±
Z
(S1)3
F ∗
Lω1,2 ∧η2,3 + F ∗
Lω2,3 ∧η3,1 + F ∗
Lω3,1 ∧η1,2 −F ∗
Lφ1,2,3

,
(2.8)
where ηi,j satisfy dηi,j = F ∗
Lωi,j.
A proof of Key Lemma will occupy Section 4 and Appendix.
Remark 2.5. Applying standard identities for Chen iterated integrals one may show that
(2.8) is equivalent to Chen’s iterated integral proposed by Kohno in [20, p. 155].
THE THIRD ORDER HELICITY OF MAGNETIC FIELDS VIA LINK MAPS II.
7
Remark 2.6. [Explanation of terminology] Note that the ﬂux formula for H123(B; T ), de-
rived in [25, 21] shows it is 3rd-order in ﬂuxes, in comparison, Woltjer’s helicity H12(B; T ) is
2nd-order in ﬂuxes [8].
Remark 2.7. Woltjer’s helicity H12(B) is a well deﬁned invariant of volume preserving
vector ﬁelds Bi deﬁned on possibly “overlapping” domains.
For instance we obtain the
self-helicity H12( ¯B) when (B1, T1) = (B2, T2) = ( ¯B, ¯T ), and ¯T possibly a closed 3-manifold
such as S3 or a homology sphere (otherwise the linking number is not well deﬁned). Open
Problem 7.18 posed by Arnold and Khesin in [3, p. 176] asks if higher order invariants,
such as H123(B; T ), can be deﬁned possibly on overlapping domains. One may refer to these
hypothetic invariants as higher order asymptotic self-linking numbers.
A recent work of
Badder et al. [4, 5] shows that for ergodic vector ﬁelds B all asymptotic Vassiliev invariants
are proportional to Wojtier’s helicity, this may explain why attempts to deﬁne higher order
asymptotic self-linking numbers have failed so far.
In magnetohydrodynamics cf. [35] magnetic ﬁelds evolve under the motion of supporting
plasma (i.e.
along a path in SDiﬀ0(R3)).
During the evolution, a magnetic ﬁeld often
dissipates its L2-energy and among questions of interest is whether the energy can be reduced
to zero in the process cf. [3]. Lower bounds for the L2-energy of B in terms of quantities, such
as H123(B; T ) or H12(B; T ), invariant under the action of SDiﬀ0(R3) provide a way to decide
this question for a given magnetic ﬁeld B. Woltjer’s helicity provides such an energy bound,
which is extensively used in e.g. magnetohydrodynamics, consult [3] for further discussion.
The next theorem applies formula (2.6) to derive a lower bound for the L2-energy of B in
terms of H123(B; T ).
Recall that the Neumann Laplacian ∆N is the diﬀerential operator associated with the
following boundary value problem [36]
(2.9)
(
∆φ = ω,
in
T ,
n φ = n dφ = 0,
on
∂T ,
where φ, ω are diﬀerential forms of a ﬁxed degree and n extracts the normal component of
the form, ∆= dδ + δd and δ = ± ∗d∗. In other words ∆N is the standard Laplace-Beltrami
operator acting on the space of diﬀerential forms with boundary conditions speciﬁed in the
above problem.
Theorem 2.8. Let ¯B be a volume preserving vector ﬁeld in R3, given a triple of compact
pairwise disjoint unlinked handlebodies Ti in R3 suppose ¯B is tangent to ∂Ti for each i =
1, 2, 3. Consider B := (Bi, Ti), Bi = ¯B|Ti as deﬁned above. Then, the L2-energy E2( ¯B) =
R
R
3 | ¯B|2 of ¯B admits the following lower bound
E2( ¯B) ≥

|H123(B; T )| ·
C r2
T
p
λ1,N
P3
i=1
∥ωi,i−1 ∧ωi,i+1∥2 + ∥ωi,i+1∥2

 3
2.
Here the L2-norm ∥· ∥2 is taken over T = Q3
i=1 Ti, λ1,N is the ﬁrst eigenvalue of the
Neumann Laplacian on T , C is a universal constant and rT denotes a minimal distance
between pairs of handlebodies Ti in R3.
8
R. KOMENDARCZYK
