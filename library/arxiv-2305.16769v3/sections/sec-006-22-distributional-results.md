---
doc_id: arxiv-2305.16769v3
doc_title: "Second Class Particle Behaviour in Blocking ASEP"
section_id: sec-006-22-distributional-results
section_title: "Distributional Results"
section_number: 2.2
pages: 8-16
source_pdf: arxiv-2305.16769v3.pdf
source_sha256: e835e1f04cdca4f7
toc_source: outline
doc_brief: "Second Class Particle Behaviour in Blocking ASEP — We consider any fixedd∈Z >0 number of second class particles in the asymmetric simple exclusion process (ASEP), constructed via a basic coupling of"
---
The blocking measures for ASEP are a one parameter family with parameterc∈R. We will now see
that this parameter is closely linked to shifting states. Firstly if we shift the entire system this corresponds
to an integer shift in the parameterc.
Lemma 2.4.For anyc∈Randη ∈Ω
µc(τη ) =µ c+1(η).
Proof.Writing the blocking measure compactly we have,
µc(τη ) =
∞Y
i=−∞
q(c−i)(τη)i
1 +qc−i =
∞Y
i=−∞
q(c−i)ηi+1
1 +qc−i =
∞Y
j=−∞
q(c−(j−1))ηj
1 +q−c−(j−1) =
∞Y
j=−∞
q((c+1)−j)ηj
1 +qc+1−j =µ c+1(η).
□
Using this fact we see that shifting the site at which we are interested the distribution of the quantities
N
←
p
• ,N
→
h
• anyN• also corresponds to a shift in the parameterc.
Corollary 2.5.For anyc∈Randm,k∈Z,
a)µ c({N
←
p
m+ 1
2
(z) =k}) =µ c+1({N
←
p
m+1+ 1
2
(z) =k})
b)µ c({N
→
h
m+ 1
2
(z) =k}) =µ c+1({N
→
h
m+1+ 1
2
(z) =k})
c)µ c({Nm+ 1
2
(z) =k}) =µ c+1({Nm+1+ 1
2
(z) =k})
Proof.Firstly we note that for anyr∈Z,
N
→
p
r+ 1
2
(τη ) =
rX
i=−∞
ηi+1 =
r+1X
i=−∞
ηi =N
→
p
r+1+ 1
2
(η)
N
→
h
r+ 1
2
(τη ) =
∞X
i=r+1
(1−η i+1) =
∞X
i=r+2
(1−η i) =N
→
h
r+1+ 1
2
(η)
Nr+ 1
2
(τη ) =N
→
h
r+ 1
2
(τη )−N
→
p
r+ 1
2
(τη ) =N
→
h
r+1+ 1
2
(η)−N
→
p
r+1+ 1
2
(η) =N r+1+ 1
2
(η).
So we have that,
µc({N
←
p
m+ 1
2
(z) =k}) =µ c({z :N
←
p
m+1+ 1
2
(τ−1z) =k})
=
X
y:N
←p
m+1+ 1
2
(y)=k
µc(τy ) =
X
y:N
←p
m+1+ 1
2
(y)=k
µc+1(y) =µ c+1({N
←
p
m+1+ 1
2
(z) =k}).
Similar arguments hold forµ c({N
→
h
m+ 1
2
(z) =k}) andµ c({Nm+ 1
2
(z) =k}).□
We can also give results where we only change the parametercand not the quantity we wish to
understand the probability of.
SECOND CLASS PARTICLE BEHAVIOUR IN BLOCKING ASEP 9
Lemma 2.6.For anyc∈R,m,k∈Zwe have that,
(a)µ c−1({N
←
p
m+ 1
2
(z) =k}) = q−k
1+qc−m−1·µc({N
←
p
m+ 1
2
(z) =k})
(b)µ c−1({N
→
h
m+ 1
2
(z) =k}) =q k+m+1−c(1 +qc−m−1)·µ c({N
→
h
m+ 1
2
(z) =k})
(c)µ c−1({Nm+ 1
2
(z) =k}) =q k+m+1−c·µc({Nm+ 1
2
(z) =k}).
Proof.
(a) We have that,
µc−1({N
←
p
m+ 1
2
(z) =k}) =
X
z:N
←p
m+ 1
2
(z)=k
µc−1(z) =
X
z:N
←p
m+ 1
2
(z)=k
mY
j=−∞
q(c−1−j)zj
(1 +qc−1−j)
=
X
z:N
←p
m+ 1
2
(z)=k
q
−
mP
j=−∞
zj
(1 +qc−1−m)
mY
j=−∞
q(c−j)zj
1 +qc−j
= q−k
1 +qc−m−1·µc({N
←
p
m+ 1
2
(z) =k}).
(b) We have that,
µc−1({N
→
h
m+ 1
2
(z) =k}) =
X
z:N
→
h
m+ 1
2
(z)=k
µc−1(z)
=
X
z:N
→
h
m+ 1
2
(z)=k
∞Y
j=m+1
q(c−1−j)zj
1 +qc−1−j
=
X
z:N
→
h
m+ 1
2
(z)=k
∞Y
j=m+1
q(1−zj)(j−c+1)
q(j−c+1)(1 +qc−1−j)
=
X
z:N
→
h
m+ 1
2
(z)=k
q
∞P
j=m+1
(1−zj)
·qm+1−c(1 +qc−m−1)
∞Y
j=m+1
q(1−zj)(j−c)
q(j−c)(1 +qc−j)
=q k+m+1−c(1 +qc−m−1)·µ c({N
→
h
m+ 1
2
(z) =k}).
(c) We notice that,
µc−1({Nm+ 1
2
(z) =k}) =
X
k1,k2∈Z
µc−1({Nm+ 1
2
(z) =k}∩{N
←
p
m+ 1
2
(z) =k 1}∩{N
→
h
m+ 1
2
(z) =k 2})
=
X
k1,k2∈Z:
k2−k1=k
µc−1({N
←
p
m+ 1
2
(z) =k 1}∩{N
→
h
m+ 1
2
(z) =k 2})
=
X
k1,k2∈Z:
k2−k1=k
µc−1({N
←
p
m+ 1
2
(z) =k 1})·µ c−1({N
→
h
m+ 1
2
(z) =k 2}).
Using (a) and (b) we have that,
X
k1,k2:
k2−k1=k
µc−1({N
←
p
m+ 1
2
(z) =k 1})·µ c−1({N
→
h
m+ 1
2
(z) =k 2})
=
X
k1,k2:
k2−k1=k
q−k1
(1 +qc−m−1)·µc({N
←
p
m+ 1
2
(z) =k 1})·q k2+m+1−c(1 +qc−m−1)·µ c({N
→
h
m+ 1
2
(z) =k 2})
10 DANIEL ADAMS, M ´ARTON BAL´AZS, AND JESSICA JAY
=q k+m+1−c X
k1,k2:
k2−k1=k
µc({N
←
p
m+ 1
2
(z) =k 1})·µ c({N
→
h
m+ 1
2
(z) =k 2})
=q k+m+1−c·µc({Nm+ 1
2
(z) =k}).
□
Remark 2.7.We note that the proofs given in this section can be easily extended to give similar results
for all processes in the blocking family as defined by Bal´ azs and Bowen, [7].
Using the above results we will now find explicit formulae for the distribution ofN
←
p
• ,N
→
h
• anyN•
under the natural product blocking measureµ c.
Equation (1) gave the distribution underµ c of the conserved quantity about the site 0, that is,
µc({N=n}). By considering shifts of ASEP states we can find the distribution of the conserved quantity
about any sitem∈Z.
Lemma 2.8.For anyn,m∈Zandc∈R,
µc({Nm+ 1
2
=n}) = q
(n+m)(n+m+1)
2 −(n+m)c
∞P
ℓ=−∞
q
ℓ(ℓ+1)
2 −ℓc
Proof.As we saw in the proof of Corollary 2.5,N m+ 1
2
(z) =N m−1+ 1
2
(τz ). Thus we have that,Nm+ 1
2
(z) =
N(τmz). And as we have seen before, a left shift decreases the conserved quantity by 1 and so,N(τ mz) =
N(z )−m. Then, by (1) we have that,
µc({Nm+ 1
2
=n}) =µ c({N=n+m}) = q
(n+m)(n+m+1)
2 −(n+m)c
∞P
ℓ=−∞
q
ℓ(ℓ+1)
2 −ℓc
.
□
We now consider the probability under the blocking measure that there is somek∈Z ≥0 particles to
left of a sitem∈Z(inclusive).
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
Proof.Conditioning on sitemwe have that (fork≥1),
µc({N
←
p
m+ 1
2
(z) =k}) =µ c({N
←
p
m+ 1
2
(z) =k|z m = 0})µc
m(0) +µc({N
←
p
m+ 1
2
(z) =k|z m = 1})µc
m(1)
=µ c({N
←
p
m−1+ 1
2
(z) =k}) 1
1 +qc−m +µc({N
←
p
m−1+ 1
2
(z) =k−1}) qc−m
1 +qc−m.
We want to look atN
←
p
m+ 1
2
(z) notN
←
p
m−1+ 1
2
(z) so we use the result of Corollary 2.5:
µc({N
←
p
m−1+ 1
2
(z) =k}) =µ c+1({N
←
p
m+ 1
2
(z) =k}).
Hence,
µc({N
←
p
m+ 1
2
(z) =k}) =µ c+1({N
←
p
m+ 1
2
(z) =k}) 1
1 +qc−m +µc+1({N
←
p
m+ 1
2
(z) =k−1}) qc−m
1 +qc−m.
By Lemma 2.6,
µc+1({N
←
p
m+ 1
2
(z) =k}) =q k(1 +qc−m)µc({N
←
p
m+ 1
2
(z) =k}).
And so we have,
µc({N
←
p
m+ 1
2
(z) =k}) =µ c({N
←
p
m+ 1
2
(z) =k})q k +µc({N
←
p
m+ 1
2
(z) =k−1})q c−m+k−1.
Giving the recurrence relation,
µc({N
←
p
m+ 1
2
(z) =k}) = qk−1+c−m
1−q k µc({N
←
p
m+ 1
2
(z) =k−1})
SECOND CLASS PARTICLE BEHAVIOUR IN BLOCKING ASEP 11
which we solve by,
µc({N
←
p
m+ 1
2
(z) =k}) =
 kY
i=1
qi−1+c−m
1−q i
!
µc({N
←
p
m+ 1
2
(z) = 0})
=
kY
i=1
qi−1+c−m
1−q i ·
mY
j=−∞
1
1 +qc−j
= qk(c−m−1)+ k(k+1)
2
(q;q)k(−qc−m;q)∞
= qk(c−m)+ k(k−1)
2
(q;q)k(−qc−m;q)∞
.
□
Remark 2.9.An alternative proof of this result by considering two coupled ASEPs can be given. We will
see this in Section 3.3.
It is also natural to ask what is the distribution of this quantity given we consider a fixed conserved
quantityn∈Z, i.e. underν n the unique distribution on the irreducible component Ωn. First we give the
distribution of a single site under the conditional measureν n.
Lemma 2.10.For anyn,m∈Zwe have that,
νn({zm = 1}) = (q;q)∞
∞X
k=(m−n−1)+
q(k+1)(n−m+k+1)
(q;q)k(q;q)n−m+k+1
νn({zm = 0}) = (q;q)∞
∞X
k=(m−n)+
qk(n−m+k+1)
(q;q)k(q;q)n−m+k
.
Proof.By the product structure ofµ c, Corollary 2.3 and Theorem 1.1 we have that,
νn({zm = 1}) =µ c(zm = 1|N(z ) =n)
= µc({zm = 1}T{N(z ) =n})
µc({N(z ) =n})
=
µc({zm = 1}T{Nm+ 1
2
(z) =n−m})
µc({N(z ) =n})
=
∞X
k=(m−n−1)+
µc({zm = 1}T{N
←
p
m−1+ 1
2
(z) =k} T{N
→
h
m+ 1
2
(z) =n−m+k+ 1})
µc({N(z ) =n})
=
∞X
k=(m−n−1)+
µc
m(1)µc({N
←
p
m−1+ 1
2
(z) =k})µ c({N
→
h
m+ 1
2
(z) =n−m+k+ 1})
µc({N(z ) =n})
=
∞X
k=(m−n−1)+
µc
m(1)µc({N
←
p
m−1+ 1
2
(z) =k})µ 2m+1−c({N
←
p
m+ 1
2
(z) =n−m+k+ 1})
µc({N(z ) =n})
=
P
ℓ∈Z
q
ℓ(ℓ+1)
2 −ℓc
q
n(n+1)
2 −nc
· qc−m
(1 +qc−m)·
∞X
k=(m−n−1)+
qk(c+1−m)+ k(k−1)
2
(q;q)k(−qc+1−m;q)∞
· q(n−m+k+1)(m+1−c)+ (n−m+k+1)(n−m+k)
2
(q;q)n−m+k+1(−qm+1−c;q)∞
12 DANIEL ADAMS, M ´ARTON BAL´AZS, AND JESSICA JAY
=
X
ℓ∈Z
q
ℓ(ℓ+1)
2 −ℓc· qmc− m(m+1)
2
(−qc−m;q)∞(−qm+1−c;q)∞
∞X
k=(m−n−1)+
q(k+1)(n−m+k+1)
(q;q)n−m+k+1(q;q)k
.
Lemma A.1 gives us that,
q
mc−m(m+1)
2
(−qc−m;q)∞(−qm+1−c;q)∞
= 1
(−q1−c;q)∞(−qc;q)∞
.
The Jacobi Triple Product identity states that, forq,z∈Rsuch that|q|<1 andz̸= 0,
∞X
l=−∞
q
ℓ(ℓ+1)
2 zℓ = (q;q)∞(−qz;q)∞(−z−1;q)∞.
Then by settingz ·· =q−c we have that,
∞X
l=−∞
q
ℓ(ℓ+1)
2 −ℓc = (q;q)∞(−q1−c;q)∞(−qc;q)∞.(2)
Putting this together we find that,
νn({zm = 1}) = (q;q)∞
∞X
k=(m−n−1)+
q(k+1)(n−m+k+1)
(q;q)k(q;q)n−m+k+1
.
By similar reasoning we have that,
νn({zm = 0}) =
∞X
k=(m−n)+
µc
m(0)µc({N
←
p
m−1+ 1
2
(z) =k})µ c({N
→
h
m+ 1
2
(z) =n−m+k})
µc({N(z ) =n})
=
∞X
k=(m−n)+
µc
m(0)µc({N
←
p
m−1+ 1
2
(z) =k})µ 2m+1−c({N
←
p
m+ 1
2
(z) =n−m+k})
µc({N(z ) =n})
=
P
ℓ∈Z
q
ℓ(ℓ+1)
2 −ℓc
q
n(n+1)
2 −nc
· 1
(1 +qc−m)·
∞X
k=(m−n)+
qk(c+1−m)+ k(k−1)
2
(q;q)k(−qc+1−m;q)∞
· q(n−m+k)(m+1−c)+ (n−m+k)(n−m+k−1)
2
(q;q)n−m+k(−qm+1−c;q)∞
=
X
ℓ∈Z
q
ℓ(ell+1)
2 −ℓc· qmc− m(m+1)
2
(−qc−m;q)∞(−qm+1−c;q)∞
·
∞X
k=(m−n)+
qk(n−m+k+1)
(q;q)k(q;q)n−m+k
.
By Lemma A.1 and the Jacobi triple product identity, equation (2), we find that,
νn({zm = 0}) = (q;q)∞
∞X
k=(m−n)+
qk(n−m+k+1)
(q;q)k(q;q)n−m+k
.
□
Now we find the distribution of ASEP particles in a half infinite range underν n.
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
SECOND CLASS PARTICLE BEHAVIOUR IN BLOCKING ASEP 13
Proof.By definition (for anyc∈R),
νn({N
←
p
m+ 1
2
(z) =k}) =µ c({N
←
p
m+ 1
2
(z) =k}|{N(z ) =n}) =
µc({N
←
p
m+ 1
2
(z) =k}∩{N(z ) =n})
µc({N(z ) =n}) .
We notice that,
{N
←
p
m+ 1
2
(z) =k}∩{N(z ) =n}={N
←
p
m+ 1
2
(z) =k}∩{N m+ 1
2
(z) =n−m}
={N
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
Since both the number of particles to the left and holes to the right of (m+ 1
2) must be positive we see
thatν n({N
←
p
m+ 1
2
(z) =k}) is only well defined fork≥max{m−n,0}.
Sinceµ c is a product measure we have that,
νn({N
←
p
m+ 1
2
(z) =k}) =
µc({N
←
p
m+ 1
2
(z) =k})·µ c({N
→
h
m+ 1
2
(z) =n−m+k})
µc({N(z ) =n}) .
By Corollary 2.3 that is,
νn({N
←
p
m+ 1
2
(z) =k}) =
µc({N
←
p
m+ 1
2
(z) =k})·µ 2m+1−c({N
←
p
m+ 1
2
(z) =n−m+k})
µc({N(z ) =n}) .
Theorem 1.1 and equation (1) give,
νn({N
←
p
m+ 1
2
(z) =k}) =
P
ℓ∈Z
q
ℓ(ℓ+1)
2 −ℓc·qk(n−m+k)− m(m+1)
2 +mc
(q;q)k(−qc−m;q)∞(q;q)n−m+k(−qm+1−c;q)∞
.
Now we can use Lemma A.1 and find that,
νn({N
←
p
m+ 1
2
(z) =k}) =
P
ℓ∈Z
q
ℓ(ℓ+1)
2 −ℓc·qk(n−m+k)
(q;q)k(q;q)n−m+k(−q1−c;q)∞(−qc;q)∞
.
Finally the Jacobi triple product identity, equation (2) gives us that,
νn({N
←
p
m+ 1
2
(z) =k}) = qk(n−m+k)(q;q)∞
(q;q)k(q;q)n−m+k
.
□
We also consider the probability under the blocking measure that there is somekparticles in between
two sites.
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
 ˆm2
k

q
.
Proof.Firstly, let us consider the cases wherek= 0 ork= ˆm 2. These cases are directly computable
since there is only 1 state in each case for whichN
←
p
m2−1+ 1
2
(z)−N
←
p
m1+ 1
2
(z) =k. Ifk= 0 then the state
is such that all the sites in [m 1 + 1,m 2−1] are empty and so,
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
(z) = 0}) = 1
m2−1Q
i=m1+1
(1 +qc−i)
= 1
ˆm2Q
i=1
(1 +qc−m2+i)
= 1
(−qc−m2+1;q) ˆm2
.(3)
Ifk= ˆm 2 then the state is such that all the sites in [m 1 + 1,m 2−1] are full and so,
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
(z) = ˆm2}) =
m2−1Y
i=m1+1
qc−i
(1 +qc−i) = q ˆm2(c+1−m2)+ ˆm2 ( ˆm2−1)
2
(−qc−m2+1;q) ˆm2
.(4)
14 DANIEL ADAMS, M ´ARTON BAL´AZS, AND JESSICA JAY
Now, let us considerk∈{1,...,ˆm 2−1}, we see that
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
(z) =k})
=µc({N
←
p
m2−1+ 1
2
(z)−N
←
p
m1+ 1
2
(z) =k|z m2−1 = 0})·µ c
m2−1(0)
+µc({N
←
p
m2−1+ 1
2
(z)−N
←
p
m1+ 1
2
(z) =k|z m2−1 = 1})·µ c
m2−1(1)
=µc({N
←
p
m2−2+ 1
2
(z)−N
←
p
m1+ 1
2
(z) =k})· 1
1 +qc−m2+1
+µc({N
←
p
m2−2+ 1
2
(z)−N
←
p
m1+ 1
2
(z) =k−1})· qc−m2+1
1 +qc−m2+1.(5)
We now show thatµ c({N
←
p
m2−1+ 1
2
(z)−N
←
p
m1+ 1
2
(z) =k}) = qk(c+1−m2 )+ k(k−1)
2
(−qc−m2 +1;q) ˆm2
 ˆm2
k

q
satisfies (5). This
formula is inspired by a combinatorial argument using integer partitions. As additional material this
argument is given in Appendix B but those parts are not needed for any of the proofs in this article,
since these are self-contained and purely probabilistic.
Start with the RHS of (5),
1
1 +qc−m2+1

µc({N
←
p
m2−2+ 1
2
(z)−N
←
p
m1+ 1
2
(z) =k}) +q c−m2+1·µc({N
←
p
m2−2+ 1
2
(z)−N
←
p
m1+ 1
2
(z) =k−1})

= 1
1 +qc−m2+1
 
qk(c+2−m2)+ k(k−1)
2
(−qc−m2+2;q) ˆm2−1
 ˆm2−1
k

q
+qc−m2+1q(k−1)(c+2−m2)+ (k−1)(k−2)
2
(−qc−m2+2;q) ˆm2−1
 ˆm2−1
k−1

q
!
= qk(c+1−m2)+ k(k−1)
2
(−qc−m2+1;q) ˆm2
 
qk
 ˆm2−1
k

q
+
 ˆm2−1
k−1

q
!
.
Using theq-binomial analogue of Pascal’s identity (Lemma A.2) we have that,
qk

ˆm2−1
k

q
+

ˆm2−1
k−1

q
=
 ˆm2
k

q
.
Thus (5) holds withµ c({N
←
p
m2−1+ 1
2
(z)−N
←
p
m1+ 1
2
(z) =k}) = qk(c+1−m2 )+ k(k−1)
2
(−qc−m2 +1;q) ˆm2

ˆm2
k

q
.
To complete the proof we first notice that the boundary conditions given by (3) and (4) conform with
the solution above and show that with the recursion (5) the distribution is completely fixed. To find the
value ofµ c({N
←
p
m2−1+ 1
2
(z)−N
←
p
m1+ 1
2
(z) =k}) at a point ( ˆm2,k) the recursion (5) requires values at the
points ( ˆm2−1,k) and ( ˆm2−1,k−1). Using the recursion iteratively we arrive to the boundary points
(x,x) and (x,0) for anyx∈{1,...,k}. The former case is handled by (4) and the latter by (3).□
Remark 2.11.Notice that Theorem 1.1 can be seen by takingm ·· =m 2−1 and the limit asm 1→−∞
in Lemma 1.3. This gives it yet another alternative proof.
Again it is natural to ask what is the distribution of this quantity underν n?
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

ˆm2
k

q
·
∞X
j=(m2−1−n−k)+
qj(n+1−m2+k+j)+ ˆm2j
(q;q)j(q;q)n+1−m2+k+j
.
Proof.By definition (for anyc∈R),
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
(z) =k}) =µ c({N
←
p
m2−1+ 1
2
(z)−N
←
p
m1+ 1
2
(z) =k}|{N(z ) =n})
=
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
(z) =k}∩{N(z ) =n})
µc({N(z ) =n}) .
SECOND CLASS PARTICLE BEHAVIOUR IN BLOCKING ASEP 15
We notice that any statez that satisfies the event,
{N
←
p
m2−1+ 1
2
(z)−N
←
p
m1+ 1
2
(z) =k}∩{N(z ) =n},
is such that for somej,
{N
→
h
m2−1+ 1
2
=n+ 1 +k+j−m 2}∩{N
←
p
m2−1+ 1
2
(z)−N
←
p
m1+ 1
2
(z) =k}∩{N
←
p
m1+ 1
2
(z) =j}.
Since the number of particles to the left ofm 1 + 1
2 and the number of holes to the right ofm 2−1 + 1
2
must both be positive we see that ifN
←
p
m2−1+ 1
2
(z)−N
←
p
m1+ 1
2
(z) =kthenj≥(m 2−n−1−k) +.
Sinceµ c is a product measure we have that,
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
= 1
µc({N(z ) =n})
∞X
j=(m2−n−1−k)+
µc({N
→
h
m2−1+ 1
2
=n+ 1 +k+j−m 2})
·µc({N
←
p
m2−1+ 1
2
(z)−N
←
p
m1+ 1
2
(z) =k})·µ c({N
←
p
m1+ 1
2
(z) =j}).
By Corollary 2.3 that is,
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
= 1
µc({N(z ) =n})
∞X
j=(m2−n−1−k)+
µ2m2−1−c({N
←
p
m2−1+ 1
2
=n+ 1 +k+j−m 2})
·µc({N
←
p
m2−1+ 1
2
(z)−N
←
p
m1+ 1
2
(z) =k})·µ c({N
←
p
m1+ 1
2
(z) =j}).
Theorem 1.1, Lemma 1.3 and equation (1) give,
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
=
P
ℓ∈Z
q
ℓ(ℓ+1)
2 −ℓc
q
n(n+1)
2 −nc
·
∞X
j=(m2−n−1−k)+
q(n+1+k+j−m 2)(m2−c)+ (n+1+k+j−m2 )(n+k+j−m2 )
2
(q;q)n+1+k+j−m 2(−qm2−c;q)∞
· qj(c−m1)+ j(j−1)
2
(q;q)j(−qc−m1;q)∞
· qk(c+1−m2)+ k(k−1)
2
(−qc−m2+1;q) ˆm2
·

ˆm2
k

q
=
qk(n+1+k−m2)+(m2−1)c− m2 (m2−1)
2
P
ℓ∈Z
q
ℓ(ℓ+1)
2 −ℓc
(−qc−m2+1;q) ˆm2(−qc−m1;q)∞(−qm2−c;q)∞
·
 ˆm2
k

q
·
∞X
j=(m2−1−n−k)+
qj(n−m1+k+j)
(q;q)j(q;q)n+1−m2+k+j
.
We notice that,
(−qc−m2+1;q) ˆm2(−qc−m1;q)∞ = (−qc−m2+1;q)∞.
So by Lemma A.1 withm ·· =m 2−1 we find that,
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
=
qk(n+1+k−m2)P
ℓ∈Z
q
ℓ(ℓ+1)
2 −ℓc
(−q1−c;q)∞(−qc;q)∞
·

ˆm2
k

q
·
∞X
j=(m2−1−n−k)+
qj(n−m1+k+j)
(q;q)j(q;q)n+1−m2+k+j
=
qk(n+1+k−m2)P
ℓ∈Z
q
ℓ(ℓ+1)
2 −ℓc
(−q1−c;q)∞(−qc;q)∞
·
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
16 DANIEL ADAMS, M ´ARTON BAL´AZS, AND JESSICA JAY
Finally the Jacobi triple product identity, equation (2), gives,
P
ℓ∈Z
qℓ(ℓ+1)−ℓc
(−q1−c;q)∞(−qc;q)∞
= (q;q)∞.
Thus,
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
□
Remark 2.12.It seems that this can not be simplified further. The sum,
∞X
j=(m2−1−n−k)+
qj(n+1−m2+k+j)+ ˆm2j
(q;q)j(q;q)n+1−m2+k+j
looks very similar to the sum in the Durfee rectangles identity, in fact if theq jˆm2 factor was not there it
could be simplified using the Durfee rectangles identity (see Theorem 1.10).
