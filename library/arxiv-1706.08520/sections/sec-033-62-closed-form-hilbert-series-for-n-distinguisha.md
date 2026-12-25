---
doc_id: arxiv-1706.08520v1
doc_title: "Typeset in JHEP format IPMU17-0083"
section_id: sec-033-62-closed-form-hilbert-series-for-n-distinguisha
section_title: "Closed form Hilbert series for n distinguishable scalars in d=2,3"
section_number: 6.2
pages: 61-64
source_pdf: 1706.08520v1.pdf
source_sha256: e54cd4b54826eea8
toc_source: outline
---
In order to examine the interplay of EOM, IBP, and Gram conditions, it is illuminating
to omit the permutation symmetry and consider the case of distinguishable particles,i.e.
study the ringsM (S)O(d)
n,K . In this case, it is straightforward to evaluate the matrix integral
and obtain a closed form expression for the Hilbert series for arbitraryn. We will look at
d = 2 and 3 dimensions—the techniques extend in an obvious way, although massaging the
equations gets more diﬃcult.
The integrand of the matrix integral eq. (4.37) (in the momentum weighting scheme
eq. (4.38)) contains the plethystic exponential PE[∑
iφi(1−t2)P (t;x)]; to get the Hilbert
series for distinguishable scalars we take the term linear in eachφi, namely35
H
(
MSO(d)
n,K ;t
)
=
∫
dµSO(d)
1
P (t;x)
[
(1−t2)P (t;x)
]n
. (6.7)
In two dimensions the above takes the form
HSO(2)
n,K = (1−t2)n
∮ dx
2πix
[ 1
(1−tx)(1−t/x)
]n−1
, (6.8)
namely it has a pole of ordern− 1 at x =t. Deﬁne
fk,l(x,t )≡ xk
(1−tx)l, (6.9)
and letf (m)
k,l denote themth derivative with respect tox. Then, by the residue theorem,
the above integral is equal to
∮ dx
2πifn−2,n−1
1
(x−t)n−1 = 1
(n− 2)! f (n−2)
n−2,n−1
⏐⏐⏐
x=t
. (6.10)
To evaluatef (m)
k,l , note that the ﬁrst derivative is given by
∂
∂xfk,l =kfk−1,l+1 + (l−k)tfk,l+1. (6.11)
34A similar calculation ind = 2 and 3 dimensions reveals that atn = 5 both theSO(·) and O(·) cases
are Gorenstein; atn = 6, O(2) and SO(3) are Gorenstein, whileSO(2) and O(3) are not.
35Strictly speaking, we need to include the∆H⊃t2∑
iφi+td−2∆0
∑
i<jφiφj terms, eqs. (D.2) and (D.3),
which adds a +t2 to the n = 1 and n = 2 cases. We will not be careful to consistently denote these
exceptional cases in this subsection.
– 59 –
Making use of this recursively, one readily ﬁnds
1
m!f (m)
k,l =
m∑
i=0
( k
m−i
)(l−k +m− 1
i
)
tifk−m+i,l+m, (6.12)
with
(a
b
)
denoting a binomial coeﬃcient.
With this, the Hilbert series in eq. (6.8) is
HSO(2)
n,K = 1
(1−t2)n−3
n−2∑
i=0
(n− 2
i
)2
t2i. (6.13)
The denominator reﬂects the dimensionality of the ring and indicates the anticipated result
that some choice ofn(d− 1)−d(d + 1)/2 = n− 3 (see eq. (5.14)) linear combinations of
thesij serve as primary invariants. The reﬂection property of the binomial coeﬃcient tells
us that the numerator is palindromic; in fact, we see Pascal’s triangle:
n = 3 : 1 + t2
n = 4 : 1 + 4 t2 +t4
n = 5 : 1 + 9 t2 + 9t4 +t6
n = 6 : 1 + 16 t2 + 36t4 + 16t6 +t8
n = 7 : 1 + 25 t2 + 100t4 + 100t6 + 25t8 +t10
(6.14)
The total number of secondary invariants is given by∑n−2
i=0
(n−2
i
)2
=
(2(n−2)
n−2
)
.
We can include parity and work out theO(2) case. While this follows from the ma-
chinery worked out in App. C, it is easiest to recognizeP = 1/det□(1−tg) and use the fact
that on the parity odd componentg is conjugate to
( 1
−1
)
so P (g−) = 1/(1−t2); hence,
HO(2)
n,K = 1
2
[
HSO(2)
n,K + (1−t2)
]
.
Using the binomial expansion(1−t2)n−2 =∑
i=0
(n−2
i
)
(−t2)i we have
HO(2)
n,K = 1
(1−t2)n−3
n−2∑
i=0
1
2
(n− 2
i
)[(n− 2
i
)
+ (−1)i
]
t2i. (6.15)
The ﬁrst few numerators are (they are palindromic for evenn)
n = 3 : 1
n = 4 : 1 + t2 +t4
n = 5 : 1 + 3 t2 + 6t4
n = 6 : 1 + 6 t2 + 21t4 + 6t6 +t8
n = 7 : 1 + 10 t2 + 55t4 + 45t6 + 15t8
(6.16)
The total number of secondary invariants is1
2
(2(n−2)
n−2
)
, i.e. half of the secondary invariants
in theSO(2) ring are parity invariant, while the other half are parity odd (implying they
are proportional to theϵ-tensor).
– 60 –
In two dimensions, the Gram constraints are the vanishing of the3× 3 minors ofsij.
They reduce the dimensionality of the ring fromn(n− 3)/2 ton− 3, i.e. (n− 2)(n− 3)/2
primary invariants are removed due to the Gram conditions. However, since the Gram
constraints areO(s3
ij), these primary invariants are not completely removed from the ring—
they should still be present in some ways as secondary invariants. Indeed, thet2 term in
the sum in eq. (6.15) is equal to
(n−2
2
)
; moreover, thet4 term is equal to
((n−2
2 )+1
2
)
, as we
can use each of these terms twice without hitting a Gram constraint. The Gram constraints
kick in atO(t6) in the numerator, making it more diﬃcult to unravel what is going on.
The same basic technique—making use of eq. (6.12)—gives a straightforward way to
evaluate eq. (6.7) in higher dimensions. Let us work out thed = 3 case. Using theSO(3)
measure in eq. (B.17), the Hilbert series is given by
HSO(3)
n,K = (1−t2)n
∮ dx
2πix (1−x)
[ 1
(1−tx)(1−t)(1−t/x)
]n−1
= (1−t2)n
(1−t)n−1
∮ dx
2πi
[
fn−2,n−1
1
(x−t)n−1−fn−1,n−1
1
(x−t)n−1
]
. (6.17)
Making use of the residue theorem and eq. (6.12), one readily ﬁnds
HSO(3)
n,K = 1
(1−t2)2n−6
(1 +t)n−3
(1−t)2
n−2∑
i=0
[(n− 2
i
)2
−t
(n− 1
i + 1
)(n− 3
i
)]
t2i. (6.18)
We stripped oﬀ the factor(1−t2)−(2n−6), which corresponds to the dimension of the ring,
eq. (5.14). The polynomial in the sum vanishes att = 1, as does its ﬁrst derivative; this
indicates that we can factor a(1−t)2 term out of this sum. After some manipulation we
obtain,
HSO(3)
n,K =
NSO(3)
n,K (t)
(1−t2)2n−6, (6.19)
where the polynomial in the numerator is
NSO(3)
n,K (t)≡ (1 +t)n−3
n−3∑
i=0
[(n− 3
i
)2
−t
(n− 3
i + 1
)(n− 3
i
)]
t2i. (6.20)
The ﬁrst few terms for the numerator are
n = 3 : 1
n = 4 : 1 + t3
n = 5 : 1 + t2 + 4t3 +t4 +t6
n = 6 : 1 + 3 t2 + 10t3 + 6t4 + 6t5 + 10t6 + 3t7 +t9
n = 7 : 1 + 6 t2 + 20t3 + 21t4 + 36t5 + 56t6 + 36t7 + 21t8 + 20t9 + 6t10 +t12
(6.21)
We see that the numerators are palindromic, indicating these rings are Gorenstein. The
total number of secondary invariants is proportional to the Catalan numberCn−3,36
NSO(3)
n,K (t→ 1) = 2n−3
[(2(n− 3)
n− 3
)
−
(2(n− 3)
n− 2
)]
= 2n−3Cn−3. (6.22)
36Cm = 1
m+1
(2m
m
)
=
(2m
m
)
−
( 2m
m+1
)
. The appearance of the Catalan numbers appears common in any
dimensionality: ind = 2 we found above
(2(n−2)
n−2
)
= (n− 1)Cn−2, while ind = 4 one ﬁndsCn−3Cn−4.
– 61 –
Hilbert series forn = 4 gauge ﬁelds ind = 4, 5
G G Numerator G # tensor
SO(4) 4(3 + t2) 16
O(4) 2(3 + t2) 8
SO(5) 6 + 9 t + 4t2 19
O(5) 6 + 4 t2 10
SO(4)×S4 3 + 5t2 +t4− 2t6 7
O(4)×S4 2 + 3t2 +t4−t6 5
SO(5)×S4 2 + 3t2 + 2t4 7
O(5)×S4 2 + 3t2 + 2t4 7
T able 2. Hilbert series forn = 4 gauge ﬁelds ind = 4, 5 dimensions. The top half of the table is
for distinguishable gauge ﬁelds; the bottom identical (accounts forS4 permutations). The second
column lists the numerators of the Hilbert series; the denominators are given by(1−t2)2 and
(1−t4)(1−t6) for the distinguishable and identical cases, respectively. The last column lists the
number of tensor structures in the 4-point amplitude for gauge ﬁelds, see eq. (6.24).
In the case ofO(3), the parity odd piece of the Hilbert series is obtained simply by
sending t→−t in SO(3) Hilbert series (see sec. 4.3). That is,
HO(3)
n,K (t) = 1
2
(
HSO(3)
n,K (t) +HSO(3)
n,K (−t)
)
. (6.23)
We note that the numerators are palindromic forn-odd.
