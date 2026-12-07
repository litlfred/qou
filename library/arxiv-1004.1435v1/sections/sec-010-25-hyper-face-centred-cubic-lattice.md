---
doc_id: arxiv-1004.1435v1
doc_title: "Lattice Green functions in all dimensions-version 9/4"
section_id: sec-010-25-hyper-face-centred-cubic-lattice
section_title: "Hyper face-centred cubic lattice"
section_number: 2.5
pages: 18-20
source_pdf: arxiv-1004.1435v1.pdf
source_sha256: 64563939c4b47f4a
toc_source: outline
doc_brief: "Lattice Green functions in all dimensions-version 9/4 — We give a systematic treatment of lattice Green functions (LGF) on the d-dimensional diamond, simple cubic, body-centred cubic and face-centred"
---
The four-dimensional hyper-fcc lattice Green function is given by
P (⃗0; z) = 1
(π)4
∫ π
0
· · ·
∫ π
0
dk1 dk2 dk3 dk4
1 − z
6 λ ,
where λ = (c1c2 + c1c3 + c1c4 + c2c3 + c2c4 + c3c4) and ci = cos ki.
In [27] I found the CY ODE satisﬁed by P (⃗0; 24z) by doing two of the four inte-
grations exactly, and then expanding the integrand in a power serie s and integrating
term-by-term within Maple. In this way I identiﬁed the ODE from a ser ies of some 41
terms, which contains barely any conﬁrmatory coeﬃcients. Subse quently Broadhurst
[14] obtained the series to 100 digits, thus providing ample conﬁrmat ion of the result.
The two integrals were performed as follows:
Set a = 1 − z
6 (c2c3 + c2c4 + c3c4); b = z
6 (c2 + c3 + c4).
Then the integrand is [ a − b cos k1]−1.
Use
1
π
∫ π
0
dθ
a − b cos θ = 1√
a2 − b2 = 1√
(a + b)(a − b)
to eliminate k1. Next write ( a + b)(a − b) = e(c − cos k2)(d − cos k2), where c, d, e are
independent of k2, and use
∫ π
0
dθ√
(c − cos θ)(d − cos θ)
= 2K(k)√
(c − 1)(d + 1)
to eliminate k2, where k2 = 2(c−d)
(c−1)(d+1) . We are left with a two-dimensional integral,
which was expanded as a power series in z and integrated term-by-term in Maple. We
got to 41 terms in a few hours, then searched for an ODE. With θ = z d
dz , the LGF
18
satisﬁes DP (⃗0; 24z) = 0 , where7
D = θ4 + z(39θ4 − 30θ3 − 19θ2 − 4θ)
+ 2 z2(16θ4 − 1070θ3 − 1057θ2 − 676θ − 192)
− 36z3(171θ3 + 566θ2 + 600θ + 316)(3θ + 2)
− 2533z4(+384θ4 + 1542θ3 + 2635θ2 + 2173θ + 702)
− 2633z5(1393θ3 + 5571θ2 + 8378θ + 4584)(1 + θ)
− 21035z6(31θ2 + 105θ + 98)(1 + θ)(θ + 2)
− 21237z7(θ + 1)(θ + 2)2(θ + 3).
This is a 4th order, degree 7 Calabi-Yau ODE with regular singular point s at 0, 1/24,
-1/3, -1/4, -1/8, -1/12, and ∞ . It was new at the time it was found, and is one of only
a few known C-Y ODEs of degree 7. It is now ODE number 366 in the list o f Almkvist
et al. [4].
We do not yet have a nice expression for the series coeﬃcients in ter ms of binomial
coeﬃcients. A result is given in [4], which we have simpliﬁed a little, giving
an =
∑
i+j+k+l+m=n
( 2i
i
)( 2j
j
)( 2k
k
)( l + m
m
)( 2(l + m)
l + m
) 2
( n
2(l + m)
)( n − 2l − 2m
n − 2i − l − m
)( 2i − l − m
i − k − l
)
In two dimensions there is a simple connection, at the coeﬃcient level, between the
coeﬃcients of the triangular lattice LGF and the honeycomb lattice L GF, given by eqn
(11). In three dimensions a similar connection exists between the co eﬃcients of the
fcc and diamond lattices, see eqn (17). Unfortunately there seem s no such connection
between 4d fcc and 4d diamond lattices.
Subsequently David Broadhurst pointed out to me that a computat ionaly far more
eﬃcient way to obtain the series is to expand the integrand directly. The coeﬃcients
of zn are given by readily evaluatable multinomial coeﬃcients, and the integ rals are
then just integrals of powers of cosines over a half-period, and we know
1
π
∫ ∞
0
cos2n x dx =
( 2n
n
)
/4n,
so the general term can be written down as a ﬁve-fold sum over pro ducts of a multi-
nomial coeﬃcient and 6 binomial coeﬃcients. He also showed [14] tha t the degree
of the ODE could be reduced to 6 by considering the auxiliary function ˜F4(z) =
F4[z/(1 − 18z)]/(1 − 18z) where F4(z) is the 4-dimensional hyper fcc LGF. The re-
sulting ODE has the C-Y properties. In [14] Broadhurst also calcula ted the ﬁrst 100
instanton numbers. The ﬁrst few of these are 3 , − 4, 64, − 253, 4292, − 25608.
Indeed, Broadhurst in a heroic calculation [14] also found the ODE fo r the 5-
dimensional hyper fcc LGF. Disappointingly, it destroys the regular ity seen to date, as
7This corrects a sign error in the coeﬃcient of z in [27]. Also, in the list of singularities given there,
− 1/18 should be replaced by − 1/3.
19
it is not a 5th order but a 6th order ODE, of degree 13, and lacks the MUM property.
By a similar transformation to that used for the 4-d fcc LGF, the de gree can be reduced
to 12. Attempts at factorizing the diﬀerential operator have bee n unsuccessful.
