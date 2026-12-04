---
doc_id: arxiv-1606.01978v2
doc_title: "COMBINATORIAL DESCRIPTIONS OF THE CRYSTAL STRUCTURE ON CERTAIN PBW BASES"
section_id: sec-004-23-pbw-bases-and-enumerations-of-b-by-kostant-pa
section_title: "PBW bases and enumerations of B() by Kostant partitions"
section_number: 2.3
pages: 5-9
source_pdf: arxiv-1606.01978v2.pdf
source_sha256: 51cd3cea6735e04e
toc_source: outline
doc_brief: "COMBINATORIAL DESCRIPTIONS OF THE CRYSTAL STRUCTURE ON CERTAIN PBW BASES — Using the theory of PBW bases, one can realize the crystal B(∞ ) for any semisimple Lie algebra over C using Kostant"
---
deﬁne
F (c)
i := F c
i
[c]! where [ c]! :=
c∏
j=1
qj − q−j
q − q−1 .
Given i = (i1, . . . , iN ) ∈ R(w0) and c = (ci
β ∈ ZN
≥0 : β ∈ Φ +), deﬁne
F c
i = F
(ci
β 1 )
i:β1 F
(ci
β 2 )
i:β2 · · ·F
(ci
β N
)
i:βN
where F
(ci
β k
)
i:βk
= Ti1Ti2 · · · Tik−1(F
(ci
β k
)
ik ), (2.10)
and Ti is the Lusztig automorphism of Uq(g) deﬁned in [ 15, Section 37.1.3] (there, it is
denoted T ′′
i,−1). Then the set Bi = {F c
i : c ∈ ZN
≥0} forms a Q(q)-basis of U −
q (g), called
the PBW basis . The notation βk used in the subscript of Fi:βk is because, for all k,
wt(Fi,βk) = −si1 · · ·sik−1αik = −βk. (2.11)
These are exactly the negative roots. We index the root vecto rs by the corresponding
positive roots βk. When the context is clear we omit the subscript i in Fi:βk.
Theorem 2.12 ([19]). For i ∈ R(w0), SpanA(Bi) = L(∞) and Bi + qL(∞) = B(∞).
6 BEN SALISBURY, ADAM SCHULTZE, AND PETER TINGLEY
Deﬁnition 2.13. For b ∈ B(∞), the Lusztig data associated to b is the tuple ci(b) ∈ ZN
≥0
such that F ci(b)
i + qL(∞) = b.
This gives a parametrization of B(∞) by i-Lusztig data for any i.
Proposition 2.14 ([2, 15]). Fix b ∈ B(∞) and i ∈ I.
(i) Let i ∈ R(w0) be such that, in the corresponding convex order, β1 = αi. If
ci(b) = ( cβ1, cβ2, . . . , cβN ), then ci(fib) = ( cβ1 + 1, cβ2 , . . . , cβN ). If cβ1 = 0 then
eib = 0 and otherwise ci(eib) = ( cβ1 − 1, cβ2, . . . , cβN ).
(ii) Let i ∈ R(w0) be such that, in the corresponding convex order, βN = αi. If
ci(b) = ( c1, c2, . . . , cN ) then ci(f ∗
i b) = ( cβ1, cβ2, . . . , cβN + 1). If cβN = 0 then
e∗
i b = 0 and otherwise ci(e∗
i b) = ( cβ1, cβ2, . . . , cβN − 1).
In order to use Proposition 2.14 to understand the whole crystal structure on B(∞),
we need to understand how the Lusztig data ci(b) are related for diﬀerent i. Since all
reduced expressions are related by a sequence of braid moves , it is enough to understand
what happens to ci(b) when i changes by a single braid move.
Lemma 2.15. Fix i ∈ R(w0) and let {β1 ≺ · · · ≺ βN } be the corresponding convex
ordering of Φ +.
(i) There is a reduced expressions i′ related to i by a 2-term braid move (ik, ik+1) →
(ik+1, ik) if and only if (βk|βk+1) = 0 . In this case, βk ≺ βk+1 is replaced by
βk+1 ≺′ βk after the braid move.
(ii) There is a reduced expressions i′ related to i by a braid move (ik, ik+1, ik+2) →
(ik+1, ik, ik+1), with ik = ik+2, if and only if {βk, βk+1, βk+2} form a root system
of type sl3. In this case, βk ≺ βk+1 ≺ βk+2 is replaced by βk+2 ≺′ βk+1 ≺′ βk
after the braid move.
(iii) There is a reduced expressions i′ related to i by a braid move (ik, ik+1, ik+2, ik+3) →
(ik+1, ik, ik+1, ik), with ik = ik+2 and ik+1 = ik+3, if and only if {βk, βk+1, βk+2, βk+3}
form a root system of type B2. In this case, βk ≺ βk+1 ≺ βk+2 ≺ βk+3 is re-
placed by βk+3 ≺′ βk+2 ≺′ βk+1 ≺′ βk after the braid move.
Proof. Let w = si1si2 · · · sik−1 and suppose ( βk|βk+1) = 0. Then
0 = ( βk|βk+1) = ( wαik |wsik αik+1) = ( αik |sik αik+1) = ( sik αik |αik+1) = −(αik |αik+1).
Hence aik,ik+1 = 0, and we can perform a 2-term braid move exactly when aik,ik+1 = 0.
Now βk+1 = wαik+1 and βk = wsik+1αik , so reversing ik and ik+1 clearly reverses these.
The proof of ( ii) is similar: both the condition that {βk, βk+1, βk+2} forms a root
system of type sl3 and the ability to perform a 3-term braid move of the desired f orm
are equivalent to aik,ik+1 = −1. In this situation, with w as above,
βk+2 = wsik sik+1αik = wsik (αik + αik+1) = wαik+1,
βk+1 = wsik αik+1 = w(αik + αik+1) = wsik+1αik ,
βk = wαik = wsik+1(αik + αik+1) = wsik+1sik αik+1.
By Theorem 2.5, we have βk+2 ≺′ βk+1 ≺′ βk.
The proof of ( iii) is also similar.
Lemma 2.16 ([14, §2.1]). Let b ∈ B(∞).
COMBINATORIAL DESCRIPTIONS OF PBW CRYSTALS 7
(i) If g = sl2 × sl2, then the Lusztig data c(b) and c′(b) with respect to the two
possible reduced expressions are identical (meaning cα1 = c′
α1 and cα2 = c′
α2,
but the order is reversed).
(ii) If g = sl3, then the Lusztig data c(b) and c′(b) with respect to the two possible
reduced expressions are related by
c′
α1 = max{cα1+α2, cα1 + cα1+α2 − cα2 },
c′
α1+α2 = min{cα1, cα2 },
c′
α2 = max{cα1+α2, cα2 + cα1+α2 − cα1 }.
More generally, if a reduced expression is changed by a 2- or 3-term braid move, the
Lusztig data changes according to these rules for the aﬀected roots.
Lemma 2.17 ([1, Thm. 3.1]) . If g = B2, with α1 being the long simple root, and c(b)
is the Lusztig data of b ∈ B(∞) with respect to one reduced expression, then the Lusztig
data c′(b) with respect to the other reduced expression is
c′
α1 = cα1 + cα1+α2 + cα1+2α2 − π1,
c′
α1+α2 = 2π1 − π2,
c′
α1+2α2 = π2 − π1,
c′
α2 = cα1+α2 + 2cα1+2α2 + cα2 − π2,
where
π1 = min{cα1 + cα1+α2, cα1 + cα2 , cα1+2α2 + cα2},
π2 = min{2cα1 + cα1+α2, 2cα1 + cα2, 2cα1+2α2 + cα2}.
More generally, if a reduced expression is changed by a 2- or 3-term braid move, the
Lusztig data changes according to these rules for the aﬀected roots.
The following is equivalent to Lemma 2.17, but is more suited to our purposes.
Lemma 2.18. Let g = B2, with α1 the long root and α2 the short root. If c(b) =
(cα1 , cα1+α2, cα1+2α2, cα2 ) is the Lusztig data for b ∈ B(∞) with respect to one reduced
expression, then the Lusztig data c′(b) with respect to the other reduced expression can
be found as follows: Consider the string of large and small bra ckets
T (c) = ) · · · )/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 1+α 2
(
· · ·
(
/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 1
)
· · ·
)
/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 1+2α 2
(· · ·(/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 1+α 2
) · · · )/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 2
(
· · ·
(
/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 1+2α 2
.
Cancel brackets using the rules:
• cancel as many pairs () and
()
as possible, and
• cancel remaining “
(
” and “ )” using the rule that one “
(
” can cancel either one
or two “ )”, and as many total brackets as possible are canceled.
8 BEN SALISBURY, ADAM SCHULTZE, AND PETER TINGLEY
Then
c′
α1 = # uncanceled ( + # uncanceled
(
c′
α1+α2 = # canceled () + # canceled
(
)
c′
α1+2α2 = # canceled
()
+ # canceled
(
))
c′
α2 = # uncanceled ) + 2# uncanceled
)
.
(2.19)
Equivalently,
c′
α1 = max{cα1+2α2, cα1+α2 + cα1+2α2 − cα2 , cα1 + cα1+α2 − cα2}
c′
α1+α2 = min{max{cα1+α2, cα1 + cα1+α2 − cα1+2α2}, cα2 }
c′
α1+2α2 = min{max {cα1+2α2, cα2 + 2cα1+2α2 − cα1+α2 − cα1 } , cα1 }
c′
α2 = max{cα1+α2, 2cα1+2α2 + cα1+α2 − 2cα1 , cα2 + 2cα1+2α2 − 2cα1 }.
(2.20)
More generally, if a reduced expression is changed by a 4-term braid move, then the
Lusztig data changes according to these rules for the aﬀected roots.
Proof. That ( 2.19) and ( 2.20) agree is straightforward. We must show that they agree
with Lemma 2.17. The ﬁrst and fourth formulas in ( 2.20) agree with the corresponding
formulas in Lemma 2.17 by a straightforward calculation. Since α1 + α2 and α1 + 2α2
are linearly independent, it suﬃces to show ( 2.19) gives data of the correct weight. So,
let wt( b) = xα1 + yα2. Clearly
x = #( + #
(
and y = #) + 2#
)
. (2.21)
But then
c′
α2 + 2c′
α1+2α2 + c′
α1+α2 = #) + 2#
)
= y, and
c′
α1 + c′
α1+α2 + c′
α1+2α2 = #( + #
(
= x.
(2.22)
So, wt( c′) is in fact correct.
Remark 2.23. The analogue of Lemma 2.18 in the case where g = C2, α1 is the short
root, and α2 is the long root can be obtained by interchanging the roles of α1 and α2 and
reversing the equalities in Equation ( 2.19); that is, if c(b) = ( cα1 , c2α1+α2, cα1+α2, cα2 ) is
the Lusztig data for b ∈ B(∞) with respect to one reduced expression, then the Lusztig
data c′(b) with respect to the other reduced expression can be found us ing bracketing
sequence
T (c) = ) · · · )/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 1+α 2
(
· · ·
(
/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 2
)
· · ·
)
/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
c2α 1+α 2
(· · · (/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 1+α 2
) · · · )/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 1
(
· · ·
(
/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
c2α 1+α 2
COMBINATORIAL DESCRIPTIONS OF PBW CRYSTALS 9
and setting
c′
α1 = # uncanceled ) + 2# uncanceled
)
c′
2α1+α2 = # canceled
()
+ # canceled
(
))
c′
α1+α2 = # canceled () + # canceled
(
)
c′
α2 = # uncanceled ( + # uncanceled
(
.
(2.24)
