---
doc_id: arxiv-1506.04490v3
doc_title: "MULTISPECIES TASEP AND COMBINATORIAL R"
section_id: sec-004-24-combinatorial-r
section_title: "Combinatorial R"
section_number: 2.4
pages: 4-6
source_pdf: arxiv-1506.04490v3.pdf
source_sha256: 7b609a820af97cbd
toc_source: outline
---
denoted by Bl ⊗ Bm. As mentioned before, all the elements of the quantum R matrix R = Rl,m :
V l ⊗ V m → V m ⊗ V l are polynomials in q. Therefore it makes sense to set q = 0. We thus
deﬁne R = Rl,m = Rl,m (z = 1)|q=03. It turns out that R becomes a beautiful bijection among the
crystals Rl,m : Bl ⊗ Bm → Bm ⊗ Bl, which is called a combinatorial R.
Example 2.5. Example 2.2 with (2.2) yields the combinatorial R1, 2 : B1 ⊗ B2 → B2 ⊗ B1 as
100 ⊗ 110 ↦→110 ⊗ 100, 100 ⊗ 101 ↦→101 ⊗ 100, 100 ⊗ 011 ↦→110 ⊗ 001,
010 ⊗ 110 ↦→110 ⊗ 010, 010 ⊗ 101 ↦→011 ⊗ 100, 010 ⊗ 011 ↦→011 ⊗ 010,
001 ⊗ 110 ↦→101 ⊗ 010, 001 ⊗ 101 ↦→101 ⊗ 001, 001 ⊗ 011 ↦→011 ⊗ 001.
3Although z will not be concerned in this paper it is an important ingredi ent of the combinatorial R in the
literature.
MULTISPECIES TASEP 5
Example 2.6. Example 2.3 with (2.2) yields the combinatorial R2, 1 : B2 ⊗ B1 → B1 ⊗ B2 as
110 ⊗ 100 ↦→100 ⊗ 110, 110 ⊗ 010 ↦→010 ⊗ 110, 110 ⊗ 001 ↦→100 ⊗ 011,
101 ⊗ 100 ↦→100 ⊗ 101, 101 ⊗ 010 ↦→001 ⊗ 110, 101 ⊗ 001 ↦→001 ⊗ 101,
011 ⊗ 100 ↦→010 ⊗ 101, 011 ⊗ 010 ↦→010 ⊗ 011, 011 ⊗ 001 ↦→001 ⊗ 011.
The maps R2, 1 and R1, 2 are both bijections inverse to each other. They are nontrivial in th e
sense that R(i ⊗ j) ⁄= j ⊗ i in general.
Back to the general case, let R = Rl,m : Bl ⊗ Bm → Bm ⊗ Bl be the combinatorial R. Write
its matrix element like (2.2):
R
(
i ⊗ j
)
=
∑
a, b
Ra, b
i, j b ⊗ a. (2.11)
Then for any i ⊗ j, the matrix elements Ra, b
i, j are all 0 except exactly one pair b ⊗ a ∈ Bm ⊗ Bl
determined from i and j. An algorithm for ﬁnding it, namely the image b ⊗ a = R(i ⊗ j), was
obtained in [21, Rule 3.10] 4. We call it NY(Nakayashiki-Yamada)-rule.
NY-rule for l ≤ m:
(i) Given i ⊗ j ∈ Bl ⊗ Bm, draw a tableau for i below and the one for j above. For example, the
tableaux for i ⊗ j = 1100100100 ⊗ 0010111110 ∈ B4 ⊗ B6 look as (i) below (1 and 0 are denoted
by • and empty box):
(i) (ii) (iii)
j =
i =
• • • • • •
• • • •
• • • • • •
• • • •
• • • •
• • • • • •
= a
= b
(ii-1) Pick any dot (call it d) in i and connect it to a dot (call it d′) in j. The partner d′ must be
the rightmost one among the dots located weakly left 5 of d. If there is no such dot, return to the
right (periodic boundary condition) and d′ is the rightmost one.
(ii-2) Repeat (ii-1) for all the remaining unconnected dots in i.
(iii) The image b ⊗ a is obtained by shifting the ( m − l) unconnected dots in j to the bottom. In
the above example, b ⊗ a = 1110110100 ⊗ 0000101110 ∈ B6 ⊗ B4.
Remark 2.7. In the step (ii), the order of picking unconnected dots in i is not unique, but the
ﬁnal result is independent of it due to [21, Prop. 3.17].
In the above diagram (ii), the dots in the bottom tableau are picked f or example in the order
2, 1, 3, 4 from the left. The connecting lines are called H-line. We remark that NY-rule for R :
Bl ⊗ Bm → Bm ⊗ Bl for l ≤ m implies
R(i ⊗ j) = b ⊗ a ⇒ i ≤ b and a ≤ j, (2.12)
where x ≤ y is deﬁned by y − x ∈ (Z≥0)L for x, y ∈ ZL.
The NY-rule for Rl,m with l ≥ m is a dual of the above. One starts from a dot d in j ∈ Bm
(upper tableau) and seeks a partner d′ in i ∈ Bl (lower tableau). The d′ should be the leftmost dot
among those located weakly right of d in a periodic sense. By construction Rm,l Rl,m = id Bl⊗Bm
holds for any l and m. Note that Rl,m is trivial at l = m in the sense that Rl,l (i ⊗ j) = j ⊗ i in
agreement with Example 2.1 with ( q, z) = (0 , 1).
4 Actually we explain the algorithm for its inverse since the a ssumptions l ≤ m here and k ≥ l in [21] corresponds
to the opposite situation.
5“W eakly left” means exactly above or strictly left. “W eakly right” means similar.
6 ATSUO KUNIBA, SHOUYA MARUYAMA, AND MASATO OKADO
It is customary to depict the relation R(i ⊗ j) = b ⊗ a as
b a
✒■
i j
or
b
✲✻i a
j (2.13)
This formally looks same as (2.9). Note however the arrows there ca rry 0 , 1 while those here do
the elements from crystals Bl, Bm which are L-tuples of 0 , 1.
As the q = 0 , z = z′ = 1 corollary of (2.4) the combinatorial R also satisﬁes the Yang-Baxter
equation:
(R ⊗ 1)(1 ⊗ R)(R ⊗ 1) = (1 ⊗ R)(R ⊗ 1)(1 ⊗ R). (2.14)
For example the action of the both sides on 0100 ⊗ 0011 ⊗ 1101 ∈ B1 ⊗ B2 ⊗ B3 leads to
0111 1100 0001
✸❦ ✻
0110 1101 0001
✻ ✸❦
0110 0001 1101
✸❦ ✻
0100 0011 1101
=
0111 1100 0001
✻ ✸❦
0111 1000 0101
✸❦ ✻
0100 1011 0101
✻ ✸❦
0100 0011 1101 (2.15)
Here = means that starting from the same bottom line one ends up wit h the same top line despite
the diﬀerent order of applications of the combinatorial R’s. Combinatorial R’s constitute the
most decent and systematic examples of set theoretical solutions of the Yang-Baxter equation [9]
connected to the crystal base of quantum groups, which have nu merous applications [12, 13, 14,
17, 18, 21].
