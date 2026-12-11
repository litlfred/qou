---
doc_id: arxiv-1005.4580v4
doc_title: "THE DEGREE OF A q-HOLONOMIC SEQUENCE IS A QUADRATIC QUASI-POLYNOMIAL"
section_id: sec-014-31-generalized-power-sums
section_title: "Generalized power sums"
section_number: 3.1
pages: 12-13
source_pdf: 1005.4580v4.pdf
source_sha256: 1005295c08740ce6
toc_source: outline
---
constant coeﬃcients. In this rather trivial case, for every n,fn(q) is a constant function of q, so the degree is easy to
compute.
Generalized power sums play a key role to the SML theorem. For a detailed discussion, see [ vdP89] and also
[EvdPSW03]. Recall that a generalized power sum an for n = 0, 1, 2,... is an expression of the form
(23) an =
m∑
i=1
Ai(n)αn
i
with roots αi, 1 ≤ i ≤ m, distinct nonzero quantities, and coeﬃcients Ai(n) polynomials respectively of degree
n(i) − 1 for positive integers n(i), 1 ≤i ≤m. The generalized power sum an is said to have order
d =
m∑
i=1
n(i)
and satisﬁes a linear recursion with constant coeﬃcients of the form
an+d =s1an+d−1 + · · · +sdan
where
s(x) =
m∏
i=1
(1 −αix)n(i) = 1 −s1x −...s dxd.
It is well known that a sequence satisﬁes a linear recursion w ith constant coeﬃcients if and only if it is a generalized
power sum. The LMS theorem concerns the zeros of a generalize d power sum.
Theorem 3.1. [Sko35, Mah35, Lec53] The zero set of a generalized power sum is the union of a ﬁnite s et and a
ﬁnite set of arithmetic progressions.
3.2. Proof of theorem 1.4. Consider a formal WKB series
fτ,n (q) = qn2γ +ηnµn ∑
j,k ≥0
cτ,j,k (n)q
j+nk
r
where η = δ(λ(q)), µ = lt(λ(q)) ∈ Q and cτ,j,k (n) are generalized power sums with rth roots of 1. Fix a sequence
fn(q) given by a ﬁnite Q((q1/r ))-linear combination of formal WKB series fτi (u,q ). It follows that
(24) fn(q) =
∑
i∈I
ci(q)fτi,n (q) =
∑
i∈I
qn2γ i+η inµn
i
∑
j,k ≥0
ci,j,k (n)q
j+nk
r
where I is a ﬁnite set, ci(q) ∈ Q((q1/r )) are non-zero and ( τi,λ i) are pairwise distinct. Consider the subset I ′ of I
where the minimum
min
i∈I
{γi}
is achieved.
Case 1 . If I ′ consists of a single element i0 and ci0,j 0,k 0 (n) is not identically zero, then let us concentrate on the
following part of fn(q):
fn(q) = qn2γ i0 +η i0 nµn
i0ci0,j 0,k 0 (n)q
j0 +nk0
r +...
THE DEGREE OF A q-HOLONOMIC SEQUENCE IS A QUADRATIC QUASI-POLYNOMIAL 13
The LMS theorem concludes that there is a ﬁnite set of full ari thmetic progressions that cover the set of natural
numbers with ﬁnite complement, such that the restriction of the degree of fn(q) to each full arithmetic progression
(with the exception of a ﬁnite set) is given by n2γi0 +ηi0n + j0+nk0
r and the leading term is given by µn
i0ci0,j 0,k 0 (n).
When ci0,j 0,k 0 (n) vanishes consider the next term in the series ( 24) and repeat the above argument. After ﬁnitely
many repetitions the process will stop since fτi,n (q) are Q((q1/r ))-linearly independent.
Case 2 . If I ′ consists of more than one element, without loss of generalit y, assume that ci, 0, 0(n) are not identically
zero for i ∈I ′. Consider the subset I ′′ of I ′ where the maximum
max
i∈I′
{ηi}
is achieved.
Case 2.1 . I ′′ consists of a single element i0. Then, it follows that
fn(q) = qn2γ i0 +η i0 nµn
i0ci0, 0, 0(n) +...
and the proof proceeds as in Case 1.
Case 2.2 . I ′′ consists of more than a single element i0. In that case, it follows that
fn(q) = qn2γ i0 +η i0 n∑
i∈I′′
µn
ici, 0, 0(n) +...
The leading term of fn(q) is a generalized power sum and the proof proceeds as in Case 1 .
