---
doc_id: arxiv-0911.3693v1
doc_title: "QUANTUM GEOMETRY OF 3-DIMENSIONAL LATTICES"
section_id: sec-002-quadrilateral-lattices
section_title: "Quadrilateral lattices"
section_number: null
pages: 3-6
source_pdf: arxiv-0911.3693v1.pdf
source_sha256: fab7763f29ec4a9f
toc_source: outline
doc_brief: "QUANTUM GEOMETRY OF 3-DIMENSIONAL LATTICES — We study geometric consistency relations between angles of 3-dime nsional (3D) circu- lar quadrilateral lattices — lattices whose faces are planar"
---
2.1 Quadrilateral lattices
Consider three-dimensional lattices, obtained by embeddi ngs of the integer cubic lattice Z3 into
the N -dimensional Euclidean space RN , with N ≥ 3. Let x(m) ∈ RN , denote coordinates of the
lattice vertices, labeled by the 3-dimensional integer vec tor m = m1e1 +m2e2 +m3e3 ∈ Z3, where
e1 = (1 , 0, 0), e2 = (0 , 1, 0) and e3 = (0 , 0, 1). Further, for any given lattice vertex x0 = x(m),
the symbols xi = x(m + ei), xij = x(m + ei + ej), etc., will denote neighboring lattice vertices.
The lattice is called quadrilateral if all its faces ( x0, xi, xj, xij) are planar quadrilaterals. The
existence of these lattices is based on the following elemen tary geometry fact (see Fig. 1) [25],
x23
x3
x13
x1
x12
x2
x123
x0
Figure 1: An elementary hexahedron of a cubic quadrilateral lattice .
Consider four points x0, x1, x2, x3 in general position in RN , N ≥ 3. On each of
the three planes (x0, xi, xj), 1 ≤ i < j ≤ 3 choose an extra point xij not lying
1 The other known solutions, previously found by Hietarinta [ 33] and Korepanov [14], were shown to be special
cases of [34].
3
on the lines (x0, xi), (x0, xj) and (xi, xj). Then there exist a unique point x123
which simultaneously belongs to the three planes (x1, x12, x13), (x2, x12, x23) and
(x3, x13, x23).
The six planes, referred to above, obviously lie in the same 3 D subspace of the target space.
They deﬁne a hexahedron with quadrilateral faces, shown in F ig. 1. It has the topology of the
cube, so we will call it “cube”, for brevity. Let us study elem entary geometry relations among
the angles of this cube. Denote the angles between the edges a s in Fig. 2. Altogether we have
x23
x3
x13
x1
x12
x2
β′
3
δ′
2
γ′
2
α′
3
δ′
1
β′
2
α′
2 β′
1
δ′
3
γ′
3
γ′
1
α′
1
(b)
x23
x3
x13
x1
x12
x2
δ1
β1
γ1
α1
δ2
γ2
α2
β2
δ3
β3
γ3
α3
(a)
Figure 2: The “front” (a) and “back” (b) faces of the cube in Fig. 1 and their angles.
6 × 4 = 24 angles, connected by six linear relations
αj + βj + γj + δj = 2π, α ′
j + β′
j + γ′
j + δ′
j = 2π, j = 1, 2, 3, (1)
which can be immediately solved for all “ δ’s”. This leaves 18 angles, but only nine of them are
independent. Indeed, a mutual arrangement (up to an overall rotation) of unit normal vectors
to six planes in the 3D-space is determined by nine angles onl y. Once this arrangement is ﬁxed
all other angles can be calculated. Thus the nine independen t angles of the three “front” faces
of the cube, shown in Fig.2a, completely determine the angle s on the three “back” faces, shown
in Fig.2b, and vice versa. So the geometry of our cube provide s an invertible map for three
triples of independent variables
R123 : {αj , βj, γj} → { α′
j, β′
j, γ′
j}, j = 1, 2, 3. (2)
Suppose now that all angles are known. To completely deﬁne th e cube one also needs to specify
lengths of its three edges. All the remaining edges can be the n determined from simple linear
relations. Indeed, the four sides of every quadrilateral ar e constrained by two relations, which
can be conveniently presented in the matrix form
(
ℓ′
p
ℓ′
q
)
= X
(
ℓp
ℓq
)
, X =
( A(A) B(A)
C(A) D(A)
)
=


sin γ
sin δ
sin(δ+β)
sin δ
sin(δ+γ)
sin δ
sin β
sin δ

 (3)
where A = {α, β, γ, δ} denotes the set of angles and ℓp, ℓq, ℓp′, ℓq′ denote the edge lengths,
arranged as in Fig.3. Note that due to (1) the entries of the tw o by two matrix in (3) satisfy
the relation
AD − BC = (AB − CD )/(DB − AC). (4)
4
Assume that the lengths ℓp, ℓq, ℓr, on one side of the two pictures in Fig.4 are given. Let
us ﬁnd the other three lengths ℓp′, ℓq′, ℓr′ on their opposite side, by iterating the relation (3).
Obviously, this can be done in two diﬀerent ways: either using the front three faces, or the back
ones — the results must be the same. This is exactly where the g eometry gets into play. The
results must be consistent due to the very existence of the cu be in Fig. 1 as a geometric body.
However, they will be consistent only if all geometric relat ions between the two sets of angles
x23
x3
x2 x0
δ
γ
β α
p
q
ℓ′
q
ℓq
ℓ′
p
ℓp
Figure 3: The angles A = {α, β, γ, δ} and sides ℓp, ℓq, ℓp′ , ℓq′ of a quadrilateral and the oriented rapidity
lines.
in the front and back faces of the cube are taken into account. To write these relations in a
convenient form we need to introduce additional notations. Note, that Fig.3 shows two thin
lines, labeled by the symbols “ p” and “ q”. Each line crosses a pairs of opposite edges, which we
call “corresponding” (in the sense that they correspond to t he same thin line). Eq.(3) relates
the lengths ( ℓp, ℓq) of two adjacent edges with the corresponding lengths ( ℓ′
p, ℓ′
q) on the opposite
side of the quadrilateral.
x23
x3
x13
x1
x12
x2
x123
p
q
r
ℓp
ℓq
ℓr
ℓ′
r
ℓ′
q
ℓ′
p
(b)
x23
x3
x13
x1
x12
x2
x0
p
q
r
ℓp
ℓq
ℓr
ℓ′
r
ℓ′
q
ℓ′
p
(a)
Figure 4: The “front” (a) and “back” (b) faces of the cube in Fig. 1 and “rapidity” lines.
Consider now Fig.4a which contains three directed thin line s connecting corresponding edges
of the three quadrilateral faces. By the analogy with the 2D Y ang-Baxter equation, where similar
arrangements occur, we call them “rapidity” lines 2. We will now apply (3) three times starting
from the top face and moving against the directions of the arr ows. Introduce the following three
2However, at the moment we do not assume any further meaning fo r these lines apart from using them as a
convenient way of labeling to the corresponding (opposite) edges of quadrilaterals.
5
by three matrices
Xpq(A) =


A B 0
C D 0
0 0 1

 , X pr(A) =


A 0 B
0 1 0
C 0 D

 , X qr(A) =


1 0 0
0 A B
0 C D

 , (5)
where A, B, C, D are deﬁned in (3) and their dependence on the angles A = {α, β, γ, δ} is
implicitly understood. It follows that
(ℓ′
p, ℓ′
q, ℓ′
r)t = Xpq(A1) Xpr(A2) Xqr (A3) ( ℓp, ℓq, ℓr)t (6)
where
Aj = {αj, βj, γj, δj }, j = 1, 2, 3, (7)
the lengths ℓp, ℓq, . . . are deﬁned as in Fig.4, and the superscript “ t” denotes the matrix trans-
position. Performing similar calculations for the back fac es in Fig.4b and equating the resulting
three by three matrices, one obtains
Xpq(A1) Xpr(A2) Xqr (A3) = Xqr(A′
3) Xpr(A′
2) Xpq(A′
1) . (8)
where
A′
j = {α′
j, β′
j, γ′
j, δ′
j}, j = 1, 2, 3 . (9)
This matrix relation contains exactly nine scalar equation s where the LHS only depends on the
front angles (7), while the RHS only depends on the back angle s (9). Solving these equations
one can obtain explicit form of the map (2). The resulting exp ressions are rather complicated
and not particularly useful. However the mere fact that the m ap (2) satisfy a very special Eq.(8)
is extremely important. Indeed, rewrite this equation as
Xpq(A1) Xpr(A2) Xqr (A3) = R123
(
Xqr(A3) Xpr(A2) Xpq(A1)
)
(10)
where R123 is an operator acting as the substitution (2) for any functio n F (A1, A2, A3) of the
angles,
R123
(
F (A1, A2, A3)
)
= F (A′
1, A′
2, A′
3) (11)
Then, following the arguments of [14], one can show that the m ap (2) satisﬁes the functional
tetrahedron equation [15]
R123 · R145 · R246 · R356 = R356 · R246 · R145 · R123 , (12)
where both sides are compositions of the maps (2), involving six diﬀerent sets of angles. Alge-
braically, this equation arises as an associativity condit ion for the cubic algebra (10). To discuss
its geometric meaning we need to introduce discrete evolution systems associated with the map
(2).
