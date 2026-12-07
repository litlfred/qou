---
doc_id: arxiv-1604.08304v4
doc_title: "STOCHASTIC R MATRIX FOR Uq(A(1) n )"
section_id: sec-012-45-steady-state-eigenvalue
section_title: "Steady state eigenvalue"
section_number: 4.5
pages: 17-18
source_pdf: arxiv-1604.08304v4.pdf
source_sha256: cd1ce8a4348f752c
toc_source: outline
---
are characterized as the one-dimensional subspace having eigenv alues 1 and 0 for the relevant Markov
matrices, respectively. In our case, they correspond to the solu tion of the Bethe equation such that
∀u(n)
j = 0 in (70), (72), (74) and (76).
For n = 1, there remains no other Bethe equation to be solved, indicating t hat the steady state is
uniform (or possesses a product measure at most) under the per iodic boundary condition as emphasized
in [27, 10]. In general the steady state for n ≥ 2 is nontrivial. However at least on the level of Bethe
roots, they exhibit the same simplifying feature as the n = 1 case. The following example is an exposition
of this fact.
Example 12. Let n = 2 and consider the transfer matrix T (1,z | 1,1,1
1,1,1 ) (32) for the length L = 3 chain.
We concentrate on the sector speciﬁed by ( N1,N 2) = (1 , 2) in (64). It is the six-dimensional space
⊕(i,j,k):permutations of (1,2,3)C|i,j,k ⟩, where 1 = (1 , 0, 0), 2 = (0, 1, 0), 3 = (0, 0, 1) in the previous notation.
The six eigenvalues denoted by Λ 1, Λ 2, Λ ±
3, Λ ±
4 and the corresponding Baxter Q functions Q1 = Q1(z)
andQ2 =Q2(z) by which they are expressed as Λ(1 ,z | 1,1,1
1,1,1 ) = Λ(1 ,qz | 1,1,1
q,q,q ) in (68) are given as follows:
Λ 1 = 1 +
( 1 −z
q2 −z
) 3
(q2 +q4), Q 1 = 1, Q 2 = 1,
Λ 2 = 3q6z2 − 3q6z +q6 −q4z3 − 3q4z +q4 −q2z3 + 3q2z2 +q2 −z3 + 3z2 − 3z
(q2 −z)3 ,
Q1 = 1 − 3q2z
(q2 −q + 1) (q2 +q + 1), Q 2 = 3q2z2
(q2 −q + 1) (q2 +q + 1) − 3q
(
q2 + 1
)
z
(q2 −q + 1) (q2 +q + 1) + 1,
Λ ±
3 = − 3q6z − 2q6 + 2q4z3 − 12q4z2 + 9q4z − 2q4 + 2q2z3 + 3q2z ±i
√
3
(
q2 − 1
) 3
z − 2q2 + 2z3 − 6z2 + 3z
2 (q2 −z)3 ,
Q1 = 1 +
(√
3q2 ∓ 3iq2 −
√
3 ∓ 3i
)
q2z
2(−1 ±iq)(q ∓i) (q2 −q + 1) (q2 +q + 1), Q 2 = 1 ∓ iq
(√
3q2 ∓ 3iq2 −
√
3 ∓ 3i
)
z
2 (q2 −q + 1) (q2 +q + 1) ,
Λ ±
4 = 3q6z2 − 6q6z + 2q6 − 2q4z3 + 3q4z2 + 2q4 − 2q2z3 + 9q2z2 ∓i
√
3
(
q2 − 1
) 3
z2 − 12q2z + 2q2 − 2z3 + 3z2
2 (q2 −z)3 ,
Q1 = 1, Q 2 = q2(√
3q2 ± 3iq2 −
√
3 ± 3i
)
z2
2(−1 ±iq)(q ∓i) (q2 −q + 1) (q2 +q + 1) − 3qz
q2 + 1 + 1.
Note that Λ 1 = 1 under the specialization z = 1 to the stochastic point.
General case is similar. We conjecture that the unique eigenvalue Λ sst(l,z |m1,...,mL
w1,...,wL
) relevant to the
steady state corresponds to the Baxter Q functions ∀Qa(z) = 1 in (67), or equivalently ∀u(a)
j = 0. From
(65) and (67), it reads explicitly as
Λ sst(l,z |m1,...,mL
w1,...,wL
) = 1 +
l∑
r=1
L∏
i=1
(ql−miwi/z;q−2)l−r+1
(ql+miwi/z;q−2)l−r+1
∑
n≥ar ≥ar+1≥···≥al≥1
q2Nar +2Nar+1 +···+2Nal. (77)
It indeed satisﬁes Λ sst(l,z =ql| m1,...,mL
qm1,...,qmL ) = 1. This eigenvalue is exceptional in that the Bethe equations
are trivially satisﬁed 9.
9To see ∀u(a)
j = 0 is a solution of the Bethe equation, multiply (73) or (75) b y their denominators.
18 A. KUNIBA, V. V. MANGAZEEV, S. MARUYAMA, AND M. OKADO
On the other hand, steady states themselves are nontrivial for m ultispecies case n ≥ 2.
Example 13. In the n = 2 species continuous time Markov process (58) with the local tran sition rate
(59) and ǫ = 1, the (unnormalized) steady state in the sector ( N1,N 2) = (1 , 2) for L = 3, 4 takes the
form | ¯PL⟩ + cyclic permutations with
| ¯P3⟩ = 3(1 −qµ)|∅, ∅, 12⟩+ (2 +q)(1 −µ)|∅, 2, 1⟩+ (1 + 2q)(1 −µ)|∅, 1, 2⟩,
| ¯P4⟩ = 4(1 −qµ)|∅, ∅, ∅, 12⟩+ (3 +q)(1 −µ)|∅, ∅, 2, 1⟩+ 2(1 +q)(1 −µ)|∅, 1, ∅, 2⟩+ (1 + 3q)(1 −µ)|∅, ∅, 1, 2⟩,
where ∅ = (0, 0), 1 = (1, 0), 2 = (0, 1) and 12 = (1 , 1).
The same data for the model with the adjacent transition rate (63 ) read
| ¯P ′
3⟩ = 3|∅, ∅, 12⟩+ (2 +q)|∅, 2, 1⟩+ (1 + 2q)|∅, 1, 2⟩,
| ¯P ′
4⟩ = 4|∅, ∅, ∅, 12⟩+ (3 +q)|∅, ∅, 2, 1⟩+ 2(1 +q)|∅, 1, ∅, 2⟩+ (1 + 3q)|∅, ∅, 1, 2⟩,
which indeed agree with | ¯P3⟩ and | ¯P4⟩ withµ = 0. In another sector ( N1,N 2) = (2, 3), the corresponding
data are given by
| ¯P ′′
3 ⟩ = 3(2 +q)|∅, ∅, 112⟩+ 3(1 +q +q2)|∅, 2, 11⟩+ 3(1 +q)(1 +q +q2)|∅, 1, 12⟩
+ (1 +q)(5 + 2q + 2q2)|∅, 12, 1⟩+ (1 + 2q + 5q2 +q3)|∅, 11, 2⟩+ (1 +q)(2 +q)(1 +q +q2)|1, 1, 2⟩,
| ¯P ′′
4 ⟩ = 2(5 + 3q)|∅, ∅, ∅, 112⟩+ 2(3 + 3q + 2q2)|∅, ∅, 2, 11⟩+ 2(1 +q)(2 + 3q + 3q2)|∅, ∅, 1, 12⟩
+ (1 +q)(9 + 4q + 3q2)|∅, ∅, 12, 1⟩+ (1 + 3q + 9q2 + 3q3)|∅, ∅, 11, 2⟩+ (3 + 5q + 7q2 +q3)|∅, 2, ∅, 11⟩
+ (1 +q)(5 + 5q + 5q2 +q3)|∅, 2, 1, 1⟩+ (1 +q)(7 + 4q + 5q2)|∅, 1, ∅, 12⟩
+ (1 +q)2(3 + 3q + 2q2)|∅, 1, 2, 1⟩+ (1 +q)2(2 + 3q + 3q2)|∅, 1, 1, 2⟩,
where 11 = (2 , 0) and 112 = (2 , 1). The specialization of | ¯P ′
3⟩, | ¯P ′
4⟩ and | ¯P ′′
3 ⟩ at q = 0 exactly reproduce
|ξ3(1, 1)⟩, |ξ4(1, 1)⟩ and |ξ3(2, 1)⟩ available in [17, Ex. 2.1 |∀wa=1]. It is notable that the (unnormalized)
steady state probabilities are polynomials in q with nonnegative integer coeﬃcients.
As these examples indicate, steady states for multispecies case n ≥ 2 are involved but algebraic10 in
that no transcendental input from nontrivial solutions to the Bet he equation is required. The steady
states are known to exhibit rich combinatorial and algebraic struct ures related to the crystal base of
quantum groups and the tetrahedron equation already at q = 0 [18]. Their systematic investigation will
be presented elsewhere.
