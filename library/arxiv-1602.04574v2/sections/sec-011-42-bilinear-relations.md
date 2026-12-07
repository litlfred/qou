---
doc_id: arxiv-1602.04574v2
doc_title: "MULTISPECIES TOTALLY ASYMMETRIC ZERO RANGE PROCESS: II. HA T RELATION AND TETRAHEDRON EQUATION"
section_id: sec-011-42-bilinear-relations
section_title: "Bilinear relations"
section_number: 4.2
pages: 9-11
source_pdf: arxiv-1602.04574v2.pdf
source_sha256: 8d11e367a3ac9634
toc_source: outline
---
Proposition 4.2. For any x, x′, y, y′ and arrays a, a′, i, i′ ∈ (Z≥0)m and b, b′, j, j′ ∈ (Z≥0)n, the
following equality holds as an operator on F ⊗ F ⊗mn:
∑
a′′,a′′′,b′′,b′′′
(
ˆSama′
m
a′′ma′′′m
( x
x′ )· · ·ˆSa1a′
1
a′′
1 a′′′
1
( x
x′ )
)(
ˆSbnb′
n
b′′nb′′′n
( y
y′ )· · ·ˆSb1b′
1
b′′
1 b′′′
1
( y
y′ )
)
T ( x
y )a′′b′′
i j T ( x′
y′ )a′′′b′′′
i′ j′
=
∑
i′′,i′′′,j′′,j′′′
T ( x′
y′ )a′b′
i′′′j′′′T ( x
y )a b
i′′j′′
(
ˆSj′′
n j′′′
n
jnj′n
( y
y′ )· · ·ˆSj′′
1 j′′′
1
j1j′
1
( y
y′ )
)(
ˆSi′′
mi′′′
m
imi′m
( x
x′ )· · ·ˆSi′′
1 i′′′
1
i1i′
1
( x
x′ )
)
, (4.5)
where the sums are taken over the arrays a′′, a′′′, i′′, i′′′ ∈ (Z≥0)m, b′′, b′′′, j′′, j′′′ ∈ (Z≥0)n. Each
array is speciﬁed by the components as a′′ = (a′′
1 , . . ., a′′
m) ∈ (Z≥0)m, etc.
Proof. The relation (4.5) is depicted as follows:
❄
∑
a′′,a′′′,
b′′,b′′′
❘
i′
1
a′′′
1
a1✶
i1 a′′
1 a′
1...
❘
i′
m
a′′′
m
am✶
im a′′
m a′
m
■
b′
1
b1
b′′′
1
j′
1
✣
b′′
1
j1
✛
✛
· · ·
■
b′
n
bn
b′′′
n
j′
n
✣
b′′
n
jn
✛
✛
=
∑
i′′,i′′′,
j′′,j′′′
✲
✲i′′
1 a1
✲
i′′′
1
a′
1
i′
1
i1
...
✲i′′
m am
✲i′′′
m
a′
m
i′
m
im
✻
b1
j′′
1
j′
1
✻
b′
1
j′′′
1
j1
✛
✛
· · · ✻
bn
j′′
n
j′
n
✻
b′
n
j′′′
n
jn
✛
✛
(4.6)
The T (z)a,b
i,j ’s act on the F ⊗mn on the blue arrows and the ˆSab
ij (z)’s do on the single F on the green
arrow. On the left hand side, starting from the top right corner, o ne can apply the tetrahedron
equation (3.12) successively to push the green arrow down throug h all the blue arrows. It converts
the left hand side into the right hand side. To check the ﬁtness of th e spectral parameters with
(3.11), assign the four groups of black arrows labeled by the exter nal edges a, a′, b and b′ with
x, x′, y and y′, respectively. □
Note that ˆSab
ij (z) = 0 unless a + b = i + j due to (3.3). Therefore the sums in (4.5) are subject
to a′′ + a′′′ = a + a′, b′′ + b′′′ = b + b′ on the left hand side and i′′ + i′′′ = i + i′, j′′ + j′′′ = j + j′ on
the right hand side, hence are ﬁnite. Now we are ready to prove the main result in this section.
Theorem 4.3 (Bilinear relation of layer to layer transfer matrix) . For any s ∈ (Z≥0)n and
r ∈ (Z≥0)m, the following relation holds as an operator on F ⊗mn:
∑
b,b′,i,i′
b+b′=s, i+i′=r
x|b|+|i|y|b′|+|i′| T(x)b
i T(y)b′
i′ = (x ↔ y),
where the sum extends over b, b′ ∈ (Z≥0)n and i, i′ ∈ (Z≥0)m under the speciﬁed conditions.
10 ATSUO KUNIBA, SHOUYA MARUYAMA, AND MASATO OKADO
Proof. In (4.5) let us set b + b′ = s, i + i′ = r and evaluate
∑
a,a′,j,j′,b,b′,i,i′
b+b′=s, i+i′=r
χ′
aχ′
a′χjχj′χ′
b( x
y )χ′
b′ ( x′
y′ )χi( x
y )χi′ ( x′
y′ )⟨χ( x
x′ )|(· · · )|χ( y′
y )⟩
in each side. The matrix element ⟨χ( x
x′ )|(· · · )|χ( y′
y )⟩ is calculated along the Fock space on the
green arrow in (4.6). For the left hand side, (3.16) can be applied to s how
∑
a,a′,b,b′
b+b′=s
χ′
aχ′
a′χ′
b( x
y )χ′
b′ ( x′
y′ )⟨χ( x
x′ )|ˆSama′
m
a′′
ma′′′
m
( x
x′ ) · · · ˆSa1a′
1
a′′
1 a′′′
1
( x
x′ )ˆSbnb′
n
b′′nb′′′n
( y
y′ ) · · · ˆSb1b′
1
b′′
1 b′′′
1
( y
y′ )
= χ′
a′′ χ′
a′′′χ′
b′′ ( x
y )χ′
b′′′( x′
y′ )⟨χ( x
x′ )|.
Similarly in the right hand side, (3.15) provides the simpliﬁcation
∑
j,j′,i,i′
i+i′=r
χjχj′ χi( x
y )χi′ ( x′
y′ )ˆSj′′
n j′′′
n
jnj′
n
( y
y′ ) · · · ˆSj′′
1 j′′′
1
j1j′
1
( y
y′ )ˆSi′′
mi′′′
m
imi′
m
( x
x′ ) · · · ˆSi′′
1 i′′′
1
i1i′
1
( x
x′ )|χ( y′
y )⟩
= χj′′ χj′′′χi′′ ( x
y )χi′′′( x′
y′ )|χ( y′
y )⟩.
From these relations, we obtain
∑
a′′,a′′′,j,j′,b′′,b′′′,i,i′
b′′+b′′′=s, i+i′=r
χ′
a′′ χ′
a′′′χjχj′ χ′
b′′( x
y )χ′
b′′′( x′
y′ )χi( x
y )χi′ ( x′
y′ )T ( x
y )a′′b′′
i j T ( x′
y′ )a′′′b′′′
i′j′
=
∑
a,a′,j′′,j′′′,b,b′,i′′,i′′′
b+b′=s, i′′+i′′′=r
χ′
aχ′
a′χj′′ χj′′′χ′
b( x
y )χ′
b′ ( x′
y′ )χi′′ ( x
y )χi′′′ ( x′
y′ )T ( x′
y′ )a′b′
i′′′j′′′ T ( x
y )a b
i′′j′′ .
Here we have divided the both sides by ⟨χ( x
x′ )|χ( y′
y )⟩ = ∑
m≥0
(q2)m
(q)2m
( xy′
x′y )m ⁄= 0. In view of the
deﬁnition (4.3) this is equivalent to
∑
b,b′,i,i′
b+b′=s, i+i′=r
( x
y )|b|+|i|( x′
y′ )|b′|+|i′|T( x
y )b
i T( x′
y′ )b′
i′ =
∑
b,b′,i,i′
b+b′=s, i+i′=r
( x′
y′ )|b′|+|i′|( x
y )|b|+|i|T( x′
y′ )b′
i′ T( x
y )b
i .
□
Let us isolate the special case s = (0 , . . .,0, s) ∈ (Z≥0)n, r = (0 , . . .,0, r) ∈ (Z≥0)m, which will
be utilized in the next section.
Corollary 4.4. For any s, r ∈ Z≥0, the following equality is valid:
∑
b,b′,i,i′
b+b′=s, i+i′=r
xb+iyb′+i′
T(x)0,...,0,b
0,...,0,i T(y)0,...,0,b′
0,...,0,i′ = (x ↔ y). (4.7)
In particular we have a commuting family of layer to layer tra nsfer matrices:
[T(x)0
0, T(y)0
0] = 0 , (4.8)
where 0 denotes (0, . . . ,0) either in (Z≥0)m or (Z≥0)n.
Example 4.5. From Example 4.1 we have
T(x)0,0
0 T(y)0,0
0 =
∑
j1,j2,j′
1,j′
2
xj1+j2 yj′
1+j′
2 χ′
j1+j2 χ′
j′
1+j′
2
χj1,j2χj′
1,j′
2 (a+)j2 kj1 (a+)j′
2 kj′
1 ⊗(a+)j1+j′
1
=
∑
r,s,t
xrysχ′
rχ′
s(a+)r+s−tkt⊗(a+)tfr,s,t(q),
MULTISPECIES TAZRP II 11
where k a+ = qa+k is used. The coeﬃcient fr,s,t(q), which is 0 unless r + s ≥ t, is given by
fr,s,t(q) =
∑
j1,j2,j′
1,j′
2
j1+j2=r, j′
1+j′
2=s, j1+j′
1=t
qj1j′
2
(q)j1 (q)j2 (q)j′
1 (q)j′
2
.
Therefore (4.8) implies fr,s,t(q) = fs,r,t(q). In fact it is easily conﬁrmed by comparing the coeﬃ-
cients of zt on the both sides of ( −z; q)r(−zq r; q)s = (−z; q)s(−zq s; q)r.
Example 4.6. From Example 4.1 we have
xT(x)0,0
1 T(y)0,0
0 + yT(x)0,0
0 T(y)0,0
1
= x
1 − q
∑
j1,j2,j′
1,j′
2
xj1+j2 yj′
1+j′
2 χ′
j1+j2+1χ′
j′
1+j′
2
χj1,j2,j′
1,j′
2 (a+)j2 kj1+1(a+)j′
2 kj′
1 ⊗ (a+)j1 k(a+)j′
1
+ y
1 − q
∑
j1,j2,j′
1,j′
2
xj1+j2 yj′
1+j′
2 χ′
j1+j2 χ′
j′
1+j′
2+1χj1,j2,j′
1,j′
2 (a+)j2 kj1 (a+)j′
2 kj′
1+1 ⊗ (a+)j1+j′
1 k
= 1
1 − q
∑
r,s,t
xrysχ′
rχ′
s
∑
j1,j2,j′
1,j′
2
j1+j2+1=r,j′
1+j′
2=s,j1+j′
1=t
qj1j′
2+sχj1,j2,j′
1,j′
2 (a+)r+s−t−1kt+1 ⊗ (a+)tk
+ 1
1 − q
∑
r,s,t
xrysχ′
rχ′
s
∑
j1,j2,j′
1,j′
2
j1+j2=r,j′
1+j′
2+1=s,j1+j′
1=t
qj1j′
2 χj1,j2,j′
1,j′
2(a+)r+s−t−1kt+1 ⊗ (a+)tk
= 1
1 − q
∑
r,s,t
xrysχ′
rχ′
s(a+)r+s−t−1kt+1 ⊗ (a+)tk (qsfr−1,s,t(q) + fr,s−1,t(q)).
Therefore (4.7) with s = 0 and r = 1 implies qsfr−1,s,t(q) + fr,s−1,t(q) = ( r ↔ s). From
fr,s,t(q) = fs,r,t(q), it is equivalent to (1 − qs)fr−1,s,t = ( r ↔ s). In fact it is derived from
(−z; q)r−1(−zq r−1; q)s = (−z; q)s−1(−zq s−1; q)r.
