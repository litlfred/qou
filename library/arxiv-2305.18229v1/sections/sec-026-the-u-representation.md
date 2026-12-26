---
doc_id: arxiv-2305.18229v1
doc_title: "Dynamical Symmetries of the H Atom, One of the Most Important Tools Of Modern Physics: SO(4) to SO(4,2), Background, Theory, and Use in Calculating Radiative Shifts"
section_id: sec-026-the-u-representation
section_title: "The <U'| Representation"
section_number: null
pages: 33-34
source_pdf: 2305.18229v1.pdf
source_sha256: 5436037262882357
toc_source: outline
doc_brief: "Dynamical Symmetries of the H Atom, One of the Most Important Tools Of Modern Physics: SO(4) to SO(4,2), Background, Theory, and Use in Calculating Radiative Shifts — Understanding the hydrogen atom"
---
The U′ coordinates provide the natural representation for the investigation of the symmetries of
the hydrogenlike atom in quantum mechanics, as in classical mechanics[ 123]. Therefore we briefly
consider the relevant features of this representation and, in particular, its relationship to the momentum
representation. The eigenstate < U′| of Ub, b = 1,2,3,4, is defined by
⟨U′| Ub = U′
b⟨U′| (122)
These states are complete on the unit hypersphere in four dimensions:
Z
|U′⟩⟨U′| d3Ω′ = 1 (123)
where Ω refers to the angles (θ4, θ, ϕ) defined in Eq. 54. The U variables are defined in terms of the
momentum variables and the quantity a in Eq. 52. Therefore the momentum and the U operators
commute
[pi, Ub] = 0 (124)
and the state⟨U′| is proportional to a momentum eigenstate⟨p′|:
⟨U′| =⟨p′|
q
J(p) (125)
where the momentum eigenstate is defined by⟨p′|p = p′⟨p| and
Z
d3p′|p′⟩⟨p′| = 1. (126)
The function J(p′) may be determined by equating the completeness conditions and substituting Eq.
125:
1 =
Z
d3p′|p′⟩⟨p′| =
Z
d3Ω′|U′⟩⟨U′| =
Z
d3Ω′ J(p′)|p′⟩⟨p′| (127)
Symmetry 2023, 00, 0 34 of 68
which leads to the identification of the differential quantities
d3p′ = d3Ω′ J(p′) (128)
demonstrating that J(p′) is the Jacobian of the transformation from the p- to the U- space. Noting that
on the unit sphere
U2
4 = 1− UiUi (129)
we can compute the Jacobian
J(p′) =
 p′2 + a2
2a
3
. (130)
Therefore from Eq. 125 we have the important result
⟨U′| =⟨p′|
 p2 + a2
2a
3/2
. (131)
We can use this result to compute the action of r on⟨U′| in terms of the differential operators. Using
the equation
⟨p′|r = i∇p′⟨p′| (132)
we obtain
⟨U′|r =

i∇p′− 3ip′
p′2 + a2

⟨U′|. (133)
