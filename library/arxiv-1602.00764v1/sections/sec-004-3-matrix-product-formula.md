---
doc_id: arxiv-1602.00764v1
doc_title: "INHOMOGENEOUS GENERALIZATION OF MULTISPECIES TOTALLY ASYMMETRIC ZERO RANGE PROCESS"
section_id: sec-004-3-matrix-product-formula
section_title: "Matrix product formula"
section_number: 3
pages: 6-10
source_pdf: arxiv-1602.00764v1.pdf
source_sha256: 861a472e1d7c54fe
toc_source: outline
---
Let F = ⨁
m≥0 C|m⟩ and F ∗ = ⨁
m≥0 C⟨m| be the Fock space and its dual with the bilinear
pairing ⟨m|m′⟩ = δm′
m . Let 1, a±, k and d = 1 − k be the linear operators acting on them by
1|m⟩ = |m⟩, a+|m⟩ = |m + 1⟩, a−|m⟩ = |m − 1⟩, k|m⟩ = δ0
m|m⟩,
⟨m|1 = ⟨m|, ⟨m|a+ = ⟨m − 1|, ⟨m|a− = ⟨m + 1|, ⟨m|k = δ0
m⟨m|
INHOMOGENEOUS TAZRP 7
with |− 1⟩ = 0 and ⟨ −1| = 0. They satisfy ( ⟨m|X)|m′⟩ = ⟨m|(X|m′⟩). We denote the trace over F
by Tr(X) = ∑
m≥0⟨m|X|m⟩. The trace over F ⊗N is the product of the one on each component. In
our working below, its convergence will always be assured by the fac t that the relevant X contains
k⊗N as an overall factor.
Let µ = ( µ1, . . . , µn−1) ∈ (Z≥0)n−1 and α = ( α1, . . . , αn) ∈ (Z≥0)n be local states of ( n −
1)-iTAZRP and n-iTAZRP in multiplicity representation, respectively. We deﬁne the op erators
Aµ,α = A(n)
µ,α, ˆAµ,α = ˆA(n)
µ,α ∈ End(F ⊗n−1) for n ≥ 2 by
Aµ,α = P+(µ)
( n−1∑
r=1
δ 0, ......, 0
αr+1,...,αn wrKr + wnKn
)
P−(α), (3.1)
ˆAµ,α = P+(µ)
( n−1∑
r=1
δ 0, ......, 0
αr+1,...,αn wr(wr + g(α))Kr + wn(wn + g(α))Kn
)
P−(α), (3.2)
P±(γ) = ( a±)γ1
⊗ · · · ⊗ (a±)γn−1
for γ = (γ1, . . . , γn−1) ∈ (Z≥0)n−1,
Kr =
r−1
/bracehtipdownleft /bracehtipupright/bracehtipupleft /bracehtipdownright
k ⊗ · · · ⊗ k ⊗d ⊗
n−1−r
/bracehtipdownleft /bracehtipupright/bracehtipupleft /bracehtipdownright
1 ⊗ · · · ⊗ 1 (1 ≤ r < n ), K n = k⊗n−1,
where α = ( α1, . . . , αn−1) and g(α) is deﬁned in (2.7). We will exhibit the n-dependence as A(n)
µ,α
when preferable. Note that P±(γ) and Kr are also dependent on n although it is not exhibited.
For n = 2, 3 (3.1) looks as
A(µ1),(α1,α2) = aµ1
(δ0
α2 w1d + w2k)a−α1
,
A(µ1,µ2),(α1,α2,α3) = (aµ1
⊗ aµ2
)(δ0, 0
α2,α3 w1d ⊗ 1 + δ0
α3 w2k ⊗ d + w3k ⊗ k)(a−α1
⊗ a−α2
)
= δ0, 0
α2,α3w1aµ1
d a−α1
⊗ aµ2
+ δ0
α3 w2aµ1
k a−α1
⊗ aµ2
d a−α2
+ w3aµ1
k a−α1
⊗ aµ2
k a−α2
,
where we have used the simpliﬁed notation a±m = ( a±)m for m ≥ 0. In the homogeneous case,
(3.1) simpliﬁes to
Aµ,α|w1=···=wn=1 = P+(µ)( kα2+···+αn
⊗ · · · ⊗ kαn−1+αn
⊗ kαn
)P−(α)
due to the identity δ0
i d + k = ki.
Given an n-iTAZRP local state σ ∈ (Z≥0)n in multiplicity representation for n ≥ 2, we deﬁne
Xσ = X (n)
σ =
∑
A(2)
µ(1),µ(2) ⊗ A(3)
µ(2),µ(3) ⊗ · · · ⊗ A(n)
µ(n−1),σ ∈ End(F ⊗n(n−1)/2), (3.3)
where the sums range over µ(a) ∈ (Z≥0)a for all a ∈ [1, n − 1]. By the deﬁnition it satisﬁes the
recursion relation
X (n)
σ =
∑
µ∈(Z≥0)n−1
X (n−1)
µ ⊗ A(n)
µ,σ, (3.4)
where the n = 2 case should be understood as X (2)
σ = ∑
µ∈Z≥0
A(2)
µ,σ. Now we state our ﬁrst main
result.
Theorem 3.1. The steady state probability of the n-iTAZRP in basic sectors is given in the matrix
product form
P(σ1, . . . , σL) = ( w2 · · · wn)−1Tr
(
Xσ1 · · · XσL
)
,
where the trace is taken over F ⊗n(n−1)/2.
Before the proof we check basic properties of the formula.
Lemma 3.2. The quantity (w2 · · · wn)−1Tr
(
Xσ1 · · · XσL
)
is ﬁnite and is a homogeneous polynomial
in w1, . . . , wn of degree (n − 1)(L − 1) with coeﬃcients from Z≥0.
8 ATSUO KUNIBA, SHOUYA MARUYAMA, AND MASATO OKADO
Proof. From (3.3) the trace Tr
(
Xσ1 · · · XσL
)
is expanded as
∑
TrF
(
A(2)
µ(1)
1 ,µ(2)
1
· · ·A(2)
µ(1)
L ,µ(2)
L
)
· · · TrF ⊗n−1
(
A(n)
µ(n−1)
1 ,σ1
· · ·A(n)
µ(n−1)
L ,σL
)
, (3.5)
where the sums extend over µ(a)
i ∈ (Z≥0)a for each ( a, i) ∈ [1, n − 1] × ZL. Let us set µ(a)
i =
(µ(a),1
i , . . . , µ(a),a
i ). Since P+(µ), P−(α) and Kr in (3.1) are creation, annihilation and diagonal
operators respectively, the traces are non-vanishing only if ∑
i∈ZL µ(a−1),b
i = ∑
i∈ZL µ(a),b
i for 1 ≤
b < a ≤ n. Here we have set µ(n),b
i = σb
i (b ∈ [1, n]), which is the multiplicity of b in σi as in (2.1).
For the conﬁguration ( σ1, . . . , σL) in the basic sector S(m1, . . . , mn), this leads to the constraint
∑
i∈ZL
µ(a)
i = (m1, m2, . . . , ma) ( a ∈ [1, n]) (3.6)
so that there are only ﬁnitely many choices for the summation variab les. Remark that (3.6) is equiv-
alent to saying that ( µ(a)
1 , . . . , µ(a)
L ) is a conﬁguration of the a-iTAZRP in the sector S(m1, . . . , ma)
which is again basic. In particular from ∑
i∈ZL µ(a),a
i = ma > 0, there is at east one i ∈ ZL such
that µ(a),a
i > 0, therefore the associated operator A(a)
µ(a−1)
i ,µ(a)
i
reduces to the ‘last term’ involving
waKa in (3.1). Since it contains wak⊗a−1, the factor Tr F ⊗a−1 (A(a)
µ(a−1)
1 ,µ(a)
1
· · · A(a)
µ(a−1)
L ,µ(a)
L
) is ﬁnite
and divisible by wa for a ∈ [2, n]. Thus the homogeneous degree of ( w2 · · · wn)−1Tr
(
Xσ1 · · · XσL
)
is ( n − 1)L − (n − 1) = ( n − 1)(L − 1). The fact that the coeﬃcients belong to Z≥0 is obvious. □
The key ingredient for proving Theorem 3.1 is
Proposition 3.3 (Generalized hat relation) . Let n ≥ 2. For any α, β ∈ (Z≥0)n and µ, ν ∈
(Z≥0)n−1, the Aµ,α and ˆAµ,α in (3.1) and (3.2) satisfy
∑
γ,δ ∈(Z≥0)n
hα,β
γ,δ Aµ,γAν,δ −
∑
κ,λ∈(Z≥0)n−1
h
κ,λ
µ,ν Aκ,αAλ,β = ˆAµ,αAν,β − Aµ,α ˆAν,β , (3.7)
where h
κ,λ
µ,ν denotes the matrix element (2.6) of the local Markov matrix f or the (n − 1)-iTAZRP
involving w1, . . . , wn−1.
We have proved (3.7) by separating it into equalities on the coeﬃcient s of the monomial wiwj wk
case by case for each triple ( i, j, k) with 1 ≤ i ≤ j ≤ k ≤ n. The calculation is direct but quite
lengthy hence omitted here. The relation (3.7) reads as ( A ⊗ A)h − h(A ⊗ A) = ˆA ⊗ A − A ⊗ ˆA in
the matrix notation, and has the same form as the inhomogeneous n-TASEP case [4].
Proof of Theorem 3.1 . In view of (2.8) we are to show the ﬁrst line of the following for any
σ = (σ1, . . . , σL) ∈ S(m1, . . . , mn):
0 =
∑
i∈ZL
∑
σ′
i,σ′
i+1
hσi,σi+1
σ′
i,σ′
i+1
Tr
(
Xσ1 · · · Xσ′
i
Xσ′
i+1
· · · XσL
)
=
∑
µ ∈S(m)
Tr(X (n−1)
µ1 · · ·X (n−1)
µL )
∑
i∈ZL
∑
σ′
i,σ′
i+1
hσi,σi+1
σ′
i,σ′
i+1
Tr
(
A(n)
µ1,σ1 · · · A(n)
µi,σ′
i
A(n)
µi+1,σ′
i+1
· · ·A(n)
µL,σL
)
,
To get the second line we have substituted (3.4) and set µ = (µ1, . . . , µL). Using the remark after
(3.6), we have regarded m = ( m1, . . . , mn−1) as a label of the basic sector S(m) of the ( n − 1)-
iTAZRP. Now Proposition 3.3 can be applied to the sum over σ′
i, σ′
i+1. Then the contribution from
the right hand side of (3.7) is cancelled under the sum ∑
i∈ZL thanks to the cyclicity of the trace.
Thus the relation to be veriﬁed becomes
0 =
∑
µ ∈S(m)
Tr
(
A(n)
µ1,σ1 · · · A(n)
µL,σL
) ∑
i∈ZL
∑
µ′
i,µ′
i+1
h
µi,µi+1
µ′
i,µ′
i+1
Tr(X (n−1)
µ1 · · · X (n−1)
µ′
i
X (n−1)
µ′
i+1
· · ·X (n−1)
µL ),
INHOMOGENEOUS TAZRP 9
where we have replaced the summation variables ( µi, µi+1) with ( µ′
i, µ′
i+1). By induction on n, the
proof reduces to the case n = 2. From the convention mentioned after (3.4), it amounts to chec king∑
i∈ZL
∑
µ′
i,µ′
i+1
h
µi,µi+1
µ′
i,µ′
i+1
= 0 for the 1-iTAZRP local Markov matrix h. This has been shown in the
paragraph preceding Example 2.1. □
From Theorem 3.1 and (3.4) we have
Corollary 3.4. The steady state probabilities P(σ1, . . . , σL) of the n-iTAZRP in the basic sector
S(m) is expressed as
P(σ1, . . . , σL) = w−1
n
∑
(µ1,...,µL)∈S(m)
P(µ1, . . . , µL)TrF ⊗n−1
(
Aµ1,σ1 · · · AµL,σL
)
, (3.8)
where Aµi,σi = A(n)
µi,σi , m = ( m1, . . . , mn), m = ( m1, . . . , mn−1) and P stands for the steady state
probability in the (n − 1)-iTAZRP.
Corollary 3.4 is a recursion relation between the polynomials P ∈ Z[w1, . . . , wn] and P ∈
Z[w1, . . . , wn−1].
Example 3.5. Let us conﬁrm
P(∅, ∅, 12) = w2
1 + w1w2 + w2
2, P(∅, 2, 1) = w2
2 + w1w2, P(∅, 1, 2) = w2
2,
which is contained in the 2-iTAZRP state |ξ3(1, 1)⟩ in Example 2.1. Since these conﬁgurations
(σ1, σ2, σ3) are in the sector S(1, 1), the matrix product takes the form ∑
µ1,µ2,µ3 Tr(Aµ1,σ1 Aµ2,σ2Aµ3,σ3)
with the sum obeying µ1 + µ2 + µ3 = 1 4. Switching to the multiplicity representation they read as
P(00, 00, 11) = w−1
2 Tr(A0,00A0,00A1,11) + w−1
2 Tr(A0,00A1,00A0,11) + w−1
2 Tr(A1,00A0,00A0,11),
P(00, 01, 10) = w−1
2 Tr(A0,00A0,01A1,10) + w−1
2 Tr(A0,00A1,01A0,10) + w−1
2 Tr(A1,00A0,01A0,10),
P(00, 10, 01) = w−1
2 Tr(A0,00A0,10A1,01) + w−1
2 Tr(A0,00A1,10A0,01) + w−1
2 Tr(A1,00A0,10A0,01).
The relevant operators are given by
A0,00 = w1d + w2k, A 1,00 = a+(w1d + w2k), A 0,01 = w2k, A 1,01 = w2a+k,
A0,10 = (w1d + w2k)a−, A 1,10 = a+(w1d + w2k)a−, A 0,11 = w2k a−, A 1,11 = w2a+k a−.
By a direct calculation the above traces are evaluated as
w−1
2


Tr(A0,00A0,00A1,11) Tr( A0,00A1,00A0,11) Tr( A1,00A0,00A0,11)
Tr(A0,00A0,01A1,10) Tr( A0,00A1,01A0,10) Tr( A1,00A0,01A0,10)
Tr(A0,00A0,10A1,01) Tr( A0,00A1,10A0,01) Tr( A1,00A0,10A0,01)

 =


w2
1 w1w2 w2
2
0 w1w2 w2
2
w2
2 0 0


reproducing the sought result.
Example 3.6. Let us conﬁrm P(∅, 123) = ( w1 + w2)(w1 + w2 + w3), which is contained in the
3-iTAZRP state |ξ3(1, 1, 1)⟩ in Example 2.1. This time we invoke Corollary 3.4 and consider the
formula
w−1
3
∑
µ1
1+µ1
2=µ2
1+µ2
2=1
P(µ1
1µ2
1, µ1
2µ2
2)Tr(Aµ1
1µ2
1,000Aµ1
2µ2
2,111)
= w−1
3 P(11, 00)Tr(A11,000A00,111) + w−1
3 P(10, 01)Tr(A10,000A01,111)
+ w−1
3 P(01, 10)Tr(A01,000A10,111) + w−1
3 P(00, 11)Tr(A00,000A11,111).
For the 2-iTAZRP steady state probabilities P, we apply the result in Example 2.1 and the cyclic
symmetry to ﬁnd P(11, 00) = P(00, 11) = w1 + w2 and P(10, 01) = P(10, 01) = w2. The relevant
4 W e write A(µ),(α1,α2) for example simply as Aµ,α1α2 .
10 ATSUO KUNIBA, SHOUYA MARUYAMA, AND MASATO OKADO
operators are given by
A00,000 = w1d ⊗ 1 + w2k ⊗ d + w3k ⊗ k, A 00,111 = w3(k ⊗ k)(a− ⊗ a−),
A10,000 = (a+ ⊗ 1)A00,000, A 01,000 = (1 ⊗ a+)A00,000, A 11,000 = (a+ ⊗ a+)A00,000,
A10,111 = (a+ ⊗ 1)A00,111, A 01,111 = (1 ⊗ a+)A00,111, A 11,111 = (a+ ⊗ a+)A00,111.
Then the above traces are evaluated as
w−1
3
(Tr(A11,000A00,111) Tr( A10,000A01,111)
Tr(A01,000A10,111) Tr( A00,000A11,111)
)
=
(w3 w2
w1 w1
)
reproducing the sought result.
