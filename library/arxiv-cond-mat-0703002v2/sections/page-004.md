---
doc_id: arxiv-cond-mat-0703002v2
doc_title: "Charge insensitive qubit design derived from the Cooper pair box"
section_id: page-004
section_title: "Page 4"
section_number: null
pages: 4-4
source_pdf: 0703002v2.pdf
source_sha256: d46c9a6a9e5a1c09
toc_source: undetermined
doc_brief: "Charge insensitive qubit design derived from the Cooper pair box — 21 sections: Page 1; Page 2; Page 3"
---
FIG. 3: (Color online) (a) Rotor analogy for the transmon.
The transmon Hamiltonian can be understood as a charged
quantum rotor in a constant magnetic ﬁeld ∼ng. For large
EJ/EC, there is a signiﬁcant “gravitational” pull on the pen-
dulum and the system typically remains in the vicinity of
ϕ = 0. Only tunneling events between adjacent cosine wells
(i.e. a full 2π rotor movement) will acquire an Aharonov-
Bohm like phase due to ng. The tunneling probability de-
creases exponentially with EJ/EC, explaining the exponential
decrease of the charge dispersion. (b) Cosine potential (black
solid line) with corresponding eigenenergies and squared mod-
uli of the eigenfunctions.
a cosine in the limit of large EJ/EC:
Em(ng) ≃Em(ng = 1/4) −ǫm
2 cos(2πng),
(2.3)
where
ǫm ≡Em(ng = 1/2) −Em(ng = 0)
(2.4)
gives the peak to peak value for the charge dispersion of
the mth energy level. To extract ǫm, we start from the
exact expression (2.2) for the eigenenergies and study the
limit of large Josephson energies. The asymptotics of the
Mathieu characteristic values can be obtained by semi-
classical (WKB) methods (see e.g. Refs. [24, 25, 26]).
The resulting charge dispersion is given by
ǫm ≃(−1)mEC
24m+5
m!
r
2
π
 EJ
2EC
 m
2 + 3
4
e−√
8EJ/EC,
(2.5)
valid for EJ/EC ≫1. The crucial point of this result
is the exponential decrease of the charge dispersion with
p
EJ/EC.
The physics behind this feature can be understood by
mapping the transmon system to a charged quantum ro-
tor, see Fig. 3. We consider a mass m attached to a stiﬀ,
massless rod of length l, ﬁxed to the coordinate origin by
a frictionless pivot bearing. Using cylindrical coordinates
(r, ϕ, z), the motion of the mass is restricted to a circle in
the z = 0 plane with the polar angle ϕ completely speci-
fying its position. The rotor is subject to a strong homo-
geneous gravitational ﬁeld g = gex in x direction, giving
rise to a potential energy V = −mgl cos ϕ. The kinetic
energy of the rotor can be expressed in terms of its angu-
lar momentum along the z axis, ˆLz = (r×p)·ez = −iℏ∂
∂ϕ,
so that the rotor’s Hamiltonian reads
Hrot =
ˆL2
z
2ml2 −mgl cos ϕ.
(2.6)
Identifying the (integer-valued) number operator for
Cooper pairs with the angular momentum of the rotor,
ˆn ↔ˆLz/ℏ, and relating EJ ↔mgl, EC ↔(ℏ2/8ml2),
one ﬁnds that the rotor Hamiltonian is identical to the
transmon Hamiltonian with ng = 0.
To capture the case of a nonzero oﬀset charge, we imag-
ine that the mass also carries an electrical charge q and
moves in a homogeneous magnetic ﬁeld with strength B0
in z direction. Representing the magnetic ﬁeld by the
vector potential A = B0(−y, x, 0)/2 (symmetric gauge)
and noting that the vector potential enters the Hamilto-
nian according to
p →p −qA
⇒
Lz →Lz + 1
2qB0l2,
(2.7)
one ﬁnds that the oﬀset charge ng can be identiﬁed with
qB0l2/2ℏ.
This establishes a one-to-one mapping be-
tween the transmon system and the charged quantum
rotor in a constant magnetic ﬁeld. We emphasize that for
the transmon (and CPB) the island charge is well-deﬁned
so that ˆn has discrete eigenvalues and ϕ is a compact vari-
able leading to ψ(ϕ) = ψ(ϕ + 2π). In the rotor picture,
this corresponds to the fact that the eigenvalues of the
angular momentum ˆLz are discrete and that the “posi-
tions” ϕ and ϕ+2π are identical. It is important to note
that this mapping is diﬀerent from the tilted washboard
model used within the context of resistively shunted junc-
tions, see e.g. [27], and must not be confused with this
case.
In the transmon regime, i.e. large EJ/EC, the dynam-
ics of the rotor is dominated by the strong gravitational
ﬁeld. Accordingly, small oscillation amplitudes around
ϕ = 0 are favored; see Fig. 3. Perturbation theory for
small angles immediately leads to an anharmonic oscilla-
tor with quartic perturbation (Duﬃng oscillator). [This
method will be employed in Section II C to obtain the
leading-order anharmonicity corrections.] However, the
charge dispersion ǫm cannot be captured in such a pertur-
bative picture. Within the perturbative approach (at any
ﬁnite order) the ϕ periodicity is lost and the angular vari-
able becomes noncompact, −∞< ϕ < ∞. Now, in the
absence of the boundary condition ψ(ϕ+2π) = ψ(ϕ) the
vector potential can be eliminated by a gauge transfor-
mation. In other words, the eﬀect of the oﬀset charge ng
only enters through the rare event of a full 2π rotation,
in which case the system picks up an Aharonov-Bohm
like phase.
This corresponds to “instanton” tunneling
events through the cosine potential barrier to adjacent
wells, and explains the WKB-type exponential decrease
of the charge dispersion. It is interesting to note that
the nonvanishing charge dispersion is truly a nonpertur-
bative quantum eﬀect, which can be ascribed to the dis-
creteness of charge or equivalently to the peculiar role of
