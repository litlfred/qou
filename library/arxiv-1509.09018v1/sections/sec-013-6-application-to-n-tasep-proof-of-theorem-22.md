---
doc_id: arxiv-1509.09018v1
doc_title: "MULTISPECIES TASEP AND THE TETRAHEDRON EQUATION"
section_id: sec-013-6-application-to-n-tasep-proof-of-theorem-22
section_title: "Application to n-TASEP: Proof of theorem 2.2"
section_number: 6
pages: 14-17
source_pdf: arxiv-1509.09018v1.pdf
source_sha256: bc43f190e332f638
toc_source: outline
---
We set m = n and q = 0 in the whole construction in sections 3 – 5. The resulting objects lik e
a±, k∈ Aq=0 and S(z)a
j∈ (Aq=0)⊗n2
are still well-deﬁned. The 0-oscillator generators a+, a−, k∈
Aq=0 act on the Fock space as (2.9) and they obey the relations (2.10). T he 3D L operator L(z)
now deﬁnes the 0-oscillator valued ﬁve-vertex model:
L(z)a,b
i,j =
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
za+
✲✻0 1
0
1
z−1a−
✲✻0 0
1
1
k (6.1)
The other vertices are assigned with 0. In particular the rightmost one in (3.6) vanishes because
the spectrum of k (before setting q = 0) is given by ( −q)Z≥0. See (3.2). At z = 1 (6.1) reduces to
(2.8).
Deﬁne the operators X0(z), . . . , X n(z) by
Xi(z) = ∑ zα 1+···+α n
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
∈ (Aq=0)⊗n(n−1)/ 2
(6.2)
where all the vertices stand for L(z = 1) a,b
i,j in (6.1) (or equivalently (2.8)) and the sum is taken
over{0, 1} for all edges under the condition that the values along the NE-SW bo undary are ﬁxed
as speciﬁed above. Xi(z) here includes Xi in (2.7) as the special case z = 1.
Example 6.1. We write down X0(z), X 1(z), X 2(z) for n = 2 explicitly. They are z-analogue of
Xi given in example 2.4.
X0(z) = 1 + za+, X 1(z) = zk, X 2(z) = za− + z21.
Example 6.2. We write down X0(z), . . . , X 3(z) for n = 3 explicitly. They are z-analogue of Xi
given in example 2.5.
X0(z) =
✻✻✻
= 1⊗ 1⊗ 1
+
✻✻✻
+ za+⊗ 1⊗ 1
+
✻✻✻
+ zk⊗ a+⊗ 1
+
✻✻ ✻
+ za−⊗ a+⊗ a+
+
✻ ✻ ✻
+ z21⊗ a+⊗ a+,
MULTISPECIES TASEP 15
X1(z) =
✻✻✻
= zk⊗ k⊗ 1
+
✻✻✻
+ za−⊗ k⊗ a+
+
✻✻✻
+ z21⊗ k⊗ a+,
X2(z) =
✻✻✻
= z1⊗ a−⊗ k
+
✻✻✻
+ z2a+⊗ a−⊗ k
+
✻✻✻
+ z2k⊗ 1⊗ k,
X3(z) =
✻ ✻ ✻
= z1⊗ a−⊗ a−
+
✻✻ ✻
+ z2a+⊗ a−⊗ a−
+
✻✻✻
+ z2k⊗ 1⊗ a−
+
✻✻✻
+ z2a−⊗ 1⊗ 1
+
✻✻✻
+ z31⊗ 1⊗ 1.
Proposition 6.3. The operators Xi(z)’s are contained in the layer to layer transfer matrices at
q = 0 as follows:
S(z)00···0
00···0 =
n∑
i=0
Xi(z)⊗
i
/bracehtipdownleft /bracehtipupright/bracehtipupleft /bracehtipdownright
a+⊗···⊗ a+⊗
n−i
/bracehtipdownleft /bracehtipupright/bracehtipupleft /bracehtipdownright
1⊗···⊗ 1/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
diagonal
⊗1⊗···⊗ 1, (6.3)
S(z)10···0
10···0 = z−1
n∑
i=0
Xi(z)⊗
i
/bracehtipdownleft /bracehtipupright/bracehtipupleft /bracehtipdownright
1⊗···⊗ 1⊗
n−i
/bracehtipdownleft /bracehtipupright/bracehtipupleft /bracehtipdownright
a−⊗···⊗ a−
/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
diagonal
⊗
n−1
/bracehtipdownleft /bracehtipupright/bracehtipupleft /bracehtipdownright
a+⊗···⊗ a+⊗1⊗···⊗ 1. (6.4)
Here ‘diagonal’ signiﬁes the part of the tensor components c orresponding to the vertices on the
NE-SW diagonal in (4.1) with m = n.
Proof. We regard the triangle shape region in (6.2) as embedded into the n× n square lattice in
(4. 1)|m=n. When q = 0, the rightmost vertex of L(z) in (3.6) is absent. This means that the red
lines for the allowed conﬁgurations tend to be conﬁned in the upper le ft region. Also, once an edge
on the SW-NE boundary in (6.2) becomes black, then the subsequen t ones continue to be black in
its further NE. These properties imply the claimed expansion formula s. See the following example
from n = 3, where black and red edges are ﬁxed to 0 and 1 respectively, whe reas the dotted ones
are to be summed over 0 and 1 8. The four diagrams correspond to i = 0, . . . , 3 terms in (6.3) and
(6.4) from the left to the right. General case is similar.
S(z)000
000 = ∑
✻
············✻···········✻ ✲
✲
✲
+ ∑
···········✻···········✻ ✲
✲
✲
✻
+ ∑
···········✻···········✻ ✲
✲
✲
✻
+ ∑
···········✻···········✻ ✲
✲
✲
✻
S(z)100
100 = ∑
✻
···········✻···········✻ ✲
✲
✲
+ ∑
···········✻···········✻ ✲
✲
✲
✻
+ ∑
···········✻···········✻ ✲
✲
✲
✻
+ ∑
···········✻···········✻ ✲
✲
✲
✻
For the weight of z, notice that it is calculated by #(1 on the top edges) −#(1 on the bottom
edges). □
8 Some of them are actually ﬁxed to 0 or 1 by (6.1), but they are le ft dotted for the sake of exposition.
16 ATSUO KUNIBA, SHOUYA MARUYAMA, AND MASATO OKADO
Example 6.4. Consider the case n = 2. Setting q = 0 in example 4.3, we have
S(z)00
00 = (1 + za+)⊗1⊗1⊗1 + zk⊗a+⊗1⊗1 + (za− + z21)⊗a+⊗a+⊗1
= X0(z)⊗1⊗1⊗1 + X1(z)⊗a+⊗1⊗1 + X2(z)⊗a+⊗a+⊗1
by example 6.1 in agreement with (6.3). Similarly example 4.4 leads to
zS (z)10
10 = (1 + za+)⊗a−⊗a−⊗a+ + zk⊗1⊗a−⊗a+ + (za− + z21)⊗1⊗1⊗a+
= X0(z)⊗a−⊗a−⊗a+ + X1(z)⊗1⊗a−⊗a+ + X2(z)⊗1⊗1⊗a+
in agreement with (6.4).
Now we are going to extract the relations among Xi(z)’s from the q = 0 limit of the bilinear
identities in proposition 4.5 and corollary 5.2.
Proposition 6.5 (Diﬀerence analogue of the hat relation) . The operators Xi(z)’s satisfy the
following relations:
[Xi(x), X j (y)] = [ Xi(y), X j(x)] (0 ≤ i, j ≤ n), (6.5)
xXi(y)Xj(x) = yXi(x)Xj (y) (0 ≤ j < i≤ n). (6.6)
Proof. Substituting (6.3) into (4.2) and taking the coeﬃcient of
j
/bracehtipdownleft /bracehtipupright/bracehtipupleft /bracehtipdownright
(a+)2⊗···⊗ (a+)2⊗
i−j
/bracehtipdownleft /bracehtipupright/bracehtipupleft /bracehtipdownright
a+⊗···⊗ a+⊗1⊗···⊗ 1 (0 ≤ j≤ i≤ n),
we get (6.5). Set a = (0 , . . ., 0), j = (0 , . . ., 0) in corollary 5.2 and use the obvious property
S(z)10···0
00···0 = S(z)00···0
10···0 = 0 to derive
x2S(y)00···0
00···0S(x)10···0
10···0 + y2S(y)10···0
10···0S(x)00···0
00···0 = (x←→ y).
Substitute (6.3), (6.4) into this and take the coeﬃcient of
j
/bracehtipdownleft /bracehtipupright/bracehtipupleft /bracehtipdownright
a+⊗···⊗ a+⊗
i−j
/bracehtipdownleft /bracehtipupright/bracehtipupleft /bracehtipdownright
k⊗···⊗ k⊗
n−i
/bracehtipdownleft /bracehtipupright/bracehtipupleft /bracehtipdownright
a−⊗···⊗ a−⊗(oﬀ diagonal) (0 ≤ j < i≤ n).
Noting that such term comes only from (
i
/bracehtipdownleft /bracehtipupright/bracehtipupleft /bracehtipdownright
a+⊗···⊗ a+⊗1⊗···⊗ 1)(
j
/bracehtipdownleft /bracehtipupright/bracehtipupleft /bracehtipdownright
1⊗···⊗ 1⊗a−⊗···⊗ a−), we ob-
tain (6.6). □
Remark 6.6. The relations in proposition 6.5 are rearranged as
Xi(x)Xj (y) =



Xi(y)Xj(x) + (1− x
y )Xj(y)Xi(x) i < j,
Xi(y)Xi(x) i = j,
x
y Xi(y)Xj(x) i > j.
This exchange rule satisﬁes the Yang-Baxter relation in that the tw o ways of rewriting Xi(x)Xj (y)Xk(z)
as linear combinations of Xk′ (z)Xj′ (y)Xi′ (x) with{i′, j ′, k ′} ={i, j, k } lead to the identical result.
They are equivalent to the t = 0 case of eqs. (25) and (26) in [6] under the formal correspond ence
Xi(z) = An−i(z−1).
Finally we introduce the n-TASEP operators Xi, ˆXi∈ (Aq=0)⊗n(n−1)/ 2 [10] by
Xi = Xi(z = 1), ˆXi = d
dz Xi(z)|z=1 (0≤ i≤ n). (6.7)
From (6.2) we see that they coincide with those deﬁned in (2.7) as the conﬁguration sums of the
0-oscillator valued ﬁve-vertex model whose vertices are speciﬁed in (2.8).
Proof of theorem 2.2 . Diﬀerentiate (6.5) and (6.6) with respect to y and set x, y = 1. □
MULTISPECIES TASEP 17
