---
doc_id: arxiv-1509.09018v1
doc_title: "MULTISPECIES TASEP AND THE TETRAHEDRON EQUATION"
section_id: sec-005-24-main-result
section_title: "Main result"
section_number: 2.4
pages: 4-6
source_pdf: arxiv-1509.09018v1.pdf
source_sha256: bc43f190e332f638
toc_source: outline
---
state probability of the n-TASEP was proved which involves the operators X0, . . . , X n in the left
diagram of
Xi = ∑
...
...
...
...
✻✻✻✻✻✻ 0
0
0
1
1
1
/bracehtipdownleft
/bracehtipupright/bracehtipupleft
/bracehtipdownright n−i
/bracehtipdownleft
/bracehtipupright/bracehtipupleft
/bracehtipdownright i
ˆXi = ∑ (α 1 +··· + α n)
...
...
...
...
✻
α n
✻✻✻✻
α 2
✻
α 1
0
0
0
1
1
1
/bracehtipdownleft
/bracehtipupright/bracehtipupleft
/bracehtipdownright n−i
/bracehtipdownleft
/bracehtipupright/bracehtipupleft
/bracehtipdownright i
(2.7)
The proof was done by identifying the Ferrari-Martin algorithm [8] wit h a composition of the
combinatorial R. It did not rely on the hat relation, although ˆXi deﬁned by the right diagram was
announced to fulﬁll it. The main result of this paper is a self-containe d proof of the hat relation
(2.6) which reads explicitly as follows:
Theorem 2.2 (Hat relation) . The operators Xi and ˆXi in (2.7) satisfy
[Xi, ˆXj] = [ ˆXi, X j] (0 ≤ i, j ≤ n),
XiXj = ˆXiXj− Xi ˆXj (0≤ j < i≤ n).
The proof will be achieved in the end of section 6 as a consequence of its far-reaching general-
ization by embarking on q-deformed counterparts, layer to layer transfer matrices, the ir bilinear
relations and so forth.
In the rest of the section we explain the deﬁnition (2.7). First we con sider the Xi in the left
diagram. It represents a conﬁguration sum, i.e. the partition func tion of the q = 0-oscillator valued
ﬁve-vertex model on the triangular shape region of a square lattice with a prescribed c ondition along
the SW-NE boundary.
✲✻0 0
0
0
1
✲✻1 1
1
1
1
✲✻1 0
1
0
a+
✲✻0 1
0
1
a−
✲✻0 0
1
1
k (2.8)
Each edge takes 0 or 1 and the sum extends over all the conﬁgurat ions such that every vertex is
one of the above ﬁve types. In (2.8) we have colored the edges ass uming 0 and 1 in black and
MULTISPECIES TASEP 5
red respectively. This convention will apply in the rest of the paper 2. Given such a conﬁguration,
the summand is the tensor product of the local “Boltzmann weight” 1 , a+, a−, k assigned to each
vertex as speciﬁed in the above 3. They are linear operators on the Fock space F = ⨁
m≥0 C|m⟩4
as (|− 1⟩ = 0, 1|m⟩ =|m⟩)
a+|m⟩ =|m + 1⟩, a−|m⟩ =|m− 1⟩, k|m⟩ = δm, 0|m⟩ (2.9)
obeying the relations
k a + = 0, a− k = 0, a+a− = 1− k, a−a+ = 1. (2.10)
They are identiﬁed with the specialization of the q-oscillator algebra Aq in (3.1) and (3.2) to
q = 0. Thus we write a+, a−, k∈ Aq=0 here. The 0-oscillator operators attached to vertices at
diﬀerent positions act on independent copies of the Fock space. Th us Xi∈ (Aq=0)⊗n(n−1)/ 2⊆
End(F ⊗n(n−1)/ 2). Accordingly the trace in (2.4) is taken over F ⊗n(n−1)/ 2. In each component it
is calculated by Tr F (X) = ∑
m≥0⟨m|X|m⟩ with⟨m|m′⟩ = δm,m ′.
Remark 2.3. Our result (2.4) with (2.7) corresponds to the integer normalization
P(σ1, . . . , σ L) = 1 for σ1≥···≥ σL.
In this normalization P(σ )∈ Z≥1 holds for all the state σ ∈ S(m). These facts can be shown
via the equivalent formula [10, eq.(4.3)] and the NY-rule for the comb inatorial R explained in [10,
sec.2.4]. Example 2.1 has been given in this normalization.
The Xi has the form of a corner transfer matrix [2] of the 0-oscillator valued ﬁve-vertex model,
although it acts along the perpendicular direction to the layer as opp osed to the usual 2D setting.
Equivalently one may view it as a layer to layer transfer matrix of the 3 D lattice model where F is
assigned with the edges perpendicular to the plane on which the ﬁve- vertex model is deﬁned. The
steady state probability (2.4) is then interpreted as a partition function of the 3D system of prism
shape which is periodic along the third direction.
As for the ˆXi in the right diagram of (2.7), it means a similar conﬁguration sum but no w
weighted by the coeﬃcient α 1 +··· + α n.
Example 2.4. For n = 2 the operator Xi is given by
X0 = ✻ ✻+ ✻ ✻= 1 + a+, X 1 = ✻ ✻= k, X 2 = ✻ ✻+ ✻ ✻= a− + 1.
Accordingly we have ˆX0 = a+, ˆX1 = k, ˆX2 = a− + 2. Thus for instance,
P(20201) = Tr(X2X0X2X0X1) = Tr
(
(1 + a+)(1 + a−)(1 + a+)(1 + a−)k
)
= 5
reproducing the second last term in |ξ(2, 1, 2)⟩ in example 2.1.
Example 2.5. For n = 3 the operator Xi is given by
X0 =
✻✻✻
= 1⊗ 1⊗ 1
+
✻✻✻
+ a+⊗ 1⊗ 1
+
✻✻✻
+ k⊗ a+⊗ 1
+
✻✻ ✻
+ a−⊗ a+⊗ a+
+
✻ ✻ ✻
+ 1 ⊗ a+⊗ a+,
2Although, in the formula like (2.7), the black edges not on th e SW-NE boundary should be understood as taking
both 0 and 1.
3At the boundary corners in (2.7) where arrows make 90 ◦ left turns, we assume no change in the edge states and
assign the weight 1. See examples 2.4 and 2.5.
4The ket vector here should not be confused with the TASEP stat es in section 2.1-2.4.
6 ATSUO KUNIBA, SHOUYA MARUYAMA, AND MASATO OKADO
X1 =
✻✻✻
= k⊗ k⊗ 1
+
✻✻✻
+ a−⊗ k⊗ a+
+
✻✻✻
+ 1 ⊗ k⊗ a+,
X2 =
✻✻✻
= 1 ⊗ a−⊗ k
+
✻✻✻
+ a+⊗ a−⊗ k
+
✻✻✻
+ k⊗ 1⊗ k,
X3 =
✻ ✻ ✻
= 1⊗ a−⊗ a−
+
✻✻ ✻
+ a+⊗ a−⊗ a−
+
✻✻✻
+ k⊗ 1⊗ a−
+
✻✻✻
+ a−⊗ 1⊗ 1
+
✻✻✻
+ 1⊗ 1⊗ 1.
Here and in what follows, the components of the tensor product will always be ordered so that they
correspond, from left to right, to the vertices (if exist) at (1 , 1), (2, 1), (1, 2), (3, 1), (2, 2), (1, 3), . . . ,
where ( i, j ) is the intersection of the i-th horizontal line from the top and the j-th vertical line
from the left. Accordingly we have
ˆX0 = a+⊗ 1⊗ 1 + k⊗ a+⊗ 1 + a−⊗ a+⊗ a+ + 2(1⊗ a+⊗ a+),
ˆX1 = k⊗ k⊗ 1 + a−⊗ k⊗ a+ + 2(1⊗ k⊗ a+),
ˆX2 = 1⊗ a−⊗ k + 2a+⊗ a−⊗ k + 2k⊗ 1⊗ k,
ˆX3 = 1⊗ a−⊗ a− + 2a+⊗ a−⊗ a− + 2k⊗ 1⊗ a− + 2a−⊗ 1⊗ 1 + 3(1⊗ 1⊗ 1).
