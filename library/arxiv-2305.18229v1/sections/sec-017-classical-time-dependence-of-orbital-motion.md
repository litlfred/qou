---
doc_id: arxiv-2305.18229v1
doc_title: "Dynamical Symmetries of the H Atom, One of the Most Important Tools Of Modern Physics: SO(4) to SO(4,2), Background, Theory, and Use in Calculating Radiative Shifts"
section_id: sec-017-classical-time-dependence-of-orbital-motion
section_title: "Classical Time Dependence of Orbital Motion"
section_number: null
pages: 24-26
source_pdf: 2305.18229v1.pdf
source_sha256: 5436037262882357
toc_source: outline
doc_brief: "Dynamical Symmetries of the H Atom, One of the Most Important Tools Of Modern Physics: SO(4) to SO(4,2), Background, Theory, and Use in Calculating Radiative Shifts — Understanding the hydrogen atom"
---
We can determine the time dependence of the orbital motion by integrating the expression for the
angular momentum L = mr2dϕr/dt Z
dt =
Z mr2
L dϕr (66)
Symmetry 2023, 00, 0 25 of 68
Figure 7. Model illustrating the stereographic projection from the 1-2 plane to a 4-d hypersphere. The
pin represents the unit vector ˆn along the 4-axis, normal to the 1-2 plane.
where r is given by the orbit equation Eq. 33 and we are assuming the orbit is in the 1− 2 plane. After
integrating, we can use the equations relating the momentum space and configuration space variables
to obtain the time dependence in p-space and U-space. We obtain
1
r2c
1
cos ν
L
m
Z t
0
dt = cos3 ν
Z ϕr(t)
0
dϕr
(1 + sin ν cos ϕr)2 . (67)
The left-hand side of this equation is equal ωclt, where ωcl is the classical frequency. This follows
by substituting Eqs. 30 and 38
L = arc cos ν ω cl = a
mrc
. (68)
The integral on the right side gives[103]
ωclt =− sin ν cos ν sin ϕr
1 + sin v cos ϕr
− tan−1 cos ν sin ϕr
sin ν + cos ϕr
(69)
which may be simplified as
ωclt =− A
L
y
rc
− tan−1 A
L
y
rc− r (70)
where y = r sin ϕr .
The relationship between the angle ϕ≡ ϕp in momentum space and ϕr in configuration space
follows by either differentiating the orbit equation Eq. 33 with respect to time and using L = mr2 ˙ϕr or
by solving simultaneously the configuration space orbit, the momentum space orbit equation Eq. 48
and the energy equation Eq. 32. We find
sin ϕr =−p cos ϕ cos ν
a cos ϕr = p sin ϕ cos v
a − sin ν. (71)
Symmetry 2023, 00, 0 26 of 68
From these equations, the definitions of the Ui, Eq. 52, and the orbit and energy equations, it follows
that for the classical orbit in the 1− 2 plane
U1 =− r sin ϕr
rc cos ν
U2 = r
rc
sin ν + cos ϕr
cos v = U4 cot ν
U3 = 0
U4 = rc− r
rc
.
(72)
Using these results in Eq. 69 gives
ωclt = U1 sin ν + tan−1
 U2
U1 cos ν

(73)
which gives the time dependence in U space, and agrees with the results of [104][105]. We could do
rotations to generalize this result[99]. We can also rewrite the inverse tangent as cos−1 U1 using
U2
1 + U2
2
cos2ν = 1. (74)
If we consider the last two equation for circular orbits with e = sin ν = 0 we obtain tan−1(U2/U1) =
ϕ(t) = ωclt = ϕr(t) + π/2, and our familiar circle U2
1 + U2
2 = 1 .
