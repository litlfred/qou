---
doc_id: arxiv-2305.16769v3
doc_title: "Second Class Particle Behaviour in Blocking ASEP"
section_id: sec-007-23-combinatorial-identities-coming-from-asep
section_title: "Combinatorial Identities coming from ASEP"
section_number: 2.3
pages: 16-18
source_pdf: arxiv-2305.16769v3.pdf
source_sha256: e835e1f04cdca4f7
toc_source: outline
doc_brief: "Second Class Particle Behaviour in Blocking ASEP — We consider any fixedd∈Z >0 number of second class particles in the asymmetric simple exclusion process (ASEP), constructed via a basic coupling of"
---
Certain probabilistic questions for blocking family interacting particle systems, such as stationarity
and equivalences between systems, lead to proofs of identities of combinatorial significance. For example,
in 2018 Bal´ azs and Bowen [7] gave a probabilistic proof of the Jacobi triple product identity using the
Exclusion - Zero-range correspondence. Also, in 2022 Bal´ azs, Fretwell and Jay [8] found new 3-variable
combinatorial identities as well as known identities by considering the family of 0-1-2 blocking particle
systems and also thek-Exclusion process. Here we see that other well-known combinatorial identities with
interpretations in terms of integer partitions (explained in Section 4) can be explained probabilistically
by considering certain quantities for ASEP.
By considering the symmetry between particles and holes for the asymmetric simple exclusion process
we can give a probabilistic interpretation to a well-known identity from the theory of integer partitions,
the Durfee rectangles identity.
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
Proof.It is clear by definition ofN(·) that,
µc({N(z ) =n}) =
∞X
k=max{−n,0}
µc({N
→
h (z) =n+k})·µ c({N
←
p (z) =k}).
By (1) as well as Theorem 1.1 and Corollary 2.3 (form= 0) we have that,
q
n(n+1)
2 −nc
∞P
ℓ=−∞
q
ℓ(ℓ+1)
2 −ℓc
=
∞X
k=max{−n,0}
q−(n+k)c+ (n+k)(n+k+1)
2
(−q1−c;q)∞(q;q)n+k
· qk(c−1)+ k(k+1)
2
(−qc;q)∞(q;q)k
=
∞X
k=max{−n,0}
q
n(n+1)
2 +k(n+k)−nc
(−q1−c;q)∞(q;q)n+k(−qc;q)∞(q;q)k
.
By using the Jacobi triple product identity, equation 2, we find that,
1
(q;q)∞
=
∞X
k=max{−n,0}
qk(n+k)
(q;q)n+k(q;q)k
.
□
SECOND CLASS PARTICLE BEHAVIOUR IN BLOCKING ASEP 17
Remark 2.13.Notice that if we instead considerµ c({Nm+ 1
2
(z) =n}) for anym∈Zwe prove the same
identity. This is sincemis just a shift for the the state and the factors involvingmcancel out. Also
since the particle-hole symmetry was used to findν n({N
←
p
m+ 1
2
(z) =k}) in Theorem 1.2, if we sum this
distribution overkwe again recover the Durfee rectangles identity.
By considering the distribution of a single site underν n (Lemma 2.10) we find a combinatorial identity
that seems to be related to the Durfee rectangle identity.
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
Proof.Clearly for anyn∈Z,
νn({z1 = 1}) +νn({z1 = 0}) = 1.
By Lemma 2.10 and rearranging we find that,
X
k=max{−n,0}
q(k+1)(n+k)
(q;q)k(q;q)n+k
+
X
k=max{1−n,0}
qk(n+k)
(q;q)k(q;q)n−1+k
= 1
(q;q)∞
.
□
We now demonstrate that two other well-known combinatorial identities (Euler’s identity and the
q-Binomial Theorem) arise as consequences of Theorem 1.1 and Lemma 1.3.
Theorem 1.12. Euler’s Identity(for example see equation E1 in Andrews [2])
Forq∈(0,1)andz∈R >0,
∞X
k=0
q
k(k−1)
2 zk
(q;q)k
= (−z;q)∞.
Proof.For anym∈Zandc∈Rit is clear that,
∞P
k=0
µc({N
←
p
m(z) =k}) = 1.By Theorem 1.1, that is
∞X
k=0
qk(c−m)q
k(k−1)
2
(q;q)k(−qc−m;q)∞
= 1.
If we letz:=q c−m and rearrange we find Euler’s identity,
∞X
k=0
q
k(k−1)
2 zk
(q;q)k
= (−z;q)∞.
□
We also see theq-Binomial Theorem:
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
Proof.For anym 1 <m 2∈Zandc∈Rit is clear that,
m2−m1−1P
k=0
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
(z) =k}) = 1.
By Lemma 1.3, that is
m2−m1−1X
k=0
qk(c+1−m2)q
k(k−1)
2
(−qc+1−m2;q)m2−m1−1
m2−m 1−1
k

q
= 1.
18 DANIEL ADAMS, M ´ARTON BAL´AZS, AND JESSICA JAY
Now if we letz:=q c+1−m2,m:=m 2−m 1−1 and rearrange we have theq-binomial theorem,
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
□
All of these proofs are purely probabilistic. In Appendix B we give alternative, combinatorial proofs
to Theorem 1.1 and Lemma 1.3 which shed light on why we should expect combinatorial identities from
these probabilistic questions.
