---
doc_id: arxiv-2305.16769v3
doc_title: "Second Class Particle Behaviour in Blocking ASEP"
section_id: sec-017-appendix-a-simple-q-pochhammer-manipulations
section_title: "Appendix A. Simple q-Pochhammer manipulations"
section_number: null
pages: 41-43
source_pdf: arxiv-2305.16769v3.pdf
source_sha256: e835e1f04cdca4f7
toc_source: outline
doc_brief: "Second Class Particle Behaviour in Blocking ASEP — We consider any fixedd∈Z >0 number of second class particles in the asymmetric simple exclusion process (ASEP), constructed via a basic coupling of"
---
Lemma A.1.For anym∈Zandc∈R,
q
m(m+1)
2 −mc(−q1+m−c;q)∞(−qc−m;q)∞
(−q1−c;q)∞(−qc;q)∞
= 1.
Proof.Clearly this holds form= 0, so let’s consider the cases whenm>0 andm<0 separately.
Firstly whenm>0 we have that,
q
m(m+1)
2 −mc(−q1+m−c;q)∞(−qc−m;q)∞
(−q1−c;q)∞(−qc;q)∞
=q
m(m+1)
2 −mc·
−1Q
i=−m
(1 +qi+c)
mQ
i=1
(1 +qi−c)
=q
m(m+1)
2 −mc·
mQ
i=1
qc−i(1 +qi−c)
mQ
i=1
(1 +qi−c)
= 1.
Similarly whenm<0. We supposem=−lfor somel∈Z >0 and so,
q
−l(−l+1)
2 +lc(−q1−l−c;q)∞(−qc+l;q)∞
(−q1−c;q)∞(−qc;q)∞
=q
−l(−l+1)
2 +lc·
0Q
i=−l+1
(1 +qi−c)
l−1Q
i=0
(1 +qi+c)
=q
(l−1)l
2 +lc·
l−1Q
i=0
q−i−c(1 +qi+c)
l−1Q
i=0
(1 +qi+c)
= 1.
□
Lemma A.2.q-Binomial analogue of Pascal’s identity(e.g. (7.1) in Andrews and Erikkson [4])
For anym∈Z >0 andk∈{0,...,m},
m
k

q
=q k
m−1
k

q
+
m−1
k−1

q
.
Proof.Let us consider,
qk
m−1
k

q
+
m−1
k−1

q
=q k (q;q)m−1
(q;q)k(q;q)m−1−k
+ (q;q)m−1
(q;q)k−1(q;q)m−k
=q k (q;q)m−1(1−q m−k)
(q;q)k(q;q)m−k
+ (q;q)m−1(1−q k)
(q;q)k(q;q)m−k
= (q;q)m−1(1−q m)
(q;q)k(q;q)m−k
= (q;q)m
(q;q)k(q;q)m−k
=
m
k

q
.
□
Lemma A.3.For anyk∈Z ≥0,
(q−k;q)k = (q−1;q−1)k = (q;q)k
(−1)kq
k(k+1)
2
.
Proof.We have that,
(q−k;q)k =
k−1Y
j=0
(1−q −(k−j)) =
kY
i=1
(1−q −i) = (q−1;q−1)k.
(q−1;q−1)k =
kY
i=1
(1−q −i) = (1−q −1)(1−q −2)···(1−q −k) =q
−
kP
i=1
i kY
j=1
(qi−1) = (q;q)k
(−1)kq
k(k+1)
2
.
□
42 DANIEL ADAMS, M ´ARTON BAL´AZS, AND JESSICA JAY
Lemma A.4.For anyd∈Z >0, anym 1 <m 2 <...<m d∈Z, anyc∈R, and for eachj∈{2,..,d},
(−qc+d+2−j−mj;q) ˆmj
(−qc+d−j−mj;q)∞
= 1
(1 +qc+d−j−mj)(1 +qc+d+1−j−mj)(−qc+d−(j−1)−mj−1;q)∞
whereˆmj·· =m j−mj−1−1
Proof.
(−qc+d+2−j−mj;q) ˆmj
(−qc+d−j−mj;q)∞
=
ˆmjQ
i=1
(1 +qc+d+1−j−mj+i)
∞Q
i=0
(1 +qc+d−j−mj+i)
=
ˆmjQ
i=1
(1 +qc+d+1−j−mj+i)
(1 +qc+d−j−mj)(1 +qc+d+1−j−mj)
∞Q
i=1
(1 +qc+d+1−j−mj+i)
= 1
(1 +qc+d−j−mj)(1 +qc+d+1−j−mj)
∞Q
i= ˆmj+1
(1 +qc+d+1−j−mj+i)
= 1
(1 +qc+d−j−mj)(1 +qc+d+1−j−mj)
∞Q
i=0
(1 +qc+d+1−j−mj−1+i)
= 1
(1 +qc+d−j−mj)(1 +qc+d+1−j−mj)(−qc+d−(j−1)−mj−1;q)∞
□
AppendixB.Combinatorial Arguments
This section is included for completeness. Notice that no other parts of the paper rely on these
arguments.
Alternative proof of Theorem 1.1.
We notice that, any statez such thatN
←
p
m+ 1
2
(z) =kis somesnumber of left jumps away from the
state ˜ω, which is defined on the sites (−∞,m] as,
˜ωi =
(
1 ifi∈{m−k+ 1,...,m}
0 o/w.
We see that a left particle jump changes the probability of a state, underµ c, by a factor ofq,
µc(z(j,j−1)) =
Y
i∈Z
q−(i−c)z(j,j−1)
i
1 +q−(i−c) =q j−c·q−(j−1−c)·µc(z) =q·µ c(z).
Thus we have that,
µc({N
←
p
m+ 1
2
(z) =k}) =µ c|(−∞,m](˜ω)
∞X
s=0
qsˆg(k,s),
where ˆg(k,s) counts the number of states on (−∞,m] that aresleft jumps away from ˜ω . A state that
issleft jumps away from ˜ω can be viewed as a partition ofswhere the parts are the number of left
jumps each particle is away from its position in ˜ω. So the partitions that these states correspond to are
partitions ofswith up tokparts. Then
∞P
s=0
qsˆg(k,s) is the generating function for such partitions, by
conjugation of partitions we know that
∞P
s=0
qsˆg(k,s) = 1
(q;q) k
(for example see Section 6.2 of Andrews and
SECOND CLASS PARTICLE BEHAVIOUR IN BLOCKING ASEP 43
Eriksson [4]). Now we find,
µc|(−∞,m](˜ω) =
mY
i=−∞
µc
i(˜ωi) =
mQ
i=m−k+1
qc−i
mQ
i=−∞
(1 +qc−i)
= qk(c−m)+ k(k−1)
2
∞Q
i=0
(1 +qc−m+i)
= qk(c−m)+ k(k−1)
2
(−qc−m;q)∞
.
Putting this together we have that,
µc({N
←
p
m+ 1
2
(z) =k}) = qk(c−m)+ k(k−1)
2
(q;q)k(−qc−m;q)∞
.
□
Alternative proof of Lemma 1.3.
For somek∈{0,...,ˆm 2}define a stateω on [m1 + 1,m 2−1] such that,
ωi =
(
1 fori∈{m 2−k,...,m 2−1}
0 fori∈{m 1 + 1,...,m 2−k−1}.
We see that for any statez defined on [m 1 + 1,m 2−1] there is some minimal number of right particle
jumps needed to get toω ; that isz is somesleft jumps away fromω . Thus, since a left jump changes
the measure by a factor ofq,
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
(z) =k}) =µ c|[m1+1,m2−1](ω)
k( ˆm2−k)X
s=0
qsg(k,s)
whereg(k,s) counts the number of states on [m 1 + 1,m 2−1] that aresjumps away fromω . The
probability underµ c|[m1+1,m2−1] of the stateω is,
µc|[m1+1,m2−1](ω) =
m2−1Y
i=m1+1
µc
i(ωi) =
m2−1Q
i=m2−k
qc−i
m2−1Q
i=m1+1
(1 +qc−i)
= q
k(c+1−m2)+
k−1P
i=1
i
ˆm2Q
i=1
(1 +qc−m2+i)
= qk(c+1−m2)+ k(k−1)
2
(−qc−m2+1;q) ˆm2
.
A state that issleft jumps away fromω can be viewed as a partition ofswhere the parts are the number
of left jumps each particle is away from its position inω . So the partitions which these states correspond
to are partitions ofswith up tokparts of size up to ˆm 2−k. Hence
k( ˆm2−k)P
s=0
qsg(k,s) is the generating
function for these such partitions which can be written in the following way (for example see Section 7.2
of Andrews and Eriksson [4]),
k( ˆm2−k)X
s=0
qsg(k,s) =
 ˆm2
k

q
= (q;q) ˆm2
(q;q)k(q;q) ˆm2−k
Putting all this together we find that,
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
2 (q;q) ˆm2
(−qc−m2+1;q) ˆm2(q;q)k(q;q) ˆm2−k
□
(Daniel Adams)The Innovation Game
(M´ arton Bal´ azs)School of Mathematics, University of Bristol, Woodland Road, Bristol, BS8 1UG, UK
Email address:m.balazs@bristol.ac.uk
(Jessica Jay)School of Mathematical Sciences, Lancaster University, LA1 4YW, UK.
Email address:j.jay@lancaster.ac.uk
