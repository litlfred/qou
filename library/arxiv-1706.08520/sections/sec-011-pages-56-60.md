---
doc_id: arxiv-1706.08520
doc_title: "Operator bases, S-matrices, and their partition functions"
section_id: sec-011-pages-56-60
section_title: "pages 56-60"
pages: 56-60
source_file: JHEP102017199.pdf.txt
source_sha256: ac22c2d0e3ec11f1
toc_source: none (split by page, agent manual ingest)
text_source: supplied-text
doc_brief: "Operator bases, S-matrices, and their partition functions — 19 sections: pages 1-5; pages 6-10; pages 11-15"
---
x=t
. (6.10)
To evaluate f
(m)
k,l , note that the first derivative is given by
∂
∂xfk,l = k fk−1,l+1 + (l − k)t fk,l+1. (6.11)
Making use of this recursively, one readily finds
1
m!
f
(m)
k,l =
Xm
i=0

k
m − i
l − k + m − 1
i

t
i
fk−m+i,l+m, (6.12)
with 
a
b

denoting a binomial coefficient.
With this, the Hilbert series in eq. (6.8) is
H
SO(2)
n,K =
1
(1 − t
2)n−3
nX−2
i=0

n − 2
i
2
t
2i
. (6.13)
The denominator reflects the dimensionality of the ring and indicates the anticipated result
that some choice of n(d − 1) − d(d + 1)/2 = n − 3 (see eq. (5.14)) linear combinations of
the sij serve as primary invariants. The reflection property of the binomial coefficient tells
us that the numerator is palindromic; in fact, we see Pascal’s triangle:
n = 3 : 1 + t
2
n = 4 : 1 + 4t
2 + t4
n = 5 : 1 + 9t
2 + 9t4 + t6
n = 6 : 1 + 16t
2 + 36t4 + 16t6 + t8
n = 7 : 1 + 25t
2 + 100t4 + 100t6 + 25t8 + t10
(6.14)
The total number of secondary invariants is given by Pn−2
i=0 
n−2
i
2
=

2(n−2)
n−2

.
We can include parity and work out the O(2) case. While this follows from the machinery worked out in appendix C, it is easiest to recognize P = 1/det(1−tg) and use the fact
that on the parity odd component g is conjugate to 
1
−1

so P(g−) = 1/(1 − t
2
); hence,
H
O(2)
n,K =
1
2
h
H
SO(2)
n,K + (1 − t
2
)
i
.
– 59 –

JHEP10(2017)199
Using the binomial expansion (1 − t
2
)
n−2 =
P
i=0 
n−2
i

(−t
2
)
i we have
H
O(2)
n,K =
1
(1 − t
2)n−3
nX−2
i=0
1
2

n − 2
i
 n − 2
i

+ (−1)i

t
2i
. (6.15)
The first few numerators are (they are palindromic for even n)
n = 3 : 1
n = 4 : 1 + t
2 + t4
n = 5 : 1 + 3t
2 + 6t4
n = 6 : 1 + 6t
2 + 21t4 + 6t6 + t8
n = 7 : 1 + 10t
2 + 55t4 + 45t6 + 15t8
(6.16)
The total number of secondary invariants is 1
2

2(n−2)
n−2

, i.e. half of the secondary invariants
in the SO(2) ring are parity invariant, while the other half are parity odd (implying they
are proportional to the -tensor).
In two dimensions, the Gram constraints are the vanishing of the 3 × 3 minors of sij .
They reduce the dimensionality of the ring from n(n − 3)/2 to n − 3, i.e. (n − 2)(n − 3)/2
primary invariants are removed due to the Gram conditions. However, since the Gram
constraints are O(s
3
ij ), these primary invariants are not completely removed from the ring
— they should still be present in some ways as secondary invariants. Indeed, the t
2
term
in the sum in eq. (6.15) is equal to 
n−2
2

; moreover, the t
4
term is equal to 
(
n−2
2
)+1
2

,
as we can use each of these terms twice without hitting a Gram constraint. The Gram
constraints kick in at O(t
6
) in the numerator, making it more difficult to unravel what is
going on.
The same basic technique — making use of eq. (6.12) — gives a straightforward way
to evaluate eq. (6.7) in higher dimensions. Let us work out the d = 3 case. Using the
SO(3) measure in eq. (B.17), the Hilbert series is given by
H
SO(3)
n,K = (1 − t
2
)
n
I
dx
2πix
(1 − x)

1
(1 − tx)(1 − t)(1 − t/x)
n−1
=
(1 − t
2
)
n
(1 − t)
n−1
I
dx
2πi 
fn−2,n−1
1
(x − t)
n−1
− fn−1,n−1
1
(x − t)
n−1

. (6.17)
Making use of the residue theorem and eq. (6.12), one readily finds
H
SO(3)
n,K =
1
(1 − t
2)2n−6
(1 + t)
n−3
(1 − t)
2
nX−2
i=0 "
n − 2
i
2
− t

n − 1
i + 1n − 3i
#
t
2i
. (6.18)
We stripped off the factor (1 − t
2
)
−(2n−6), which corresponds to the dimension of the ring,
eq. (5.14). The polynomial in the sum vanishes at t = 1, as does its first derivative; this indicates that we can factor a (1−t)
2
term out of this sum. After some manipulation we obtain,
H
SO(3)
n,K =
N
SO(3)
n,K
(t)
(1 − t
2)2n−6
, (6.19)
– 60 –

JHEP10(2017)199
where the polynomial in the numerator is
N
SO(3)
n,K
(t) ≡ (1 + t)
n−3
nX−3
i=0 "
n − 3
i
2
− t

n − 3
i + 1n − 3i
#
t
2i
. (6.20)
The first few terms for the numerator are
n = 3 : 1
n = 4 : 1 + t
3
n = 5 : 1 + t
2 + 4t3 + t4 + t6
n = 6 : 1 + 3t
2 + 10t3 + 6t4 + 6t5 + 10t6 + 3t7 + t9
n = 7 : 1 + 6t
2 + 20t3 + 21t4 + 36t5 + 56t6 + 36t7 + 21t8 + 20t9 + 6t10 + t12
(6.21)
We see that the numerators are palindromic, indicating these rings are Gorenstein. The
total number of secondary invariants is proportional to the Catalan number Cn−3,
37
N
SO(3)
n,K
(t → 1) = 2n−3
2(n − 3)
n − 3

−

2(n − 3)
n − 2
 = 2n−3Cn−3. (6.22)
In the case of O(3), the parity odd piece of the Hilbert series is obtained simply by
sending t → −t in SO(3) Hilbert series (see section 4.3). That is,
H
O(3)
n,K
(t) = 1
2

H
SO(3)
n,K
(t) + H
SO(3)
n,K
(−t)

. (6.23)
We note that the numerators are palindromic for n-odd.
6.3 Hilbert series for spinning particles
Consider an n-point amplitude involving particles with spin. As discussed in section 2 —
see eq. (2.15) — the amplitude can be decomposed into a finite number of tensor structures
(which depend on the polarization tensors) multiplying scalar functions of the Mandelstam
invariants. In this helicity amplitude decomposition [54] there is a tensor structure for each
independent helicity configuration.38
In this section we explore how the Hilbert series reflects this amplitude decomposition.
Recently, [32] developed a general procedure for counting these tensor structures. We will
show how the Hilbert series also computes this number, as well as provides information
about the underlying algebra, in connection with section 5.4.4. The authors of [32] obtain
their results primarily in the language of decomposing conformal correlation functions (the
correspondence is between CFTd−1 and QFTd[10, 26–28, 32]); to aid in accessibility, in
appendix F we re-derive the results of [32] from the scattering viewpoint.
We ask what operators belong to the operator basis K for a fixed number n of fields
Φ1, . . . , Φn (possibly with spin, possibly identical, etc.) and arbitrary numbers of derivatives. Let HG
spin(t) be the Hilbert series for this set, i.e. HGspin(t) = P
k
ckt
k where ck is
37Cm =
1
m+1 
2m
m

=

2m
m

−

2m
m+1
. The appearance of the Catalan numbers appears common in any
dimensionality: in d = 2 we found above 
2(n−2)
n−2

= (n − 1)Cn−2, while in d = 4 one finds Cn−3Cn−4.
38For our purposes, the word “helicity” refers to the spin states under the relevant little group, SO(d−1)
for massive particles or SO(d − 2) for massless particles.
– 61 –

JHEP10(2017)199
Hilbert series for n = 4 gauge fields in d = 4, 5
G G Numerator G # tensor
SO(4) 4(3 + t
2
) 16
O(4) 2(3 + t
2
) 8
SO(5) 6 + 9t + 4t
2 19
O(5) 6 + 4t
2 10
SO(4) × S4 3 + 5t
2 + t4 − 2t6 7
O(4) × S4 2 + 3t
2 + t4 − t6 5
SO(5) × S4 2 + 3t
2 + 2t4 7
O(5) × S4 2 + 3t
2 + 2t4 7
Table 2. Hilbert series for n = 4 gauge fields in d = 4, 5 dimensions. The top half of the table is
for distinguishable gauge fields; the bottom identical (accounts for S4 permutations). The second
column lists the numerators of the Hilbert series; the denominators are given by (1 − t
2
)
2 and
(1 − t
4
)(1 − t
6
) for the distinguishable and identical cases, respectively. The last column lists the
number of tensor structures in the 4-point amplitude for gauge fields, see eq. (6.24).
the number of independent operators schematically of the form Φ1 · · · Φn∂
k
. As usual,
G = (S)O(d) × Σ, Σ ⊆ Sn, is the symmetry group we impose invariance under. Further,
let HG
scalar(t) denote the Hilbert series corresponding to n scalar fields.
The number of tensor structures is read off by taking the ratio of spin to scalar Hilbert
series and sending t → 1:
# tensor structures = lim
t→1
HG
spin(t)
HG
scalar(t)
(6.24)
This formula follows from the notion — discussed in section 5.4.4 — that the appropriate
algebra when spin is involved is finitely generated over the algebra for scalars.
Table 2 lists the Hilbert series for n = 4 gauge fields in d = 4, 5 dimensions, while table 3
does the same for n = 5 gauge fields. In these tables we arranged the denominators of the
Hilbert series to be equal to the denominators of the corresponding scalar Hilbert series.
In every case, the number of tensor structures agrees precisely with [32] (the corresponding
problem in CFTd−1 is for conserved currents).
As an example, take n = 4 identical photons in d = 4. The Hilbert series is39
H
SO(4)×S4
F4 (t) = 3 + 5t
2 + t4 − 2t6
(1 − t
4)(1 − t6)
. (6.25)
The d = 4 Hilbert series for n = 4 identical scalars is 1/(1−t
4
)(1−t
6
). Hence, the number
of SO(4) tensor structures for n = 4 identical gauge fields is equal to 7,

3 + 5t
2 + t4 − 2t6




t→1
= 7
39In terms of chiral fields FL,R — special to 4d — we have HF 4
L
= HF 4
R
= (1 + t
2 − t6
)/[(1 − t
4
)(1 − t
6
)],
HF 3
L
FR = HFLF 3
R
= t
2
/[(1 − t
4
)(1 − t
6
)], and HF 2
L
F 2
R
= 1/[(1 − t
2
)(1 − t
4
)].
– 62 –

JHEP10(2017)199
Hilbert series for n = 5 gauge fields in d = 4, 5
G G Numerator G # tensor
SO(4) 32(1 + 5t
2 − 4t4
) 32
O(4) 16(1 + 5t
2 − 4t4
) 32
SO(5) 22 + 95t + 145t
2 + 65t3 − 35t4 − 39t5 − 10t6 243
O(5) 22 + 145t
2 − 35t4 − 10t6 122
SO(4) × S5 2

2t
4 + 7t6 + 17t8 + 28t10 + 35t12 + 42t14 + 39t16 + 28t18 32
+18t
20 + 4t22 − 7t24 − 8t26 − 7t28 − 7t30 − t32 + 2t34
O(4) × S5 2t
4 + 7t6 + 17t8 + 28t10 + 35t12 + 42t14 + 39t16 + 28t18 32
+18t
20 + 4t22 − 7t24 − 8t26 − 7t28 − 7t30 − t32 + 2t34
SO(5) × S5 t + 5t
3 + 4t4 + 16t5 + 16t6 + 30t7 + 36t8 + 51t9 + 63t10 + 73t11 243
+89t
12 + 92t13 + 110t14 + 103t15 + 117t16 + 103t17 + 108t18
+91t
19 + 88t20 + 71t21 + 59t22 + 49t23 + 32t24 + 27t25 + 13t26
+12t
27 + 2t28 + 3t29 − 3t30 − 2t32 − t33
O(5) × S5 4t
4 + 16t6 + 36t8 + 63t10 + 89t12 + 110t14 + 117t16 + 108t18 122
+88t
20 + 59t22 + 32t24 + 13t26 + 2t28 − 3t30 − 2t32
Table 3. Same as table 2, but for n = 5 gauge fields. The denominators of the Hilbert series are
(1 − t
2
)
5
for distinguishable fields and (1 − t
4
)(1 − t
6
)(1 − t
8
)(1 − t
10)(1 − t12) for identical. The
corresponding HG
scalar have numerators given by SO(4) : 1 + q
4
; O(4),(S)O(5) : 1; (S)O(4) × S5 :
table 1; (S)O(5)×S5 : exercise for the reader. For the tensor structures, we point out that 32 = 25,
243 = 35, and 122 = (35 + 1)/2 (see text).
Note that the Hilbert series contains a negative sign in the numerator; in particular, it is
impossible to bring eq. (6.25) to a form like eq. (5.33) with a numerator of strictly positive
terms. This implies the underlying algebra is not Cohen-Macaulay.
As a second example, the O(4) × S5 Hilbert series for n = 5 identical gauge fields is
shown in table 3. The number of terms in the numerator is

O(4), n = 5 gauge numerator
