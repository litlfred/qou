---
doc_id: arxiv-1706.08520v1
doc_title: "Typeset in JHEP format IPMU17-0083"
section_id: sec-049-c4-examples
section_title: "C.4 Examples"
section_number: null
pages: 95-98
source_pdf: 1706.08520v1.pdf
source_sha256: e54cd4b54826eea8
toc_source: outline
---
To compute the Hilbert series, one follows eq. (C.22). From above, we know that
dµ+ =dµSO(2r)(x) , det□(1−pg+) = 1
P (2r)(p;x), (C.33a)
dµ− =dµSp(2r−2)(˜x) , det□(1−pg−) = 1−p2
P (2r−2)(p; ˜x). (C.33b)
Our task is to compute the functionsZ± for some given ﬁeld content. In the following, we
show two explicit examples—the real scalar ﬁeld ind = 2r and the gauge ﬁeld ind = 4
dimensions.
– 93 –
Real scalar ﬁeld ind = 2r
Our ﬁrst example is the real scalar ﬁeldφ, whose derivative∂nφ forms the representation
l(n) = (n, 0,..., 0) of SO(2r) and hence is also a representation ofO(2r). According to
eq. (C.5), the characters are
χ+
(n,0,...,0)(x) =χ(n,0,...,0)(x), (C.34)
χ−
(n,0,...,0)(˜x) =χSp(2r−2)
(n,0,...,0) (˜x). (C.35)
TheZ+(φ,p,x )functionisgivenineq.(4.1). Focusingonthe Z− function, weuseeq.(C.29):
Z−(φ,p, ˜x) =
∞∏
n=0
1
det(n,0,...,0)(1−φpn+∆0g−)
= PE
[
φp∆0
∞∑
n=0
pnχ−
(n,0,...,0)(˜x) +φ2p2∆0
∞∑
n=0
p2nΓ(n,0,...,0)(˜x2)
]
. (C.36)
The two sums are evaluated as follows:
∞∑
n=0
pnχ−
(n,0,...,0)(˜x) =
∞∑
n=0
pnχSp(2r−2)
(n,0,...,0) (˜x) =
∞∑
n=0
pnχSp(2r−2)
symn(1,0,...,0)(˜x) = PE
[
pχSp(2r−2)
(1,0,...,0) (˜x)
]
=
r−1∏
i=1
1
(1−pxi)(1−p/xi) =P (2r−2)(p; ˜x), (C.37a)
∞∑
n=0
pnΓ(n,0,...,0)(˜x) = 1
2
[∞∑
n=0
pnχ+
(n,0,...,0)(x)−
∞∑
n=0
pnχ−
(n,0,...,0)(˜x)
]
= 1
2
[
(1−p2)P (2r)(p;x)−P (2r−2)(p; ˜x)
]
= p
1−pP (2r−2)(p; ˜x).
(C.37b)
Eq. (C.37a) uses theSp(2r− 2) representation relationR(n,0,...,0) = Rsymn(1,0,...,0) as well
as χSp(2r−2)
(1,0,...,0) (˜x) =∑r−1
i=1 (xi +x−1
i ). In the second equation, the ﬁrst sum in the brackets is
the scalar conformal character, eq. (3.17), evaluated onx. In the end we obtain
Z−(φ,p, ˜x) = PE
[
φp∆0P (2r−2)(p; ˜x) + φ2p2∆0+2
1−p2P (2r−2)(p2; ˜x2)
]
. (C.38)
Gathering it all together yields the ﬁnal result for the parity odd piece of the Hilbert series
H(2r)
0,− (φ,p ) =
∫
dµSp(2r−2)
1−p2
P (2r−2)(p; ˜x)PE
[
φp∆0P (2r−2)(p; ˜x) +φ2p2∆0+2
1−p2P (2r−2)(p2; ˜x2)
]
.
(C.39)
Gauge ﬁelds ind = 4
As a second example, we consider gauge ﬁelds in four dimensions. In addition to its physical
interest, this case is an example of how to address representations withlr⁄= 0.
– 94 –
Gauge ﬁelds are handled by working with their ﬁeld strengthsFµν which are the rank
2 antisymmetric representation ofSO(2r) corresponding to l = (1, 1, 0,..., 0). In four
dimensions we can split Fµν into chiral components by deﬁning the chiral components
FL,R =F±~F,52 whichtransformasthe l = (1,±1)representationsof SO(4). Theconformal
representations for FL,R contain derivatives∂nFL,R in the (n + 1,±1) representation of
SO(4), whose direct sum gives theO(4) representationl(n) = (n + 1, 1). By eq. (C.5), the
characters are
χ+
(n+1,1)(x1,x 2) =χ(n+1,1)(x1,x 2) +χ(n+1,−1)(x1,x 2), (C.40)
χ−
(n+1,1)(x) = 0. (C.41)
Using these, we obtain for the parity even piece
Z+(F,p,x 1,x 2) = PE
[∞∑
n=0
Fp 2+nχ+
(n+1,1)(x1,x 2)
]
= PE
[
F
(
~χ[2;(1,1)] +~χ[2;(1,−1)]
)]
,
with the conformal characters
~χ[2;(1,1)] =χ[2;(1,1)]−χ[3;(1,0)] +χ[4;(0,0)]
=p2
[(
x1x2 + 1 + 1
x1x2
)
−p
(
x1 + 1
x1
+x2 + 1
x2
)
+p2
]
P (4)(p;x1,x 2),
~χ[2;(1,−1)] =χ[2;(1,−1)]−χ[3;(1,0)] +χ[4;(0,0)]
=p2
[(x1
x2
+ 1 +x2
x1
)
−p
(
x1 + 1
x1
+x2 + 1
x2
)
+p2
]
P (4)(p;x1,x 2).
The Z− factor is computed using eq. (C.29). Noting that
Γ(n+1,1)(x) = 1
2
[
χ+
(n+1,1)(x, 1)−χ−
(n+1,1)(x)
]
=χ(n+1,1)(x, 1), (C.42)
we have
Z−(F,p,x ) = PE
{∞∑
n=0
[
Fp 2+nχ−
(n+1,1)(x) +F 2p2(2+n)Γ(n+1,1)(x2)
]}
= PE
[
F 2
∞∑
n=0
p2(2+n)χ(n+1,1)(x2, 1)
]
= PE
[
F 2~χ[2;(1,1)](p2;x2, 1)
]
. (C.43)
Combining theZ± results with eq. (C.33), the Hilbert series for gauge ﬁelds in4d looks like
H0(F,p ) = 1
2
[
H0,+(F,p ) +H0,−(F,p )
]
(C.44)
with53
H0,+ =
∫
dµSO(4)(x1,x 2) 1
P (4)(p;x1,x 2)PE
[
F~χ[2;(1,1)](p;x1,x 2) +F~χ[2;(1,−1)](p;x1,x 2)
]
,
H0,− =
∫
dµSp(2)(x) 1−p2
P (2)(p;x)PE
[
F 2~χ[2;(1,1)](p2;x2, 1)
]
.
52In Minkowski signature there is a factor ofi, FL,R =F±i~F.
53This is somewhat schematic; for example, if gauge ﬁeld is non-abelian there are other pieces pertaining
to the gauge group. See section 4.2.
– 95 –
