---
doc_id: arxiv-1205.4003v1
doc_title: "TWO-PARAMETER NON-COMMUTATIVE CENTRAL LIMIT THEOREM"
section_id: sec-003-21-partitions
section_title: "Partitions"
section_number: 2.1
pages: 5-6
source_pdf: arxiv-1205.4003v1.pdf
source_sha256: 2c7376be07762b15
toc_source: outline
doc_brief: "TWO-PARAMETER NON-COMMUTATIVE CENTRAL LIMIT THEOREM — The non-commutative Central Limit Theorem (CLT) introduced by Speicher in 1992 states that given a sequence (bi)i≥1 of non-commutative random"
---
will be extensively used to encode equivalence classes of products of random variables, based on the
repetition patterns of individual elements. Speciﬁcally, any two r-vectors will be declared equivalent
if element repetitions occur at same locations in both vectors; i.e. for (i(1), . . . , i(r)), (j(1), . . . , j(r)) ∈
[N]r,
(i(1), . . . , i(r)) ∼(j(1), . . . , j(r))
⇐⇒
for all 1 ≤k1 < k2 ≤r,
i(k1) = i(k2) iﬀj(k1) = j(k2).
(19)
It then immediately follows that the equivalence classes of “∼” can be identiﬁed with the set P(r)
of the partitions of [r]. An example is shown in Figure 1. Note that writing “(i(1), . . . , i(r)) ∼V ”
will indicate that (i(1), . . . , i(r)) is in the equivalence class identiﬁed with the partition V ∈P(r).
(  8,
8,
1,
8,
1,
6  )
(  1,
1,
3,
1,
3,
10 )
Figure 1. Two elements of [N]r (for N = 10, r = 6) that belong to the same
equivalence class, where the latter is represented as the corresponding partition
V ∈P(r) given by V = {(1, 2, 4), (3, 5), (6)}.
Particularly relevant is the collection P2(2n) of pair partitions of [2n], also referred to as
pairings or perfect matchings, which are partitions whose each part contains exactly two ele-
ments. A pair partition will be represented as a list of ordered pairs, that is, P2(2n) ∋V =
{(w1, z1), . . . , (wn, zn)}, where wi < zi for i ∈[n] and w1 < . . . < wn. In the present setting, the
pair partitions will typically appear with additional reﬁnements given by the following two statistics
on P2(2n).
Deﬁnition 1 (Crossings and Nestings). For V = {(w1, z1), . . . , (wn, zn)} ∈P2(2n), pairs (wi, zi)
and (wj, zj) are said to cross if wi < wj < zi < zj. The corresponding crossing is encoded by
(wi, wj, zi, zj) with Cross(V ) := {(wi, wj, zi, zj) | (wi, zi), (wj, zj) ∈V with wi < wj < zi < zj} as
the set of all crossings in V and cross(V ) := |Cross(V )| counting the crossings in V .
For V = {(w1, z1), . . . , (wn, zn)} ∈P2(2n), pairs (wi, zi) and (wj, zj) are said to nest if wi <
wj < zj < zi. The corresponding nesting is encoded by (wi, wj, zj, zi) with Nest(V ) := {(wi, wj, zj, zi) |
(wi, zi), (wj, zj) ∈V with wi < wj < zj < zi} as the set of all nestings in V and nest(V ) :=
|Nest(V )| counting the nestings in V .
The two concepts are illustrated in Figures 2 and 3, by visualizing the pair partitions as collections
of disjoint chords with end-points labeled (increasing from left to right) by elements in [2n].
5
...
1
...
2n
...
ei
ej
zi
zj
...
1
...
2n
...
ei
ej
zj
zi
Figure 2. An example of a crossing [left] and nesting [right] of a pair partition
V = {(e1, z1), . . . , (en, zn)} of [2n].
1
6
1
6
1
6
V1
V2
V3
Figure 3. Example of three pair partitions on [2n] = {1, . . . , 6}: cross(V1) =
3, nest(V1)
=
0 [left], cross(V2)
=
2, nest(V2)
=
1 [middle], cross(V3)
=
0, nest(V3) = 3 [right].
