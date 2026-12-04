---
doc_id: arxiv-1606.01978v2
doc_title: "COMBINATORIAL DESCRIPTIONS OF THE CRYSTAL STRUCTURE ON CERTAIN PBW BASES"
section_id: sec-005-3-examples-calculating-crystal-operators-on-pbw
section_title: "Examples: Calculating crystal operators on PBW bases in general"
section_number: 3
pages: 9-11
source_pdf: arxiv-1606.01978v2.pdf
source_sha256: 51cd3cea6735e04e
toc_source: outline
doc_brief: "COMBINATORIAL DESCRIPTIONS OF THE CRYSTAL STRUCTURE ON CERTAIN PBW BASES — Using the theory of PBW bases, one can realize the crystal B(∞ ) for any semisimple Lie algebra over C using Kostant"
---
For any two reduced expressions, we can understand the map Ri′
i : ZN
≥0 − → ZN
≥0
sending ci(b) to ci′
(b) by ﬁnding a way to move from i to i′ by a sequence of braid
moves, and composing the maps from §2.3. This gives a way to calculate any fi.
Example 3.1. Let g be of type A4. Then i = (1 , 3, 2, 1, 3, 2, 4, 3, 2, 1) is a reduced
expression, and the corresponding order on Φ + is
1 ≺ 3 ≺ 123 ≺ 23 ≺ 12 ≺ 2 ≺ 1234 ≺ 234 ≺ 34 ≺ 4,
where 1 is identiﬁed with α1, 1234 with α1 + α2 + α3 + α4, and so on. Consider
b = F (1)
1 F (1)
3 F (5)
123F (3)
23 F (2)
12 F (3)
2 F (4)
1234F (0)
234F (1)
34 F (1)
4 ∈ Bi.
Calculating f1b is easy: the exponent of F1 just increases by 1. We now compute f2b:
b = F (1)
1 F (1)
3 F (5)
123 F (3)
23 F (2)
12 F (3)
2 F (4)
1234 F (0)
234 F (1)
34 F (1)
4
≃ F (1)
3 F (1)
1 F (5)
123 F (3)
23 F (2)
12 F (3)
2 F (4)
1234 F (0)
234 F (1)
34 F (1)
4
≃ F (1)
3 F (7)
23 F (1)
123 F (5)
1 F (2)
12 F (3)
2 F (4)
1234 F (0)
234 F (1)
34 F (1)
4
≃ F (1)
3 F (7)
23 F (1)
123 F (2)
2 F (3)
12 F (4)
1 F (4)
1234 F (0)
234 F (1)
34 F (1)
4
≃ F (1)
3 F (7)
23 F (2)
2 F (1)
123 F (3)
12 F (4)
1 F (4)
1234 F (0)
234 F (1)
34 F (1)
4
≃ F (8)
2 F (1)
23 F (7)
3 F (1)
123 F (3)
12 F (4)
1 F (4)
1234 F (0)
234 F (1)
34 F (1)
4 ,
f2b ≃ F (9)
2 F (1)
23 F (7)
3 F (1)
123 F (3)
12 F (4)
1 F (4)
1234 F (0)
234 F (1)
34 F (1)
4
...
≃ F (1)
1 F (1)
3 F (4)
123 F (4)
23 F (3)
12 F (3)
2 F (4)
1234 F (0)
234 F (1)
34 F (1)
4 .
The ﬁrst ﬁve steps perform braid moves and modify the PBW mono mial according to the
piecewise linear functions from Lemma 2.16. (To see this, recall that, by Lemma 2.15,
two roots can be interchanged by a 2-term braid move exactly i f they are perpendicular,
and a 3-term braid move applies to consecutive roots β, β′, β′′ if and only if β′ = β +β′′.)
Then F2 is on the left, so to get f2b just add one to its exponent. Then perform braid
moves and the corresponding pieces linear functions to get b ack to the original order.
Example 3.2. Let g be of type D4, and i = (1, 2, 3, 4, 2, 1, 2, 3, 4, 2, 3, 4), where 2 is the
trivalent node (see Figure ( 2.1)). The corresponding order on Φ + is
1 ≺ 12 ≺ 123 ≺ 124 ≺ 1234 ≺ 12234 ≺ 2 ≺ 24 ≺ 23 ≺ 234 ≺ 3 ≺ 4,
10 BEN SALISBURY, ADAM SCHULTZE, AND PETER TINGLEY
where 1 is identiﬁed with α1, 12 with α1 + α2, and so on. Consider
b = F (2)
1 F (1)
12 F (4)
123F (2)
124F (1)
1234F (3)
12234F (3)
2 F (1)
24 F (2)
23 F (1)
234F (2)
3 F (0)
4 ∈ Bi,
The calculation of f4b, goes as follows:
b = F (2)
1 F (1)
12 F (4)
123 F (2)
124 F (1)
1234 F (3)
12234 F (3)
2 F (1)
24 F (2)
23 F (1)
234 F (2)
3 F (0)
4
≃ F (2)
1 F (1)
12 F (2)
124 F (4)
123 F (1)
1234 F (3)
12234 F (3)
2 F (1)
24 F (2)
23 F (1)
234 F (0)
4 F (2)
3
≃ F (2)
1 F (1)
12 F (2)
124 F (4)
123 F (1)
1234 F (3)
12234 F (3)
2 F (1)
24 F (1)
4 F (0)
234 F (3)
23 F (2)
3
...
≃ F (2)
4 F (2)
1 F (1)
124 F (2)
12 F (1)
1234 F (4)
123 F (3)
12234 F (1)
24 F (3)
2 F (0)
234 F (3)
23 F (2)
3 ,
f4b ≃ F (3)
4 F (2)
1 F (1)
124 F (2)
12 F (1)
1234 F (4)
123 F (3)
12234 F (1)
24 F (3)
2 F (0)
234 F (3)
23 F (2)
3
...
≃ F (2)
1 F (1)
12 F (3)
123 F (2)
124 F (2)
1234 F (3)
12234 F (3)
2 F (1)
24 F (2)
23 F (1)
234 F (2)
3 F (0)
4 .
Example 3.3. In type C3 where α3 is the long root (see Figure ( 2.1)), set i =
(1, 2, 3, 2, 1, 2, 3, 2, 3). The corresponding order on Φ + is
1 ≺ 12 ≺ 11223 ≺ 123 ≺ 1223 ≺ 2 ≺ 223 ≺ 23 ≺ 3,
where 1 is identiﬁed with α1, 11223 is identiﬁed with 2 α1 +2α2 +α3, and so on. Consider
b = F (4)
1 F (1)
12 F (3)
11223F (2)
123F (0)
1223F (0)
2 F (5)
223F (1)
23 F (2)
3 ∈ Bi.
Computing f3:
b = F (4)
1 F (1)
12 F (3)
11223 F (2)
123 F (0)
1223 F (0)
2 F (5)
223 F (1)
23 F (2)
3
≃ F (4)
1 F (1)
12 F (3)
11223 F (2)
123 F (0)
1223 F (6)
3 F (0)
23 F (2)
223 F (7)
2
≃ F (4)
1 F (1)
12 F (3)
11223 F (2)
123 F (6)
3 F (0)
1223 F (0)
23 F (2)
223 F (7)
2
≃ F (4)
1 F (7)
3 F (1)
123 F (3)
11223 F (2)
12 F (0)
1223 F (0)
23 F (2)
223 F (7)
2
≃ F (7)
3 F (4)
1 F (1)
123 F (3)
11223 F (2)
12 F (0)
1223 F (0)
23 F (2)
223 F (7)
2 ,
f3b ≃ F (8)
3 F (4)
1 F (1)
123 F (3)
11223 F (2)
12 F (0)
1223 F (0)
23 F (2)
223 F (7)
2
≃ F (4)
1 F (8)
3 F (1)
123 F (3)
11223 F (2)
12 F (0)
1223 F (0)
23 F (2)
223 F (7)
2
≃ F (4)
1 F (1)
12 F (3)
11223 F (2)
123 F (7)
3 F (0)
1223 F (0)
23 F (2)
223 F (7)
2
≃ F (4)
1 F (1)
12 F (3)
11223 F (2)
123 F (0)
1223 F (7)
3 F (0)
23 F (2)
223 F (7)
2
≃ F (4)
1 F (1)
12 F (3)
11223 F (2)
123 F (0)
1223 F (0)
2 F (4)
223 F (3)
23 F (2)
3 .
Notice that the exponent of F23 increases by two.
COMBINATORIAL DESCRIPTIONS OF PBW CRYSTALS 11
