---
doc_id: arxiv-0911.3693v1
doc_title: "QUANTUM GEOMETRY OF 3-DIMENSIONAL LATTICES"
section_id: sec-010-the-interaction-round-a-cube-formulation-of-the
section_title: "The ``interaction-round-a-cube'' formulation of the modular double solution"
section_number: null
pages: 14-16
source_pdf: arxiv-0911.3693v1.pdf
source_sha256: fab7763f29ec4a9f
toc_source: outline
doc_brief: "QUANTUM GEOMETRY OF 3-DIMENSIONAL LATTICES — We study geometric consistency relations between angles of 3-dime nsional (3D) circu- lar quadrilateral lattices — lattices whose faces are planar"
---
Note that due to the presence of two delta-functions in (51) t he edge spins are constrained by
two relations σ1 + σ3 = σ′
1 + σ3 and σ2 + σ3 = σ′
2 + σ′
3 at each vertex of the lattice. Here we
re-formulate this solution in terms of unconstrained corner spins, which also take continuous
values on the real line. Figure 8 shows an elementary cube of t he lattice with the corner spins
“a, b, c, d, e, f, g, h” arranged in the same way as in [10]. The corresponding Boltz mann weight
reads [6]
a
e
c
d
g
f
b
h
Figure 8: The arrangement of corner spins around a cube.
W (a|e, f, g|b, c, d|h; T1, T2, T3) =
= eiπ(σ′
1σ′
3+iη(σ′
1+σ′
3−σ2)) 2Ψ 2
( σ1 − σ3, −σ1 + σ3
σ1 + σ3, −σ′
1 − σ′
3
⏐⏐⏐⏐σ2
)
,
(52)
where
σ1 = g + f − a − b − T1, σ 2 = a + c − e − g + T2, σ 3 = e + f − a − d − T3,
σ′
1 = c + d − e − h − T1, σ ′
2 = f + h − b − d + T2, σ ′
3 = b + c − g − h − T3
(53)
14
Note, that the variables σi and σ′
i automatically satisfy the delta function constrains in (51 ).
The weight functions (52) contains three arbitrary (spectr al) parameters T1, T2, T3. It satisﬁes
■
✠
✒
❄
W ′′′
W ′
W
W ′′
a4
c3
b3
c2
a1
c5
z c6
a3
c4
b1
a2
b4
b2
c1
W ′′
W ′
WW ′′′
■
✠
✒
❄
a4
c3
b3
c2
a1
c5
z c6
a3
c4
b1
a2
b4
b2
c1
=
Figure 9: Graphical representation for the tetrahedron equatio ns for interaction-round-a-cube models.
the tetrahedron equation in the “interaction-round-a-cub e” form [10] (see Fig. 9),
∫
R
dz W (a4|c1, c3, c2|b3, b2, b1|z) W ′(c1|a3, b1, b2|z, c6, c4|b4)
×W ′′(b1|c4, c3, z|b3, b4, a2|c5) W ′′′(z|b4, b3, b2|c2, c6, c5|a1) =
=
∫
R
dz W ′′′(b1|c4, c3, c1, |a4, a3, a2|z) W ′′(c1|a3, a4, b2|c2, c6, z|a1)
× W ′(a4|z, c3, c2|b3, a1, a2|c5) W (z|a3, a2, a1|c5, c6, c4|b4),
(54)
where the four sets of the spectral parameters are constrain ed as
T′
1 = T1, T′′
1 = −T2, T′′′
1 = T3, T′′
2 = T′
2, T′′′
2 = −T′
3, T′′′
3 = T′′
3 . (55)
Note that the parameters T1, T2, T3 are similar to those in the Zamolodchikov model [8] and its
generalization for an arbitrary number of spin states [11], which is considered in Sect. 4.3 below.
One can relate them as Tj = log[tan( θj/2)] to the angles θ1, θ2, θ3 of the spherical triangle in
Sect. 4.3.2. In total, there are twelve parameters Tj, T′
j, T′′
j , T′′′
j , j = 1, 2, 3 (three for each weight
function) constrained by six relations (55). Thus, the tetr ahedron equation (54) contains six
independent parameters (in contract to only ﬁve parameters in the cyclic case; see the text after
Eq.(72) below).
The above solution can be simply generalized by multiplying the weight (52) by an “external
ﬁeld” factor
W (. . .) → exp
[ 3∑
j=1
fj(σj + σ′
j)
]
W (. . .) . (56)
This substitution does not aﬀect the validity of the tetrahed ron equation (54), provided the ﬁeld
parameters fj for diﬀerent W ’s are constrained as
f ′′
3 = f ′
3 − f3, f ′′′
1 = f ′′
1 − f ′
1, f ′′′
2 = f ′′
2 + f1, f ′′′
3 = f2 − f ′
2. (57)
Similar generalizations apply for the solutions (35) and (5 1). The solution (52) was previously
obtained in [6].
15
