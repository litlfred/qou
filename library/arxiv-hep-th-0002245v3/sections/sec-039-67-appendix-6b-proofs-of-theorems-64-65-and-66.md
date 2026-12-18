---
doc_id: arxiv-hep-th-0002245v3
doc_title: "arXiv:hep-th/0002245v3 13 Nov 2000"
section_id: sec-039-67-appendix-6b-proofs-of-theorems-64-65-and-66
section_title: "Appendix 6.B: Proofs of theorems 6.4, 6.5 and 6.6"
section_number: 6.7
pages: 53-57
source_pdf: 0002245v3.pdf
source_sha256: 5ee9e6cfdd557a06
toc_source: inferred
---
Proof of theorem 6.4: We decompose the spacetime indices into two subsets,
{µ} = {a,ℓ } where a = 0,...,q − 1 and ℓ = q,...,n − 1. The cocycle condition
da +δb = 0 decomposes into
d1aM +δbM +1 = 0, d 0aM +d1aM −1 +δbM = 0, ... (6.39)
where the superscript is the degree in the dxℓ and M is the highest degree in the
decomposition of a,
a =
∑
m≤M
am, d 1 =dxℓ∂ℓ , d 0 =dxa∂a .
Note that M cannot exceed n −q because the dxℓ anticommute. Without loss of
generality we can assume that a depends only on the yA, dxµ, xµ because this can
be always achieved by adding a δ-exact piece to a if necessary. In particular, aM can
thus be assumed to be of the form
aM =dxℓ1...dx ℓMfℓ1...ℓM (dxa,x µ,y A).
Since we assume that the theory has Cauchy order q,d1aM depends also only on the
yA,dxµ,xµ and therefore vanishes on-shell only if it vanishes even oﬀ- shell. The ﬁrst
equation in (6.39) implies thus
d1aM = 0. (6.40)
To exploit this equation, we need the cohomology of d1. It is given by a variant
of the algebraic Poincar´ e lemma in section 4.5 and can be der ived by adapting the
derivation of that lemma as follows. Since d1 contains only the subset {∂ℓ} of {∂µ},
the jet coordinates ∂(a1...ak)φi play now the same rˆ ole as theφi in the derivation of the
algebraic Poincar´ e lemma (it does not matter that the set of all ∂(a1...ak)φi is inﬁnite
because a local form contains only ﬁnitely many jet coordina tes). The dxa and xa
are inert to d1 and play the rˆ ole of constants. Forms of degree n −q in the dxℓ take
the rˆ ole of the volume forms. One concludes that the d1-cohomology is trivial in all
dxℓ-degrees 1,...,n −q − 1 and in degree 0 represented by functions f (dxa,x a). Eq.
(6.40) implies thus:
0<M <n −q : aM =d1ηM −1 ;
M = 0 : a0 =f (dxa,x a). (6.41)
In the case 0 < M < n−q we introduce a′ := a −dηM −1 which is equivalent to
a. Since a′ contains only pieces with dxℓ-degrees strictly smaller than M, one can
repeat the arguments until the dxℓ-degree drops to zero. In the case M = 0, one
has a = a0 = f (dxa,x a) and the cocycle condition imposes d0f (dxa,x a) ≈ 0. This
requires d0f (dxa,x a) = 0 which implies f (dxa,x a) = constant +dg(dxa,x a) by the
ordinary Poincar´ e lemma in Rq. Hence, up to a constant, a is trivial in H(d|δ)
wheneverM <n −q. This proves the theorem because one has M <n −q whenever
the form-degree of a is smaller than n −q sinceM cannot exceed the form-degree.
Proof of theorem 6.5: Let us ﬁrst establish two additional properties satisﬁed by
Euler-Lagrange derivatives. These are
∑
k≥0
(−)k∂(λ1...λk)
[ ∂(∂µf )
∂φ(λ1...λk)
g
]
= −
∑
k≥0
(−)k∂(λ1...λk)
[ ∂f
∂φ(λ1...λk) ∂µg
]
, (6.42)
for any local functions f,g and
⃗Q δf
δφj = (−)ǫj ǫQ δ
δφj
[
Qiδf
δφi
]
− (−)ǫjǫQ
∑
k≥0
(−)k∂(λ1...λk)
[
∂Qi
∂φj
(λ1...λk)
δf
δφi
]
(6.43)
for local functions f and Qi (ǫi and ǫQ denote the Grassmann parities of φi and ⃗Q
respectively). Indeed, using (4.8), the left hand side of (6 .42) is
∑
k≥0
(−)k∂(λ1...λk)
[
∂µ( ∂f
∂φ(λ1...λk)
) g
]
+
∑
k≥0
(−)k∂(ν1...νk−1µ)
[ ∂f
∂φ(ν1...νk−1)
g
]
.
Integrating by parts the ∂µ in the ﬁrst term and using the same cancellation as
before in (4.9) gives (6.42). Similarly, because of (6.1), t he left hand side of (6.43) is∑
k≥0(−)k∂(λ1...λk)[⃗Q( ∂f
∂φj
(λ 1...λ k )
)]. Commuting ⃗Q with ∂
∂φj
(λ 1...λ k )
gives (6.43): the terms
with ⃗Q and ∂
∂φj
(λ 1...λ k )
in reverse order reproduce the ﬁrst term on the right hand sid e
of (6.43) due to theorem 4.1, while the commutator terms yiel d the second term upon
repreated use of Eq. (6.42).
Let us now turn to the proof of the theorem. Using ωk = dnxa k, the cocycle
condition reads δak +∂µjµ = 0. Using theorem 4.1, the Euler-Lagrange derivatives
of this condition with respect to a ﬁeld and or antiﬁeld Z gives
δ
δZ
∑
Φ ∗=C∗α ,φ∗
i
(δΦ ∗) δak
δΦ ∗ = 0. (6.44)
Using Eq. (6.43) (for ⃗Q ≡ δ), the previous formula is now exploited for Z ≡ C ∗
α,
Z ≡φ∗
i and Z ≡φi. For Z ≡C ∗
α it gives
δ δak
δC ∗α
= 0.
When k ≥ 3, δak/δC ∗
α has positive antiﬁeld number. Due to the acyclicity of δ in
positive antiﬁeld number, the previous equation gives
δak
δC ∗α
=δσ α
k−1. (6.45)
For the proof of part (ii) of the theorem, we note that this rel ation holds trivially
with σα
k−1 = 0. For Z ≡φ∗
i , Eq. (6.44) gives
δ δak
δφ∗
i
=Ri
α(δak
δC ∗α
)
where we used the same notation as in Eq. (6.38). Using (6.45) in the previous
equation, and once again the acyclicity of δ in positive antiﬁeld number gives
δak
δφ∗
i
=Ri
α(σα
k−1) +δσ i
k. (6.46)
For the proof of part (iii) of the theorem, we note that this re lation holds with
σα
k−1 = 0 because by assumption δa1/δφ∗
i is weakly vanishing, and so it is δ-exact.
Finally Eq. (6.44) gives for Z ≡φi, using (6.43) and (6.42) repeatedly,
δ δak
δφi = −
∑
k≥0
(−)k∂(λ1...λk)
[
∂Lj
∂φi
(λ1...λk)
δak
δφ∗
j
+φ∗
j
∑
l≥0
∂Rj(µ1...µl)
α
∂φi
(λ1...λk)
∂(µ1...µl)
δak
δC ∗α
]
.
One now inserts (6.45), (6.46) in the previous equation and u ses
∑
k≥0
∑
l≥0
(−)k∂(λ1...λk)
[
∂(Rj(µ1...µl)
α Lj)
∂φi
(λ1...λk)
∂(µ1...µl)σα
k−1
]
= 0,
which follows from repeated application of (6.42) and the fa ct that R+i(µ1...µl)
α deﬁnes
a Noether identity. This gives an expression δ(... ) = 0. Using then acyclicity of δ in
positive antiﬁeld number, one gets ( ... ) = δσik+1:
δak
δφi = −
∑
k≥0
(−)k∂(λ1...λk)
[
∂Lj
∂φi
(λ1...λk)
σj
k
−
∑
l≥0
∂(R+j(µ1...µl)
α φ∗
j(µ1...µl))
∂φi
(λ1...λk)
σα
k−1
]
+δσik+1 . (6.47)
On the other hand, we have
Na k =φiδak
δφi +φ∗
i
δak
δφ∗
i
+C ∗
α
δak
δC ∗α
+∂µjµ. (6.48)
Using (6.45)-(6.47), integrations by parts and (6.43), we g et
Na k = δ(φiσik+1 −φ∗
iσi
k +C ∗
ασα
k−1) +∂µj′µ
+
[
2Lj − δ(NφL)
δφj
]
σj
k +
∑
l≥0
(NφR+i(µ1...µl)
α )φ∗
i(µ1...µl)σα
k−1. (6.49)
If the theory is linear, the two terms in the last line vanish. We can then use this
result in the homotopy formula ak =
∫ 1
0
dλ
λ [Na k](x,λφ,λφ ∗,λC ∗) and the fact that
δ =δ(0) and∂µ are homogeneous of degree 0 in λ to conclude that ak =δ( ) +∂µ( ) µ.
This ends the proof in the case of irreducible linear gauge th eories.
If a theory is linearizable, we decompose ak, with k ≥ 1 into pieces of deﬁnite
homogeneityn in all the ﬁelds, antiﬁelds and their derivatives, ak = ∑
n≥la(n)
k where
l ≥ 2 due to the assumptions of the theorem. We then use the acycli city of δ(0) to
show that if ck =δek+1 with the expansion of c starting at homogeneity l ≥ 1, then
the expansion of e can be taken to start also at homogeneity l. Indeed, we have
δ(0)e(1)
k+1 = 0, δ(0)e(2)
k+1 +δ(1)e(1)
k+1 = 0,..., δ (0)e(l−1)
k+1 +... +δ(l−2)e(1)
k+1 = 0. The ﬁrst
equation implies e(1)
k+1 = δ(0)f (1)
k+2, so that the redeﬁnition ek+1 −δf (1)
k+2, which does
not modify ck allows to absorb e(1)
k+1. This process can be continued until e(l−1)
k+1 has
been absorbed.
Hence, we can choose σik+1,σ i
k,σ α
k−1 to start at homogeneity l − 1. This implies
that the two last terms in (6.49) are of homogeneity ≥ l + 1. Due to ak = 1
lNa k +∑
n>la′(n), Eq. (6.49) yields ak =δ( ) + ∂µ( ) µ +a′′
k, where a′′
k starts at homogeneity
l + 1 (unless it vanishes). Going on recursively proves the the orem.
Proof of theorem 6.6: In the space of forms which are polynomials in the deriva-
tives of the ﬁelds, the antiﬁelds and their derivatives with coeﬃcients that are power
series in the ﬁelds, the K degree is bounded. It is of course also bounded in the
space of forms that are polynomials in the undiﬀerentiated ﬁ elds as well. We can use
the acyclicity of δ(0),0 to prove the acyclicity of δ0 in the respective spaces. Indeed,
suppose that c is of strictly positive antiﬁeld number, its polynomial exp ansion starts
with l and its K bound is M. From δ0cM = 0 it follows that δ(0),0cl,M = 0 and then
thatcl,M =δ(0),0el,M . This means that c −δ0el,M starts at homogeneity l + 1. Going
on in this way allows to absorb all of cM . Note that if c is a polynomial in the un-
diﬀerentiated ﬁelds and δint,0 = 0, the procedure stops after a ﬁnite number of steps
because the terms modifying the terms in cM of homogeneity higher than l in the
absorption of cl,M have aK degree which is strictly smaller than M. One can then go
on recursively to remove cM −1,... . Because δ0 is acyclic, we can assume that in the
equationck =δek+1, the K degrees of ek+1 is bounded by the same M bounding the
K degree of cK. Indeed, if the K degree of ek+1 were bounded by N > M, we have
δ0ek+1,N = 0. Acyclicity of δ0 then implies ek+1,N = δ0fk+1,N and, the redeﬁnition
e −δfk+1,N , which does not aﬀect ck allows to absorb ek+1,N .
If the K degree of ak is bounded by M, the K degree of δak
δφi , δak
δφ∗
i
, δak
δC ∗α
is bounded
respectively by M, M − ri, M − mα, because of [ K,∂ µ] = ∂µ. It follows from
the deﬁnitions of ri and mα that the K degree of σik+1,σ i
k,σ α
k−1 is also bounded
respectively byM,M −ri,M −mα and that theK degree of the second line of equation
(6.49), modifying the terms of higher homegeneity in the ﬁel ds in the absorption of
the term of order l in the proof of theorem 6.5, is also bounded by M. This proves the
theorem, by noticing as before that in the space of polynomia ls in all the variables,
with δint,0 = 0, the procedure stops after a ﬁnite number of steps.
