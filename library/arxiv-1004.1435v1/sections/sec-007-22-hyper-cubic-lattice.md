---
doc_id: arxiv-1004.1435v1
doc_title: "Lattice Green functions in all dimensions-version 9/4"
section_id: sec-007-22-hyper-cubic-lattice
section_title: "Hyper cubic lattice"
section_number: 2.2
pages: 13-15
source_pdf: arxiv-1004.1435v1.pdf
source_sha256: 64563939c4b47f4a
toc_source: outline
doc_brief: "Lattice Green functions in all dimensions-version 9/4 — We give a systematic treatment of lattice Green functions (LGF) on the d-dimensional diamond, simple cubic, body-centred cubic and face-centred"
---
For the 4-dimensional hyper-sc lattice, the LGF is
P (⃗0; z) = 1
π4
∫ π
0
· · ·
∫ π
0
dk1 dk2 dk3 dk4
1 − z
4 (c1 + c2 + c3 + c4) , (34)
where ci = cos ki.
Following the treatment in [24], we use the identity 1
λ =
∫ ∞
0 exp(− λt)dt, to write
the LGF as
P (⃗0; z) = 1
(π)4
∫ ∞
0
∫ π
0
· · ·
∫ π
0
e−t
4∏
j=1
e(ztcj / 4)dtd⃗k
=
∫ ∞
0
e−tI 4
0
( zt
4
)
=
∞∑
n=0
anz2n,
since I0(z) = 1
π
∫ π
0 ez cos θ dθ.
Clearly the use of this identity reduces the d-dimensional hypercubic LGF to a
one-dimensional integral, involving the dth power of the Bessel function I0(zt/d).
In this way, Glasser and Guttmann obtained a series expansion which was used to
identify the underlying 4th order ODE of degree 2. It turns out to b e equation number
16 on the list of Almkvist et al. With θ = z d
dz , the LGF satisﬁes DP (⃗0; 8z) = 0 , where
D = θ4 − 4z(2θ + 1)2(5θ2 + 5θ + 2) +
+ 2 8z2(θ + 1)2(2θ + 1)(2θ + 3).
13
The solution is given in [4] as
an =
( 2n
n
) ∑
j+k+l+m=n
( n!
j!k!l!m!
) 2
=
( 2n
n
) n∑
k=0
( n
k
) 2( 2k
k
)( 2n − 2k
n − k
)
.
The ﬁrst equality follows from a result [25] of Glasser and Montaldi, wh o related the
hypercubic LGF to the generating function of the squares of multin omial coeﬃcients,
which had been previously given by Guttmann and Prellberg [29].
The second equality is in Almkvist [3], who gives a further 15 distinct exp ressions
for an, all involving single or double sums of products of binomial coeﬃcients.
Almkvist (private communication) also pointed out that the Yukawa c oupling in
this case is
K(q) = 1 + 4 q + 164q2 + 5800q3 + 196772q4 + · · ·,
and hence the instanton numbers are:
{3Nk} = {12, 60, 644, 9216, 157536, 3083604 · · · }
From the work of Glasser and Montaldi and Guttmann and Prellberg, we can write for
the d-dimensional hyper-cubic LGF
[(2dz)2n]Pd(⃗0; z) =
( 2n
n
) ∑
k1+k2+...k d=n
( n!
k1!k2! . . . kd!
) 2
(35)
The 5 dimensional LGF satisﬁes a 5th order ODE of degree 3, being eq uation number
188 on the list [4], and which can be “pulled back” to a degree 12 ODE of 4 th order,
that is also C-Y.
For d < 5 the multinomial expression can be simpliﬁed to products over binomia l
coeﬃcients. Speciﬁcally, writing
P (⃗0; z) =
∑
n≥0
an( z
2d )n, (36)
we have for d = 2, 3, 4 respectively
a(2)
l =
( 2l
l
) l∑
j=0
( l
j
) 2
=
( 2l
l
) 2
=
( 2l
l
)
2F1( 1
2 , − l, − l; 1; 1)
a(3)
l =
( 2l
l
) l∑
j=0
( l
j
) 2( 2j
j
)
=
( 2l
l
)
3F2( 1
2 , − l, − l; 1, 1; 4)
a(4)
l =
( 2l
l
) l∑
j=0
( l
j
) 2( 2j
j
)( 2l − 2j
l − j
)
=
( 2l
l
) 2
4F3( 1
2 , − l, − l, − l; 1, 1, 1
2 − l; 1).
14
No such simpliﬁcation is known for d ≥ 5.
However in [29] I give the recurrence
S(d)
n =
n∑
m=0
( n
m
) 2
S(d−1)
m ,
where
S(d)
n =
∑
k1+k2+...k d=n
( n!
k1!k2! . . . kd!
) 2
So for d = 5 we can write the multinomial as a double sum:
S(5)
n =
n∑
k1=0
n−k1∑
k2=0
( n!
k1!k2!(n − k1 − k2)!
) 2( 2k1
k1
)( 2k2
k2
)
.
Hence
a(5)
n =
( 2n
n
) ∑
k1+...k 5=n
( n!
k1!k2! . . . k5!
) 2
(37)
=
( 2n
n
) n∑
k1=0
n−k1∑
k2=0
( n!
k1!k2!(n − k1 − k2)!
) 2( 2k1
k1
)( 2k2
k2
)
.
Joyce [35] has also studied the LGF of the hypercubic lattice, and ob tained a rapidly
convergent asymptotic expansion for the coeﬃcients of the d-dimensional lattice LGF,
as well as elucidating the behaviour of the LGF in the vicinity of the dom inant branch-
point singularities.
Finally we note the identity for the following integral of the dth power of the mod-
iﬁed Bessel function I0.
∫ ∞
0
e−tI d
0 (2zt) dt =
∞∑
n=0
( 2n
n
) ∑
k1+k2+...k d=n
( n!
k1!k2! . . . kd!
) 2
z2n (38)
This is just the generating function for returns on the d-dimensional hyper-sc lattice.
The corresponding integral with I0 replaced by J0 produces the same result with an
extra factor ( − 1)n in the sum on the r.h.s.
