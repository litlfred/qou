---
doc_id: arxiv-1004.1435v1
doc_title: "Lattice Green functions in all dimensions-version 9/4"
section_id: sec-008-23-hyper-diamond-lattice
section_title: "Hyper diamond lattice"
section_number: 2.3
pages: 15-17
source_pdf: arxiv-1004.1435v1.pdf
source_sha256: 64563939c4b47f4a
toc_source: outline
doc_brief: "Lattice Green functions in all dimensions-version 9/4 — We give a systematic treatment of lattice Green functions (LGF) on the d-dimensional diamond, simple cubic, body-centred cubic and face-centred"
---
There is some confusion in the literature as to the 4d generalisation o f the diamond
structure6.
There are two types of site, and the relevant unit vectors are:
(± 1, 0, 0, 0), (0, 1, 0, 0), (0, 0, 1, 0), (0, 0, 0, 1)
6I too was confused, and my confusion was resolved by David Bro adhurst. A correct discussion can be
found at www.hermetic.ch/compsci/lattgeom.htm
15
and
(± 1, 0, 0, 0), (0, − 1, 0, 0), (0, 0, − 1, 0), (0, 0, 0, − 1)
Calculating the structure function by taking the Fourier transfor m of the individual
step probabilities gives
λ2 = 2 cos(k2− k3)+2 cos(k2− k4)+2 cos(k3− k4)+4 cos k1(cos k1+cos k2+cos k3+cos k4)+3.
To evaluate the LGF, I did one of the integrals exactly, and generat ed the series
expansion by doing the remaining 3-dimensional integral within Maple. This is far
from the most eﬃcient method, but was adequate for our purpose , as the series for
the number of 2 n step returns was immediately recognizable as the coeﬃcients of the
square of the 5-dimensional multinomial coeﬃcients.
∑
anz2n =
∑
i+j+k+l+m=n
( n!
i!j!k!l!m!
) 2
(z/5)2n.
As the corresponding result for the 3-dimensional diamond lattice, and its two-
dimensional counterpart, the hexagonal lattice, are given by the squares of the four-
dimensional and three-dimensional multinomial coeﬃcients respect ively, this is hardly
surprising.
I gave the ODE for this in a 1993 paper with Thomas Prellberg [29], and it is simply
related to the gen. fn. for 5d staircase polygons! It is DP (⃗0, 5z) = 0 where
D = θ4− z(35θ4+70θ3+63θ2+28θ+5)+z2(θ+1)2(259θ2+518θ+285)− 225z3(θ+1)2(θ+2)2,
and is number 34 on the list [4] of 4th order, third degree Calabi-Yau equations.
So using the results of the previous subsection, we immediately have
an =
∑
k1+k2+...k 5=n
( n!
k1!k2! . . . k5!
) 2
=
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
(39)
Higher dimensional generalisations are obvious. The d-dimensional hyper diamond
LGF has coeﬃcients given by the sum of the squares of the ( d + 1)-dimensional multi-
nomial coeﬃcients,
a(d)
n =
∑
k1+k2+...k d+1=n
( n!
k1!k2! . . . kd+1!
) 2
. (40)
The 5th order diﬀerential equation for the d = 5 case is given in [29]. It is also given
as ODE number 130 in the list [4], where it is shown that it can be “pulled b ack” to a
4th order CY ODE of degree 12.
Broadhurst [14] has also calculated the Yukawa coupling for the LGF ODEs of the
diamond lattices in dimensions 3 < d < 10 and extracted the instanton numbers nk(d)
of the Lambert series. By numerical experimentation he found tha t nk(d)/k2 is an
integer for d > 3, k > 0, and gave explicit polynomial representations in d for nk(d) for
k < 7, and veriﬁed the conjecture that these are polynomials of degree k up to d = 9.
16
The d-dimensional diamond lattice Green function can also be expressed c ompactly
in terms of Bessel function integrals, as shown by Glasser and Mont aldi [25]. In fact
∫ ∞
0
tI (d+1)
0 (zt)K0(t)dt = Pd(⃗0; (d + 1)z) =
∞∑
n=0
∑
k1+k2+...k d+1=n
( n!
k1!k2! . . . kd+1!
) 2
z2n
(41)
