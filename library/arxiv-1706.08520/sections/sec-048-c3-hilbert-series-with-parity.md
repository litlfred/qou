---
doc_id: arxiv-1706.08520v1
doc_title: "Typeset in JHEP format IPMU17-0083"
section_id: sec-048-c3-hilbert-series-with-parity
section_title: "C.3 Hilbert series with parity"
section_number: null
pages: 93-95
source_pdf: 1706.08520v1.pdf
source_sha256: e54cd4b54826eea8
toc_source: outline
---
We now show how to compute the Hilbert series when including parity as a symmetry. For
a general ﬁeldΦ, the main piece of the Hilbert series,H0, is given by
H0(Φ,p ) =
∫
dµO(d)det□(1−pg)Z(Φ,p,x ), (C.20)
with the character generating function
Z(Φ,p,x ) =
∞∏
n=0
1
detl(n)(1− Φp∆Φ+ng), (C.21)
wherel(n) denotes theO(d) representation formed by∂nΦ. As the groupO(d) is segmented
into the parity even and odd piecesO±(d), this integral can be split accordingly:
H0(Φ,p ) = 1
2
[
H0,+(Φ,p ) +H0,−(Φ,p )
]
, (C.22a)
H0,±(Φ,p ) =
∫
dµ±det□(1−pg±)Z±, (C.22b)
where g± ∈ O±(d), Z± = Z(g±), dµ± = dµO±(d) is the Haar measure normalized as∫
dµO(d) =
∫
dµ± = 1. The key ingredients we need to discuss are how to evaluate a
determinant of the form detl(1−ag−) as well as the integration measuredµ±.
Evaluating detl(1−ag−)
The evaluation of this determinant is a bit subtle, because the usual plethystic exponential
identity does not apply:
1
detl(1−ag−) = exp
[∞∑
n=1
an
n Trl(gn
−)
]
⁄= PE
[
aχ−
l (˜x)
]
. (C.23)
– 91 –
The reason is that the trace evaluation for the parity odd element is nontrivial:
Trl(gn
−)⁄=χ−
l (˜xn), (C.24)
as opposed to the usual paradigm,e.g. Trl(gn
+) = χ+
l (xn). To see this, let us take a close
look at the structure ofg− =g+P.
As explained before, in a general representation, the eigenvalues of g+ are xµ =
xµ1
1 ··· xµr
r . The parity action exchanges the coordinate xr ↔ x−1
r , which corresponds
to ﬂipping the last component of the weightsµr↔− µr. Therefore, all the weightsµ fall
into two categories, the ones invariant under parityµI, and the ones paired up under parity
µP
±. The invariant weights must haveµI
r = 0, while the paired up weights have the structure
µP
± = (µP
1,...,µ P
r−1,±µP
r ). However, note thatµP
r does not have to be nonzero.
For notational convenience, let51
x≡ (x1,...,x r−1, 1), (C.25)
then in the basis withg+ diagonal, g− takes the form
g− =g+P =


...
xµI
...
...
xµP
+
(
xµP
r
r 0
0 x−µP
r
r
)
...




...
1
...
... (
0 1
1 0
)
...


↦→


...
xµI
...
...
xµP
+
(
1 0
0−1
)
...


, (C.26)
where in the second line we made a further diagonalization. Note that the dependence
on xr in g− is completely washed out, as expected. It is now clear that the mismatch in
eq. (C.24) happens only for even powers:
Trl(gn
−) =
{
χ+
l (xn) =χ−
l (˜xn) + 2Γl(˜xn) for n = 2k
χ−
l (˜xn) for n = 2k + 1
, (C.27)
51Although cumbersome, we are trying to be careful with our notation. Introducingx = (x1,...,x r−1, 1)
allows us to compare equations depending on ther variablesx = (x1,...,x r) with those depending on the
r− 1 variables ˜x = (x1,...,x r−1), e.g. eq. (C.28). Note that x implements a restriction, i.e. χ+
l (x) =
Tr(ResSO(2r)
SO(2r−1)g+).
– 92 –
where we have deﬁned
Γl(˜x)≡ 1
2
[
χ+
l (x)−χ−
l (˜x)
]
. (C.28)
The determinant then follows:
1
detl(1−ag−) = exp
[∞∑
n=1
an
n Trl(gn
−)
]
= exp
[∞∑
n=1
an
n χ−
l (˜xn) +
∞∑
k=1
a2k
2k 2Γl(˜x2k)
]
= PE
[
aχ−
l (˜x) +a2Γl(˜x2)
]
. (C.29)
Equation (C.29) is the central result for handling determinants on the parity odd component
of O(2r). It is easily generalized to the fermionic case:
detl(1 +ag−) = exp
[∞∑
n=0
−(−a)n
n Trl(gn
−)
]
= exp
[
−
∞∑
n=1
(−a)n
n χ−
l (˜xn)−
∞∑
k=1
a2k
2k 2Γl(˜x2k)
]
= PEf
[
aχ−
l (˜x)
]
PE
[
−a2Γl(˜x2)
]
. (C.30)
The vector representation determinant in eq. (C.22b) can be easily obtained from
eq. (C.29), or even more straightforwardly from eq. (C.2):
det□(1−pg−) = (1−p2)
r−1∏
i=1
(1−pxi)(1−p/xi) = 1−p2
P (2r−2)(p; ˜x). (C.31)
Integration measure
The integral overO(2r) splits into two separate integrals over the componentsO±(2r),
∫
dµO(2r)f(g) = 1
2
∫
dµ+f(g+) + 1
2
∫
dµ−f(g−)
= 1
2
∫
dµSO(2r)f(g+) + 1
2
∫
dµSp(2r−2)f(g−), (C.32)
where the factors of1/2 are from normalizing
∫
dµ =
∫
dµ± = 1. The measure onO+(2r)
is obviously that ofSO(2r). The measure of O−(2r) can be computed using the Weyl
integration formula given in appendix B. As the folded root system is that ofSp(2r− 2),
the end result is simplydµ− =dµSp(2r−2).
