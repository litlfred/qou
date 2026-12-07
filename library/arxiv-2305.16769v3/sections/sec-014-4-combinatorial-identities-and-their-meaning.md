---
doc_id: arxiv-2305.16769v3
doc_title: "Second Class Particle Behaviour in Blocking ASEP"
section_id: sec-014-4-combinatorial-identities-and-their-meaning
section_title: "Combinatorial identities and their meaning"
section_number: 4
pages: 35-39
source_pdf: arxiv-2305.16769v3.pdf
source_sha256: e835e1f04cdca4f7
toc_source: outline
doc_brief: "Second Class Particle Behaviour in Blocking ASEP — We consider any fixedd∈Z >0 number of second class particles in the asymmetric simple exclusion process (ASEP), constructed via a basic coupling of"
---
In Section 2.3 we gave probabilistic proofs to three classical combinatorial identities. Here we discuss
their combinatorial meaning.
First, by considering the particle-hole symmetry of ASEP (Corollary 2.3) we proved the Durfee Rect-
angles Identity.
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
Let us first consider the case whenn= 0, then the identity is,
1
(q;q)∞
=
∞X
k=0
qk2
(q;q) 2
k
.
This is a well known identity, namely the identity for Durfee squares of integer partitions (for example
see Chapter 8 in Andrews and Eriksson [4]). For a given integer partition the Durfee square is the largest
square (anchored in the upper left-hand corner) in its Ferrers diagram. Equivalently, a given partition
withℓparts, (λ 1≥λ 2≥...≥λ ℓ), has a Durfee square of side lengthk≤ℓifλ k≥kandλ k+1≤k. With
this definition, any integer partition decomposes into 3 pieces: its unique Durfee square of side lengthk,
a partition into upkparts to its right, and a partition with parts at most sizekunderneath (for example
see Figure 3 below). We denote this decomposition in the following way,
λ= (λ 1,λ 2,...,λ ℓ)≡{k 2,λ (r),λ (d)}
whereλ (r) = (λ1−k,...,λ k−k) is the partition to the right of the Durfee square andλ (d) = (λk+1,...,λ ℓ)
the partition underneath the Durfee square.
From this decomposition we see where the RHS of the identity comes from. Consider one term in the
sum, say qk2
(q;q) 2
k
, for somek. This is the generating function for integer partitions whose Durfee square is
of side lengthk:
•q k2
corresponds to the Durfee square.
• 1
(q;q) k
is the generating function for partitions into up tokparts (see Section 6.2 in Andrews and
Eriksson [4]) and so corresponds to the partition to the right of the Durfee square.
•By conjugation 1
(q;q) k
is also the generating function for partitions into parts of size at mostk
(see Section 6.2 in Andrews and Eriksson [4]) so this corresponds to partition underneath the
Durfee square.
36 DANIEL ADAMS, M ´ARTON BAL´AZS, AND JESSICA JAY
The sum over allkconsiders Durfee squares of any size and so we recover all integer partitions, for which
the generating function is 1
(q;q)∞
, hence the identity holds.
λ=(8,8,7,3,2,1,1)
⇐⇒ λ≡{3 2,(5,5,4),(3,2,1,1)}
Figure 3.An example of the Durfee square for an integer partition,λ, of 30.
Now let us consider what the identity means combinatorially for any fixedn∈Z. The identity now
states that, fornfixed, every integer partition has a unique Durfee rectangle, a generalisation of the
notion of Durfee square (see for example equation (4) in Gessel [20]). For some fixednwe say that a
given partition withℓparts, (λ 1≥λ 2≥...≥λ ℓ) has a Durfee rectangle of side lengthsn+kandkif
λk≥n+kandλ k+1≤n+k. From this definition we see that for fixedneach integer partition has a
unique Durfee rectangle (just as it had a unique Durfee square i.e. the case whenn= 0). Now with this
definition, for each fixedn, any integer partition decomposes into 3 pieces: its unique Durfee rectangle
of side lengthskandn+k, a partition into up tokparts to its right, and a partition with parts at most
sizen+kunderneath. We denote this decomposition in the following way,
λ= (λ 1,λ 2,...,λ ℓ)≡{k∗(n+k),λ (n,r),λ (n,d)}
whereλ (n,r) = (λ1−(n+k),...,λ k−(n+k) is the partition to the right of the Durfee rectangle and
λ(n,d) = (λk+1,...,λ ℓ) the partition underneath the Durfee rectangle. See Figure 4 below for an example
of the Durfee rectangle inside a given integer partition for different values ofn.
Now we can see where the RHS of the identity comes from. Consider one term in the sum, say
qk(n+k)
(q;q) k(q;q) n+k
, for somek. This is the generating function for integer partitions with Durfee rectangle of
side lengthskandn+k:
•q k(n+k) corresponds to the Durfee rectangle.
• 1
(q;q) k
is the generating function for partitions into up tokparts and so corresponds to the
partition to the right of the Durfee rectangle.
•By conjugation 1
(q;q) n+k
is the generating function for partitions with parts of size at mostn+k
and so corresponds to the partition underneath the Durfee rectangle.
Summing these generating functions for allkfrom max{−n,0}to∞(withn∈Zfixed) we get all
integer partitions, and thus the identity holds.
λ= (8,8,7,3,2,1,1)
≡{3∗5,(3,3,2),(3,2,1,1)}
Ifn= 2, then herek= 3
λ= (8,8,7,3,2,1,1)
≡{5∗2,(6,6,5,1),(1,1)}
Ifn=−3, then herek= 5
Figure 4.An example of the Durfee rectangle for an integer partition,λ, of 30 when
n= 2 andn=−3.
SECOND CLASS PARTICLE BEHAVIOUR IN BLOCKING ASEP 37
By considering the distribution of a site underν n (Lemma 2.10) we proved the following identity.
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
Combinatorially this identity arises by considering all integer partitions depending on whether their
crank is greater than or less thann. Crank (or Dyson’s crank) is a quantity of any integer partition that
was first discussed by Dyson in 1944 [16] and then was formally defined by Andrews and Garvan in 1988,
[5]. Given an integer partitionλletl(λ) denote the largest part ofλ,w(λ) denote the number of parts
of size 1 inλ, andµ(λ) denote the number of parts ofλthat are larger thanw(λ). The the crank,c(λ)
is defined to be
c(λ) =
(
l(λ) ifw(λ) = 0,
µ(λ)−w(λ) ifw(λ)>0.
Example 4.1.
(a) Consider the partitionλ 1 = (7,5,5,2).
We have that,
l(λ1) = 7, w(λ 1) = 0,and, µ(λ 1) = 4.
Thus the crank ofλ 1 isc(λ 1) = 7.
(b) Consider the partitionλ 2 = (6,4,4,2,1,1).
We have that,
l(λ2) = 6, w(λ 2) = 2,and, µ(λ 2) = 3.
Thus the crank ofλ 2 isc(λ 2) = 1.
(c) Consider the partitionλ 3 = (5,3,2,1,1,1).
We have that,
l(λ3) = 5, w(λ 3) = 3,and, µ(λ 3) = 1.
Thus the crank ofλ 3 isc(λ 3) =−2.
In [5], Andrews and Garvan give the generating function for integer partitions with a given crank
value saym∈Z. In 2022, Hopkins, Sellers and Yee, [[24], Theorem 2.1], gave the generating function
for integer partitions with crank≥n≥0, by considering Durfee rectangles. This generating function is
given by,
X
k≥0
q(k+1)(n+k)
(q;q)k(q;q)n+k
.
Also it is well-known that integer partitions with crank≤−nare in one to one correspondence with
integer partitions of crank≥n(for any positiven) and so they have the same generating functions.
38 DANIEL ADAMS, M ´ARTON BAL´AZS, AND JESSICA JAY
Consider the identity in Proposition 1.11 forn= 1, that is,
∞X
k=0
q(k+1)(k+1)
(q;q)k(q;q)k+1
+
∞X
k=0
q(k+1)k
(q;q)k(q;q)k
= 1
(q;q)∞
.
We know that the right hand side is the generating function for all integer partitions. The left hand side
is splitting integer partitions depending on whether they have positive or negative crank. In particular
the first sum is the generating function for partitions with crank≥1 or equivalently≤−1 and the second
sum is the generating function for partitions with crank≥0.
The general statement for anyn∈Zsimilarly splits integer partitions in terms of whether the crank
is greater than or less than or equal ton.
By considering the distribution of the number number of particles to the left of some given site in
ASEP (Theorem 1.1) we proved Euler’s identity.
Theorem 1.12. Euler’s Identity(for example see equation E1 in Andrews [2])
Forq∈(0,1)andz∈R >0,
∞X
k=0
q
k(k−1)
2 zk
(q;q)k
= (−z;q)∞.
Combinatorially this identity gives two ways of writing the 2-variable generating function for integer
partitions into distinct parts. A general term is of the formd n,kqnzk whered n,k gives the number of
partitions ofninto exactlykdistinct parts. The product on the LHS of the identity clearly counts
partitions into distinct parts (with azin front ofqto count the number of non-zero parts). For the sum
on the RHS,kgives the number of parts and it is well known that q
k(k+1)
2
(q;q) k
is the generating function
for partitions into exactlykdistinct parts (see for example Section 2 of Cimpoea¸ s’s 2022 paper [15]). In
Appendix B we give an alternate proof of Theorem 1.1 by considering particles states withkparticles to
the left of some sitemas partitions of somes(left jumps away from a ground state) into up tokparts.
Instead we can think of a state that haskparticles to the left ofmas a partition of somenwhere each
particle denotes a part of size how far this particle is from the boundary sitem. Since there can only be
one particle per site these distances must be distinct and thus we have a partition into exactlykdistinct
parts. This explains why Euler’s identity arises a consequence of Theorem 1.1.
Similarly, by considering the distribution of the number of particles in between two given sites in ASEP
(Lemma 1.3) we proved theq-Binomial Theorem.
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
Combinatorially this identity gives two ways of writing the 2-variable generating function for integer
partitions into distinct parts of size at mostm. It is known that the one-variable generating function for
partitions into distinct parts is given by
∞Q
i=1
(1 +qi), clearly if we truncate this product ati=mwe have
distinct parts of size a mostm(see for example Equation 5.4 of Andrews and Eriksson [4]). If we then
write
mQ
i=1
(1 +zq i) this is the two-variable generating function for these partitions with the power ofz
counting the exact number of parts used. Now for the sum on the RHS, as beforekgives the number of
parts. It is known that
m
k

q
is the generating function for partitions into up tokpart of size up tom−k
(for example see Section 7.2 of Andrews and Eriksson [4]). If we add a triangle of side lengthkto the
Young diagram of such a partition we now have a partition with distinct parts of size up tom, as desired.
Note that adding this triangle is the same as multiplying the generating function by a factor ofq
k(k+1)
2 .
We note that if we takemto infinity in theq-Binomial Theorem we get Euler’s Identity. In Appendix
B we give an alternative proof of Lemma 1.3 by considering particle states with 0≤k≤m 2−m 1−1
particles inside (m1,m 2) as partitions of somes(left jumps away from a ground state) into upkparts of
SECOND CLASS PARTICLE BEHAVIOUR IN BLOCKING ASEP 39
size up tom 2−m 1−1−k. Instead we can think of the states as partitions into exactlykparts with size
up tom ·· =m 2−m 1−1 by letting each particle represent a part of size its distance away from the right
boundary sitem 2. Again we see that these distances must be distinct due to the exclusion rule and so
the parts in the corresponding partition are distinct. This explains why theq-Binomial Theorem arises
as a consequence of Lemma 1.3.
