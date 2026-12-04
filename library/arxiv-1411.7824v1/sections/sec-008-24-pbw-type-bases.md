---
doc_id: arxiv-1411.7824v1
doc_title: "QUANTIZED COORDINATE RINGS, PBW-TYPE BASES AND q-BOSON ALGEBRAS"
section_id: sec-008-24-pbw-type-bases
section_title: "PBW-type bases"
section_number: 2.4
pages: 5-6
source_pdf: arxiv-1411.7824v1.pdf
source_sha256: 80d75f0092ae4a1a
toc_source: outline
doc_brief: "QUANTIZED COORDINATE RINGS, PBW-TYPE BASES AND q-BOSON ALGEBRAS — In [KOY], Kuniba, Okado and Yamada proved that the transitio n matrix of PBW-type bases of the positive-half of the quantized univ"
---
Lemma 2.3.2. We have
∗ ◦T ′
i,e ◦ ∗ =T ′′
i,−e = (T ′
i,e)−1,
S ◦T ′
i,1 ◦S−1 =T ′
i,−1 and S ◦T ′′
i,−1 ◦S−1 =T ′′
i,1.
Remark . In [Sa] ( resp. [KOY]), the above T ′′
i,1 (resp. T ′
i,1) is denoted by Ti.
There is another description of the operator T ′′
i,1. Let us consider the following formal
inﬁnite sum:
Si := exp q−1
i
(
q−1
i eik−1
i
)
expq−1
i
(
−fi
)
expq−1
i
(
q−1
i eiki
)
qhi(hi+1)/2.
Here exp q(x) := ∑ ∞
k=0qk(k−1)/2x(k) is the q-exponential function, and qhi(hi+1)/2 is a
operator on M ∈ Oint(g), which is deﬁned by qhi(hi+1)/2u =q⟨hi,ν⟩(⟨hi,ν⟩+1)/2u for a weight
vectoru ∈Mν of weight ν ∈P .
Lemma 2.3.3 ([Sa]). (1) For M ∈ O int(g), the formal inﬁnite sums Si (i ∈ I) are
well-deﬁned automorphisms on M , and they satisfy the braid relations.
(2) LetX be an element of Uq. Then we have T ′′
i,1(X)u =SiXS −1
i u for every u ∈M .
For later use, we introduce the following formula.
Proposition 2.3.4 ([KR],[L]). We have
∆( Si) = (Si ⊗Si) expqi
(
(qi −q−1
i )fi ⊗ei
)
= exp qi
(
(qi −q−1
i )k−1
i ei ⊗fiki
)
(Si ⊗Si).
For a reduced expression w = si1 · · ·sil ∈ W , set Sw := Si1 · · ·Sil. By Lemma 2.3.3,
this deﬁnition does not depend on a choice of a reduced expres sion. For a highest weight
vectoruλ of V (λ), set uw0λ :=S−1
w0uλ. Note that it is a lowest weight vector of V (λ).
Deﬁne actions of S±1
i on V r(λ) by
⟨
vS ±1
i ,u
⟩
:=
⟨
v,S ±1
i u
⟩
for v ∈V r(λ),u ∈V (λ),
and set vw0λ :=vλSw0 ∈V r(λ). Then vw0λ is a lowest weight vector of V r(λ), and
⟨vw0λ,u w0λ⟩ = ⟨vλ,u λ⟩ = 1.
2.4. PBW-type bases. Fix a reduced expression w0 = si1si2 · · ·siN of the longest ele-
mentw0 ∈W , and set i := (i1,i 2, · · ·,i N ). For each e = ±1 and ♯ = ′ or ′′, we set
e♯
i,e;k :=T ♯
i1,e · · ·T ♯
ik−1,e(eik ) and f ♯
i,e;k :=T ♯
i1,e · · ·T ♯
ik−1,e(fik ) (1 ≤k ≤N ).
Furthermore, for an N -tuple of non-negative integers m = (m1, · · ·,m N ) ∈ ZN
≥0, we deﬁne
e♯
i,1(m) :=
(
e♯
i,1;1
) m1 (
e♯
i,1;2
) m2
· · ·
(
e♯
i,1;N
) mN
,
f ♯
i,1(m) :=
(
f ♯
i,1;1
) m1 (
f ♯
i,1;2
) m2
· · ·
(
f ♯
i;1;N
) mN
,
e♯
i,−1(m) :=
(
e♯
i,−1;N
) mN
· · ·
(
e♯
i,−1;2
) m2 (
e♯
i,−1;1
) m1
,
f ♯
i,−1(m) :=
(
f ♯
i,−1;N
) mN
· · ·
(
f ♯
i,−1;2
) m2 (
f ♯
i,−1;1
) m1
.
For each e and ♯, the set
{
e♯
i,e(m)
⏐⏐m ∈ ZN
≥0
}
(resp.
{
f ♯
i,e(m)
⏐⏐m ∈ ZN
≥0
}
) forms a Q(q)-
basis of U +
q (resp. U −
q ) called a PBW-type basis. By Lemma 2.3.2, we have
e′′
i,−e(m) :=
(
e′
i,e(m)
) ∗ and f ′′
i,−e(m) :=
(
f ′
i,e(m)
) ∗.
6 YOSHIHISA SAITO
