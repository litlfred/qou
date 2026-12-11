---
doc_id: arxiv-1509.09018v1
doc_title: "MULTISPECIES TASEP AND THE TETRAHEDRON EQUATION"
section_id: sec-011-4-layer-to-layer-transfer-matrix
section_title: "Layer to layer transfer matrix"
section_number: 4
pages: 9-11
source_pdf: arxiv-1509.09018v1.pdf
source_sha256: bc43f190e332f638
toc_source: outline
---
Here we study the partition functions of the q-oscillator valued six-vertex model with special
boundary conditions. Put in another way, they are layer to layer tr ansfer matrices of a 3D lattice
model whose basic unit is the 3D L operator.
Fixing positive integers m, n , we deﬁne a linear operator T (z) on V ⊗m⊗V ⊗n⊗F ⊗mn graphically
as follows:
T (z) =
...
...
✲
✲✲
✲
✲✲
✻✻✻✻✻
/bracehtipdownleft /bracehtipupright/bracehtipupleft /bracehtipdownright
n
/bracehtipdownleft/bracehtipupright/bracehtipupleft/bracehtipdownright
m
Each line, horizontal or vertical, carries V (3.3). Each vertex represents L(z)a,b
i,j in (3.6) including
the spectral parameter z. Penetrating each vertex from back to face, the Fock space F runs along
a blue line as in the left ﬁgure in (3.8). When this feature is to be emphas ized, we depict T (z),
say for ( m, n ) = (3 , 4), as
T (z) =
✲
✲
✲
✻ ✻ ✻ ✻
✰
✰
✰
✰
✰
✰
✰
✰
✰
✰
✰
✰
Introduce the following notation:
|i⟩ = vi1⊗ vi2⊗···⊗ vim , |j⟩ = vj1⊗ vj2⊗···⊗ vjn ,
⟨a| = v∗
a1⊗ v∗
a2⊗···⊗ v∗
am, ⟨b| = v∗
b1⊗ v∗
b2⊗···⊗ v∗
bn ,
where all subscripts i1, i 2, . . . , etc are 0 or 1. Then T (z)a, b
i, j = (⟨a|⊗⟨b|)T (z)(|i⟩⊗|j⟩)∈ End(F ⊗mn)
is represented as
T (z)a, b
i, j =
✲✲✲
✲✲
✻✻✻✻
b1 b2 ... bn
j1 j2 ... jn
a1
a2
...
am
i1
i2
...
im
where the sums are taken over {0, 1} for all the internal edges. With this notation, ﬁxing ⟨a|,|j⟩
we set
S(z)a
j =
∑
i, b
T (z)a, b
i, j =
∑
i, b
✲✲✲
✲✲
✻✻✻✻
b1 b2 ... bn
j1 j2 ... jn
a1
a2
...
am
i1
i2
...
im
∈ End(F ⊗mn).
(4.1)
The operators T (z), T (z)a, b
i, j and S(z)a
j are the layer to layer transfer matrices of size m× n with
free, ﬁxed and mixed (NW-free and SE-ﬁxed) boundary conditions , respectively.
Example 4.1. Consider the case ( m, n ) = (1 , 1). Then we have T (z)a,b
i,j = L(z)a,b
i,j , therefore
S(z)0
0 = 1 + za+, S (z)1
1 = 1 + z−1a−, S (z)0
1 = k, S (z)1
0 = qk.
10 ATSUO KUNIBA, SHOUYA MARUYAMA, AND MASATO OKADO
Example 4.2. Consider the case ( m, n ) = (1 , 2). We list those S(z)a
j which will be used in example
5.3.
S0
00(z) = ✻ ✻✲ + ✻ ✻✲ + ✻ ✻✲ = 1⊗1 + za+⊗1 + zqk⊗a+,
S0
10(z) = ✻ ✻✲ + ✻ ✻✲ + ✻ ✻✲ = k⊗1 + a−⊗a+ + z1⊗a+,
S1
10(z) = ✻ ✻✲ + ✻ ✻✲ = qz −1a−⊗k + q1⊗k,
S1
00(z) = ✻ ✻✲ = q2k⊗k.
Example 4.3. Consider the case ( m, n ) = (2 , 2). S(z)00
00 consists of the following 8 terms:
✻ ✻✲
✲ +
✻ ✻✲
✲ +
✻ ✻✲
✲ +
✻ ✻✲
✲ +
✻ ✻✲
✲ +
✻ ✻✲
✲ +
✻ ✻✲
✲ +
✻ ✻✲
✲
Thus we have
S(z)00
00 = 1⊗1⊗1⊗1 + za+⊗1⊗1⊗1 + zk⊗a+⊗1⊗1 + za−⊗a+⊗a+⊗1
+ z21⊗a+⊗a+⊗1 + qz1⊗k⊗k⊗a+ + qz 2a+⊗k⊗k⊗a+ + qzk⊗1⊗a+⊗1.
Example 4.4. Similarly S(z)10
10 for ( m, n ) = (2 , 2) consists of the following 8 terms:
✻ ✻✲
✲ +
✻ ✻✲
✲ +
✻ ✻✲
✲ +
✻ ✻✲
✲ +
✻ ✻✲
✲ +
✻ ✻✲
✲ +
✻ ✻✲
✲ +
✻ ✻✲
✲
Thus we have
S(z)10
10 = z−11⊗a−⊗a−⊗a+ + a+⊗a−⊗a−⊗a+ + k⊗1⊗a−⊗a+ + a−⊗1⊗1⊗a+
+ z1⊗1⊗1⊗a+ + q1⊗k⊗k⊗1 + qk⊗a−⊗1⊗a+ + qz −1a−⊗k⊗k⊗1.
The layer to layer transfer matrices S(z)a
j with the common SE boundary condition a, j form a
commuting family.
Proposition 4.5 (Commutativity of layer to layer transfer matrices) .
[S(x)a
j , S (y)a
j ] = 0 . (4.2)
Proof. This is a consequence of the tetrahedron equation in theorem 3.4 an d the ‘trivial’ eigenvec-
tors of M(z) in propositions 3.1 and 3.2. Consider the following two operators on F ⊗mn⊗ F .
∑
b, b′
(
M( x
x′ )am,a m
am,a m··· M( x
x′ )a1,a 1
a1,a 1
)(
M( y
y′ )cn,c ′
n
bn,b ′
n
··· M( y
y′ )c1,c ′
1
b1,b ′
1
)
T ( x
y )a, b
i, j T ( x′
y′ )a, b′
i′, j , (4.3)
∑
k, k′
T ( x′
y′ )a, c′
k′, j T ( x
y )a, c
k, j
(
M( y
y′ )jn,j n
jn,j n··· M( y
y′ )j1,j 1
j1,j 1
)(
M( x
x′ )km,k ′
m
im,i ′m
··· M( x
x′ )k1,k ′
1
i1,i ′
1
)
, (4.4)
where i = ( i1, . . . , i m), etc. The left block of M both in (4.3) and (4.4) are actually the identities
but it is better to keep them temporarily for the proof. The operat ors in (4.3) and (4.4) coincide.
MULTISPECIES TASEP 11
To see this we depict them as follows.
❄
∑
b, b′
❘
i′
1
a1 a1✶
i1 a1 a1...
❘
i′
m
am am✶
im am am
■
c′
1
c1
b′
1
j1
✣
b1
j1
✛
✛
···
■
c′
n
cn
b′
n
jn
✣
bn
jn
✛
✛
=
∑
k, k′
✲
✲k1 a1
✲k′
1
a1
i′
1
i1
...
✲km am
✲k′
m
am
i′
m
im
✻
c1
j1
j1
✻
c′
1
j1
j1
✛
✛
··· ✻
cn
jn
jn
✻
c′
n
jn
jn
✛
✛
(4.5)
Here T (z)a, b
i, j acts on F ⊗mn (blue arrows) and M(z)a,b
i,j acts on the extra single Fock space F (green
arrow). In the left ﬁgure, the front and the back layers corresp ond to T ( x
y )a, b
i, j and T ( x′
y′ )a, b′
i′, j in
(4.3), respectively. Similarly in the right ﬁgure, the front and the ba ck layers represent T ( x′
y′ )a, c′
k′, j
and T ( x
y )a, c
k, j in (4.4), respectively. From the top right corner of the left ﬁgure, using theorem 3.4
one can move the green line all the way down to the bottom left. It me ans that the left ﬁgure and
the right one are equal as operators on F ⊗mn⊗ F . Now we rephrase (4.3)=(4.4) as
∑
b, b′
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
y )a, b
i, j T ( x′
y′ )a, b′
i′, j
=
∑
k, k′
T ( x′
y′ )a, c′
k′, j T ( x
y )a, c
k, j
(
M( x
x′ )km,k ′
m
im,i ′m
··· M( x
x′ )k1,k ′
1
i1,i ′
1
) (4.6)
removing the identity parts. Evaluate (4.6) between ⟨χ ( y
y′ )|∈ F ∗ and|χ ( x
x′ )⟩∈ F , where these
vectors are on the green arrows on which only the block of M(z)’s act. Further taking the sum
over i, i′, c, c′ on the both sides by means of (3.11) we ﬁnd
⟨χ ( y
y′ )|χ ( x
x′ )⟩
∑
i, i′, b, b′
T ( x
y )a, b
i, j T ( x′
y′ )a, b′
i′, j =⟨χ ( y
y′ )|χ ( x
x′ )⟩
∑
k, k′, c, c′
T ( x′
y′ )a, c′
k′, j T ( x
y )a, c
k, j .
Since⟨χ ( y
y′ )|χ ( x
x′ )⟩ = ∑
m≥0
(q2)m
(q)2
m
( xy
x′y′ )m⁄= 0, we get S( x
y )a
j S( x′
y′ )a
j = S( x′
y′ )a
j S( x
y )a
j by (4.1). □
Example 4.6. The commutativity (4.2) is easily seen for those S(z)a
j in examples 4.1 and 4.2.
Let us check it for S00
00 (z) = ∑ 2
i=0 ziWi in example 4.3. The relation [ Wi, W j] = 0 to be shown
is nontrivial only for ( i, j ) = (1 , 2). We have W2 = 1 ⊗ a+⊗ a+⊗ 1 + qa+⊗ k⊗ k⊗ a+ and
W1 = a+⊗ 1⊗ 1⊗ 1 + U⊗ 1 + qV⊗ a+, where U = k⊗ a+⊗ 1 + a−⊗ a+⊗ a+ + qk⊗ 1⊗ a+
and V = 1⊗ k⊗ k. As [ a+⊗ 1⊗ 1⊗ 1, W 2] = 0, we are to show
0 = [ U⊗ 1 + qV⊗ a+, 1⊗ a+⊗ a+⊗ 1 + qa+⊗ k⊗ k⊗ a+]
= [U, 1⊗ a+⊗ a+]⊗ 1 + qY⊗ a+ + q2[V, a+⊗ k⊗ k]⊗ (a+)2,
where Y = [U, a+⊗k⊗k]+[ V, 1⊗a+⊗a+]. Obviously the leftmost and the rightmost commutators
in the last expression vanish. Hence we are to show Y = 0. The relation k a+ =−qa+k in
(3.1) tells [ k⊗ a+⊗ 1, a+⊗ k⊗ k] = [ k⊗ 1⊗ a+, a+⊗ k⊗ k] = 0. Thus Y = 0 reduces to
[a−⊗ a+⊗ a+, a+⊗ k⊗ k] + [V, 1⊗ a+⊗ a+] = 0. This is straightforward by (3.1).
