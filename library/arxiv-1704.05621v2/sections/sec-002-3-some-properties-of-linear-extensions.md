---
doc_id: arxiv-1704.05621v2
doc_title: "PROOF OF CHAPOTON’S CONJECTURE ON NEWTON POLYGONS OF q-EHRHART POLYNOMIALS"
section_id: sec-002-3-some-properties-of-linear-extensions
section_title: "Some properties of linear extensions"
section_number: 3
pages: 7-9
source_pdf: arxiv-1704.05621v2.pdf
source_sha256: 22311cc263e08d51
toc_source: outline
doc_brief: "PROOF OF CHAPOTON’S CONJECTURE ON NEWTON POLYGONS OF q-EHRHART POLYNOMIALS — Recently, Chapoton found a q-analog of Ehrhart polynomials, which are polynomials in x whose coeﬃcients are rational"
---
In this section we prove some properties of posets which will be used in the next
section.
Lemma 3.1. Let P be a naturally labeled poset on {1, 2, . . . , m} and π ∈ L (P ).
Suppose that Des(π) ⁄= ∅ and c is the largest descent of π. Then there is a permu-
tation σ ∈ L(P ) such that Des(σ) = Des( π) \ {c}.
Proof. Let j be the second largest descent of π. If c is the only descent of π, we
set j = 0. Let σ = π1 . . . πj π′
j+1 . . . π′
m, where π′
j+1 < · · · < π ′
m is the increasing
rearrangement of πj+1, . . . , πm.
We claim that σ ∈ L (P ). Consider two elements x and y with x < P y. If y is
in π1 . . . πj , since π is a linear extension, x must appear before y. Otherwise y is
in the increasing sequence π′
j+1 . . . π′
m. Since P is naturally labeled, x < y and x
cannot appear after y in π′
j+1 . . . π′
m. Thus we always have x before y in σ.
Since πj > π j+1 ≥ π′
j+1, we have Des( σ) = Des( π) \ {c}.
□
Deﬁnition 3.2. Let π = π1 . . . πm ∈ Sm. A descent block of π is a maximal
consecutive subsequence of π which is in decreasing order. We denote by DB i(π)
the set of elements in the ith descent block of π.
For example, if π = 384196725, then the descent blocks of π are 3, 841, 96,
72, 5, and DB 1(π) = {3}, DB 2(π) = {1, 4, 8}, DB 3(π) = {6, 9}, DB 4(π) = {2, 7},
DB5(π) = {5}.
Lemma 3.3. Fix integers r, p, k, m and mutually disjoint subsets C1, . . . , Cp of
{1, 2, . . . , m} such that
|C1| + · · · + |Cp−1| ≤ k < |C1| + · · · + |Cp|.
Let u = |C1| + · · ·+ |Cp| −k. Then, for every r-tuples B = (B1, . . . , Br) of mutually
disjoint subsets of {1, 2, . . . , k} satisfying Bi ⊆ C1 ∪ · · · ∪ Ci for 1 ≤ i ≤ r, we have
(3) |B1| + 2|B2| + · · · + r|Br| ≥ | C1| + 2|C2| + · · · + (p − 1)|Cp−1| + p(|Cp| − u).
Moreover, the equality holds if and only if the following con ditions hold: r = p and
Bi = Ci for 1 ≤ i ≤ r − 1 and Br ⊆ Cr.
Proof. First assume that the conditions for the equality hold. Then
r∑
i=1
i|Bi| =
r−1∑
i=1
i|Ci| + r|Br|.
Since p = r, we have |Br| = |Cp| − u and the equality of (3) holds.
Now suppose that B = (B1, . . . , Br) is an r-tuple of mutually disjoint subsets of
{1, 2, . . . , k} satisfying Bi ⊆ C1 ∪ · · · ∪ Ci for 1 ≤ i ≤ r that minimizes the value∑ r
i=1 i|Bi|. It suﬃces to show that B satisﬁes the conditions for the equality. For a
contradiction, suppose that the conditions do not hold. Then ther e are two cases.
Case 1: We can ﬁnd the smallest 1 ≤ s ≤ r − 1 such that Bs ⁄= Cs. By the
assumption on B, there is an element x ∈ Bs ∩ Cj for some 1 ≤ j ≤ s − 1. Deﬁne
B′ = (B′
1, . . . , B′
r) to be the r-tuple obtained from B by replacing Bj by Bj ∪ {x}
and Bs by Bs \ {x}. Then ∑
i=1 i|B′
i| <∑
i=1 i|Bi|, which is a contradiction.
Case 2: DB i(π) ⁄= Ci for 1 ≤ i ≤ r − 1 and DB r(π) ⁄⊆Cr. Similarly, we can ﬁnd
an element x ∈ Br ∩ Cj for some 1 ≤ j ≤ r − 1 and obtain a contradiction.
8 JANG SOO KIM AND U-KEUN SONG
By the above two cases, B must satisfy the conditions for the equality. This
ﬁnishes the proof. □
The following proposition is the key ingredient for proving Chapoton’s conjec-
ture.
Proposition 3.4. Let P be a naturally labeled poset on {1, 2, . . . , m}. Suppose that
b1 ≤ b2 ≤ · · · ≤ bm is the increasing rearrangement of mc(1), mc(2), . . . ,mc(m) and
Ci = {x ∈ P : mc(x) = i}.
Then, for π ∈ L(P ) and 0 ≤ k ≤ m, we have
maj(π) − k des(π) +
( k + 1
2
)
≥ b1 + · · · + bk.
The equality holds if and only if all of the following conditi ons hold:
• Des(π) ⊆ {1, 2, . . . , k},
• DBi(π) = Ci, for 1 ≤ i ≤ p − 1,
• DBp(π) ⊆ Cp,
where p is the integer satisfying
|C1| + · · · + |Cp−1| < k ≤ |C1| + · · · + |Cp|.
Furthermore, for every 0 ≤ k ≤ m, there is a permutation in L(P ) satisfying these
conditions.
Proof. For π ∈ Sm, let
b(π) = maj( π) − k des(π) +
( k + 1
2
)
.
Suppose that π is a permutation in L(P ) such that b(π) is the smallest. If π
has a descent greater than k, by Lemma 3.1, we can ﬁnd σ ∈ L(P ) with Des( σ) =
Des(π) \ {max(Des(π))}. Then b(σ) < b (π), which is a contradiction. If k is the
largest descent of π, by the same construction, we can remove the descent k without
changing b(π). Therefore we can assume that all descents of π are at most k − 1.
Let 1 ≤ t1 < t 2 < · · · < t r = k be the non-descents of π among 1 , 2, . . . , k, i.e.,
{t1, t2, . . . , tr} = {1, 2, . . . , k} \ Des(π).
Then
b(π) =
( k + 1
2
)
− (t1 + · · · + tr) − k(k − r) +
( k + 1
2
)
= k(r + 1) − (t1 + · · · + tr).
Note that DB i(π) = {πti− 1+1, . . . , πti } for 1 ≤ i ≤ r, where t0 = 0, and
(4) DB 1(π) ∪ · · · ∪ DBr(π) = {1, 2, . . . , k}.
Since ti = | DB1(π)|+· · ·+| DBi(π)| for 1 ≤ i ≤ r and k = | DB1(π)|+· · ·+| DBr(π)|,
we have
(5) b(π) = | DB1(π)| + 2| DB2(π)| + · · · + r| DBr(π)|.
We claim that mc( x) ≤ i for all x ∈ DBi(π). To prove this let mc( x) = ℓ and
x1 <P · · · <P xℓ = x be a maximal chain ending at x. Since π is a linear extension
of P , x1, . . . , xℓ must occur in this order in π. Since P is naturally labeled, we have
PROOF OF CHAPOTON’S CONJECTURE ON NEWTON POLYGONS 9
x1 < · · · < x ℓ. Hence each DB j(π) has at most one element among x1, . . . , xℓ. This
settles the claim.
The above claim implies that
(6) DB i(π) ⊆ C1 ∪ · · · ∪ Ci.
Let u = |C1| + · · · + |Cp| − k. By Lemma 3.3, we have
(7) b(π) ≥ |C1| + 2|C2| + · · · + (p − 1)|Cp−1| + p(|Cp| − u),
where the equality holds if and only if the following conditions hold: r = p and
DBi(π) = Ci for 1 ≤ i ≤ p − 1 and DB p(π) ⊆ Cp.
Now it remains to show that there is π ∈ L (P ) satisfying the conditions for
the equality. We construct such a permutation as follows. Let T be any subset
of Cp such that k = |C1| + · · · + |Cp−1| + |T |. Let π = π1 . . . πm ∈ Sm be the
permutation obtained from the empty sequence by appending the e lements of Ci in
decreasing order for i = 1 , 2, . . . , p− 1, the elements of T in decreasing order, and
the remaining integers in increasing order. Then π satisfying the conditions for the
equality. For a contradiction, suppose that π ⁄∈ L(P ). Then there are two elements
x, y ∈ P such that x < P y and y appears to the left of x in π. Let mc( x) = i
and mc( y) = j. Then x ∈ Ci and y ∈ Cj . Since x < P y, we have i < j and
x < y . If y is in π1 . . . πk, then j ≤ p. In this case we have x ∈ Ci = DB i(π) and
y ∈ Cj = DB j(π), which is a contradiction to the assumption that y appear to the
left of x. If y is not in π1 . . . πk, we have both x and y in πk+1 . . . πm. Since these
elements are in increasing order, we cannot have y to the left of x. Therefore we
must have π ∈ L(P ), which ﬁnishes the proof. □
The following corollary is an immediate consequence of Proposition 3.4.
Corollary 3.5. Let P be a naturally labeled poset on {1, 2, . . . , m}. Suppose that
b1 ≤ b2 ≤ · · · ≤ bm is the increasing rearrangement of mc(1), mc(2), . . . ,mc(m).
Then, for 0 ≤ k ≤ m, we have
min
{
maj(π) − k des(π) +
( k + 1
2
)
: π ∈ L(P )
}
= b1 + · · · + bk.
Moreover, for 1 ≤ k ≤ m, if P is not a chain, we have
min
{
maj(π) − k des(π) +
( k + 1
2
)
: π ∈ L(P ), 1 ≤ des(π) ≤ k
}
= b1 + · · · + bk.
Note that Corollary 3.5 allows us to ﬁnd the minimum of maj( π) − k des(π) over
π ∈ L(P ). The second part of Corollary 3.5 means that if 1 ≤ k ≤ m and P is not
a chain, the minimum of maj( π) − k des(π) +
( k+1
2
)
for all π ∈ L(P ) is attained for
π ∈ L(P ) satisfying 1 ≤ des(π) ≤ k. This will be used in the next section.
