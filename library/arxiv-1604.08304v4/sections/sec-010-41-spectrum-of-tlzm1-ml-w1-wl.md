---
doc_id: arxiv-1604.08304v4
doc_title: "STOCHASTIC R MATRIX FOR Uq(A(1) n )"
section_id: sec-010-41-spectrum-of-tlzm1-ml-w1-wl
section_title: "Spectrum of T(l,z|m1,…, mL w1,…, wL)"
section_number: 4.1
pages: 14-16
source_pdf: arxiv-1604.08304v4.pdf
source_sha256: cd1ce8a4348f752c
toc_source: outline
---
w1,...,wL
). Let Λ(l,z |m1,...,mL
w1,...,wL
) denote the eigenvalues of the transfer matrix
T (l,z |m1,...,mL
w1,...,wL
) (32) where l,mi ∈ Z≥1. It is described by the Bethe ansatz. See for example [19,
Chap.7,8] for a review and also [11] for a recent development.
We ﬁrst illustrate the Uq(A(1)
1 ) case. Consider the subspace of ⨁ C|α1,...,α L⟩ ∈ Vm1 ⊗ · · · ⊗VmL
speciﬁed by the weight condition on the arrays αi = (αi,1,αi,2) ∈ Bmi as (∑ L
i=1αi,1,∑ L
i=1αi,2) =
(N1,∑ L
i=1mi −N1). The T (l,z |m1,...,mL
w1,...,wL
) is the transfer matrix of a higher spin vertex model whose
auxiliary space is degree l symmetric tensor representation Vl. Its eigenvalues are given, for instance for
l = 1, 2 by
Λ(1,z |m1,...,mL
w1,...,wL
) = Q1(qz)
Q1(q−1z) +q2N1
L∏
i=1
(q−mi+1wi −z
qmi+1wi −z
) Q1(q−3z)
Q1(q−1z),
Λ(2,z |m1,...,mL
w1,...,wL
) = Q1(q2z)
Q1(q−2z) +q2N1
L∏
i=1
(q−mi+2wi −z
qmi+2wi −z
) Q1(q2z)Q1(q−4z)
Q1(z)Q1(q−2z)
+q4N1
L∏
i=1
(q−mi+2wi −z
qmi+2wi −z
q−miwi −z
qmiwi −z
) Q1(q−4z)
Q1(z) ,
STOCHASTIC R MATRIX 15
whereQ1(z) =∏ N1
k=1(1 −zu(1)
k ) is called the Baxter Q function whose roots are determined by the Bethe
equation:
−
L∏
i=1
(
1 −q−miwiu(1)
j
1 −qmiwiu(1)
j
)
=q−2N1
Q1(q2/u(1)
j )
Q1(q−2/u(1)
j )
=
N1∏
k=1
u(1)
j −q2u(1)
k
q2u(1)
j −u(1)
k
.
It is the generic pole-freeness condition of the eigenvalue formulas despite the presence of zeroes in Q1(z).
The above Λ(1 ,z |m1,...,mL
w1,...,wL
) with ∀mi = 1 and w1 = · · · =wL corresponds to the homogeneous six-vertex
model in [1, eq.(8.9.13)].
Denote T (l,z |m1,...,mL
w1,...,wL
) simply by T (l,z ). Then as the consequence of the fusion procedure, it is
known to obey the T-system (cf. [19]):
T (l,zq )T (l,zq −1) = T (l + 1,z )T (l − 1,z ) +q2lN1
l∏
s=1
L∏
i=1
(q−miwi −ql−2s+1z
qmiwi −ql−2s+1z
)
id,
where T (0,z ) = id. Solving the same recursion relation for the eigenvalues startin g from the initial
condition l = 0, 1, one arrives at the formula for Λ( l,z |m1,...,mL
w1,...,wL
) with general l. The result is presented
neatly in terms of
1 z = Q1(qz)
Q1(q−1z), 2 z =q2N1
L∏
i=1
(q−mi+1wi −z
qmi+1wi −z
) Q1(q−3z)
Q1(q−1z)
as the sum over one-row semistandard Young tableaux with entries from {1, 2}. For instance,
Λ(1,z |m1,...,mL
w1,...,wL
) = 1 z + 2 z, Λ(2,z |m1,...,mL
w1,...,wL
) = 1 zq 1 zq−1 + 1 zq 2 zq−1 + 2 zq 2 zq−1.
The general rank case Uq(A(1)
n ) is quite parallel. We consider the weight space ⨁ C|α1,...,α L⟩ ∈
Vm1 ⊗ · · · ⊗VmL speciﬁed by the following condition on the arrays αi = (αi,1,...,α i,n+1) ∈Bmi
L∑
i=1
αi,a =δa,n+1
L∑
i=1
mi +Na −Na−1 (a ∈ [1,n + 1]), (64)
where 0 ≤N1 ≤ · · · ≤ Nn ≤∑ L
i=1mi and N0 =Nn+1 = 0. Introduce the functions 8
a z =q2Na Qa−1(qa−nz)Qa(qa−3−nz)
Qa−1(qa−2−nz)Qa(qa−1−nz)
L∏
i=1
(q−mi+1wi −z
qmi+1wi −z
) θ(a≤n)
(a ∈ [1,n + 1]), (65)
Qa(z) =
Na∏
k=1
(1 −zu(a)
k ) ( a ∈ [1,n ]), Q 0(z) = Qn+1(z) = 1.
The numbers {u(a)
j |a ∈ [1,n ],j ∈ [1,Na]} are solutions to the Bethe equation:
−
L∏
i=1
(
1 −q−miwiu(n)
j
1 −qmiwiu(n)
j
) δa,n
=q2Na+1−2Na
Qa−1(q−1/u(a)
j )Qa(q2/u(a)
j )Qa+1(q−1/u(a)
j )
Qa−1(q/u(a)
j )Qa(q−2/u(a)
j )Qa+1(q/u(a)
j )
. (66)
The eigenvalues Λ( l,z |m1,...,mL
w1,...,wL
) of (32) on the subspace with the weight (64) are expressed as th e sum
over the tableaux:
Λ(l,z |m1,...,mL
w1,...,wL
) =
∑
n+1≥a1≥a2≥···≥al≥1
a1 zql−1 a2 zql−3 · · · al zq−l+1, (67)
where the summands stand for products of (65). They correspo nd exactly to the semistandard tableaux
on n ×l rectangle provided that (65) is regarded as the single column ﬁlled wit h {1, 2,...,n + 1} \ {a}.
Example 11. Forn = 2 one has
Λ(1,z |m1,...,mL
w1,...,wL
) = Q2(qz)
Q2(q−1z) +
L∏
i=1
(q−mi+1wi −z
qmi+1wi −z
)(
q2N2 Q1(z)Q2(q−3z)
Q1(q−2z)Q2(q−1z) +q2N1Q1(q−4z)
Q1(q−2z)
)
(68)
8 Reﬂecting Remark 1, we switch to the dual tableaux with “hole ” entries meaning 1 = 2 , 2 = 1 for n = 1.
16 A. KUNIBA, V. V. MANGAZEEV, S. MARUYAMA, AND M. OKADO
and the Bethe equation:
−1 = q2N2−2N1
Q1(q2/u(1)
j )Q2(q−1/u(1)
j )
Q1(q−2/u(1)
j )Q2(q/u(1)
j )
,
−
L∏
i=1
1 −q−miwiu(2)
j
1 −qmiwiu(2)
j
=q−2N2
Q1(q−1/u(2)
j )Q2(q2/u(2)
j )
Q1(q/u(2)
j )Q2(q−2/u(2)
j )
.
Examples of actual eigenvalues and Bethe roots are available in Exam ple 12.
In general let us separate the sum (67) into two cases according t o al =n + 1 or al ≤n. The former
consists of the single term corresponding to a1 = · · · = al = n + 1, whereas the latter always contains∏ L
i=1
q−miwi−q−lz
qmiwi−q−lz . This leads to the decomposition
Λ(l,z |m1,...,mL
w1,...,wL
) = Qn(qlz)
Qn(q−lz) +
L∏
i=1
(q−miwi −q−lz
qmiwi −q−lz
)
X(z), (69)
where X(z) is a rational function without a pole at z =ql in general.
