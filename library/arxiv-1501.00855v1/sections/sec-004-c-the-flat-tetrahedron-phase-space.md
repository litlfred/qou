---
doc_id: arxiv-1501.00855v1
doc_title: "Closure constraints for hyperbolic tetrahedra"
section_id: sec-004-c-the-flat-tetrahedron-phase-space
section_title: "C The flat tetrahedron phase space"
section_number: null
pages: 5-7
source_pdf: arxiv-1501.00855v1.pdf
source_sha256: f5da871cbb1c94a1
toc_source: outline
doc_brief: "Closure constraints for hyperbolic tetrahedra — 19 sections: Front matter; Introduction; I The flat tetrahedron from normal"
---
In order to study the dynamic of the tetrahedron in the context of quantum geometry and quantum gravity, we
have to embed it in a phase space with a symplectic structure. It turns out that there is a natural Poisson structure
inherited from the su(2) Lie algebra structure, see e.g. [23] and more recently [20, 21, 24]. Then gluing together
these tetrahedron phase space through area matching constraints and SU(2) group elements encoding the parallel
transport, we can the phase space of twisted geometries on a ﬁeld graph for loop quantum gravity.
Thus equipping the space of normal vectors with the Poisson bracket on R3∼ su(2), that is{xi,xj} =ϵijkxk for a
3d vector x, we deﬁne:
{Ni
a,N j
b} =δabϵij
kNk
a (13)
where Ni
a is the ith component of the normal vector of face a. The closure condition ⃗C =∑
a
− →Na =− →0 turns out to
be a ﬁrst-class closure constraint. It generates SO(3) global rotations of the four normal vectors.
However so far, we have a degenerate Poisson structure. It is possible to remedy this. Let us write Na for the norm
of− →Na. It commutes with all the vector components, {Na,N i
a} = 0, and we identify it as the degenerate sector of our
space. As a consequence, we consider the space of sets of four vectors with ﬁxed norms. Intuitively, this corresponds to
the space of tetrahedra with ﬁxed triangle areas but that are not necessarily closed. Upon performing the symplectic
reduction (double quotient) by the closure constraints ⃗C = 0, we obtain a space
(
S 2)4
//⃗C isomorphic toS 2 equipped
with a symplectic structure [23, 25]. This is the Kapovich-Millson phase space of (shape of) tetrahedra with ﬁxed
triangle areas (up to translations and rotations).
There is a more recent approach using spinors [3, 26] that allows us to deﬁne a symplectic space without ﬁxing areas,
and allowing to naturally glue the tetrahedron phase spaces into a twisted geometry phase space on a given graph,
see e.g. [5]. So, we consider spinors, that is two-dimensional complex vectors |za⟩∈ C2 living in the fundamental
representation of SU(2). We take the canonical symplectic structure:
{zA
a,zB
b} =iδabδAB, (14)
where A,B = 0, 1 are spinor indices. This Poisson structure can be derived from the following action:
S =−i
∫
dt
∑
a
⟨za|∂tza⟩. (15)
We deﬁne the 3-vectors by projecting the spinors onto the Pauli matrices, Ni
a =⟨za|σi|za⟩, which leads to the exact
same Poisson bracket as before in (13).
The action S is clearly invariant under global SU (2) transformations on the spinors |za⟩, which correspond to 3 d
rotations on the vectors ⃗Na:
|za⟩ →g|za⟩
⟨za| → ⟨za|g†
More precisely, for a possibly time-dependent transformation, g(t)∈ SU(2), we compute:
S −→−i
∫
dt
∑
a
⟨za|g†∂t (g|za⟩) = S− i
4
∫
dt
∑
a
⟨za|g†∂tg|za⟩. (16)
Since g†∂tg ∈ su(2)1, the closure constraints ∑
aNi
a = ∑
a⟨za|σi|za⟩ = 0 ensure that the extra-term vanishes.
In order to understand the actual content of the phase space, let us gauge-ﬁx this SU(2)-invariance and study the
remaining degrees of freedom.
(Oxz)
O x
z
y
N N
1 2
N
N3
4
N1N
Ψ
FIG. 3: Gauge ﬁxing procedure
As illustrate in ﬁg.3, a natural gauge ﬁxing choice (which is always possible as long as the tetrahedron is not
degenerate) is to align the sum of the ﬁrst two normals ⃗N≡− →N 1 +− →N 2 along the (Oz) (half-)axis and to ﬁx the two
normals, ⃗N1 and ⃗N2 to lay in the (Oxz) plane. As a consequence, we can write:
|z1⟩ =eiφ1
(√N1 cos θ1
2√N1 sin θ1
2
)
(17)
and:
|z2⟩ =eiφ2
(√N2 cos θ2
2√N2 sin θ2
2
)
(18)
where N1 and N2 are the norms of the normals, θ1 and θ2 are the angles of the normals with respect to ( Oz) and φ1
and φ2 are possible phases carried by the spinors.
1 Explicitly parametrizing the group element as g = cosθ +i sinθˆu·⃗ σ, we have g−1∂g =−i⃗ σ· [(cos2θ− sin2θ)∂θ ˆu + cosθ sinθ∂ ˆu].
For the other couple of spinors, with the sum − →N 3 +− →N 4 =−− →N , we can parametrize them similarly, although now
they do not necessarily lay in the plane ( Oxz):
|z3⟩ =eiφ3
(√N3 cos θ3
2e−iψ
√N3 sin θ3
2eiψ
)
(19)
and:
|z4⟩ =eiφ4
(√N4 cos θ3
2e−iψ
√N4 sin θ3
2eiψ
)
(20)
where ψ is the angle between the plane (Oxz) deﬁned− →N 1 and− →N 2 and the one deﬁned by − →N 3 and− →N 4.
Explicitly computing the actionS on this gauge-ﬁxed parametrization of the spinors and ignoring the total derivative
(not contributing to the symplectic structure), we get:
S =−i
∫
dt (iN1∂tφ1 +iN2∂tφ2 +iN3∂tφ3 +iN4∂tφ4 +iN∂tψ) , (21)
whereN =N1 cosθ1+N2 cosθ2 =N3 cosθ3+N4 cosθ4 is the norm of the vectors⃗N = ⃗N1+⃗N2 =−(⃗N3+⃗N4), identiﬁed
geometrically as the area of the internal parallelogram whose summit are the midpoints of the edges (13), (23), (24), (14)
(deﬁned by the two triangles sharing them).
This provides us with a symplectic structure, that we can use for Hamiltonian dynamics, with conjugate angles to
the triangle areas and the pair of conjugate variables {N,ψ} = 1 parametrizing the Kapovitch-Millson phase space.
