---
doc_id: arxiv-1606.01978v2
doc_title: "COMBINATORIAL DESCRIPTIONS OF THE CRYSTAL STRUCTURE ON CERTAIN PBW BASES"
section_id: sec-003-22-reduced-expressions-and-convex-orders
section_title: "Reduced expressions and convex orders"
section_number: 2.2
pages: 4-5
source_pdf: arxiv-1606.01978v2.pdf
source_sha256: 51cd3cea6735e04e
toc_source: outline
doc_brief: "COMBINATORIAL DESCRIPTIONS OF THE CRYSTAL STRUCTURE ON CERTAIN PBW BASES — Using the theory of PBW bases, one can realize the crystal B(∞ ) for any semisimple Lie algebra over C using Kostant"
---
Deﬁnition 2.4. A total order ≺ on Φ + is called convex if, for all triples of roots β, β′, β′′
with β′ = β + β′′, we have either β ≺ β′ ≺ β′′ or β′′ ≺ β′ ≺ β.
Theorem 2.5 ([16]). There is a bijection between R(w0) and convex orders on Φ +: if
w0 = si1si2 · · ·siN , then the corresponding convex order ≺ is
β1 = αi1 ≺ β2 = si1αi2 ≺ · · · ≺ βN = si1si2 · · ·siN−1αiN .
By Theorem 2.5, we identity convex orderings with reduced expressions of w0.
Lemma 2.6. Fix two convex orders ≺, ≺′ on Φ + such that, for some root β,
{α ∈ Φ + : α ≺ β} = {α ∈ Φ + : α ≺′ β}.
Call this set X. One can make a hybrid convex order by ordering X according to ≺ and
Φ +\X according to ≺′.
Proof. Let |X| = k, and consider the reduced words i = (i1, . . . , ik, ik+1, . . . , iN ) and i′ =
(i′
1, . . . , i′
k, i′
k+1, . . . , i′
N ) related to ≺ and ≺′ respectively as in Theorem 2.5. Then i′′ =
(i1, . . . , ik, i′
k+1, . . . , i′
N ) is reduced and corresponds to the required convex order.
Deﬁnition 2.7. Fix an order i1, . . . , in on I. Deﬁne a corresponding order on Φ + as
follows. For β, β′ ∈ Φ +, let
β =
∑
i∈I
piαi and β′ =
∑
i∈I
p′
iαi.
Then β ≺ β′ if
(i) min {k : pik ⁄= 0} < min{k : p′
ik ⁄= 0}, or
COMBINATORIAL DESCRIPTIONS OF PBW CRYSTALS 5
(ii) min {k : pik ⁄= 0} = min{k : p′
ik ⁄= 0}, and, for that k,
(pik+1
pik
, pik+2
pik
, . . . , pin
pik
)
<
(
p′
ik+1
p′
ik
,
p′
ik+2
p′
ik
, . . . , p′
in
p′
ik
)
in lexicographical order.
Example 2.8. Consider type D4 and the enumeration i1 = 1, i2 = 2, i3 = 3, and
i4 = 4. The corresponding order on Φ + from Deﬁnition 2.7 is
1 ≺ 12 ≺ 124 ≺ 123 ≺ 1234 ≺ 12234 ≺ 2 ≺ 24 ≺ 23 ≺ 234 ≺ 3 ≺ 4,
where, for example, 124 means α1 + α2 + α4. This is diﬀerent from the convex order
corresponding to this enumeration in, for example, [ 12] (which orders roots c1α1 +c2α2 +
c3α3+c4α4 by lexicographically ordering the set ( c1
c , c2
c , c3
c , c4
c ) where c = c1+c2 +c3+c4)
since, in particular, the roots 124 and 123 are reversed.
Lemma 2.9. For any enumeration of I, the order on Φ + from Deﬁnition 2.7 is convex.
Proof. It is immediate that ≺ deﬁnes a total order on Φ +. Fix β = ∑
i∈I piαi, β′ =∑
i∈I p′
iαi, and β′′ = ∑
i∈I p′′
i αi such that β′ = β + β′′. Without loss of generality,
assume β ≺ β′′. Let m = min{k : pik ⁄= 0}, and similarly for m′ and m′′.
If m < m ′′, then m′ = m < m ′′, so β′ ≺ β′′. Also, pim = p′
im and, for each j > m ,
p′
ij ≥ pij , with at least one of these inequalities being strict, so β ≺ β′.
If m = m′′, then this is also equal to m′. Let s > m be minimal such that pis
pim
< p′′
is
p′′
im
.
Clearly pis
pim
< p′
is
p′
im
< p′′
is
p′′
im
and pij
pim
=
p′
ij
p′
im
=
p′′
ij
p′′
im
for all m < j < s , so β ≺ β′ ≺ β′′, as required.
