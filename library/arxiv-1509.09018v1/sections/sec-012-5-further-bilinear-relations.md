---
doc_id: arxiv-1509.09018v1
doc_title: "MULTISPECIES TASEP AND THE TETRAHEDRON EQUATION"
section_id: sec-012-5-further-bilinear-relations
section_title: "Further bilinear relations"
section_number: 5
pages: 11-14
source_pdf: arxiv-1509.09018v1.pdf
source_sha256: bc43f190e332f638
toc_source: outline
---
In the proof of proposition 4.5 we used the fact that vi⊗vi⊗|ξ⟩ and v∗
i⊗v∗
i⊗⟨ξ| are eigenvectors
of M(z). However, there are also the third eigenvectors in both proposit ion 3.1 and 3.2 which are
slightly more involved. By using them we can generate further bilinear relations among the layer to
12 ATSUO KUNIBA, SHOUYA MARUYAMA, AND MASATO OKADO
layer transfer matrices S(z)a
j ’s mixing diﬀerent boundary conditions a, j. To describe such relations
we prepare some notation.
Recall that m and n are any positive integers representing the size of the layer as in (4.1 ).
For a subset I⊆{ 1, . . . , m } with the complement I ={1, . . . , m }\ I and sequences α ∈{ 0, 1}#I,
β∈{ 0, 1}#I, let ( α I , β I )∈{ 0, 1}m be the sequence in which the subsequence corresponding to the
indices in I is α and the rest I is β . For instance for m = 5, ( α {1, 3, 4}, β {2, 5}) = ( α 1, β 1, α 2, α 3, β 2)
for I = {1, 3, 4}, α = ( α 1, α 2, α 3) and β = ( β1, β 2)6. Likewise for J⊔ J = {1, . . . , n } and
γ∈{ 0, 1}#J, δ∈{ 0, 1}#J, the symbol ( γ J , δJ )∈{ 0, 1}n denotes the similar sequence. For any
sequence α = (α 1, . . . , α k)∈{ 0, 1}k, we set |α| = α 1 +··· + α k and α = (1− α 1, . . . , 1− α k).
Theorem 5.1 (Bilinear relations of layer to layer transfer matrices). For any subsets I⊆{ 1, . . . , m }
and J⊆{ 1, . . . , n } and sequences α ∈{ 0, 1}#I and γ ∈{ 0, 1}#J, we have (parentheses omitted
in suﬃxes of S)
∑
β, δ
y|β |+|δ |x|β |+|δ | S(y)
α I , β I
γ J , δ J
S(x)
α I , β I
γ J , δ J
= (x←→ y), (5.1)
where the sum runs over β∈{ 0, 1}#I and δ∈{ 0, 1}#J.
Proposition 4.5 is the simplest case of theorem 5.1 corresponding to I = {1, . . . , m }, J =
{1, . . . , n }, where the sum reduces to a single term. As another example, when (m, n ) = (4 , 3), I =
{1, 3}, J ={2, 3}, α = (0, 1), γ = (1, 0), the relation (5.1) reads
x3S(y)0010
010 S(x)0111
110 + yx2S(y)0011
010 S(x)0110
110 + yx2S(y)0110
010 S(x)0011
110
+ y2xS(y)0111
010 S(x)0010
110 + yx2S(y)0010
110 S(x)0111
010 + y2xS(y)0011
110 S(x)0110
010
+ y2xS(y)0110
110 S(x)0011
010 + y3S(y)0111
110 S(x)0010
010 = (x←→ y).
We will present a proof of theorem 5.1 only for the special case cons idered in corollary 5.2 below,
since the general case is easily inferred from it. It corresponds to the choice I ={2, 3, . . . , m },
α = a, J ={2, 3, . . . , n }, γ = j in (5.1), which suﬃces for our application to TASEP in the next
section.
Corollary 5.2. For any sequences a∈{ 0, 1}m−1 and j∈{ 0, 1}n−1, we have
x2S(y)0 a
0 j S(x)1 a
1 j + yxS(y)0 a
1 j S(x)1 a
0 j
+ yxS(y)1 a
0 j S(x)0 a
1 j + y2S(y)1 a
1 j S(x)0 a
0 j = (x←→ y).
Proof. The proof proceeds similarly to that of proposition 4.5. Consider the following equality of
operators on F ⊗mn⊗ F .
∑
b,b′
a′′
1 +a′′′
1 =1
M( x
x′ )a1,a ′
1
a′′
1 ,a ′′′
1
(
M( y
y′ )cn,c ′
n
bn,b ′n
··· M( y
y′ )c1,c ′
1
b1,b ′
1
)
T ( x
y )a′′, b
i, j T ( x′
y′ )a′′′, b′
i′, j′
=
∑
k,k′
j′′
1 +j′′′
1 =1
T ( x′
y′ )a′, c′
k′, j′′′T ( x
y )a, c
k, j′′ M( y
y′ )j′′
1 ,j ′′′
1
j1,j ′
1
(
M( x
x′ )km,k ′
m
im,i ′
m
··· M( x
x′ )k1,k ′
1
i1,i ′
1
)
,
(5.2)
where a, a′, a′′, a′′′ (resp. j, j′, j′′, j′′′)7 diﬀer from each other only at the ﬁrst component, which
are a1, a ′
1, a ′′
1 , a ′′′
1 (resp. j1, j ′
1, j ′′
1 , j ′′′
1 ). We take a1 + a′
1 = 1 and j1 + j′
1 = 1 and exhibited the
constraints coming from (3.7). Unlike the previous (4.3) = (4.4), the identity operators were not
written. The diﬀerence of (5.2) from (4.5) is that the pair ( a1, a 1) on the right end and ( j1, j 1) at
the bottom left were changed to ( a1, a ′
1) and ( j1, j ′
1) which should necessarily be (0 , 1) or (1 , 0).
6 Note that it is not (α 1, α 3, α 4, β 2, β 5).
7a, j here have a diﬀerent meaning from those in the statement.
MULTISPECIES TASEP 13
Substitution of α = xy′, β = x′y into (3.9) and (3.10) lead to
∑
i+j=1
α iβ jM( y
y′ )k,l
i,j|χ ( x
x′ )⟩ = α kβ l|χ ( x
x′ )⟩,
∑
i+j=1
α iβ j⟨χ ( y′
y )| M( x
x′ )i,j
k,l = α kβ l⟨χ ( y′
y )|. (5.3)
On the both sides of (5.2), multiply α a1+j1 β a′
1+j′
1 and take sum over i, i′, c, c′ and a1, a ′
1, j 1, j ′
1 with
the constraints a1 + a′
1 = 1 , j 1 + j′
1 = 1. Evaluate the matrix element of the resulting operator
identity between⟨χ ( y′
y )| from the left and |χ ( x
x′ )⟩ from the right. Thanks to the identities (3.11)
and (5.3), all the M operators disappear. After canceling ⟨χ ( y′
y )|χ ( x
x′ )⟩⁄= 0 from the both sides
we ﬁnd
∑
i,i′ ,b,b′
a′′
1 +a′′′
1 =1,j1 +j′
1=1
α a′′
1 +j1 β a′′′
1 +j′
1 T ( x
y )a′′, b
i, j T ( x′
y′ )a′′′, b′
i′, j′
=
∑
k,k′ ,c,c′
a1 +a′
1=1,j′′
1 +j′′′
1 =1
α a1+j′′
1 β a′
1+j′′′
1 T ( x′
y′ )a′, c′
k′, j′′′T ( x
y )a, c
k, j′′ .
Using (4.1) and dividing by ( yy ′)2 we arrive at
∑
a′′
1 +a′′′
1 =1,j 1+j′
1=1
( x
y )a′′
1 +j1 ( x′
y′ )a′′′
1 +j′
1 S( x
y )a′′
j S( x′
y′ )a′′′
j′
=
∑
a1+a′
1=1,j ′′
1 +j′′′
1 =1
( x
y )a1+j′′
1 ( x′
y′ )a′
1+j′′′
1 S( x′
y′ )a′
j′′′S( x
y )a
j′′
as desired. □
Example 5.3. When ( m, n ) = (1 , 2) and j = (0), corollary 5.2 says
x2S(y)1
00S(x)1
10 + yxS(y)0
10S(x)1
00 + yxS(y)1
00S(x)0
10 + y2S(y)1
10S(x)0
00 = (x←→ y).
In fact substituting example 4.2 and using (3.1) we ﬁnd that the left h and side is equal to
q(x + y)(a−⊗k) + q(x2 + y2)(1⊗k) + qxy(x + y)
(
q(1− q)k⊗a+k + a+⊗k
)
+ xyW
for some W∈ A⊗2 independent of x and y.
Remark 5.4. One can generalize the bilinear relation in theorem 5.1 further by intro ducing
inhomogeneity parameters as follows. In (4.1) we consider horizontal lines as carrying paramet ers
x1, . . . , x m from the top to the bottom and vertical lines y1, . . . , y n from the left to the right. Set
x = ( x1, . . . , x m), y = ( y1, . . . , y n). We deﬁne S(x; y)a
j by changing the parameter z of L(z) to
xi/y j if this L(z) is situated on the vertex where the i-th horizontal and the j-th vertical line meet.
As in theorem 5.1 let I, J be subsets of {1, . . . , m },{1, . . . , n } and take α ∈{ 0, 1}#I, γ∈{ 0, 1}#J.
Suppose that ( x; y) and ( x′; y′) satisfy
x1/x ′
1 =··· = xm/x ′
m = u, y 1/y ′
1 =··· = yn/y ′
n = v. (5.4)
In other words, xi/x ′
i or yi/y ′
i do not depend on i. Then as a generalization of theorem 5.1 we
have
∑
β, δ
( u
v )|β |+|δ | S(x; y)
α I , β I
γ J , δ J
S(x′; y′)
α I , β I
γ J , δ J
=
∑
β, δ
( u
v )|β |+|δ | S(x′; y′)
α I , β I
γ J , δ J
S(x; y)
α I , β I
γ J , δ J
, (5.5)
where the sums are over β∈{ 0, 1}#I and δ∈{ 0, 1}#J as in (5.1).
14 ATSUO KUNIBA, SHOUYA MARUYAMA, AND MASATO OKADO
The proof goes similarly to that of theorem 5.1. We again outline it along the claim correspond-
ing to corollary 5.2. By reasoning analogous to (5.2) we have
∑
b,b′
a′′
1 +a′′′
1 =1
M( x1
x′
1
)a1,a ′
1
a′′
1 ,a ′′′
1
(
M( yn
y′n
)cn,c ′
n
bn,b ′n
··· M( y1
y′
1
)c1,c ′
1
b1,b ′
1
)
T (x; y)a′′, b
i, j T (x′; y′)a′′′, b′
i′, j′
=
∑
k,k′
j′′
1 +j′′′
1 =1
T (x′; y′)a′, c′
k′, j′′′T (x; y)a, c
k, j′′ M( y1
y′
1
)j′′
1 ,j ′′′
1
j1,j ′
1
(
M( xm
x′
m
)km,k ′
m
im,i ′m
··· M( x1
x′
1
)k1,k ′
1
i1,i ′
1
)
.
The arguments of M are determined uniquely so that we can apply theorem 3.4. We then wis h
to multiply a suitable factor and take sums over i, i′, c, c′ and a1, a ′
1, j 1, j ′
1 with the constraints
a1 + a′
1 = 1, j 1 + j′
1 = 1 on the both sides of the above relation. To make the evaluation by ⟨χ (v−1)|
and|χ (u)⟩ successful and to get a relation among S, we need the condition (5.4).
