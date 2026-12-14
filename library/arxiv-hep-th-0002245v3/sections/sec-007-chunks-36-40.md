---
doc_id: arxiv-hep-th-0002245v3
doc_title: "Local BRST cohomology in gauge theories"
section_id: sec-007-chunks-36-40
section_title: "chunk of 120 liness 36-40"
pages: 36-40
source_file: 0002245v3.pdf.txt
source_sha256: be719287c2bcfc85
toc_source: none (split by chunk of 120 lines, agent manual ingest)
text_source: supplied-text
doc_brief: "Local BRST cohomology in gauge theories — 21 sections: chunk of 120 liness 1-5; chunk of 120 liness 6-10; chunk of 120 liness 11-15"
---
T
(ǫ) is weakly vanishing. Furthermore, Qi
T
(ǫ) is related to an antisymmetric combination of equations of motion through integrations by parts.
51

It is in that sense that a complete set of gauge transformations generates all gauge
symmetries.
6.7 Appendix 6.B: Proofs of theorems 6.4, 6.5 and 6.6
Proof of theorem 6.4: We decompose the spacetime indices into two subsets,
{µ} = {a, ℓ} where a = 0, . . ., q − 1 and ℓ = q, . . ., n − 1. The cocycle condition
da + δb = 0 decomposes into
d
1
a
M + δbM+1 = 0, d0
a
M + d1
a
M−1 + δbM = 0, . . . (6.39)
where the superscript is the degree in the dxℓ and M is the highest degree in the
decomposition of a,
a =
X
m≤M
a
m, d1 = dxℓ
∂ℓ, d0 = dxa∂a .
Note that M cannot exceed n − q because the dxℓ anticommute. Without loss of
generality we can assume that a depends only on the yA, dxµ, x
µ because this can
be always achieved by adding a δ-exact piece to a if necessary. In particular, a
M can
thus be assumed to be of the form
a
M = dxℓ1
. . .dxℓM fℓ1...ℓM (dxa, xµ, yA).
Since we assume that the theory has Cauchy order q, d
1aM depends also only on the
yA, dxµ, x
µ and therefore vanishes on-shell only if it vanishes even off-shell. The first
equation in (6.39) implies thus
d
1
a
M = 0. (6.40)
To exploit this equation, we need the cohomology of d
1
. It is given by a variant
of the algebraic Poincar´e lemma in section 4.5 and can be derived by adapting the
derivation of that lemma as follows. Since d
1
contains only the subset {∂ℓ} of {∂µ},
the jet coordinates ∂(a1...ak)φ
i play now the same rˆole as the φi
in the derivation of the
algebraic Poincar´e lemma (it does not matter that the set of all ∂(a1...ak)φ
i
is infinite
because a local form contains only finitely many jet coordinates). The dxa and x
a
are inert to d
1 and play the rˆole of constants. Forms of degree n − q in the dxℓ
take
the rˆole of the volume forms. One concludes that the d
1
-cohomology is trivial in all
dxℓ-degrees 1, . . ., n − q − 1 and in degree 0 represented by functions f(dxa, xa). Eq.
(6.40) implies thus:
0 < M < n − q : a
M = d1
η
M−1
;
M = 0 : a
0 = f(dxa
, xa). (6.41)
In the case 0 < M < n − q we introduce a
′
:= a − dηM−1 which is equivalent to
a. Since a
′
contains only pieces with dxℓ-degrees strictly smaller than M, one can
repeat the arguments until the dxℓ-degree drops to zero. In the case M = 0, one
has a = a
0 = f(dxa
, xa) and the cocycle condition imposes d
0f(dxa
, xa) ≈ 0. This
52

requires d
0
f(dxa, xa) = 0 which implies f(dxa, xa) = constant + dg(dxa, xa) by the
ordinary Poincar´e lemma in R
q
. Hence, up to a constant, a is trivial in H(d|δ)
whenever M < n − q. This proves the theorem because one has M < n − q whenever
the form-degree of a is smaller than n − q since M cannot exceed the form-degree.
Proof of theorem 6.5: Let us first establish two additional properties satisfied by
Euler-Lagrange derivatives. These are
X
k≥0
(−)
k
∂(λ1...λk)

∂(∂µf)
∂φ(λ1...λk)
g

= −
X
k≥0
(−)
k
∂(λ1...λk)

∂f
∂φ(λ1...λk)
∂µg

, (6.42)
for any local functions f, g and
Q~
δf
δφj
= (−)
ǫj ǫQ
δ
δφj

Q
i
δf
δφi

− (−)
ǫj ǫQ X
k≥0
(−)
k
∂(λ1...λk)
"
∂Qi
∂φj
(λ1...λk)
δf
δφi
#
(6.43)
for local functions f and Qi(ǫi and ǫQ denote the Grassmann parities of φ
i
and Q~
respectively). Indeed, using (4.8), the left hand side of (6.42) is
X
k≥0
(−)
k
∂(λ1...λk)

∂µ(
∂f
∂φ(λ1...λk)
) g

+
X
k≥0
(−)
k
∂(ν1...νk−1µ)

∂f
∂φ(ν1...νk−1)
g

.
Integrating by parts the ∂µ in the first term and using the same cancellation as
before in (4.9) gives (6.42). Similarly, because of (6.1), the left hand side of (6.43) is
P
k≥0
(−)
k∂(λ1...λk)
[Q~ (
∂f
∂φj
(λ1...λk)
)]. Commuting Q~ with ∂
∂φj
(λ1...λk)
gives (6.43): the terms
with Q~ and ∂
∂φj
(λ1...λk)
in reverse order reproduce the first term on the right hand side
of (6.43) due to theorem 4.1, while the commutator terms yield the second term upon
repreated use of Eq. (6.42).
Let us now turn to the proof of the theorem. Using ωk = d
nxak, the cocycle
condition reads δak + ∂µj
µ = 0. Using theorem 4.1, the Euler-Lagrange derivatives
of this condition with respect to a field and or antifield Z gives
δ
δZ
X
Φ∗=C∗
α,φ∗
i
(δΦ
∗
)
δak
δΦ∗
= 0. (6.44)
Using Eq. (6.43) (for Q~ ≡ δ), the previous formula is now exploited for Z ≡ C
∗
α
,
Z ≡ φ
∗
i
and Z ≡ φ
i
. For Z ≡ C
∗
α
it gives
δ
δak
δC∗
α
= 0.
When k ≥ 3, δak/δC∗
α has positive antifield number. Due to the acyclicity of δ in
positive antifield number, the previous equation gives
δak
δC∗
α
= δσα
k−1
. (6.45)
53

For the proof of part (ii) of the theorem, we note that this relation holds trivially
with σ
α
k−1 = 0. For Z ≡ φ
∗
i
, Eq. (6.44) gives
δ
δak
δφ∗
i
= R
i
α
(
δak
δC∗
α
)
where we used the same notation as in Eq. (6.38). Using (6.45) in the previous
equation, and once again the acyclicity of δ in positive antifield number gives
δak
δφ∗
i
= R
i
α
(σ
α
k−1
) + δσi
k
. (6.46)
For the proof of part (iii) of the theorem, we note that this relation holds with
σ
α
k−1 = 0 because by assumption δa1/δφ∗
i
is weakly vanishing, and so it is δ-exact.
Finally Eq. (6.44) gives for Z ≡ φ
i
, using (6.43) and (6.42) repeatedly,
δ
δak
δφi
= −
X
k≥0
(−)
k
∂(λ1...λk)
"
∂Lj
∂φi
(λ1...λk)
δak
δφ∗
j
+ φ
∗
j
X
l≥0
∂Rj(µ1...µl)
α
∂φi
(λ1...λk)
∂(µ1...µl)
δak
δC∗
α
#
.
One now inserts (6.45), (6.46) in the previous equation and uses
X
k≥0
X
l≥0
(−)
k
∂(λ1...λk)
"
∂(R
j(µ1...µl)
α Lj )
∂φi
(λ1...λk)
∂(µ1...µl)σ
α
k−1
#
= 0,
which follows from repeated application of (6.42) and the fact that R
+i(µ1...µl)
α defines
a Noether identity. This gives an expression δ(. . .) = 0. Using then acyclicity of δ in
positive antifield number, one gets (. . .) = δσik+1:
δak
δφi
= −
X
k≥0
(−)
k
∂(λ1...λk)
"
∂Lj
∂φi
(λ1...λk)
σ
j
k
−
X
l≥0
∂(R
+j(µ1...µl)
α φ
∗
j(µ1...µl)
)
∂φi
(λ1...λk)
σ
α
k−1
#
+ δσik+1 . (6.47)
On the other hand, we have
Nak = φ
i
δak
δφi
+ φ
∗
i
δak
δφ∗
i
+ C
∗
α
δak
δC∗
α
+ ∂µj
µ
. (6.48)
Using (6.45)-(6.47), integrations by parts and (6.43), we get
Nak = δ(φ
iσik+1 − φ∗
i σ
i
k + C
∗
ασ
α
k−1
) + ∂µj
′µ
+

2Lj −
δ(NφL)
δφj

σ
j
k +
X
l≥0
(NφR
+i(µ1...µl)
α
)φ
∗
i(µ1...µl)σ
α
k−1
. (6.49)
54

If the theory is linear, the two terms in the last line vanish. We can then use this
result in the homotopy formula ak =
R 1
0
dλ
λ
[Nak](x, λφ, λφ∗, λC∗) and the fact that
δ = δ
(0) and ∂µ are homogeneous of degree 0 in λ to conclude that ak = δ( ) + ∂µ( )µ
.
This ends the proof in the case of irreducible linear gauge theories.
If a theory is linearizable, we decompose ak, with k ≥ 1 into pieces of definite
homogeneity n in all the fields, antifields and their derivatives, ak =
P
n≥l
a
(n)
k where
l ≥ 2 due to the assumptions of the theorem. We then use the acyclicity of δ
(0) to
show that if ck = δek+1 with the expansion of c starting at homogeneity l ≥ 1, then
the expansion of e can be taken to start also at homogeneity l. Indeed, we have
δ
(0)e
(1)
k+1 = 0, δ
(0)e
(2)
k+1 + δ
(1)e
(1)
k+1 = 0, . . ., δ(0)e
(l−1)
k+1 + . . . + δ
(l−2)e
(1)
k+1 = 0. The first
equation implies e
(1)
k+1 = δ
(0)f
(1)
k+2, so that the redefinition ek+1 − δf(1)k+2, which does
not modify ck allows to absorb e
(1)
k+1. This process can be continued until e
(l−1)
k+1 has
been absorbed.
Hence, we can choose σik+1, σi
k
, σα
k−1
to start at homogeneity l − 1. This implies
that the two last terms in (6.49) are of homogeneity ≥ l + 1. Due to ak =
1
P
l Nak +
n>l a
′(n)
, Eq. (6.49) yields ak = δ( ) + ∂µ( )µ + a
′′
k
, where a
′′
k
starts at homogeneity
l + 1 (unless it vanishes). Going on recursively proves the theorem.
Proof of theorem 6.6: In the space of forms which are polynomials in the derivatives of the fields, the antifields and their derivatives with coefficients that are power
series in the fields, the K degree is bounded. It is of course also bounded in the
space of forms that are polynomials in the undifferentiated fields as well. We can use
the acyclicity of δ
(0),0
to prove the acyclicity of δ
0
in the respective spaces. Indeed,
suppose that c is of strictly positive antifield number, its polynomial expansion starts
with l and its K bound is M. From δ
0
cM = 0 it follows that δ
(0),0
cl,M = 0 and then
that cl,M = δ
(0),0
el,M. This means that c − δ
0
el,M starts at homogeneity l + 1. Going
on in this way allows to absorb all of cM. Note that if c is a polynomial in the undifferentiated fields and δ
int,0 = 0, the procedure stops after a finite number of steps
because the terms modifying the terms in cM of homogeneity higher than l in the
absorption of cl,M have a K degree which is strictly smaller than M. One can then go
on recursively to remove cM−1, . . .. Because δ
0
is acyclic, we can assume that in the
equation ck = δek+1, the K degrees of ek+1 is bounded by the same M bounding the
K degree of cK. Indeed, if the K degree of ek+1 were bounded by N > M, we have
δ
0
ek+1,N = 0. Acyclicity of δ
0
then implies ek+1,N = δ
0fk+1,N and, the redefinition
e − δfk+1,N , which does not affect ck allows to absorb ek+1,N .
If the K degree of ak is bounded by M, the K degree of δak
δφi
,
δak
δφ∗
i
,
δak
δC∗
α
is bounded
respectively by M, M − ri, M − mα, because of [K, ∂µ] = ∂µ. It follows from
the definitions of ri and mα that the K degree of σik+1, σi
k
, σα
k−1
is also bounded
respectively by M, M−ri, M−mα and that the K degree of the second line of equation
(6.49), modifying the terms of higher homegeneity in the fields in the absorption of
the term of order l in the proof of theorem 6.5, is also bounded by M. This proves the
theorem, by noticing as before that in the space of polynomials in all the variables,
with δ
int,0 = 0, the procedure stops after a finite number of steps.
55

7 Homological perturbation theory
7.1 The longitudinal differential γ
In the introduction, we have defined the γ-differential for Yang-Mills gauge models
in terms of generators. Contrary to the Koszul-Tate differential, γ does not depend
on the Lagrangian but only on the gauge symmetries. Thus, it takes the same form
for all gauge theories of the Yang-Mills type. One has explicitly
γ =
X
m
[∂µ1...µm(DµC
I
)
∂
∂(∂µ1...µmAI
µ
)
+ ∂µ1...µm(−e CIT
i
Ijψ
j
)
∂
∂(∂µ1...µmψi)
]
+
X
m
∂µ1...µm (
1
2
e fKJ
I C
JCK)
∂
∂(∂µ1...µm CI)
+
X
m
[∂µ1...µm(e fJI
K C
JA
∗µ
K )
∂
∂(∂µ1...µm A
∗µ
