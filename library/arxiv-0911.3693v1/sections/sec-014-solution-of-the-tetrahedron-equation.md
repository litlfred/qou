---
doc_id: arxiv-0911.3693v1
doc_title: "QUANTUM GEOMETRY OF 3-DIMENSIONAL LATTICES"
section_id: sec-014-solution-of-the-tetrahedron-equation
section_title: "Solution of the tetrahedron equation"
section_number: null
pages: 17-18
source_pdf: arxiv-0911.3693v1.pdf
source_sha256: fab7763f29ec4a9f
toc_source: outline
doc_brief: "QUANTUM GEOMETRY OF 3-DIMENSIONAL LATTICES — We study geometric consistency relations between angles of 3-dime nsional (3D) circu- lar quadrilateral lattices — lattices whose faces are planar"
---
Let p denote a point on Fermat curve
p def= ( x, y | xN + yN = 1). (68)
Introduce a function ϕp(n), n ∈ ZN , (cyclic analog of the quantum dilogarithm) [11]
ϕp(0) = 1 , ϕp(n − 1)
ϕp(n) = 1 − xq2n
y , ϕ p(n + N ) = ϕp(n) (69)
The R-matrix solving (59) for the cyclic representation (63) is g iven by
⟨n|R|n′⟩ = δn1+n2,n′
1+n′
2
δn2+n3,n′
2+n′
3
×
qn1n3−n′
2(n1+n3) ∑
n∈ZN
q−2nn′
2
ϕp1(n + n1 + n′
3)ϕp2(n)
ϕp3(n + n1)ϕp4(n + n3) , (70)
where the points pj on the curve (68) are deﬁned by
x1 = e−ia2/N N
√
sin β2/sin β0 , y 1 = eiβ2/N N
√
sin a2/sin β0 ,
x2 = e−ia2/N N
√
sin β0/sin β2 , y 2 = eiβ0/N N
√
sin a2/sin β2 ,
x3 = e−i(a2+π)/N N
√
sin β3/sin β1 , y 3 = e−iβ3/N N
√
sin a2/sin β1 ,
x4 = e−i(a2+π)/N N
√
sin β1/sin β3 , y 4 = e−iβ1/N N
√
sin a2/sin β3 .
(71)
We write this R-matrix as R123(θ1, θ2, θ3) to indicate its dependence on the angles θ1, θ2, θ3. It
satisﬁes the tetrahedron equation (33), provided the R-matrices therein are parametrized by
four triples of dihedral angles at four vertices of an Euclid ean tetrahedron
R123 = R123(θ1, θ2, θ3), R 145 = R145(θ1, π − θ4, π − θ5),
R246 = R246(π − θ2, π − θ4, θ6), R 356 = R356(θ3, θ5, θ4) .
(72)
Here θj, j = 1, 2, . . . ,6 are inner dihedral angles of the tetrahedron. These angles are constr ained
by one relation, therefore Eq.(33) in this case contains ﬁve arbitrary parameters. Finally, the
substitution
n1 = g + f − a − b, n 2 = a + c − e − g, n 3 = e + f − a − d,
n′
1 = c + d − e − h, n ′
2 = f + h − b − d, n ′
3 = b + c − g − h
(73)
17
and some trivial equivalence transformations bring (70) in to its “interaction-round-a-cube” form
W (a|e, f, g|b, c, d|h) =
∑
n∈ZN
q2n(b+d−f −h) ϕp1(n − h + c)ϕp2(n − f + a)
ϕp3(n − b + g)ϕp4(n − d + e) , (74)
which satisﬁes (54) where the integration is replaced by the summation over ZN , while the angle
parametrization remains the same as in (72). Although our co nsiderations in the cyclic case
were restricted to odd values of N in (60), the ﬁnal result (74) as valid for even values of N as
well. The solution (74) was previously obtained in [11]; for N = 2 it coincides with the Baxter’s
form [10] for the Boltzmann weights the Zamolodchikov model [8].
