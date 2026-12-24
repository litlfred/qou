---
doc_id: arxiv-2307.13670v1
doc_title: "On the asymptotic expansions of various quantum invariants II: the colored Jones polynomial of twist knots at the root of unity e^{2πi/(N+1/M)} and e^{2πi/N}"
section_id: sec-005-24-saddle-point-method
section_title: "Saddle point method"
section_number: 2.4
pages: 6-7
source_pdf: arxiv-2307.13670v1.pdf
source_sha256: 5571040f461efac1
toc_source: outline
doc_brief: "On the asymptotic expansions of various quantum invariants II: the colored Jones polynomial of twist knots at the root of unity e^{2πi/(N+1/M)} and e^{2πi/N} — This is the second article in a series"
---
as shown in [13].
Proposition 2.4 ([13], Proposition 3.1). Let A be a non-singular symmetric complex 2×2
matrix, and let Ψ(z1, z2) and r(z1, z2) be holomorphic functions of the forms,
Ψ(z1, z2) = zTAz + r(z1, z2),
(2.19)
r(z1, z2) =
X
i,j,k
bijkzizjzk +
X
i,j,k,l
cijklzizjzkzl + · · ·
ON THE ASYMPTOTIC EXPANSIONS II
7
defined in a neighborhood of 0 ∈C. The restriction of the domain
{(z1, z2) ∈C2|ReΨ(z1, z2) < 0}
(2.20)
to a neighborhood of 0 ∈C2 is homotopy equivalent to S1. Let D be an oriented disk
embeded in C2 such that ∂D is included in the domain (2.20) whose inclusion is homotopic
to a homotopy equivalence to the above S1 in the domain (2.20).
Then we have the
following asymptotic expansion
Z
D
eNψ(z1,z2)dz1dz2 =
π
N
p
det(−A)
 
1 +
d
X
i=1
λi
N i + O(
1
N d+1)
!
,
(2.21)
for any d, where we choose the sign of
p
det (−A) as explained in Proposition [11], and λi’s
are constants presented by using coefficients of the expansion Ψ(z1, z2), such presentations
are obtained by formally expanding the following formula,
1 +
∞
X
i=1
λi
N i = exp

Nr
 ∂
∂w1
,
∂
∂w2

exp

−1
4N (w1, w2)A−1
w1
w2

|w1=w2=0.
(2.22)
See [11] for a proof of the Proposition 2.4,
Remark 2.5 ([13], Remark 3.2). As mentioned in Remark 3.6 of [11], we can extend
Proposition 2.4 to the case where Ψ(z1, z2) depends on N in such a way that Ψ(z1, z2) is
of the form
Ψ(z1, z2) = Ψ0(z1, z2) + Ψ1(z1, z2) 1
N + R(z1, z2) 1
N 2.
(2.23)
where Ψi(z1, z2)’s are holomorphic functions independent of N, and we assume that
Ψ0(z1, z2) satisfies the assumption of the Proposition and |R(z1, z2)| is bounded by a
constant which is independent of N.
