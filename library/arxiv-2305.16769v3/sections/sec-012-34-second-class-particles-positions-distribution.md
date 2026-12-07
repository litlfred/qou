---
doc_id: arxiv-2305.16769v3
doc_title: "Second Class Particle Behaviour in Blocking ASEP"
section_id: sec-012-34-second-class-particles-positions-distribution
section_title: "Second Class Particles Positions Distribution under c"
section_number: 3.4
pages: 25-28
source_pdf: arxiv-2305.16769v3.pdf
source_sha256: e835e1f04cdca4f7
toc_source: outline
doc_brief: "Second Class Particle Behaviour in Blocking ASEP — We consider any fixedd∈Z >0 number of second class particles in the asymmetric simple exclusion process (ASEP), constructed via a basic coupling of"
---
Now we look to describe the distribution of the positions of the second class particles within the system.
We will consider two questions:
(1) For a given site what is the probability (under the blocking measureµ c) that there is a second
class particle there?
(2) For a givenddistinct sites what is the probability (under the blocking measureµ c) that thed
second class particles lie on these exact sites?
The first question can be easily computed by looking at expectations under the blocking measures forη
andξ .
Theorem 1.5.Assume that the coupled system is stationary andξ ∼µ c. For a givenm∈Z, we find a
second class particle at sitemwith probability,
P(ξm >η m) = (1−q d)qc−m
(1 +qc−m)(1 +qc+d−m).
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
setting. Now if we take expectations over the coupling equation we have that,
E[ηm] =E[ξ m]−E
" dX
i=1
(δXi)m
#
⇐⇒P(η m = 1) =P(ξ m = 1)−P
 dX
i=1
(δXi)m = 1
!
.
Recall Lemma 3.3 and so by the assumption thatξ ∼µ c, it must be thatη ∼µ c+d. Hence,
P(ξm >η m) =P(ξ m = 1)−P(η m = 1) = qc−m
1 +qc−m− qc+d−m
1 +qc+d−m = (1−q d)qc−m
(1 +qc−m)(1 +qc+d−m)
□
Remark 3.6.We see that this is equal toP(Y=−m) for someYwhich is distributed according to the
discrete logistic distribution with parameters (q,−c) (as defined by Chakraborty and Chakravarty in 2016
[14]).
To answer the second question we will make use of the label process for the second class particles.
We then use the product structure of the blocking measure to split the state space up into the piece to
the left of where we want the first second class particle and the pieces between the sites for the other
second class particles. The following Theorem gives the stationary distribution for the positions of all
thedsecond class particles.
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
Remark 3.7.Of course whend= 1 the two questions we considered are the same and so Theorems 1.5
and 1.8 are equal:
P(X=m) = (1−q)q c−m
(1 +qc−m)(1 +qc+1−m).
Whend >1 we see that this distribution is product in them j’s other than the exclusion phenomenon
represented by the strict ordering of them j’s.
26 DANIEL ADAMS, M ´ARTON BAL´AZS, AND JESSICA JAY
In order to prove Theorem 1.8 we first condition on the labels of the second class particles. By the
independence of the label process andξ we have that,
P(X = (m1,..,m d)) =
X
k∈Zd
+
π(k)·µ c




ξ :ξ mi = 1,
mi−1X
j=−∞
ξj =k i fori∈{1,..,d}




.
Let us focus on the probability underµ c in the above.
Lemma 3.8.Form 1 <m 2 <...<m d∈Zandk 1 <k 2 <...<k d∈Z≥0,
µc
 (
ξ :ξ mi = 1,
mi−1X
j=−∞
ξj =k i fori∈{1,..,d}
)!
= q(k1+1)(c−m1)+ k1 (k1 +1)
2
(q;q)k1 (−qc−md ;q)∞
dY
j=2
q(ˆkj +1)(c−mj )+
ˆkj (ˆkj +1)
2 (q;q) ˆmj
(q;q) ˆkj (q;q) ˆmj−ˆkj
where ˆkj :=k j−kj−1−1andˆm j :=m j−mj−1−1forj∈{2,...,d}.
Proof.Take somem 1 < m2 < ... < md∈Zandk 1 < k2 < ... < kd∈Z≥0 and define forj∈{2,...,d}
ˆkj :=k j−kj−1−1, then
µc
 (
ξ :ξmi = 1,
mi−1X
j=−∞
ξj =k i fori∈{1,..,d}
)!
=µ c




z :z mi = 1,
m1−1X
i=−∞
zi =k 1,
mj−1X
i=mj−1+1
zi = ˆkj forj∈{2,..,d}




.
So the event we are interested in (once we have fixed a valuek for the label process) consists of:
•Particles inξ at sitesm 1,...,m d.
•k 1 particles to the left of sitem 1.
•For eachj∈{2,..d}, ˆkj particles on the sites in the range [m j−1 + 1,mj+1−1].
Moreover, by the product structure ofµ c these are independent and so the above is equal to,
dY
i=1
µc
mi(1)·µ c({N
←
p
m1−1+ 1
2
(z) =k 1})·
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
(z) = ˆkj}).(7)
By Theorem 1.1 and Lemma 1.3 we have,
Equation (7) =
dY
i=1
qc−mi
1 +qc−mi
· qk1(c−m1)+ k1 (k1 +1)
2
(q;q)k1(−qc−m1+1;q)∞
dY
j=2
qˆkj(c−mj)+
ˆkj (ˆkj +1)
2 (q;q) ˆmj
(−qc−mj+1;q) ˆmj(q;q) ˆkj
(q;q) ˆmj−ˆkj
.
Let us consider,
(1 +qc−m1)(−qc+m1+1;q)∞
dY
j=2
(1 +qc−mj)(−qc−mj+1;q) ˆmj
= (1 +qc−m1)
∞Y
i=0
(1 +qc−m1+1+i)·
dY
j=2


(1 +qc−mj)
ˆmj−1Y
i=0
(1 +qc−mj+1+i)



=
∞Y
i=0
(1 +qc−m1+i)·
dY
j=2



ˆmjY
i=0
(1 +qc−mj+i)


 =
∞Y
i=−m1
(1 +qc+i)·
dY
j=2



−mj−1−1Y
i=−mj
(1 +qc+i)



=
∞Y
i=−md
(1 +qc+i) =
∞Y
i=0
(1 +qc−md+i) = (−qc−md;q)∞.
Hence,
µc
 (
ξ :ξ mi = 1,
mi−1X
j=−∞
ξj =k i fori∈{1,..,d}
)!
= q(k1+1)(c−m1)+ k1 (k1 +1)
2
(q;q)k1 (−qc−md ;q)∞
dY
j=2
q(ˆkj +1)(c−mj )+
ˆkj (ˆkj +1)
2 (q;q) ˆmj
(q;q) ˆkj (q;q) ˆmj−ˆkj
.
□
SECOND CLASS PARTICLE BEHAVIOUR IN BLOCKING ASEP 27
Using Lemma 3.8, Euler’s Identity and theq-Binomial Theorem we prove Theorem 1.8, and find the
stationary distribution of the positions of the second-class particles.
Proof of Theorem 1.8.
P(X =m ) =
X
k∈Zd
+
π(k)·µ c




ξ :ξ mi = 1,
mi−1X
j=−∞
ξj =k i fori∈{1,..,d}





=
∞X
k1=0
k1+1+ ˆm2X
k2=k1+1
···
kd−1+1+ ˆmdX
kd=kd−1+1
dY
i=1
(1−q i)q
dP
i=1
ki− d(d−1)
2
µc




ξ :ξ mi = 1,
mi−1X
j=−∞
ξj =k i fori∈{1,..,d}





=
∞X
k1=0
ˆm2X
ˆk2=0
···
ˆmdX
ˆkd=0
dY
i=1
(1−q i)q
dk1+
dP
i=2
(d+1−i)ˆkiq(k1+1)(c−m1)+ k1 (k1 +1)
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
dQ
i=1
(1−q i)·q
dc−
dP
j=1
mj
(−qc−md;q)∞
∞X
k1=0
ˆm2X
ˆk2=0
···
ˆmdX
ˆkd=0
qk1(c+d−m1)+ k1 (k1 +1)
2
(q;q)k1
dY
j=2
qˆkj(c+d+1−j−mj)+
ˆkj (ˆkj +1)
2 (q;q) ˆmj
(q;q) ˆkj
(q;q) ˆmj−ˆkj
Euler’s identity gives us that,
∞X
k1=0
qk1(c+d−m1)+ k1 (k1 +1)
2
(q;q)k1
= (−qc+d+1−m1;q)∞.
For eachj∈{2,...,d}theq-Binomial Theorem gives,
ˆmjX
ˆkj=0
qˆkj(c+d+1−j−mj)+
ˆkj (ˆkj +1)
2 (q;q) ˆmj
(q;q) ˆkj
(q;q) ˆmj−ˆkj
= (−qc+d+2−j−mj;q) ˆmj.
Thus,
P(X =m ) =
dQ
i=1
(1−q i)·q
dc−
dP
j=1
mj
(−qc+d+1−m1;q)∞
dQ
j=2
(−qc+d+2−j−mj;q) ˆmj
(−qc−md;q)∞
.
By iteratively applying Lemma A.4 we have,
P(X =m ) =
dQ
i=1
(1−q i)·q
dc−
dP
j=1
mj
(−qc+d+1−m1;q)∞
dQ
j=2
(−qc+d+2−j−mj;q) ˆmj
(−qc−md;q)∞
=
dQ
i=1
(1−q i)·q
dc−
dP
j=1
mj
(−qc+d+1−m1;q)∞
d−1Q
j=2
(−qc+d+2−j−mj;q) ˆmj
(1 +qc−md)(1 +qc+1−md)(−qc+1−md−1;q)∞
=
dQ
i=1
(1−q i)·q
dc−
dP
j=1
mj
(−qc+d+1−m1;q)∞
d−2Q
j=2
(−qc+d+2−j−mj;q) ˆmj
(1 +qc−md)(1 +qc+1−md)(1 +qc+1−md−1)(1 +qc+2−md−1)(−qc+2−md−2;q)∞
...
=
dQ
i=1
(1−q i)·q
dc−
dP
j=1
mj
(−qc+d+1−m1;q)∞
dQ
j=2
(1 +qc+d−j−mj)(1 +qc+d+1−j−mj)(qc+d−1−m1;q)∞
.
28 DANIEL ADAMS, M ´ARTON BAL´AZS, AND JESSICA JAY
Lastly we see that,
(−qc+d+1−m1;q)∞
(qc+d−1−m1;q)∞
= 1
(1 +qc+d−1−m1)(1 +qc+d−m1)
and thus,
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
.
□
Thus, we have found the distribution under the blocking measure for the positions of any givend
second class particles in ASEP.
