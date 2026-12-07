---
doc_id: arxiv-1601.08181v3
doc_title: "LOCAL MIRROR SYMMETRY AND THE SUNSET FEYNMAN INTEGRAL"
section_id: sec-026-73-on-the-local-gromov-witten-numbers
section_title: "On the local Gromov-Witten numbers"
section_number: 7.3
pages: 58-60
source_pdf: arxiv-1601.08181v3.pdf
source_sha256: 85aaa63b54897a5c
toc_source: outline
doc_brief: "LOCAL MIRROR SYMMETRY AND THE SUNSET FEYNMAN INTEGRAL — — We study the sunset Feynman integral deﬁned as the scalar two-point self-energy at two-loop order in a two dimensional space-time."
---
N𝓁1,𝓁2,𝓁3 (cf. (6.32)), note ﬁrst that symmetries ofP∆ immediately imply that for any
σ∈S3,
N𝓁 =Nσ(𝓁).
We also know that
N100 +N010 +N001 = 6,
as this is the number of “anticanonical-degree-one” rational curves onP∆ (the six toric
boundary components).
The symmetries also force the prepotentialΦloc = (2πi)R1 to be symmetric in the
τi = (2πi)R(i)
0 (i = 1, 2, 3). Indeed, this is already recorded in (6.33), which combined
with (7.12) and (7.13) becomes
(2πi) ˆR1 = 3 ˆR2
0 + 2
(∑
Li
)
ˆR0−
∑
𝓁>0
𝓁N𝓁 ˆQ𝓁, (7.23)
59
where ˆQ =e ˆR0, and
N𝓁 :=
∑
|𝓁|=𝓁
N𝓁ξ2𝓁. (7.24)
But since∇δs[ ˆR] = [ω], we have immediatelyδs ˆR1 =π1 and δs ˆR0 =π0, so that
(2πi)∂2 ˆR1
∂ ˆR2
0
= (2πi) ∂
∂ ˆR0
π1
π0
= Y⊖
π3
0
. (7.25)
Putting together the expressions of the Yukawa coupling (7.7), the periodπ0 and the
coeﬃcientsβm in (7.8), for ˆR0 in (7.15), the expansion ofˆR1 in (7.23) and (7.25) now
yields the
Proposition 7.6. — In a neighborhood ofs = 0 ( ˆQ = 0), we have
6−
∑
𝓁>0
𝓁3N𝓁 ˆQ𝓁 = 6− 4(ξ2
1 +ξ2
2 +ξ2
3)s + 2µ1µ2µ3µ4s2
(
1 +∑
m>0βmsm)3∏4
i=1(1−µ2
is)
,
where ˆQ =−s exp
{∑
m>0
βmsm
m
}
.
We may use Proposition 7.6 to recover theN𝓁, as well as the local “instanton num-
bers”n𝓁 deﬁned by the Aspinwall-Morrison formula [AM, Vo]
N𝓁1,𝓁2,𝓁3 =
∑
d|𝓁1,𝓁2,𝓁3
1
d3n𝓁1
d ,𝓁2
d ,𝓁3
d
.
As far as we computed, the latter are integers:
𝓁 (100)
k>0
(k00) (110) (210) (111) (310) (220) (211) (221)
N𝓁 2 2/k3 −2 0 6 0 −1/4 −4 10
n𝓁 2 0 −2 0 6 0 0 −4 10
𝓁 (410) (320) (311) (510) (420) (411) (330) (321) (222)
N𝓁 0 0 0 0 0 0 −2/27 −1 −189/4
n𝓁 0 0 0 0 0 0 0 −1 −48
Finally, we note that the Gromov-Witten invariants appear directly in the Feynman
integral, as follows. Write−s−1I⊖ =−s−1˜I⊖ +∑3
i=1Li˜π(i)
1 , and apply∂ ˆR0 to (7.23) to
have
(2πi)π1
π0
= 6 ˆR0 + 2
3∑
i=1
Li−
∑
𝓁>0
𝓁2N𝓁 ˆQ𝓁.
60 SPENCER BLOCH, MATT KERR & PIERRE V ANHOVE
The contribution ˜I⊖ to the Feynman integral read
−s−1˜I⊖(s) = 2πi⟨ ˆR,ω⟩ = 2πi(π1 ˆR0−π0 ˆR1) (7.26)
=π0
(
2πiπ1
π0
ˆR0− 2πi ˆR1
)
,
which using π1/π0 = δs ˆR1/δs ˆR0 = ∂ ˆR1/∂R0 leads to the expression as a Legendre
transform of ˆR1
˜I⊖(s) =−s 2πiπ0
(
∂ ˆR1
∂ ˆR0
ˆR0− ˆR1
)
. (7.27)
This expression has the expansion
˜I⊖(s) =−sπ 0
{
3 ˆR2
0 +
∑
𝓁>0
𝓁(1−𝓁 ˆR0)N𝓁 ˆQ𝓁
}
, (7.28)
The occurrence of the Gromov-Witten numbers in this Feynman integral seems to be
novel.
