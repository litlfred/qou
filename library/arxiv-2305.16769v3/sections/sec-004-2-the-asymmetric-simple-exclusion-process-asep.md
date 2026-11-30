---
doc_id: arxiv-2305.16769v3
doc_title: "Second Class Particle Behaviour in Blocking ASEP"
section_id: sec-004-2-the-asymmetric-simple-exclusion-process-asep
section_title: "The asymmetric simple exclusion process (ASEP)"
section_number: 2
pages: 5-7
source_pdf: arxiv-2305.16769v3.pdf
source_sha256: e835e1f04cdca4f7
toc_source: outline
doc_brief: "Second Class Particle Behaviour in Blocking ASEP — We consider any fixedd∈Z >0 number of second class particles in the asymmetric simple exclusion process (ASEP), constructed via a basic coupling of"
---
The Asymmetric Simple Exclusion Process (ASEP) is a well known nearest neighbour particles system,
introduced by Spitzer [28]. In this paper we will consider ASEP on some state space Ω⊂{0,1} Z.
To define Ω we consider the following functionsN
←
p
m+ 1
2
,N
→
h
m+ 1
2
:{0,1} Z→Z≥0∪{∞}for anym∈Z
defined by,
N
←
p
m+ 1
2
(η)·· =
mX
i=ℓ
ηi andN
→
h
m+ 1
2
(η)·· =
rX
i=m+1
(1−η i),
that is the number of ‘particles’ to the left and ‘holes’ to right ofm+ 1
2 respectively. Whenm= 0 we
simplify notation toN
←
p andN
→
h . Then Ω is given by,
Ω·· ={η ∈{0,1,} Z :N
←
p (η)<∞and
→
h <∞}.
6 DANIEL ADAMS, M ´ARTON BAL´AZS, AND JESSICA JAY
The process evolves by particles attempting to make nearest neighbour jumps. Below we give the
Markov generator for this process. First we defineη (i,j) denote the state reached fromη ∈Ω by a particle
jumping from siteito sitej(when this is possible), that is,

η(i,j)

k
=



ηk ifk̸=i,j
ηi−1 ifk=i
ηj + 1 ifk=j.
Then the generator is of the form,
(Lφ) (η) =
r−1X
i=ℓ
n
ηi(1−η i+1)

φ(η(i,i+1))−φ(η )

+qηi+1(1−η i)

φ(η(i+1,i))−φ(η )
o
for some cylinder functionφ: Ω→Rand some asymmetry parameterq∈(0,1).
ASEP has a one parameter family of reversible stationary measures, known as blocking measures,
which were first found by Liggett in 1976 [26] (Theorem 1.4). The natural product blocking measure for
anyc∈Ris given by,
µc(η) =
∞Y
i=−∞
q−(i−c)ηi
1 +q−(i−c) =
0Y
i=−∞
q−(i−c)ηi
1 +q−(i−c)
∞Y
i=1
q(i−c)(1−ηi)
1 +q (i−c) .
The state space is not irreducible but decomposes into irreducible components according to a conserved
quantity. For anym∈Zthe quantity,
Nm+ 1
2
(η)·· =N
→
h
m+ 1
2
(η)−N
←
p
m+ 1
2
(η) =
∞X
i=m+1
(1−η i)−
mX
i=−∞
ηi
is finite by definition and conserved by the dynamics of the process. As before whenm= 0 we simplify
notation toN. Then,
Ω =
[
n∈Z
Ωn where Ω n·· ={η ∈Ω :N(η ) =n}.
We note that the left shift operator,τsuch that (τη )i =η i+1, defines a bijection Ω n τ
− →Ωn−1 (i.e if
η∈Ω n then,N(τη ) =n−1).
We can then find the unique stationary distribution on Ω n,
νn(·)·· =µ c(·|N(·) =n) = µc(·)I{·∈Ω n}
µc({N=n}) .
The results of [26] (Theorem 1.4) and [7] (Corollary 6.2 and Equation 6.2) give us that,
µc({N=n}) = q
n(n+1)
2 −nc
∞P
ℓ=−∞
q
ℓ(ℓ+1)
2 −ℓc
,(1)
and so,
νn(η) =
∞P
ℓ=−∞
q
ℓ(ℓ+1)
2 −ℓc
q
n(n+1)
2 −nc
0Y
i=−∞
q−(i−c)ηi
1 +q−(i−c)
∞Y
i=1
q(i−c)(1−ηi)
1 +qi−c ·I{N(η ) =n}.
Note that this is in fact independent of the parameterc.
It is natural to ask about the distribution of the number of particles or holes in a certain region of
sites under bothµ c andν n. In Section 2.2 we will answer this for any half-infinite or finite range of sites.
Before this we will prove a particle-hole symmetry for ASEP which will allow us to compare the number
of particles to the left of a site with the number of holes to the right (Corollary 2.3).
SECOND CLASS PARTICLE BEHAVIOUR IN BLOCKING ASEP 7
