---
doc_id: arxiv-1606.01978v2
doc_title: "COMBINATORIAL DESCRIPTIONS OF THE CRYSTAL STRUCTURE ON CERTAIN PBW BASES"
section_id: sec-009-43-bracketing-rules-in-rank-2
section_title: "Bracketing rules in rank 2"
section_number: 4.3
pages: 16-19
source_pdf: arxiv-1606.01978v2.pdf
source_sha256: 51cd3cea6735e04e
toc_source: outline
doc_brief: "COMBINATORIAL DESCRIPTIONS OF THE CRYSTAL STRUCTURE ON CERTAIN PBW BASES — Using the theory of PBW bases, one can realize the crystal B(∞ ) for any semisimple Lie algebra over C using Kostant"
---
component of fi(c), where c is an i-Lusztig datum for some i ∈ R(w0) and β is a
positive root.
Lemma 4.19. Let g = sl3 and set i = (1, 2, 1). For any i-Lusztig datum c = (cα1 , cα1+α2, cα2),
f2(c) can be calculated as follows. Make the string of brackets
S2(c) = ) · · · )/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 1+α 2
(· · · (/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 1
) · · · )/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 2
.
Then c and f2(c) diﬀer as follows.
• If there is an uncanceled “ (”, then f2(c)α1+α2 = cα1+α2 +1 and f2(c)α1 = cα1 −1.
• If there is no uncanceled “ (”, then f2(c)α2 = cα2 + 1.
Proof. Let c′ = ( c′
α2, c′
α1+2α2, c′
α1 ) = R212
121(c), where Ri′
i is the transition map from
Lemma 2.16. If there is an uncanceled left bracket, then cα1 > c α2. Hence c′ =
(cα1+α2, cα2, cα1 + cα1+α2 − cα2). Using Proposition 2.14,
f2(c′) = ( cα1+α2 + 1, cα2 , cα1 + cα1+α2 − cα2).
Applying the inverse to R212
121 gives f2(c) = ( cα1 − 1, cα1+α2 + 1, cα2 ), as required.
If there is no uncanceled left bracket, then cα1 ≤ cα2, so c′ = ( cα1+α2 + cα2 −
cα1, cα1 , cα1+α2). Using Proposition 2.14,
f2(c′) = ( cα1+α2 + cα2 − cα1 + 1, cα1 , cα1+α2).
Applying the inverse to R212
121 gives f2(c) = ( cα1 , cα1+α2, cα2 + 1), as required.
Lemma 4.20. Let g be of type B2 where α2 is the short root and set i = (1, 2, 1, 2). For
any i-Lusztig datum c = ( cα1 , cα1+α2, cα1+2α2, cα2 ), f2(c) can be calculated as follows.
Make the string of brackets
S2(c) = ) · · · )/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 1+α 2
(· · · (/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
2cα 1
) · · · )/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
2cα 1+2α 2
(· · · (/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 1+α 2
) · · · )/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 2
.
Then c and f2(c) diﬀer as follows.
(i) If the leftmost uncanceled “ (” corresponds to α1, then f2(c)α1 = cα1 − 1 and
f2(c)α1+α2 = cα1+α2 + 1.
(ii) If the leftmost uncanceled “ (” corresponds to α1+α2, then f2(c)α1+α2 = cα1+α2−
1 and f2(c)α1+2α2 = cα1+2α2 + 1.
(iii) If there is no uncanceled “ (”, then f2(c)α2 = cα2 + 1.
Proof. Let c denote the Lusztig data proposed for f2(c). Let c′ be the Lusztig data
obtained by performing a braid move on c, and c′ the data obtained by performing a
braid move on c. It suﬃces to show that c′ and c′ diﬀer only by c′
α2 = c′
α2 + 1. We
compare the strings of brackets for T (c) and T (¯c) from Lemma 2.18. The cases are
broken down according to the itemization of the statement.
COMBINATORIAL DESCRIPTIONS OF PBW CRYSTALS 17
In case ( i),
T (c) = ) · · · ))/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 1+α 2 +1
(
· · ·
(
/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 1 −1
)
· · ·
)
/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 1+2α 2
((· · ·(/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 1+α 2 +1
) · · · )/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 2
(
· · ·
(
/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 1+2α 2
.
Here one bracket corresponding to α1 has been removed and one of each type of bracket
corresponding to α1 + α2 have been added. The condition that the leftmost uncanceled
“(” in S2(c) corresponds to α1 implies one of the following.
• There is a pair
(
) in T (c). Then T (c) has one less
(
), one more (), and one
more ).
• The leftmost uncanceled left bracket in T (c) comes from α1 and there is no
(
).
Then T (c) has one less uncanceled
(
and one more uncanceled ( and ). The
new ( is uncanceled since otherwise there would have been a
(
).
In case ( ii),
T (c) = ) · · · )/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 1+α 2 −1
(
· · ·
(
/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 1
)
· · ·
) )
/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 1+2α 2 +1
(· · · (/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 1+α 2 −1
) · · · )/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 2
((
· · ·
(
/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 1+2α 2 +1
.
Comparing to T (c), there is one less uncanceled (, one less uncanceled ), one m ore
uncanceled
)
, and one more uncanceled
(
.
In case ( iii),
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
(· · · (/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 1+α 2
) · · ·))/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 2 +1
(
· · ·
(
/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 1+2α 2
.
There is one new uncanceled ).
In each case, it is easy to see using Lemma 2.18 that c′ is as desired.
Lemma 4.21. Let g be of type C2 where α2 is the long root and set i = (1, 2, 1, 2). For
any i-Lusztig datum c = ( cα1 , c2α1+α2, cα1+α2, cα2 ), f2(c) can be calculated as follows.
Make the string of brackets
S2(c) = ) · · · )/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
c2α 1+α 2
(· · · (/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 1
) · · · )/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 1+α 2
(· · ·(/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
c2α 1+α 2
) · · · )/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 2
.
Then c and f2(c) diﬀer as follows.
(i) If the leftmost uncanceled “ (” corresponds to α1 and cα1+α2 = cα1 − 1, then
f2(c)α1 = cα1 − 1 and f2(c)α1+α2 = cα1+α2 + 1.
(ii) If the leftmost uncanceled “ (” corresponds to α1 and cα1+α2 < c α1 − 1, then
f2(c)α1 = cα1 − 2 and f2(c)2α1+α2 = c2α1+α2 + 1.
(iii) If the leftmost uncanceled “ (” corresponds to 2α1 + α2, then f2(c)2α1+α2 =
cα1+α2 − 1 and f2(c)α1+α2 = cα1+2α2 + 2.
(iv) If there is no uncanceled “ (”, then f2(c)α2 = cα2 + 1.
18 BEN SALISBURY, ADAM SCHULTZE, AND PETER TINGLEY
Proof. Let c denote the Lusztig data proposed for f2(c), and c′, c′ the data obtained
by performing a braid move on c and c respectively. It suﬃces to show that c′ and c′
diﬀer only by c′
α2 = c′
α2 + 1. Consider the string of brackets for T (c) from Lemma 2.18,
where, since here α1 is the long root, the roles of the two roots are interchanged. The
roots in T (c) come in the reverse order of those in S2(c), so the conditions on the left
brackets in S2(c) give information about right brackets in T (c).
In case ( i),
T (c) = ) · · · ))/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 2+α 1 +1
(
· · ·
(
/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 2
)
· · ·
)
/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 2+2α 1
((· · ·(/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 2+α 1 +1
) · · · )/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 1 −1
(
· · ·
(
/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 2+2α 1
.
The conditions imply that all of the brackets added and remov ed are uncanceled, so in
total T (¯c) has one more ( than T (c).
In case ( ii),
T (c) = ) · · · )/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 2+α 1
(
· · ·
(
/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 2
)
· · ·
) )
/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 2+2α 1 +1
(· · · (/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 2+α 1
) · · · )/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 1 −2
((
· · ·
(
/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 2+2α 1 +1
.
This breaks into two cases:
• cα2+2α1 ≥ cα2 , so there are no uncanceled
)
nor
(
)). Then there are two less ),
one more
)
, and one more
(
.
• cα2+2α1 < c α2 . Since there is an uncanceled right bracket corresponding t o α1,
T (c) has a
(
)). So there are one more
()
and
(
and one less
(
)).
In case ( iii),
T (c) = ) · · · )))/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 2+α 1 +2
(
· · ·
(
/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 2
)
· · ·
)
/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 2+2α 1 −1
(((· · ·(/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 2+α 1 +2
) · · · )/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 1
(
· · ·
(
/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 2+2α 1 −1
.
There are two more uncanceled ) and (, and one less uncanceled
)
and
(
.
For case ( iv),
T (c) = ) · · · )/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 2+α 1
((
· · ·
(
/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 2 +1
)
· · ·
)
/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 2+2α 1
(· · · (/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 2+α 1
) · · · )/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 1
(
· · ·
(
/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα 2+2α 1
.
The string T (c) has no uncanceled ) and no
(
)), so the new
(
is uncanceled.
In each case, it is easy to see using Lemma 2.18 that c′ is as desired.
Remark 4.22. The reader may wonder why we use only small brackets in the sta tement
of Lemmas 4.20 and 4.21, as opposed to including the big brackets from Lemma 2.18.
Here the big brackets do seem natural, but later on when we con sider multiple braid
moves it seems best to convert to one type of bracket.
COMBINATORIAL DESCRIPTIONS OF PBW CRYSTALS 19
