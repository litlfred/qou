---
doc_id: arxiv-1602.04574v2
doc_title: "MULTISPECIES TOTALLY ASYMMETRIC ZERO RANGE PROCESS: II. HA T RELATION AND TETRAHEDRON EQUATION"
section_id: sec-014-52-layer-to-layer-transfer-matrix-at-q0
section_title: "Layer to Layer transfer matrix at q=0"
section_number: 5.2
pages: 12-13
source_pdf: arxiv-1602.04574v2.pdf
source_sha256: 8d11e367a3ac9634
toc_source: outline
---
i
denote the layer to layer transfer matrix (4.3) |m=n specialized at q = 0. By Lemma 5.1 and (4.1),
we ﬁnd
T(z)b
i =
∑
a,j
z|j|−|b|
✲
✲
✲
✲
✻✻✻✻
b1 b2 ... bn
j1 j2 ... jn
a1
a2
...
an
i1
i2
...
in
✲✻i a
b
j
= ˆRab
ij in (2.5).
(5.2)
In what follows, the n2-fold tensor product contained in (5.2) will always be arranged acco rding
to the order speciﬁed in Example 2.2.
Proposition 5.2 (Embedding of Xα(z) into q = 0 layer to layer transfer matrix) . For any r ∈ Z≥0,
the T(z)0,...,0,r
0,...,0,r is expanded in terms of the n-TAZRP operator Xα(z) (2.7) as
T(z)0,...,0,r
0,...,0,r
= z−r ∑
α∈(Z≥0)n
Xα(z) ⊗
diagonal
/bracehtipdownleft /bracehtipupright/bracehtipupleft /bracehtipdownright
(a+)α≥n (a−)r ⊗ · · · ⊗ (a+)α≥1 (a−)r ⊗
n−1
/bracehtipdownleft /bracehtipupright/bracehtipupleft/bracehtipdownright
(a+)r⊗· · ·⊗(a+)r ⊗1⊗N ,
(5.3)
where N = (n − 1)(n − 2)/2 and “diagonal” signiﬁes the components corresponding to th e vertices
on the NE-SW diagonal of (5.2).
Proof. We explain the proof along the n = 3 case. The general case is similar. The vertex ˆRab
ij
(2.5) is 0 unless the conservation law a + b = i + j is satisﬁed and a ≥ j, b ≤ i. This property and
the boundary condition for T(z)0,0,r
0,0,r restrict the sum (5.2) to the following conﬁgurations:
r00
0
0
r
a1(= β3)
a2
a3
β3β2
β2β1
(β1 =) j1 j2 j3
T(z)0,0,r
0,0,r = z−r ∑
a, j
z|j|
. . . . . . . . . . . . . . . ......✻
................
. . . . . .
✻ ✲
✲
✲
✻
Here edges on the red line are frozen to r and those on the dotted lines are so to 0. The black edges
are yet to be summed over but β1 ≥ β2 ≥ β3 must be satisﬁed. Thus introducing α = (α1, α2, α3) by
βj = α≥j, we see that the SE quadrant yields Xα(z). (See Example 2.2 for the conﬁgurations with
the same boundary condition.) The “diagonal” part in (5.3) is deduced from ˆRβj r
rβj
= (a+)βj (a−)r.
The “ n − 1” part comes from ˆRr,0
0,r = ( a+)r. The NW quadrant gives 1⊗N . As for the spectral
parameter, Xα(z) needs z|a| from each summand, but this is equal to z|j| by the conservation
law. □
MULTISPECIES TAZRP II 13
Example 5.3. For n = 2 one has (red lines denotes r)
T(z)0,r
0,r =
∑
α1,α2
∑
j
✻ ✻✲
✲
j
j + α1
α2
= z−r
∑
α1,α2
(zα1+α2
∑
j
zj(a+)jkα1 (a−)α2 )⊗(a+)α2 (a−)r⊗(a+)α1+α2(a−)r⊗(a+)r
= z−r
∑
α1,α2
Xα1,α2(z)⊗(a+)α2 (a−)r⊗(a+)α1+α2 (a−)r⊗(a+)r,
where the last step is due to Example 2.1.
