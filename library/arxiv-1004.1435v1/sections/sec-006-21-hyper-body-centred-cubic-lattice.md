---
doc_id: arxiv-1004.1435v1
doc_title: "Lattice Green functions in all dimensions-version 9/4"
section_id: sec-006-21-hyper-body-centred-cubic-lattice
section_title: "Hyper body-centred cubic lattice"
section_number: 2.1
pages: 12-13
source_pdf: arxiv-1004.1435v1.pdf
source_sha256: 64563939c4b47f4a
toc_source: outline
doc_brief: "Lattice Green functions in all dimensions-version 9/4 — We give a systematic treatment of lattice Green functions (LGF) on the d-dimensional diamond, simple cubic, body-centred cubic and face-centred"
---
For the 4-dimensional hyper-bcc lattice, the LGF is
P (⃗0; z) = 1
(π)4
∫ π
0
· · ·
∫ π
0
dk1 dk2 dk3 dk4
1 − z(cos k1 cos k2 cos k3 cos k4) .
Expanding 1 /(1 − λz) as a power series in z, which is absolutely convergent for
|z|< λ, we have
P (⃗0; z) = 1
π4
∞∑
n=0
zn
( ∫ π
0
cosn kdk
) 4
=
∞∑
n=0
( 1
2 )n( 1
2 )n( 1
2 )n( 1
2 )n
(1)n(1)n(1)nn! z2n
= 4F3( 1
2 , 1
2 , 1
2 , 1
2 ; 1, 1, 1; z2) =
∞∑
n=0
( 2n
n
) 4( z
16
) 2n
This admits to no further simpliﬁcation, or special values at z = 1 , though the
hypergeometric function is rapidly evaluable, giving
P (⃗0; 1) ≈ 1.1186363871641870683496192575256409167948575515294.
The LGF satisﬁes a ﬁrst-degree, 4th order C-Y ODE which is number 3 on the list
of Almkvist et al.
With θ = z d
dz , the LGF satisﬁes DP (⃗0; 16z) = 0 , where
D = θ4 − 256z(θ + 1
2 )4.
Because of the simple structure, we can also easily treat higher dime nsions. For
arbitrary d we have
P (⃗0; z) = dFd−1( 1
2 , 1
2 , 1
2 , . . . , 1
2 ; 1, . . . ,1; z2)
12
=
∞∑
n=0
( 2n
n
) d( z
2d
) 2n
which satisﬁes a dth order Fuchsian ODE,
(θn − z2n(1 + 2θ)n) Pd(⃗0; 2dz) = 0 . (33)
For d = 5 this equation is of the form required by the Yifan Yang pullback [2],
which means that the solutions of the 5 th order equation can be expressed in terms
of the solutions of a 4 th order equation. This is made more precise in Appendix A.
For this particular ODE, given by eqn (33) above, at order 5 (corre sponding to the
5-dimensional hyper bcc lattice), the details of the YY-pullback are precisely worked
through in Section 7 of Zudilin’s article [46]. The pullback results in equat ion number
204 in [4]. A similar result is true for the 5-dimensional hyper cubic (37 ) and hyper
diamond (39) lattice LGFs, as discussed below. That is to say, the 5t h order ODEs
permit a YY-pullback to 4th order ODEs which are in the cited list.
