---
doc_id: arxiv-1504.00792v2
doc_title: "TheZ-invariant massive Laplacian on isoradial graphs"
section_id: sec-024-533-consequence-of-the-harnack-property-on-the-a
section_title: "Consequence of the Harnack property on the amoeba"
section_number: 5.3.3
pages: 38-40
source_pdf: arxiv-1504.00792v2.pdf
source_sha256: 349ccc47386dea85
toc_source: outline
---
The spectral curve Ck has genus 1 and is Harnack, so the complement of the amoeba in R2
has a unique bounded component, denoted by DAk. Since the characteristic polynomial is
reciprocal, the amoeba Ak is invariant under central symmetry about the origin. Therefore,
the component DAk contains the origin, and corresponds to the integer point (0 , 0) of the
Newton polygon of the characteristic polynomial P∆m(k), see Figure 11.
The Harnack property also implies that the boundary of the amoeba coincides with its real
locus [MR01]. Combining this with the explicit parametrization of the real locus of the
spectral curve proved in Lemma 22 yields the following.
38
Lemma 27. The outer boundary of the amoeba is the image by Log◦ψ of R/4KZ. The
boundary of DAk is the image by Log◦ψ of R/4KZ +{0, 2iK′}.
Since the spectral curve is Harnack, we know by [MR01] that the area of the amoeba Ak is
π2 times the area of the Newton polygon of P∆m(k)(z,w ). It is thus independent of k and
only depends on the geometry of the isoradial graph. A quantity which does depend on the
elliptic modulus k is the area of the hole DAk. We now prove the following.
Proposition 28. As k varies from 0 to 1, the area of DAk grows continuously from 0 to∞.
Proof. According to Lemma 27, the boundary ofDAk is parametrized by (log|z(u)|, log|w(u)|),
for u∈ [0, 4K] + 2iK′.
The area of DAk is computed by integrating the form x dy along the boundary of DAk:
Area(DAk) =
∫ 4K
0
log|z(u + 2iK′)|w′(u + 2iK′)
w(u + 2iK′) du. (34)
Using the deﬁnition (32) of z(u) and w(u), and the fact that sc( u +iK′) = i nd(u) (54), we
have
log|z(u + 2iK′)| =
∑
S train-track∈T
vS log{
√
k′ nd(uαS)}
and
w′(u + 2iK′)
w(u + 2iK′) =−
∑
T train-track∈T
hT
nd′(uαT )
nd(uαT ) =−
∑
T train-track∈T
hTk2 sn· cn
dn (uαT ).
Thus, Equation (34) can be rewritten as
∑
S,T∈T
(−k2vShT )
∫ 4K
0
log{
√
k′ nd(uαS)}sn· cn
dn (uαT )du.
First notice that terms in the sum for which S = T do not contribute to the sum, by
antisymmetry under the change of variable v = 2αT−u.
The contribution of the two terms corresponding to the same (unordered) pair of train-tracks
{S,T} in the sum is:
k2(S∧T )
∫ 4K
0
log{
√
k′ nd(uαT )}sn· cn
dn (uαS)du,
where, by (31), S∧T =hSvT−vShT , equals the number of intersections between S and T ,
with a sign + (resp. −) if αT−αS∈ (0, 2K) (resp. in (−2K, 0)).
Fix α, β and θ = β−α
2 , and deﬁne
I(k) =
∫ 4K
0
log{
√
k′ nd(uα)}sn· cn
dn (uβ)du = 2K
π
∫ π
0
log
{dn(K
π (−v + 2θ))
dn(K
π (v + 2θ))
}sn· cn
dn
(K
πv
)
dv.
39
To prove that the area (34) is an increasing function ofk∈ (0, 1), it is suﬃcient to prove that
if ¯θ∈ (0, π
2 ), the integral I(k) is an increasing function of k∈ (0, 1).
Using the addition formula for the dn function [AS64, 16.17.3] one can write
dn(K
π (−u + 2θ))
dn(K
π (u + 2θ)) = 1 +k2 sn· cn
dn ( 2Kθ
π ) sn· cn
dn (Ku
π )
1−k2 sn· cn
dn ( 2Kθ
π ) sn· cn
dn (Ku
π )
.
The function X ↦→ log
{ 1+X
1−X
}
is increasing. Moreover, for a ﬁxed v∈ [0,π ], the quantity
sn· cn
dn (K
πu|k) is non-negative and increasing in k∈ (0, 1), as can be checked by Landen trans-
formation (see (58) in Appendix A) and [Law89, Figure 2.1]. Thus the non-negative functions
k↦→ K(k), k↦→ sn cn
dn (Ku
π ) and k↦→ k2 sn· cn
dn (Ku
π ) sn· cn
dn ( 2Kθ
π ), are also increasing functions of
k. Thus, so is I.
The limits of the area whenk→ 0 andk→ 1 are obtained by noticing thatI(0) = 0 since the
integrand is zero (we recall that dn(·|0) = 1). Moreover, we have just proved that I(k)/K(k)
is positive and increasing on (0, 1). Since K(k) goes to inﬁnity, whenk→ 1, so doesI(k).
