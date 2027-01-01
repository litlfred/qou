---
doc_id: arxiv-0704.1503v2
doc_title: "A Diagrammatic Category for the Representation Theory of Uq(sln)"
section_id: sec-027-examples-uqsln-for-n234-and-5
section_title: "Examples: Uq(sln), for n=2,3,4 and 5."
section_number: null
pages: 52-58
source_pdf: arxiv-0704.1503v2.pdf
source_sha256: 47347b0245fb35c7
toc_source: outline
---
For each n, we can enumerate the ﬁnite list of examples of each of the three families of re-
lations. To enumerate APRn relations, we ﬁnd each set of ﬂow labels (a, b) such that every
element of L(a, b) is between 1 and n −1 inclusive, and dim APRn
a,b = n + Σa −Σb > 0.
When sets of ﬂow labels (a, b) and (rotlk(a), rotlk(b)) differ by a cyclic permutation, we’ll
only discuss the lexicographically smaller one. There’s no need to separately enumerate
the AQRn relations; they’re just rotations of the APRn relations. To enumerate SSn re-
lations, we’ll do this same, but weakening the inequality to n + Σa −Σb ≥0. Recall that
we don’t need to look at the extreme values of l in the SS relations in Theorem 5.2.1; those
relations automatically hold already in Symn.
For n = 2 and n = 3, there are no APRn
a,b relations with a, b of length 3 or more;
the relations of length 2 or less follow from the SSn relations. We recover exactly the
Temperley-Lieb loop relation for n = 2, and Kuperberg’s loop, bigon and square relations
for n = 3, from SS3
(0,0),(0,0), SS3
(0,0),(0,1) and SS3
(0,0),(1,1) respectively.
For n = 4, we have non-trivial APR4
a,b spaces for
(a, b) =





(∅, ∅)
when k = 0
((0), (1)), ((0), (2)), or ((0), (3))
when k = 1
((0, 0), (1, 1)), ((0, 0), (1, 2)), or ((0, 0), (2, 2))
when k = 2
and for k = 3
(a, b) = ((0, 0, 0), (1, 1, 1)).
Thus we have relations involving loops:
APR4
∅,∅= spanA
n
[4]q P4
∅,∅;0 −P4
∅,∅;1, −[3]q P4
∅,∅;1 + [2]q P4
∅,∅;2,
[2]q P4
∅,∅;2 −[3]q P4
∅,∅;3, −P3
∅,∅;3 + [4]q P4
∅,∅;4
o
= spanA

[4]q −
, −[3]q
+ [2]q
,
[2]q
−[3]q
, −
+ [4]q

,
(5.6.1)
47
and bigons:
APR4
(0),(1) = spanA
n
−[3]q P4
(0),(1);1 + P4
(0),(1);2, [2]q P4
(0),(1);2 −[2]q P4
(0),(1);3,
−P4
(0),(1);3 + [3]q P4
(0),(1);4
o
= spanA





−[3]q
+
, [2]q
−[2]q





,
(5.6.2)
APR4
(0),(2) = spanA
n
[2]q P4
(0),(2);2 −P4
(0),(2);3, −P4
(0),(2);3 + [2]q P4
(0),(2);4
o
= spanA





[2]q
−





,
(5.6.3)
and
APR4
(0),(3) = spanA
n
−P4
(0),(3);3 + P4
(0),(3);4
o
= 0,
(5.6.4)
(there’s a redundancy in each APR4
(0),(k) space, since P4
(0),(k);k = P4
(0),(k);4) and then rela-
tions involving squares:
APR4
(0,0),(1,1) = spanA
n
−[3]q P4
(0,0),(1,1);1 + [2]q P4
(0,0),(1,1);2 −P4
(0,0),(1,1);3,
P4
(0,0),(1,1);2 −[2]q P4
(0,0),(1,1);3 + [3]q P4
(0,0),(1,1);4
o
= spanA
(
−[3]q
+ [2]q
−
,
−[2]q
+ [3]q
)
,
(5.6.5)
APR4
(0,0),(1,2) = spanA
n
P4
(0,0),(1,2);2 −P4
(0,0),(1,2);3 + P4
(0,0),(1,2);4
o
= spanA
(
−
+
)
,
(5.6.6)
and
APR4
(0,1),(2,2) = spanA
n
P4
(0,1),(2,2);2 −P4
(0,1),(2,2);3 + P4
(0,1),(2,2);4
o
= spanA
(
−
+
)
,
(5.6.7)
48
and ﬁnally the eponymous Kekul´e relation, involving hexagons:
APR4
(0,0,0),(1,1,1) = spanA
n
−P4
(0,0,0),(1,1,1);1 + P4
(0,0,0),(1,1,1);2−
−P4
(0,0,0),(1,1,1);3 + P4
(0,0,0),(1,1,1);4
o
= spanA


−
+
−
+


.
(5.6.8)
Here we’re telling some small lies; APR4
a,b is always a subspace of HomSym4(∅, L(a, b)),
but I’ve drawn some of these diagrams as elements of other Hom spaces, via rotations.
The interesting SS4 spaces are
SS4
(0,0),(1,1) = spanA
n
P4
(0,0),(1,1);2 −Q4
(0,0),(1,1);0 −[2]q Q4
(0,0),(1,1);1,
P4
(0,0),(1,1);3 −[2]q Q4
(0,0),(1,1);0 −Q4
(0,0),(1,1);1
o
= spanA





−
−[2]q
,
−[2]q
−





,
SS4
(0,0),(1,2) = spanA
n
P4
(0,0),(1,2);3 −Q4
(0,0),(1,2);0 −Q4
(0,0),(1,2);1
o
= spanA





−
−





,
SS4
(0,0),(2,2) = spanA
n
P4
(0,0),(2,2);3 −Q4
(0,0),(2,2);1
o
= spanA





−





,
and
SS4
(0,1),(2,2) = spanA
n
P4
(0,1),(2,2);3 −Q4
(0,1),(2,2);1 −Q4
(0,1),(2,2);2
o
= spanA





−
−





.
49
Notice the redundancies here: SS4
(0,0),(1,1) = APR4
(0,0),(1,1), SS4
(0,0),(1,2) = APR4
(0,0),(1,2)
and SS4
(0,1),(2,2) = APR4
(0,1),(2,2), but SS4
(0,0),(2,2) is independent of any of the APR rela-
tions.
For n = 5, we’ll just look at non-trivial APR5
a,b spaces where a and b are each of
length at least 3; we know what the length 0 and 1 relations look like (loops and bigons),
and the length 2 relations all follow from SS relations. Thus we have
(a, b) = ((0, 0, 0), (1, 1, 1)), ((0, 0, 0), (1, 1, 2)), ((0, 0, 1), (1, 2, 2)), ((0, 1, 1), (2, 2, 2))
or
= ((0, 0, 0, 0), (1, 1, 1, 1)).
Then
APR5
(0,0,0),(1,1,1) =
= spanA
n
−[4]q P5−
→0 ,−
→
1 ;1 + [3]q P5−
→
0 ,−
→1 ;2 −[2]q P5−
→0 ,−
→
1 ;3 + P5−
→0 ,−
→
1 ;4,
P5−
→0 ,−
→
1 ;2 −[2]q P5−
→0 ,−
→
1 ;3 + [3]q P5−
→
0 ,−
→1 ;4 −[4]q P5−
→0 ,−
→
1 ;5
o
= spanA


−[4]q
+ [3]q
−[2]q
+
,
−[2]q
+ [3]q
−[4]q



(5.6.9)
APR5
(0,0,0),(1,1,2) = spanA
n
P5
(0,0,0),(1,1,2);2 −P5
(0,0,0),(1,1,2);3+
+P5
(0,0,0),(1,1,2);4 −P5
(0,0,0),(1,1,2);5
o
= spanA





−
+
−





(5.6.10)
APR5
(0,0,1),(1,2,2) = spanA
n
P5
(0,0,1),(1,2,2);2 −P5
(0,0,1),(1,2,2);3+
+P5
(0,0,1),(1,2,2);4 −P5
(0,0,1),(1,2,2);5
o
= spanA





−
+
−





(5.6.11)
50
APR5
(0,1,1),(2,2,2) = spanA
n
P5
(0,1,1),(2,2,2);2 −P5
(0,1,1),(2,2,2);3+
+P5
(0,1,1),(2,2,2);4 −P5
(0,1,1),(2,2,2);5
o
= spanA





−
+
−





(5.6.12)
APR5
(0,0,0,0),(1,1,1,1) = spanA
n
−P5
(0,0,0,0),(1,1,1,1);1 + P5
(0,0,0,0),(1,1,1,1);2 −P5
(0,0,0,0),(1,1,1,1);3+
+P5
(0,0,0,0),(1,1,1,1);4 −P5
(0,0,0,0),(1,1,1,1);5
o
= spanA







−
+
−
+
+
−







(5.6.13)
The interesting SS5 relations are
SS5
(0,0),(1,1) = spanA
n
P5
(0,0),(1,1);2 −Q5
(0,0),(1,1);0 −[3]q Q5
(0,0),(1,1);1,
P5
(0,0),(1,1);3 −[3]q Q5
(0,0),(1,1);0 −[3]q Q5
(0,0),(1,1);1,
P5
(0,0),(1,1);4 −[3]q Q5
(0,0),(1,1);0 −Q5
(0,0),(1,1);1
o
= spanA





−
−[3]q
,
−[3]q
−[3]q
,
−[3]q
−





,
51
SS5
(0,0),(1,2) = spanA
n
P5
(0,0),(1,2);3 −Q5
(0,0),(1,2);0 −[2]q Q5
(0,0),(1,2);1,
P5
(0,0),(1,2);4 −[2]q Q5
(0,0),(1,2);0 −Q5
(0,0),(1,2);1
o
= spanA





−
−[2]q
,
−[2]q
−





,
SS5
(0,0),(1,3) = spanA
n
P5
(0,0),(1,3);4 −Q5
(0,0),(1,3);0 −Q5
(0,0),(1,3);1
o
= spanA







−
−







,
SS5
(0,0),(2,2) = spanA
n
P5
(0,0),(2,2);3 −Q5
(0,0),(2,2);1 −Q5
(0,0),(2,2);2,
P5
(0,0),(2,2);4 −Q5
(0,0),(2,2);0 −Q5
(0,0),(2,2);1
o
= spanA





−
−
,
−
−





,
SS5
(0,1),(2,2) = spanA
n
P5
(0,1),(2,2);3 −Q5
(0,1),(2,2);1 −[2]q Q5
(0,1),(2,2);2,
P5
(0,1),(2,2);4 −[2]q Q5
(0,1),(2,2);1 −Q5
(0,1),(2,2);2
o
= spanA





−
−[2]q
,
−[2]q
−





,
SS5
(0,1),(2,3) = spanA
n
P5
(0,1),(2,3);4 −Q5
(0,1),(2,3);1 −Q5
(0,1),(2,3);2
o
= spanA





−
−





52
SS5
(0,1),(3,2) = spanA
n
P5
(0,1),(3,2);4 −Q5
(0,1),(3,2);1 −Q5
(0,1),(3,2);2
o
= spanA





−
−





,
and
SS5
(0,2),(3,3) = spanA
n
P5
(0,2),(3,3);4 −Q5
(0,2),(3,3);2 −Q5
(0,2),(3,3);3
o
= spanA





−
−





.
