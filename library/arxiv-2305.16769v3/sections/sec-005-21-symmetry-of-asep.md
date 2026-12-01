---
doc_id: arxiv-2305.16769v3
doc_title: "Second Class Particle Behaviour in Blocking ASEP"
section_id: sec-005-21-symmetry-of-asep
section_title: "Symmetry of ASEP"
section_number: 2.1
pages: 7-8
source_pdf: arxiv-2305.16769v3.pdf
source_sha256: e835e1f04cdca4f7
toc_source: outline
doc_brief: "Second Class Particle Behaviour in Blocking ASEP — We consider any fixedd∈Z >0 number of second class particles in the asymmetric simple exclusion process (ASEP), constructed via a basic coupling of"
---
The following lemma gives a precise symmetry between the particles and holes in ASEP.
Lemma 2.1.Letη be an ASEP with right drift and blocking measure (for anyc∈R),
µc(η) =
∞Y
i=−∞
q−(i−c)ηi
1 +q−(i−c).
Consider the process given byˆη·· = 1−η . This process is an ASEP with left drift on the state space
ˆΩ·· ={z ∈{0,1} Z :
∞X
i=1
zi,
0X
i=−∞
(1−z i)<∞}
and has stationary measure (for anyc∈R),
ˆµc(ˆη) =
∞Y
i=−∞
q(i−c)ˆηi
1 +qi−c.
LetN
→
p
m+ 1
2
(z)·· =
∞P
i=m+1
zi. Then for anym∈Z,k∈Z ≥0, andc∈R,
µc({N
→
h
m+ 1
2
(z) =k}) = ˆµc({N
→
p
m+ 1
2
(z) =k}).
Proof.By definition of ˆη, particles in ˆηmove like holes inη . That is, particles jump to the left at rate 1
and to the right at rateq, unless the jump is blocked. Thus, the probability there is a particle at sitei,
is exactly the probability that there isn’t inη and similarly for when there isn’t a particle in ˆη . So we
have that ˆµc =N
i∈Z
ˆµc
i given by,
ˆµc
i(1) =µ c
i(0) = 1
1 +q−(i−c) = qi−c
1 +qi−c
ˆµc
i(0) =µ c
i(1) = q−(i−c)
1 +q−(i−c) = 1
1 +qi−c
is reversible stationary for this ASEP with left drift. Hence if we define,N
→
p
m+ 1
2
(z) ·· =
∞P
i=m+1
zi, it
immediately follows that for anym∈Z,k∈Z ≥0, andc∈R,
µc({N
→
h
m+ 1
2
(z) =k}) = ˆµc({N
→
p
m+ 1
2
(z) =k}).
□
We will now see that considering particles to the right of saym+ 1
2 in ˆηis similar to considering
particles to the left ofm+ 1
2 inη .
Lemma 2.2.For anym∈Z,k∈Z ≥0, andc∈R,
ˆµc({N
→
p
m+ 1
2
(z) =k}) =µ 2m+1−c({N
←
p
m+ 1
2
(z) =k}).
Proof.We have that,
ˆµc({N
→
p
m+ 1
2
(z) =k}) =
X
z∈ˆΩ:
∞P
i=m+1
zi=k
∞Y
i=m+1
ˆµc
i(zi) =
X
z∈ˆΩ:
∞P
i=m+1
zi=k
∞Y
i=0
ˆµc
m+1+i(zm+1+i)
and
µ2m+1−c({N
←
p
m+ 1
2
(z) =k}) =
X
z∈Ω:
mP
i=−∞
zi=k
mY
i=−∞
µ2m+1−c
i (zi) =
X
z∈Ω:
mP
i=−∞
zi=k
∞Y
i=0
µ2m+1−c
m−i (zm−i).
8 DANIEL ADAMS, M ´ARTON BAL´AZS, AND JESSICA JAY
We see that fori≥0 the marginalsµ 2m+1−c
m−i and ˆµc
m+1+i agree, forz∈{0,1}
µ2m+1−c
m−i (z) = q−(m−i−(2m+1−c))z
1 +q−(m−i−(2m+1−c)) = q(m+1+i−c)z
1 +qm+1+i−c = ˆµc
m+1+i(z).
Thus for anym∈Z,k∈Z ≥0 andc∈R,
ˆµc({N
→
p
m+ 1
2
(z) =k}) =µ 2m+1−c({N
←
p
m+ 1
2
(z) =k}).
□
By combining Lemmas 2.1 and 2.2 we have the following result.
Corollary 2.3.For anym∈Z,k∈Z ≥0, andc∈R,
µc({N
→
h
m+ 1
2
(z) =k}) =µ 2m+1−c({N
←
p
m+ 1
2
(z) =k}).
