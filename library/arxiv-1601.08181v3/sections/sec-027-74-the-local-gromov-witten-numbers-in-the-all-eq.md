---
doc_id: arxiv-1601.08181v3
doc_title: "LOCAL MIRROR SYMMETRY AND THE SUNSET FEYNMAN INTEGRAL"
section_id: sec-027-74-the-local-gromov-witten-numbers-in-the-all-eq
section_title: "The local Gromov-Witten numbers in the all equal masses case"
section_number: 7.4
pages: 60-62
source_pdf: arxiv-1601.08181v3.pdf
source_sha256: 85aaa63b54897a5c
toc_source: outline
doc_brief: "LOCAL MIRROR SYMMETRY AND THE SUNSET FEYNMAN INTEGRAL — — We study the sunset Feynman integral deﬁned as the scalar two-point self-energy at two-loop order in a two dimensional space-time."
---
all equal masses case. —In this subsection we compute the local Gromov-Witten
invariants for the all equal masses case. The family of elliptic curvesE⊖ :={xyz−
s(x +y +z)(xy +xz +yz) = 0|(x,y,z )∈ P2} deﬁnes a pencil of elliptic curves inP2
corresponding to a modular family of elliptic curvesf :E⊖→X1(6) ={τ∈ C|ℑm(τ)>
0}/Γ1(6) (see [BV]).
7.4.1. The local Gromov-Witten numbers. —In this case Proposition 7.6 applied to
the caseξ1 =ξ2 =ξ3 = 1 implies that
6−
∑
𝓁≥1
𝓁3N𝓁 ˆQ𝓁 = 6
(9s− 1)(s− 1)π3
0
, (7.29)
where the holomorphic period (abouts = 0) of (7.8) reads
π0 =
∑
𝓁≥0
s𝓁
∑
p1+p2+p3=𝓁
( 𝓁!
p1!p2!p3!
)2
. (7.30)
and ˆQ = exp( ˆR0) where ˆR0 in (7.12) satisﬁessdR0/ds =π0 and reads
R0 = iπ + logs +
∑
𝓁>0
s𝓁
𝓁
∑
p1+p2+p3=𝓁
( 𝓁!
p1!p2!p3!
)2
. (7.31)
Taking fors the Hauptmodul used in [BV]
s⊖(q)−1 = 9 + 72η(q2)
η(q3)
(η(q6)
η(q)
)5
(7.32)
61
we have
π0(q) = 1
4
θ3
2(q)
θ2(q3) (7.33)
and
ˆR0(q) = iπ + logq−
∑
n≥1
(−1)n−1
(−3
n
)
nLi1 (qn) , (7.34)
where
(−3
n
)
= 0, 1,−1 for n≡ 0, 1, 2 mod 3 .
From (7.29) we compute the local Gromov-Witten numbersN𝓁
N𝓁/6 = 1,−7
8, 28
27,−135
64 , 626
125,−751
54 , 14407
343 ,−69767
512 , 339013
729 ,−827191
500 , (7.35)
8096474
1331 ,−367837
16 , 195328680
2197 ,−137447647
392 , 4746482528
3375 ,
− 23447146631
4096 , 115962310342
4913 ,−574107546859
5832 , 2844914597656
6859 ,
− 1410921149451
800 , 10003681368433
1323 ,...
or introducingn𝓁 the virtual number of degree𝓁 rational curves using the Aspinwall-
Morrison multiple cover formula [AM, Vo]
N𝓁 =
∑
d|𝓁
1
d3n𝓁
d
(7.36)
we have
nk/6 = 1,−1, 1,−2, 5,−14, 42,−136, 465,−1655, 6083,−22988, (7.37)
88907,−350637, 1406365,−5724384, 23603157,−98440995,
414771045,−1763651230, 7561361577,−32661478080,
142046490441,−621629198960, 2736004885450,
− 12105740577346, 53824690388016,...
7.4.2. Comparing the two expansions. — We will show how to relate theq and Q
expansions using a Γ1(6) modular transformation. In the all equal masses case the
sunset integral was given by [BV]
I⊖(s)≡ ϖr
π E⊖(q) mod period, (7.38)
withE⊖(q) given in (3.75). The expression is modulo periods of the elliptic curve, and
ϖr is the real period on the real axiss> (ξ1 +ξ2 +ξ3)−2 given in (3.14).
The all equal masses case the sunset integral is equal to˜I⊖ in (7.28)
I⊖(s)≡−s
(
π0 ˆR1−π1 ˆR0
)
mod period (7.39)
62 SPENCER BLOCH, MATT KERR & PIERRE V ANHOVE
whereπ0 is the holomorphic period arounds = 0 andπ1 is the other non-holomorphic
period in (7.19), and ˆR1 is such thatsd ˆR1/ds = π1 of (7.23). The modular transfor-
mations τ→− 1/(6τ) maps the periods as
ϖr(−1/(6τ)) =−6s⊖(τ)(2iπτ )π0(τ);
π1(−1/6τ) = 3τ− 1
6 s⊖(τ)−1ϖr(τ).
(7.40)
The same modular transformation applied to the sunset integral leads to the relation
between the elliptic dilogarithmE⊖(q) and the regulator period
36iτE⊖(−1/(6τ)) =π2 + 3iπ log(−q) + 3
(
ˆR1(τ)− ∂ ˆR1
∂ ˆR0
ˆR0
)
. (7.41)
This shows thatE⊖(q) is the Legendre transform ofˆR1(q) as expected from the general
diﬀerent masses case in (7.27). Using theq-expansion given above and using that
∂ ˆR1/∂ ˆR0 = log(−q) we have
ˆR1(q)− ∂ ˆR1
∂ ˆR0
ˆR0 =−1
2 log(−q)2 (7.42)
+
∑
n≥1

∑
d|n
(−1)dd2
(−3
d
)
Li2 (qn) .
PART IV
APPENDICES
A
