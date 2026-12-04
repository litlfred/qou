---
doc_id: arxiv-1704.05621v2
doc_title: "PROOF OF CHAPOTON’S CONJECTURE ON NEWTON POLYGONS OF q-EHRHART POLYNOMIALS"
section_id: sec-001-2-the-main-result
section_title: "The main result"
section_number: 2
pages: 4-7
source_pdf: arxiv-1704.05621v2.pdf
source_sha256: 22311cc263e08d51
toc_source: outline
doc_brief: "PROOF OF CHAPOTON’S CONJECTURE ON NEWTON POLYGONS OF q-EHRHART POLYNOMIALS — Recently, Chapoton found a q-analog of Ehrhart polynomials, which are polynomials in x whose coeﬃcients are rational"
---
In this section we state our main theorem, which implies Conjecture 1 .2.
We ﬁrst recall some deﬁnitions on permutations and posets. We ref er the reader
to [8] for more details.
The set of nonnegative integers is denoted by N.
Let Sm be the set of permutations of {1, 2, . . . , m}. For π = π1 . . . πm ∈ Sm, a
descent of π is an integer 1 ≤ i ≤ m − 1 such that πi > π i+1. We denote by Des( π)
the set of descents of π. We deﬁne maj( π) =∑
i∈Des(π) i and des( π) = | Des(π)|.
Let P be a poset on {1, 2, . . . , m}. A P -partition is an order-reversing map σ :
P → N, i.e., σ(x) ≥ σ(y) if x ≤P y. For a P -partition σ, let |σ| = σ(1) +· · ·+ σ(m).
We denote by P(P ) the set of P -partitions. For an integer n, we denote by P(P, n)
the set of P -partitions σ satisfying σ(x) ≤ n for all x ∈ P .
We say that P is naturally labeled if x ≤P y implies x ≤ y. A linear extension
of P is a permutation π = π1 . . . πm ∈ Sm such that πi ≤P πj implies i ≤ j. We
denote by L(P ) the set of linear extensions of P . Note that if P is naturally labeled,
L(P ) always contains the identity permutation.
We need the following lemma, which gives a connection between certain gener-
ating functions for P(P, n) and L(P ).
Lemma 2.1. For a naturally labeled poset P on {1, 2, . . . , m}, we have
∑
σ∈P(P,n)
q|σ| =
∑
π∈L(P )
qmaj(π)
[ n − des(π) + m
m
]
q
.
Proof. For a permutation w ∈ Sm, let Sw denote the set of all functions f : P → N
satisfying the following conditions:
• f (w1) ≥ f (w2) ≥ · · · ≥ f (wm) and
• f (wi) > f (wi+1) if i ∈ Des(w).
It is well known [8, Lemma 3.15.3] that
P(P ) =
⨄
π∈L(P )
Sπ.
Let Sπ(n) = Sπ ∩ P (P, n). Then we have
P(P, n) =
⨄
π∈L(P )
Sπ(n).
Thus,
∑
σ∈P(P,n)
q|σ| =
∑
π∈L(P )
∑
σ∈Sπ (n)
q|σ| =
∑
π∈L(P )
∑
n≥i1≥···≥im≥0
ij >ij+1 if j∈Des(π)
qi1+···+im.
It is shown in [6, Lemma 4.5] that
∑
n≥i1≥···≥im≥0
ij >ij+1 if j∈Des(π)
qi1+···+im = qmaj(π)
[ n − des(π) + m
m
]
q
,
which completes the proof. □
PROOF OF CHAPOTON’S CONJECTURE ON NEWTON POLYGONS 5
For a poset P , we denote its dual by P , that is, x ≤P y if and only if y ≤P x.
By deﬁnition, for a poset P and an integer n ∈ N, we have
(1) W (nO(P ), q) =
∑
σ∈P(P ,n)
q|σ|.
Therefore, the q-Ehrhart polynomial EP (x) of O(P ) is closely related to P -partitions
of P . The next proposition shows that EP (x) can be written as a generating func-
tion for linear extensions of P .
Proposition 2.2. Let P be a poset on {1, 2, . . . , m}. Suppose that P is naturally
labeled. Then the q-Ehrhart polynomial of O(P ) is
EP (x) = 1
[m]q!
∑
π∈L(P )
qmaj(π)
m∏
i=1
([i − des(π)]q + qi−des(π)x).
Proof. Let f (x) be the right hand side. Then
f ([n]q) =
∑
π∈L(P )
qmaj(π)
∏ m
i=1[i − des(π) + n]q
[m]q! =
∑
π∈L(P )
qmaj(π)
[ n − des(π) + m
m
]
q
.
On the other hand, by Lemma (2.1) and (1), we have
W (nO(P ), q) =
∑
π∈L(P )
qmaj(π)
[ n − des(π) + m
m
]
q
.
Thus f ([n]q) = W (nO(P ), q) for all n ∈ N and we obtain EP (x) = f (x). □
Now we deﬁne a polynomial FP (q, x) in q and x, which will be used throughout
this paper.
Deﬁnition 2.3. For a poset P on {1, 2, . . . , m}, we deﬁne
FP (q, x) =
∑
π∈L(P )
qmaj(π)
m∏
i=1
([i − des(π)]q + qi−des(π)x).
Note that we always have FP (q, x) ∈ Z[q, x] because for every π ∈ L (P ), the
power of q in each summand is at least
maj(π) +
des(π)∑
i=1
(i − des(π)) ≥
( des(π) + 1
2
)
+
( des(π) + 1
2
)
− des(π)2 ≥ 0.
Proposition 2.2 implies that for a naturally labeled poset P on {1, 2, . . . , m}, we
have
(2) FP (q, x) = [ m]q!EP (x).
Proposition 2.4. Let P be a poset on {1, 2, . . . , m} such that P is naturally
labeled. Suppose that a1 ≤ a2 ≤ · · · ≤ am is the increasing rearrangement of
mc(1), . . . ,mc(m). Then we have
Newton(NP (q, x)) = C(a1, . . . , am; h),
for some h ≥ a1 + · · · + am if and only if
Newton(FP (q, x)) = C(a1, . . . , am; h′),
6 JANG SOO KIM AND U-KEUN SONG
for some h′ ≥ a1 + · · · + am. Moreover, in this case we always have h′ = h + r,
where r = deg φ(q) and φ(q) = gcd( FP (q, x), [m]q!).
Proof. By (2), we have
FP (q, x) = NP (q, x)φ(q).
Since φ(q) divides [ m]q!, the leading coeﬃcient and the constant term of φ(q) are
both 1. Thus, we have
φ(q) = qr + cr−1qr−1 + · · · + c1q1 + 1,
for some c1, . . . , cr−1 ∈ Z. Hence, for each 1 ≤ k ≤ m, we have
max{i : [qixk]NP (q, x) ⁄= 0} = max{i : [qi+rxk]FP (q, x) ⁄= 0},
min{i : [qixk]NP (q, x) ⁄= 0} = min{i : [qixk]FP (q, x) ⁄= 0},
which imply the statement. □
Now we state our main theorem.
Theorem 2.5. Let P be a naturally labeled poset on {1, 2, . . . , m}. Let b1 ≤ b2 ≤
· · · ≤ bm be the increasing rearrangement of mc(1), mc(2), . . . ,mc(m). Then the
Newton polygon of
FP (q, x) = [ m]q!EP (x) =
∑
π∈L(P )
qmaj(π)
m∏
i=1
([i − des(π)]q + qi−des(π)x)
is given by
Newton(FP (q, x)) = C
(
b1, . . . , bm;
( m + 1
2
))
.
We prove Theorem 2.5 in Section 4. Note that in Theorem 2.5 we have
b1 + · · · + bm ≤
( m + 1
2
)
,
which follows from the fact that b1 = 1 and bi+1 ≤ bi + 1 for all i.
We ﬁnish this section by showing that Theorem 2.5 implies Conjecture 1 .2.
Proof of Conjecture 1.2. Note that relabeling of P does not aﬀect EP (q, x). Hence,
we can assume that P is naturally labeled. Observe that mcP (x) = mc P (x) for all
x ∈ {1, 2, . . . , m}. By Theorem 2.5,
Newton(FP (q, x)) = C
(
a1, . . . , am;
( m + 1
2
))
.
By Proposition 2.4, we obtain that
Newton(NP (q, x)) = C(a1, . . . , am; h),
for some integer h ≥ a1 + · · · + am. This completes the proof. □
PROOF OF CHAPOTON’S CONJECTURE ON NEWTON POLYGONS 7
