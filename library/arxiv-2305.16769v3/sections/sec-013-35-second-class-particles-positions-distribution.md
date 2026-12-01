---
doc_id: arxiv-2305.16769v3
doc_title: "Second Class Particle Behaviour in Blocking ASEP"
section_id: sec-013-35-second-class-particles-positions-distribution
section_title: "Second Class Particles Positions Distribution under n"
section_number: 3.5
pages: 28-35
source_pdf: arxiv-2305.16769v3.pdf
source_sha256: e835e1f04cdca4f7
toc_source: outline
doc_brief: "Second Class Particle Behaviour in Blocking ASEP — We consider any fixedd∈Z >0 number of second class particles in the asymmetric simple exclusion process (ASEP), constructed via a basic coupling of"
---
We will now consider the same questions under the ergodic measure. To recall the questions we consider
are as follows.
(1) For a given site what is the probability (under the ergodic measureν n) that there is a second
class particle there?
(2) For a givenddistinct sites what is the probability (under the ergodic measureν n) that thed
second class particles lie on these exact sites?
Just as in Section 3.4, the first question can be easily computed by looking at expectations under the
ergodic measures forη andξ .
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
Proof.By the coupling we have that,η m =ξ m−
dP
i=1
(δXi)m. We see that the event{ξ m >η m}is exactly
the event that{
dP
i=1
(δXi)m >0}or equivalently that{
dP
i=1
(δXi)m = 1}since we are in the simple exclusion
setting. Recall Lemma 3.2 and so by the assumption thatξ ∼ν n, it must be thatη ∼ν n+d. Now if we
take expectations over the coupling equation we have that,
E[ηm] =E[ξ m]−E
" dX
i=1
(δXi)m
#
⇐⇒P νn+d(ηm = 1) =P νn(ξm = 1)−P νn
 dX
i=1
(δXi)m = 1
!
.
Hence by Lemma 2.10 we have that,
Pνn(ξm >η m) =P νn(ξm = 1)−P νn+d(ηm = 1)
= (q;q)∞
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
□
As before the second question we ask is what is the joint distribution of the positions of alldsecond
class particles. We will first study the case whend= 1, of course this is equivalent to takingd= 1 in
Proposition 1.6. However by conditioning on the label of the second class particle we find an alternative
form for this distribution.
SECOND CLASS PARTICLE BEHAVIOUR IN BLOCKING ASEP 29
Proposition 1.7.Consider the coupling(η ,ξ )whend= 1(i.e. a single second class particle in ASEP).
Assume the coupled system is stationary withξ ∼ν n. Then for anym∈Zthe probability that the second
particle is at sitemis,
Pνn(X=m) = (1−q)(q;q) ∞
∞X
k=(m−n−1)+
qk(n−m+k+1)+k+(n−m+k+1)
(q;q)k(q;q)n−m+k+1
.
Proof.We begin by conditioning on the label of the second class particle. By the independence of the
label process andξ we have that,
Pνn(X=m) =
∞X
k=0
π(k)·ν n
 (
ξ :ξ m = 1,
m−1X
i=−∞
ξi =k
)!
=
∞X
k=(m−n−1)+
π(k)·
µc

ξ :ξ m = 1,
m−1P
i=−∞
ξi =k

∩{N=n}

µc({N=n})
=
∞X
k=(m−n−1)+
π(k)
µc({N
←
p
m−1+ 1
2
(z) =k}∩{ξ m = 1}∩{N
→
h
m+ 1
2
(z) =n−m+k+ 1})
µc({N=n})
=
X
k=(m−n−1)+
π(k)
µc({N
←
p
m−1+ 1
2
(z) =k})·µ c
m(1)·µ 2m+1−c({N
←
p
m+ 1
2
(z) =n−m+k+ 1})
µc({N=n})
=
∞X
k=(m−n−1)+
(1−q)q kP
ℓ∈Z
q
ℓ(ℓ+1)
2 −ℓc
q
n(n+1)
2 −nc
· qk(c+1−m)+ k(k−1)
2
(q;q)k(−qc+1−m;q)∞
· qc−m
(1 +qc−m)
· q(n−m+k+1)(m+1−c)+ (n−m+k+1)(n−m+k)
2
(q;q)n−m+k+1(−qm+1−c;q)∞
.
Then by Lemma A.1 and the Jacobi triple product identity, (2), we have that,
Pνn(X=m) = (1−q)(q;q) ∞
∞X
k=(m−n−1)+
qk(n−m+k+1)+k+(n−m+k+1)
(q;q)k(q;q)n−m+k+1
.
□
Under the ergodic measureν n (for anyn∈Z) there is a unique ground state,η n∈Ω n given by,
ηn
i =
(
1 ifi>n
0 ifi≤n .
If the ASEP with a single second class particle is distributed according to the ergodic measure (i.e.
ξ∼ν n) then in the ground stateη n the second class particle is at siten+ 1. It is therefore natural to
consider the displacement of the second class particle from its (most probable) position in the ground
state. We will call this displacementDand we notice that,D=X−(n+ 1). Using Proposition 1.7 we
give the distribution of the displacement of a single second class particle in ASEP.
Corollary 3.9.Consider the coupling(η ,ξ )whend= 1(i.e. a single second class particle in ASEP).
Assume the coupled system is stationary withξ ∼ν n. Then for anyℓ∈Zthe probability that the
displacement of the second class particle isℓis,
Pνn(D=ℓ) = (1−q)(q;q) ∞
∞X
k=(ℓ)+
qk(k−ℓ)+k+(k−ℓ)
(q;q)k(q;q)k−ℓ
.
Proof.By definition,D=X−(n+ 1) and so,
Pνn(D=ℓ) =P νn(X=ℓ+n+ 1) = (1−q)(q;q) ∞
∞X
k=(ℓ)+
qk(k−ℓ)+k+(k−ℓ)
(q;q)k(q;q)k−ℓ
.
30 DANIEL ADAMS, M ´ARTON BAL´AZS, AND JESSICA JAY
□
Remark 3.10.In 2012, Gnedin and Olshanski, [22], defined the two-sided infinite Mallows model for
random permutations of the integers. We will denote the set of all permutations ofZ(i.e. bijections
σ:Z→Z) byS. Here we will see how the above result links to these random permutations. First we
give a short introduction to Mallows measures (for full details see [22]).
The two sided infinite Mallows measure is a probability distribution on permutations of the integers
that concentrates on,
Sbal·· ={σ∈S:|{i∈Z ≤0 :σ(i)∈Z >0}|<∞and,|{j∈Z >0 :σ(j)∈Z ≤0}|<∞}.
That is, far to the left (i≪0) in the permutation we only see negative numbers and far to right (i≫0)
we only see positive numbers. Note that this is similar to the blocking states in ASEP, where far to the
left there are only holes and far to the right only particles.
As described in [[22], Equation (3)], such a permutation,σ, ofZcan be given by permutations,
σ+ andσ −, ofZ >0 andZ ≤0 respectively, and an interlacing pattern, given by an integer partitionλ,
which encodes how to fit the two permutations together. For a givenσ∈S bal consider the associated
permutation word,
w= (···w −1w0w1w2···) = (···σ(−1)σ(0)σ(1)σ(2)···).
From this we derive a binary word,
ε= (···ε −1ε0ε1ε2···)∈{−1,+1} Z,
where,
εi =
(
+1 ifσ(i)∈Z >0
−1 ifσ(i)∈Z ≤0.
The binary wordεcan be encoded into an integer partitionλby splittingZinto the disjoint union of
the set of positions whereε i =−1 and the set of positions whereε= 1. That is,
Z=σ −1(Z≤0)∪σ −1(Z>0) ={···<j −2 <j−1 <j 0}∪{i 1 <i 2 <i 3 <···}.
Thenλis given by,
λℓ =ℓ−i ℓ ∀ℓ≥0.
Or equivalently the conjugate partition,λ ′, is given by,
λ′
ℓ =j−ℓ+1 +ℓ−1∀ℓ≥0.
With this we can define the permutationsσ + andσ − ofZ >0 andZ≤0 respectively. We define this via
the associated permutation words,
w+·· = (σ+(1)σ+(2)σ+(3)···) = (w i1wi2wi3···),
and,
w−·· = (···σ −(−2)σ−(−1)σ−(0)) = (···w j−2wj−1wj0).
This gives the triple (w +,w−,ε), or equivalently (w +,w−,λ);wcan be recovered from the this by
replacing each +1 entry ofεfrom left-to-right by the entries ofw + and similarly the−1 entries ofεfrom
right-to-left with the entries ofw −.
Then, as given in [[22], Equation (4)], the two sided infinite Mallows measure of parameterq∈(0,1),
Q, is defined as a product measure,
Q·· =Q +⊗Q−⊗P,
whereQ + is the Mallows measure on permutations ofZ >0, similarlyQ − is the Mallows measure on
permutations ofZ≤0 andPis the natural probability distribution on integer partitions given by,
P(λ) = q|λ|
(q;q)∞
for any integer partitionλ.
SECOND CLASS PARTICLE BEHAVIOUR IN BLOCKING ASEP 31
For a detailed construction of the Mallows measure onZ >0 see Gnedin and Olshanski [21] (in particular
Q+ is defined in Definition 4.4). First consider the Mallows measure on permutations of{1,···,n}for
anyn∈Z >0,
Qn(σ) = qinv(σ)(q;q)n
(1−q) n .
Then asn→∞,Q n weakly converge toQ + [[21], Proposition A.1.]. The Mallows measure,Q −, onZ≤0
can be similarly defined.
Consider a permutation,σ∈S. For any integer,j, its displacement is defined to beD j =σ(j)−j. We
see that Corollary 3.9 gives exactly the distribution of displacement for any integer under the two-sided
infinite Mallows measure with parameterqas given in [[22], Theorem 5.1],
PQ(D=ℓ) = (1−q)(q;q) ∞
X
r,s≥0:
r−s=ℓ
qrs+r+s
(q;q)r(q;q)s
∀ℓ∈Z.
This is clear since the connection between ASEP under blocking measures and permutations of the
integers distributed according to the Mallows measure has been well studied, for example by Bufetov
and Nejjar [13]. Indeed, if we let anyi∈Z >n+1 be equivalent to a first class particle, anyj∈Z <n+1
be equivalent to a hole andn+ 1 represent a single second class particle then, any Mallows distributed
permutation ofZgives an ASEP state with a single second class particle distributed according to the
ergodic measureν n.
Now we consider the joint distribution of any givend >0 second class particles in ASEP under the
ergodic measureν n for anyn∈Z.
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
Remark 3.11.The proof follows the same reasoning as used in the proofs of Theorem 1.8 and Proposition
1.7.
Proof.We first condition on the labels of thedsecond class particles. Since the label process and the
distribution ofξ are independent we have that,
Pνn(X =m ) =
X
k∈Zd
+
π(k)·ν n
 
ξ :ξ mi = 1,
mi−1X
j=−∞
ξj =k i∀i∈{1,···,d}
!
=
X
k∈Zd
+
π(k)·ν n
 
ξ :ξ mi = 1∀i∈{1,···,d},
m1−1X
i=−∞
ξi =k 1,
mj−1X
i=mj−1+1
ξi = ˆkj∀j∈{2,···,d}
!
,
(8)
where ˆkj·· =k j−kj−1−1. We note that for some values ofk ∈Z d
+ the probability of the quantity under
νn above will be 0 (we will make this more precise below).
Let’s concentrate on the quantity underν n. For anyc∈Rwe have that,
νn
 
ξ :ξmi = 1∀i∈{1,···,d},
m1−1X
i=−∞
ξi =k 1,
mj−1X
i=mj−1+1
ξi = ˆkj∀j∈{2,···,d}
!
(9)
32 DANIEL ADAMS, M ´ARTON BAL´AZS, AND JESSICA JAY
=µ c
 
ξ :ξ mi = 1∀i∈{1,···,d},
m1−1X
i=−∞
ξi =k 1,
mj−1X
i=mj−1+1
ξi = ˆkj∀j∈{2,···,d}


N(ξ ) =n
!
=
µc
 
ξ :ξ mi = 1∀i∈{1,···,d},
m1−1P
i=−∞
ξi =k 1,
mj−1P
i=mj−1+1
ξi = ˆkj∀j∈{2,···,d}
T{N(ξ ) =n}
!
µc({N(z ) =n}) .
As we have already seen, for anyn,m∈Z,
{N(z ) =n}⇐⇒{N m+ 1
2
(z) =n−m}.
We also note that,

ξ :ξ mi = 1∀i∈{1,···,d},
m1−1X
i=−∞
ξi =k 1,
mj−1X
i=mj−1+1
ξi = ˆkj∀j∈{2,···,d}

⇒{N
←
p
md+ 1
2
(ξ) =k d + 1}.
By definition,
Nmd+ 1
2
(z) =N
→
h
md+ 1
2
(z)−N
←
p
md+ 1
2
(z),
and so for anyn,m∈Zandk∈Z ≥0,
{N
←
p
m+ 1
2
(z) =k}∩{N m+ 1
2
(z) =n−m}⇐⇒{N
←
p
m+ 1
2
(z) =k}∩{N
→
h
m+ 1
2
(z) =n−m+k}.
Putting this together we see that,

ξ :ξ mi = 1∀i∈{1,···,d},
m1−1X
i=−∞
ξi =k 1,
mj−1X
i=mj−1+1
ξi = ˆkj∀j∈{2,···,d}
\
{N(z ) =n}
⇐⇒

ξ :ξ mi = 1∀i∈{1,···,d},
m1−1X
i=−∞
ξi =k 1,
mj−1X
i=mj−1+1
ξi = ˆkj∀j∈{2,···,d}

\
{N
→
h
md+ 1
2
(z) =n−m d +kd + 1}.
Using the product structure ofµ c and Corollary 2.3 we find that,
Equation(9) = 1
µc({N(z ) =n}) ·
dY
i=1
µc
mi(1)·
dY
j=2
µc({N
←
p
mj−1+ 1
2
(z)−N
←
p
mj−1+ 1
2
(z) = ˆkj})
·µc({N
←
p
m1−1+ 1
2
(z) =k 1})·µ c({N
→
h
md+ 1
2
(z) =n−m d +kd + 1})
= 1
µc({N(z ) =n}) ·
dY
i=1
µc
mi(1)·
dY
j=2
µc({N
←
p
mj−1+ 1
2
(z)−N
←
p
mj−1+ 1
2
(z) = ˆkj})
·µc({N
←
p
m1−1+ 1
2
(z) =k 1})·µ 2md+1−c({N
←
p
md+ 1
2
(z) =n−m d +kd + 1}).
By Lemma 3.8 that is, for permissible configurations,
Equation (9) = 1
µc({N(z ) =n}) ·µ 2md+1−c({N
←
p
md+ 1
2
(z) =n−m d +kd + 1})
· q(k1+1)(c−m1)+ k1 (k1 +1)
2
(q;q)k1(−qc−md;q)∞
dY
j=2
q(ˆkj+1)(c−mj)+
ˆkj (ˆkj +1)
2 (q;q) ˆmj
(q;q) ˆkj
(q;q) ˆmj−ˆkj
=
∞P
ℓ=−∞
q
ℓ(ℓ+1)
2 −ℓc
q
n(n+1)
2 −nc
· q(n−md+kd+1)(md+1−c)+
(n−md +kd )(n−md +kd +1)
2
(q;q)n−md+kd+1(−qmd+1−c;q)∞
· q(k1+1)(c−m1)+ k1 (k1 +1)
2
(q;q)k1(−qc−md;q)∞
dY
j=2
q(ˆkj+1)(c−mj)+
ˆkj (ˆkj +1)
2 (q;q) ˆmj
(q;q) ˆkj
(q;q) ˆmj−ˆkj
SECOND CLASS PARTICLE BEHAVIOUR IN BLOCKING ASEP 33
=
∞X
ℓ=−∞
q
ℓ(ℓ+1)
2 −ℓcqmdc−
md (md +1)
2 +
kd (kd +1)
2 +(kd+1)(n+1)
(q;q)n−md+kd+1(−qmd+1−c;q)∞
· q−m1(k1+1)+ k1 (k1 +1)
2
(q;q)k1(−qc−md;q)∞
dY
j=2
q−mj(ˆkj+1)+
ˆkj (ˆkj +1)
2 (q;q) ˆmj
(q;q) ˆkj
(q;q) ˆmj−ˆkj
,
where ˆmj·· =m j−mj−1−1 for eachj∈{2,3,···,d}.
By Lemma A.1 and the Jacobi triple product identity, equation (2), we have that,
νn
 
ξ :ξ mi = 1∀i∈{1,···,d},
m1−1X
i=−∞
ξi =k 1,
mj−1X
i=mj−1+1
ξi = ˆkj∀j∈{2,···,d}
!
= q
kd (kd +1)
2 +(kd+1)(n+1)−m1(k1+1)+ k1 (k1 +1)
2 (q;q)∞
(q;q)n−md+kd+1(q;q)k1
dY
j=2
q−mj(ˆkj+1)+
ˆkj (ˆkj +1)
2 (q;q) ˆmj
(q;q) ˆkj
(q;q) ˆmj−ˆkj
.
Now let’s return to the sum over possible label configurations of the second class particles as in (8).
Apriori we have thatk ∈Z d
+ that is,
0≤k 1 <k 2 <···<k d =⇒k 1≥0, k2≥1,···, k d≥d−1.(10)
In order for the calculations above for the quantity underν n to hold we have to consider extra
conditions onk . In particular, any state,ξ , must be such thatN(ξ ) =n, and so for eachj∈{1,2,···,d}
Nmj+ 1
2
(ξ) =n−m j. The states we are considering are such thatN
←
p
mj+ 1
2
(ξ) =k j + 1 for eachj∈
{1,2,···,d}. Thus by the definition ofN mj+ 1
2
these states are also such that,
N
→
h
mj+ 1
2
(ξ) =n−m j +kj + 1∀j∈{1,2,···,d}.
Since the number of holes to the right of a site must be non-negative this gives thatk must satisfy,
kj≥m j−n−1∀j∈{1,2,···,d}.(11)
Putting (10) and (11) together we find that any possiblek is such that,
0≤k 1 <k 2 <···<k d,andk j≥m j−n−1∀j∈{1,2,···,d},
or equivalently,
kj≥max{m j−n−1,j−1}= (m j−n−j) + + (j−1)∀j∈{1,2,···,d}.
Thus we have that,
Pνn (X =m )
=
X
k∈Zd
+
π(k)·ν n
 
ξ :ξ mi = 1,
mi−1X
j=−∞
ξj =k i∀i∈{1,···,d}
!
=
X
k∈Zd
+:
∀j∈{1,2,···,d},
kj≥mj−n−1
q
dP
i=1
ki− d(d−1)
2
dY
i=1

1−q i
q
kd (kd +1)
2 +(kd+1)(n+1)−m1(k1+1)+ k1 (k1 +1)
2 (q;q)∞
(q;q)n−md+kd+1(q;q)k1
dY
j=2
q−mj (ˆkj +1)+
ˆkj (ˆkj +1)
2 (q;q) ˆmj
(q;q) ˆkj (q;q) ˆmj−ˆkj
=q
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
dk1+
dP
j=2
(d+1−j)ˆkjq
kd (kd +1)
2 +(kd+1)(n+1)−m1k1+ k1 (k1 +1)
2
(q;q)n−md+kd+1(q;q)k1
dY
j=2
q−mj ˆkj +
ˆkj (ˆkj +1)
2 (q;q) ˆmj
(q;q) ˆkj (q;q) ˆmj−ˆkj
=q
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
2 +k1(d−m1)+ kd (kd +1)
2 +(kd+1)(n+1)
(q;q)n−md+kd+1(q;q)k1
dY
j=2
q
ˆkj (d+1−j−mj )+
ˆkj (ˆkj +1)
2 ·
 ˆmj
ˆkj

q
.
□
34 DANIEL ADAMS, M ´ARTON BAL´AZS, AND JESSICA JAY
Remark 3.12.It seems we cannot simplify the sum in Proposition 1.9 further. For example let’s consider
the case wherem d−n−1<0, and thereforem j−n−1<0 for anyj∈{1,2,···,d}. In this case
the condition thatk j≥m j−n−1 for alljis automatically satisfied and the summation is simply over
anyk ∈Z d
+. So as we did in the proof of Theorem 1.8 we can rewrite the summation overk as the
summation,
∞X
k1=0
ˆm2X
ˆk2=0
···
ˆmdX
ˆkd=0
.
In the proof of Theorem 1.8 we could proceed to simplify the sum by using identities such as Euler and
theq-Binomial theorem.
However for the distribution given in Proposition 1.9 we cannot use such identities. This is due to the
factor of,
q
kd (kd +1)
2
in the summand. If we writek d as,
kd =k 1 +
dX
j=2
ˆkj +d−1,
we see that kd(kd+1)
2 gives cross terms such as ˆkiˆkj andk 1ˆkj. So these identities cannot help us here.
In Corollary 3.9 we gave the distribution of the displacement of the second class particle from its
ground state position in the case of ASEP with a single second class particle. Now we can give the joint
distribution of displacements ofdsecond class particles from their positions in the ground state. If the
ASEP withdsecond class particles is distributed according to the ergodic measure (i.e.ξ ∼ν n) then in
the ground state,η n∈Ω n, the second class particles are at sitesn+ 1,n+ 2,···,n+d. We will denote
the displacement of thej-th second particle from it’s position in the ground state byD = (D1,···,D d),
and note thatD j =X j−(n+j) for eachj∈{1,···,d}. We note that the second class particles stay
ordered which implies that the displacements are non-decreasing,D 1≤D 2≤···≤D d.
Corollary 3.13.Assume that the coupled system is stationary andξ ∼ν n. For anyℓ ∈Z d, such that
ℓ1≤ℓ 2≤···≤ℓ d, the probability that the displacements of thedsecond class particles,D , isℓ is,
Pνn(D =ℓ ) =q
−
dP
i=1
ℓi− d(d+1)
2
(q;q)∞
dY
i=1
(1−q i)
X
k∈Zd
+:
∀j∈{1,2,···,d},
kj≥ℓj+j−1
q
k1 (k1 +1)
2 +k1(d−1−ℓ1)+
kd (kd +1)
2 +kd+1
(q;q)kd−ℓd−d+1(q;q)k1
·
dY
j=2
q
ˆkj(d+1−2j−ℓj)+
ˆkj (ˆkj +1)
2 ·
ℓj−ℓj−1
ˆkj

q
,
where ˆkj·· =k j−kj−1−1for eachj∈{2,···,d}.
Proof.In the ground stateν n the position of thej-th second class particle isn+j, for eachj∈{1,···,d}.
Thus we have that,
Pνn(D =ℓ ) =P νn(X =m ),
wherem j·· =ℓ j +n+jfor eachj∈{1,···,d}. The result then follows form Proposition 1.9.□
Remark 3.14.From our previous discussion (Remark 3.10) we see that Corollary 3.13 should be linked
to [[22], Theorem 6.1] the probability of the joint displacement ofdintegers under the two-sided infinite
Mallows measure on permutations ofZ(in the case whereD 1≤···≤D d). That is for anyd >0 and
integersℓ 1≤ℓ 2≤···≤ℓ d,
PQ(D =ℓ ) = (1−q)dq− d(d+1)
2 (q;q)∞
dY
j=2
(q;q)ℓj−ℓj−1
X
0≤a1,···,a d,b1···,b d<∞:
∀j∈{1,···,d},
jP
k=1
bk−
dP
k=j
aj=ℓj
q
P
1≤i≤j≤d
(bi+1)(aj+1)
(q;q)b1···(q;q) bd(q;q)a1···(q;q) ad
.
SECOND CLASS PARTICLE BEHAVIOUR IN BLOCKING ASEP 35
As before we can equate a Mallows distributed permutation ofZwith an ASEP state withdsecond
class particles distributed asν n. This is done by setting the integersi≤nto be holes, the integers
i≥n+d+ 1 to be first class particles and the integersi∈{n+ 1,···,n+d}to be second class particles.
As we have defined the ASEP withdsecond class particles, the second class particles remain ordered
(i.e.X 1 <X 2 <···<X d) and so the displacements of them from their position in the ground state are
also ordered (D 1≤D 2≤···≤D d). However, with Mallows permutations ofZit is not true that the
displacements of consecutive integers have to be ordered in this way. Thus, we see that Corollary 3.13
and [[22], Theorem 6.1] will not match exactly. In fact under the Mallows measure we need to consider
all possible permutations (e.g. ifℓ i =ℓ i+1 then the permutation that only swapsiandi+ 1 need not be
considered) of the displacementsℓ 1,···,ℓ d. That is, for anyℓ 1≤···≤ℓ d,
Pνn(D =ℓ ) =PQ(D =ℓ ) +
X
σ:{1,···,d}
1:1
−→{1,···,d}:
σ(ℓ)̸=ℓ
PQ(D =σ(ℓ )),
where the formula of [[22], Theorem 6.1] givesP Q(D =ℓ ). However as remarked in [22] the general case
can be handled by introducing an additional factor ofq inv(d1+1,···,d d+d), thus all terms in the above sum
can be found.
