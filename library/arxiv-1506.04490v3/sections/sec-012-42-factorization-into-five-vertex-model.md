---
doc_id: arxiv-1506.04490v3
doc_title: "MULTISPECIES TASEP AND COMBINATORIAL R"
section_id: sec-012-42-factorization-into-five-vertex-model
section_title: "Factorization into five-vertex model"
section_number: 4.2
pages: 12-13
source_pdf: arxiv-1506.04490v3.pdf
source_sha256: 7b609a820af97cbd
toc_source: outline
---
stationary probability (3.22) for the conﬁguration σ = ( σ1, . . . , σL) is expressed, for instance for
n = 3, as
P(σ ) =
∑
b1⊗b2⊗b3∈B(m)
✻✻✻b1
b2
b3
ϕ1(σ )
ϕ2(σ )
ϕ3(σ ) (4.3)
Here each ϕj (σ ) signiﬁes the boundary condition πj(b1 ⊗ b2 ⊗ b3) = ϕj(σ ) that the element
πj(b1 ⊗ b2 ⊗ b3) ∈ Blj making the left turn there should coincide with ϕj(σ ) prescribed from
σ by the simple rule (3.10). Each summand of (4.3) means 1 or 0 dependin g on whether such a
boundary condition is satisﬁed or not for the chosen b1 ⊗ b2 ⊗ b3.
Now we are in the position to convert this formula into a matrix produc t form by invoking
Corollary 2.8. To each vertex of (4.3), substitute (2.21) or equivale ntly the graphical form (2.22) of
the combinatorial R. It amounts to putting the three “skewers” standing upright at t he vertices.
The result takes the form
P(σ ) = Tr
(
Xσ 1 · · ·Xσ L
)
, (4.4)
where the trace extends over F ⊗3 and the factor Xσ k corresponds to the kth layer of the skewers. It
has the same structure as (4.3) but now each vertex represents an A0-valued Boltzmann weight of
the ﬁve-vertex model (2.20). Accordingly each arrow carries 0 or 1, and the sum over b1 ⊗ b2 ⊗ b3
should be replaced by the conﬁguration sum of the ﬁve-vertex model. What about the boundary
condition on them? It should be imposed so as to reﬂect the table of E xample 3.2 in the diagram
(4.3). In this way we ﬁnd
X0 = ∑ ✻✻✻ 0
0
0
X1 = ∑ ✻✻✻ 0
0
1
X2 = ∑ ✻✻✻ 0
1
1
X3 = ∑ ✻✻✻ 1
1
1
(4.5)
The sums here extend over all the conﬁgurations of the ﬁve-vert ex model under the speciﬁed
boundary conditions. The resulting objects take values in A⊗3
0 . Explicitly they read
X0 =
✻✻✻
= 1 ⊗ 1 ⊗ 1
+
✻✻✻
+ a+ ⊗ 1 ⊗ 1
+
✻✻✻
+ k ⊗ a+ ⊗ 1
+
✻✻ ✻
+ a− ⊗ a+ ⊗ a+
+
✻ ✻ ✻
+ 1 ⊗ a+ ⊗ a+
X1 =
✻✻✻
= k ⊗ k ⊗ 1
+
✻✻✻
+ a− ⊗ k ⊗ a+
+
✻✻✻
+ 1 ⊗ k ⊗ a+
X2 =
✻✻✻
= 1 ⊗ a− ⊗ k
+
✻✻✻
+ a+ ⊗ a− ⊗ k
+
✻✻✻
+ k ⊗ 1 ⊗ k
MULTISPECIES TASEP 13
X3 =
✻ ✻ ✻
= 1 ⊗ a− ⊗ a−
+
✻✻ ✻
+ a+ ⊗ a− ⊗ a−
+
✻✻✻
+ k ⊗ 1 ⊗ a−
+
✻✻✻
+ a− ⊗ 1 ⊗ 1
+
✻✻✻
+ 1 ⊗ 1 ⊗ 1
Here the edges are colored black or red depending on whether they assume 0 or 1, and the three
components in the tensor product are arranged so as to corresp ond to the vertices at (top left) ⊗
(bottom left) ⊗ (top right). See (2.20).
Again general n case is similar and clear. By imposing the boundary condition according to
(3.13), the operator Xi (0 ≤ i ≤ n) is given graphically as follows:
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
(4.6)
There are n incoming arrows from the left and n-outgoing ones from the top. It represents an
element of A⊗n(n−1)/ 2
0 . The formula (4.4) remains the same if the trace is understood as th e
one over F ⊗n(n−1)/ 2. In general it is normalized so that P(σ1, . . . , σL) = 1 if σ1 ≥ · · · ≥ σL
(which means σ1 = n, σL = 0 as we are in a basic sector). As another example, the conﬁgurat ions
contributing to X1 with n = 4 are as follows:
Accordingly we have X1 = k·1·1·k·1·k+a−·a+·1·k·1·k+1·a+·1·k·1·k+1·k·1·a−·a+·k+a+·k·1·a−·a+·k+
k·k·1·1·a+·k+1·a−·a+·a−·a+·k+a+·a−·a+·a−·a+·k+k·a−·a+·1·a+·k+a−·1·a+·1·a+·k+1·1·a+·1·a+·k,
where · denotes ⊗ and A⊗6
0 is ordered as (top line) ⊗ (middle line) ⊗ (bottom line) where within
each line they are ordered from the left to the right.
To summarize, our Xi is a corner transfer matrix of the q = 0-oscillator valued ﬁve-vertex model.
The steady state probability P(σ ) (4.4) is a partition function of the 3D lattice model associated
with the 3D L operator at q = 0 (2.20). It is a 3D system having the prism shape region (4 .6) × ZL
with the boundary condition on one of the surfaces speciﬁed by σ . The Xi plays the role of a
layer-to-layer transfer matrix. In general it does not obey the r ecursion relation with respect to
n of the form X (n)
i = ∑
0≤j≤n−1 a(n)
i,j ⊗ X (n−1)
j for some a(n)
i,j ∈ A⊗n−1
0 . As a result it is diﬀerent
from those in [10, 1] except one particular case of n = 3 in the latter and the simplest nontrivial
case n = 2:
X0 = 1 + a+, X 1 = k, X 2 = 1 + a−.
