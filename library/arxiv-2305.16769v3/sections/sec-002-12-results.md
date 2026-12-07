---
doc_id: arxiv-2305.16769v3
doc_title: "Second Class Particle Behaviour in Blocking ASEP"
section_id: sec-002-12-results
section_title: "Results"
section_number: 1.2
pages: 2-5
source_pdf: arxiv-2305.16769v3.pdf
source_sha256: e835e1f04cdca4f7
toc_source: outline
doc_brief: "Second Class Particle Behaviour in Blocking ASEP — We consider any fixedd∈Z >0 number of second class particles in the asymmetric simple exclusion process (ASEP), constructed via a basic coupling of"
---
1.2.1.Distributional results for single species ASEP.
There is a one-parameter (c∈R) family of stationary reversible measures for ASEP, called blocking
measures. These measures are product measures where the occupation at each site is distributed as an
independent Bernoulli with parameter dependent on the asymmetry parameterq∈(0,1) and the sitei.
In particular, the probability a siteiis occupied is given by qc−i
1+qc−i . We denote these blocking measures
byµ c for anyc∈R. We also letN
←
p
m+ 1
2
(z) denote the number of particles at and to the left of sitemin
the statez . We will derive the distribution under the blocking measures of a given number of particles
on a half infinite volume, i.e. on the sites (−∞,m] for somem∈Z.
Theorem 1.1.For anym∈Z,k∈Z ≥0 andc∈R,
µc({N
←
p
m+ 1
2
(z) =k}) = qk(c−m)+ k(k−1)
2
(q;q)k(−qc−m;q)∞
.
It is well known that the following quantity is conserved by ASEP dynamics and is finiteµ c-a.s.,
N(z ) =
∞X
i=1
(1−z i)−
0X
i=−∞
zi.
This gives an ergodic decomposition of the state space (into states of a given conserved quantity value),
and we denote the unique ergodic stationary measure on the set of states with conserved quantitynby
νn(·) =µ c(·|{N=n}). We will also derive the distribution of the number of particles on a half-infinite
volume under the ergodic measuresν n for anyn∈Z.
Theorem 1.2.
For anyn,m,k∈Z, such thatk≥(m−n) +,
νn({N
←
p
m+ 1
2
(z) =k}) = qk(n−m+k)(q;q)∞
(q;q)k(q;q)n−m+k
.
We also consider the distribution under the measuresµ c andν n of a given number of particles in a
finite volume, i.e. in the site range [m 1 + 1,m 2−1] for anym 1 + 1<m 2∈Z.
SECOND CLASS PARTICLE BEHAVIOUR IN BLOCKING ASEP 3
Lemma 1.3.For anym 1 + 1<m 2∈Z,c∈Randk∈{0,1,...,ˆm 2}whereˆm 2 :=m 2−m 1−1,
µc({N
←
p
m2−1+ 1
2
(z)−N
←
p
m1+ 1
2
(z) =k}) = qk(c+1−m2)+ k(k−1)
2
(−qc−m2+1;q) ˆm2

ˆm2
k

q
.
Lemma 1.4.For anyn∈Z, anym 1+1<m 2∈Z,c∈Randk∈{0,1,...,ˆm 2}whereˆm2 :=m 2−m1−1,
νn({N
←
p
m2−1+ 1
2
(z)−N
←
p
m1+ 1
2
(z) =k})
=q k(n+1+k−m2)(q;q)∞·
 ˆm2
k

q
·
∞X
j=(m2−1−n−k)+
qj(n+1−m2+k+j)+ ˆm2j
(q;q)j(q;q)n+1−m2+k+j
.
1.2.2.Distributional results for two species ASEP.
We define an ASEP with somed >0 second class particles by considering a basic coupling of two
ASEPs,{η ,ξ}. At any time,η andξ differ in exactlydplaces (at these sitesξ i > ηi), these differences
define thedsecond class particles. In this way we think of the processξ as an ASEP withdsecond class
particles. Using this coupling we can give an alternative proof of Theorem 1.1 (see Section 3.3). This
proof follows by studying the stationary distribution of the label process for thedsecond class particles
(given in Theorem 3.4). The label of a particle is defined to be the number of particles to its left, which
by the blocking nature of the process will be finite. In order to compute the stationary distribution of
the label process we use probabilistic and dynamic arguments. First we show that the label process can
be viewed as the positions of particles in an ASEP onZ ≥0 with exactlydparticles (meaning closed left
boundary). The dynamics of this ASEP depends on the state ofξ , jumps are suppressed if the particles
with the corresponding labels inξ are not nearest neighbours. We then use the fact that if a Markov chain
has a reversible stationary measure, the cut Markov chain (where some edges in its transition diagram
are removed) is also reversible stationary with respect to that distribution.
Using the basic coupling, we find the probability that a second class particle is at a given site,m.
Theorem 1.5.Assume that the coupled system is stationary andξ ∼µ c. For a givenm∈Z, we find a
second class particle at sitemwith probability,
P(ξm >η m) = (1−q d)qc−m
(1 +qc−m)(1 +qc+d−m).
We also give this distribution under the ergodic measureν n.
Proposition 1.6.Assume that the coupled system is stationary andξ ∼ν n. For a givenm∈Z, we find
a second class particle at sitemwith probability,
Pνn(ξm >η m) = (q;q)∞



∞X
k=(m−n−1)+
q(k+1)(n−m+k+1)
(q;q)k(q;q)n−m+k+1
−
∞X
k=(m−n−d−1)+
q(k+1)(n+d−m+k+1)
(q;q)k(q;q)n+d−m+k+1


.
We consider the case when there is a single second class particle (d= 1). By conditioning on the
number of particles to the left of the second class particle (i.e. it’s label) we find another formula for the
distribution of the second class particles position under the ergodic measureν n.
Proposition 1.7.Consider the coupling(η ,ξ )whend= 1(i.e. a single second class particle in ASEP).
Assume the coupled system is stationary withξ ∼ν n. Then for anym∈Zthe probability that the second
particle is at sitemis,
Pνn(X=m) = (1−q)(q;q) ∞
∞X
k=(m−n−1)+
qk(n−m+k+1)+k+(n−m+k+1)
(q;q)k(q;q)n−m+k+1
.
We also consider the stationary distribution of thedsecond class particle positions process, for any
d>0. When the ASEP withdsecond class particles is stationary under the blocking measureµ c we find
the following.
4 DANIEL ADAMS, M ´ARTON BAL´AZS, AND JESSICA JAY
Theorem 1.8.Assuming that the coupled system is stationary andξ ∼µ c, the stationary distribution
ofX , the position ofd>0second class particles, is given by,
P(X =m ) =
dQ
i=1
(1−q i)·q
dc−
dP
j=1
mj
dQ
j=1
(1 +qc+d−j−mj)(1 +qc+d+1−j−mj)
,for allm 1 <m 2 <...<m d∈Z.
Of course, whend= 1 Theorems 1.5 and 1.8 are the same. In this case, the position of a single second
class particle underµ c is distributed according to−YwhereYis a discrete logistic with parametersq
and−c(introduced by Chakraborty and Chakravarty in 2016 [14]).
In order to prove Theorem 1.8, we first condition on the label process for the second class particles.
Then we split states up into the sites to the left of sitem 1 and forj∈{1,...,d−1}the sites betweenm j
andm j+1. From here we use the distributional results for particles in half infinite and finite volumes to
complete the proof.
By following similar reasoning we also find the joint distribution of the position of anyd >0 given
second class particles in ASEP under the ergodic measuresν n (for anyn∈Z); that is conditioned on the
of the conserved quantityN(ξ ) =n.
Proposition 1.9.Assume that the coupled system is stationary andξ ∼ν n. For anym = (m1,···,m d)
such thatm 1 <m 2 <···m d∈Z, the probability that the positions of the second class particles,X , ism
is given by,
Pνn(X =m ) =q
−
dP
i=1
mi
(q;q)∞
dY
i=1
(1−q i)
X
k∈Zd
+:
∀j∈{1,2,···,d},
kj≥mj−n−1
q
k1 (k1 +1)
2 +k1(d−m1)+
kd (kd +1)
2 +(kd+1)(n+1)
(q;q)n−md+kd+1(q;q)k1
·
dY
j=2
q
ˆkj(d+1−j−mj)+
ˆkj (ˆkj +1)
2 ·
 ˆmj
ˆkj

q
,
whereˆmj·· =m j−mj−1−1and ˆkj·· =k j−kj−1−1for eachj∈{2,···,d}.
1.2.3.Combinatorial Identities.
By considering very natural distributional questions for single species ASEP (including those from
Section 1.2.1), under its natural blocking measures, we give probabilistic proofs to classical combinatorial
identities (Section 2.3). For completeness, we also discuss these identities’ combinatorial meanings in
Section 4.
In Section 2.1, we look at the symmetry between particles and holes in ASEP under its blocking
measure. Using this symmetry we prove a well-known combinatorial identity, the Durfee rectangles
identity.
Theorem 1.10. Durfee Rectangles Identity(for example see equation (4) in Gessel [20])
Forq∈(0,1)and any fixedn∈Z,
1
(q;q)∞
=
∞X
k=max{−n,0}
qk(n+k)
(q;q)n+k(q;q)k
.
Combinatorially this identity identity says that for a fixed integern, any integer partition has a maximal
rectangle of side lengthsn+kandk(for somek≥max{−n,0}) in its Ferrers diagram known as its
Durfee rectangle. Whenn= 0, this identity is the well-known Durfee square identity (for example see
Andrews and Eriksson [4]).
In Section 2.2 we give the distribution of a single site under the ergodic measureν n for anyn. Using
this distribution we prove the following combinatorial identity that looks similar to the Durfee rectangle
identity.
SECOND CLASS PARTICLE BEHAVIOUR IN BLOCKING ASEP 5
Proposition 1.11.
For anyn∈Z,q∈(0,1)we have that,
∞X
k=max{−n,0}
q(k+1)(n+k)
(q;q)k(q;q)n+k
+
∞X
k=max{1−n,0}
qk(n+k)
(q;q)k(q;q)n−1+k
= 1
(q;q)∞
.
In combinatorics this identity is an equivalence of generating functions for integer partitions by splitting
them depending on the value of a certain associated quantity called the crank (this is discussed more in
Section 4).
We also prove the following results.
Theorem 1.12. Euler’s Identity(for example see equation E1 in Andrews [2])
Forq∈(0,1)andz∈R >0,
∞X
k=0
q
k(k−1)
2 zk
(q;q)k
= (−z;q)∞.
In combinatorics, this identity gives equivalent ways of writing the generating function for integer parti-
tions into distinct parts. In a general term of the expansion, the power ofzgives the number of parts in
the partition.
Theorem 1.13.q-Binomial Theorem(Heine [23], also Andrews [3])
Forq∈(0,1),z∈R >0 and anym∈Z ≥0,
mX
k=0
q
k(k−1)
2 zk
m
k

q
= (−z;q)m.
This identity gives equivalent forms of the generating function for integer partitions into distinct parts
of size at mostm. Again here in a general term in the expansion, the power ofzis the number of parts
in the partition. Euler’s identity can be thought of as the limiting identity when we takem→∞in the
q-Binomial theorem.
The proofs we give here are purely probabilistic using the blocking measures for ASEP and give natural
probabilistic interpretations to these combinatorial identities. It is the probabilistic nature that gives the
restriction on the values ofpandzin the above identities; we note that these can be extended by analytic
continuation.
