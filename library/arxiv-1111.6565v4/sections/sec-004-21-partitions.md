---
doc_id: arxiv-1111.6565v4
doc_title: "THE (q, t)-GAUSSIAN PROCESS"
section_id: sec-004-21-partitions
section_title: "Partitions"
section_number: 2.1
pages: 8-9
source_pdf: arxiv-1111.6565v4.pdf
source_sha256: c4292535b5f29889
toc_source: outline
doc_brief: "THE (q, t)-GAUSSIAN PROCESS — The (q, t)-Fock space Fq,t(H ), introduced in this paper, is a deformation of the q-Fock space of Bo˙zejko and Speicher."
---
certain combinatorial statistics thereof.
2.1. Partitions. Denote by P(n) the set of partitions of [n] := {1, . . . , n} and by P2(2n) the set
of pair partitions of [2n], that is, the set of paritions of [2n] with each part containing exactly two
elements. (Note that the pair partitions are also referred to as pairings or perfect matchings.) It
will be convenient to represent a pair partition as a list of ordered pairs, that is, P2(2n) ∋V =
{(w1, z1), . . . , (wn, zn)}, where wi < zi for i ∈[n] and w1 < . . . < wn.
Of particular interest are the following two statistics on P2(2n).
Deﬁnition 1 (Crossings and Nestings). For V = {(w1, z1), . . . , (wn, zn)} ∈P2(2n), pairs (wi, zi)
and (wj, zj) are said to cross if wi < wj < zi < zj. The corresponding crossing is encoded by
(wi, wj, zi, zj) with
Cross(V )
:=
{(wi, wj, zi, zj) | (wi, zi), (wj, zj) ∈V with wi < wj < zi < zj},
cross(V )
:=
|Cross(V )|.
For V = {(w1, z1), . . . , (wn, zn)} ∈P2(2n), pairs (wi, zi) and (wj, zj) are said to nest if wi < wj <
zj < zi. The corresponding nesting is encoded by (wi, wj, zj, zi) with
Nest(V )
:=
{(wi, wj, zj, zi) | (wi, zi), (wj, zj) ∈V with wi < wj < zj < zi},
nest(V )
:=
|Nest(V )|.
The two concepts are illustrated in Figures 1 and 2, by visualizing the pair partitions as collections
of disjoint chords with end-points labeled (increasing from left to right) by elements in [2n].
Let [n]q,t denote the (q, t)-analogue of a positive integer n, given by
[n]q,t := tn−1 + qtn−2 + . . . + qn−1 = (tn −qn)/(t −q).
(21)
Note that letting t = 1 yields the usual q-analogue of integers, i.e. [n]q = nq,1. In this notation,
both the generating functions of crossings in P2(2n) and the joint generating function of crossings
8
and nestings in P2(2n) admit elegant continued fractions, given by
X
n∈N,
V ∈P2(2n)
qcross(V )zn =
1
1 −
[1]qz
1 −
[2]qz
1 −[3]qz
. . .
,
X
n∈N,
V ∈P2(2n)
qcross(V ) tnest(V )zn =
1
1 −
[1]q,tz
1 −
[2]q,tz
1 −[3]q,tz
. . .
.
The above continued fractions can be obtained via a classic encoding of weighted Dyck paths (see
[40], also in a more relevant context [41] and [15]).
The generating function of crossings in P2(2n) admits an interesting explicit (even if not closed-
form) expression, namely
X
V ∈P2(2n)
qcross(V ) =
1
(1 −q)n
n
X
k=−n
(−1)kqk(k−1)/2
 2n
n + k

,
known as the Touchard-Riordan formula [42, 43, 44, 45]. No analogue of the above expression is
presently known for the joint generating function of crossings and nestings.
