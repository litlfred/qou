---
doc_id: arxiv-1504.05069v3
doc_title: "Super q-Howe duality and web categories"
section_id: sec-007-25-a-collection-of-diagrammatic-idempotents
section_title: "A collection of diagrammatic idempotents"
section_number: 2.5
pages: 16-19
source_pdf: 1504.05069v3.pdf
source_sha256: a05a9557b19fadfa
toc_source: outline
---
HK(q) is theq-deformation of the symmetric group algebra C[SK] onK letters. It is generated
by{Hi|si∈SK} for all transpositions si = (i,i + 1)∈SK subject to the relations
H2
i = (q−q−1)Hi + 1, for i = 1,...,K − 1,
HiHj =HjHi, for|i−j|> 1 , H iHjHi =HjHiHj, for|i−j| = 1.
There is a representation pK : Cq(BK)→HK(q) of the group algebra Cq(BK) of the braid
groupBK withK strands given by sending the braid group generatorsbi (between the strands
i andi + 1) toHi. Thinking of the generators Hi ofHK(q) as crossings also makes sense from
the perspective of the webs, as the next lemma shows.
SUPER q-HOWE DUALITY AND WEB CATEGORIES 17
Lemma 2.25. Given K∈ Z≥0, there is an isomorphism of Cq-algebras
Φ∞
qSW : HK(q)
∼=− →End∞-Webgr(⃗K), H i↦→
1 1 1 1 1 1
1 1 1 1 1 1
··· ···
In order to prove Lemma 2.25, which will be used in Section 4, we need Theorem 3.20.
Proof. A direct computation shows that Φ qSW is a well-deﬁned Cq-algebra homomorphism.
In fact, the composite Γ◦ Φ∞
qSW is the isomorphism induced by quantum Schur–Weyl duality.
To see this, let V = (CN
q )⊗K and recall that quantum Schur–Weyl duality states that
(2-14) Φ N
qSW : HK(q)↠ EndUq(glN)(V ) and Φ N
qSW : HK(q)
∼=− →EndUq(glN)(V ), if N≥K.
Here ΦN
qSW is the Cq-algebra homomorphism induced by the action of HK(q) on the K-fold
tensor product V . By Theorem 3.20, we will get an isomorphism HK(q)∼= EndN-W ebgr(⃗K), if
N≥ K. By using Proposition 2.15, there is a basis of End N-W ebgr(⃗K) for N≥ K given by
webs with only black edges or green edges with labels at most K. Since K is ﬁxed, a direct
comparison shows that Φ∞
qSW has to be an isomorphism as well. □
Let K∈ Z≥0 and let Λ +(K) denote the set of all Young diagrams with K nodes, e.g.
λ = (4, 3, 1, 1)∈ Λ+(9)↭λ = , λT = (4, 2, 2, 1)∈ Λ+(9)↭λT = ,
where we use the English notation for our Young diagrams. Here we have also displayed the
transpose Young diagram λT of λ. Next, the following deﬁnition is motivated by [11] and
[1]. (It is best explained via examples, cf. Example 2.27 and Example 2.29, which the reader
might want to check while reading the deﬁnition.)
Deﬁnition 2.26. (Gyoja–Aiston idempotents ) Given λ∈ Λ+(K), we associate to it a
primitive idempotent eq(λ) ∈ End∞-W ebgr(⃗K). First we deﬁne two idempotents as tensor
products of green or red clasps:
ecol(λ) =CLg
col1⊗···⊗CL g
colc, e row(λ) =CLr
row1⊗···⊗CL r
rowr,
wherec andr are the number of columns and rows of λ respectively, and coli and rowi denote
the number of nodes in the ith column and row.
Denote by T→
λ and by T↓
λ the two tableaux of shape λ obtained by ﬁlling the numbers
1,...,K into the Young diagram λ in order: → means rows before columns and ↓ means
columns before rows (both from left to right). Pick any shortest presentation of the permu-
tation w(λ)∈SK permuting T→
λ to T↓
λ. Then we deﬁne the quasi-idempotent associated to λ
via
˜eq(λ) =ecol(λ)◦β•
w(λ)◦erow(λ)◦ (β•
w(λ))−1.
By [1, Theorem 4.7] (and the fact that their deﬁnition agrees with ours by Lemma 2.25 and
Remark 2.21), there exists a non-zero scalar a(λ)∈ Cq such that ˜eq(λ)2 = a(λ)˜eq(λ). Thus,
we deﬁne the idempotent associated to λ to be eq(λ) = 1
a(λ) ˜eq(λ). 3
18 D. TUBBENHAUER, P. VAZ, AND P. WEDRICH
These idempotents are primitive and orthogonal by [11, Theorem 4.5] and [1, Theorem 4.7].
Example 2.27. If K = 2, then there are two primitive idempotents, namely
eq
( )
= 1
[2]
1 1
1 1
2
green to red // 1
[2]
1 1
1 1
2 =eq ( )
red to green
oo
Note that a(λ) = 1 for only one column or only one row Young diagrams λ. ◁
Lemma 2.28. Exchanging green and red sends eq(λ) to eq(λT) modulo a commutator.
Proof. Note that ecol(λ) and erow(λ) diﬀer from erow(λT) and ecol(λT) respectively only in
exchanging the colors green and red. On black crossings the green–red symmetry acts by
β•
1,1 ↦→ −(β•
1,1)−1, on permutation braids as β•
w ↦→ (−1)𝓁(w)(β•
w−1)−1 and on the quasi-
idempotent ˜eq(λ) as:
˜eq(λ) =ecol(λ)◦β•
w(λ)◦erow(λ)◦ (β•
w(λ))−1↦→erow(λT)◦ (β•
w(λ)−1)−1◦ecol(λT)◦β•
w(λ)−1
=erow(λT)◦ (β•
w(λT))−1◦ecol(λT)◦β•
w(λT).
In the ﬁrst line, the signs from the crossing inversions cancel, and in the second line we
use w(λ)−1 = w(λT). The result agrees with ˜ eq(λT) up to a commutator. This proves the
statement of the lemma for the quasi-idempotents. Applying the green–red symmetry to both
sides of the equation ˜eq(λ)2 =a(λ)˜eq(λ) shows that a(λ) =a(λT) and the lemma follows. □
Example 2.29. Forλ = (3, 1)∈ Λ+(4), we have
λ = , T →
λ = 1 2 3
4 , T ↓
λ = 1 3 4
2 .
Thus,w = (243) = (23)(34)∈S4 permutes T→
λ to T↓
λ. Then
˜eq(λ) =
CLg
2
β•
w(λ)
CLr
3
(β•
w(λ))−1
1 1 1 1
1 1 1 1
green↔red
←−−−−−→
CLr
2
(β•
w(λ)−1)−1
CLg
3
β•
w(λ)−1
1 1 1 1
1 1 1 1
≡tr
CLr
2
(β•
w(λT ))−1
CLg
3
β•
w(λT )
1 1 1 1
1 1 1 1
= ˜eq(λT).
Here≡tr means equal modulo a commutator and the scaling factor in this case is a(λ) =
[4]
[2][3] =a(λT). ◁
Remark 2.30. ForN≥K, the HK(q)-module (CN
q )⊗K decomposes into
⨁
λ∈Λ+(K)
(Sλ)⊕mλ
