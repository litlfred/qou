---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-006-1-quantized-modes-of-the-transmission-line-reson
section_title: "Quantized modes of the transmission line resonator"
section_number: 1
pages: 7-8
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
While only a single mode of the transmission line res-
onator is often considered, there are many circuit QED
experiments where the multimode structure of the device
plays an important role. In this section, we present the
standard approach to ﬁnding the normal modes of a dis-
tributed resonator, ﬁrst using a classical description of
the circuit.
The electromagnetic properties along the x-direction of
a coplanar waveguide resonator of length d can be modeled
using a linear, dispersion-free one-dimensional medium.
Figure 3 shows the telegrapher model for such a system
where the distributed inductance of the resonator’s center
conductor is represented by the series of lumped elements
inductances and the capacitance to ground by a parallel
combination of capacitances (Pozar, 2011). Using the ﬂux
and charge variables introduced in the description of the
LC oscillator, the energy associated to each capacitance
is Q2
n/2C0 while the energy associated to each inductance
is (Φn+1 −Φn)2/2L0. In these expressions, Φn is the
ﬂux variable associated with the nth node and Qn the
conjugate variable which is the charge on that node. Using
the standard approach (Devoret, 1997), we can thus write
L0
C0
x = 0
x = d
δx
Cκ
Cκ
Φn
Φn+1
FIG. 3 Telegrapher model of an open-ended transmission
line resonator of length d. L0 and C0 are, respectively, the
inductance and capacitance associated to each node n of ﬂux
Φn. The resonator is coupled to external transmission lines
(not shown) at its input and output ports via the capacitors
Cκ.
the classical Hamiltonian corresponding to Figure 3 as
H =
N−1
X
n=0
 1
2C0
Q2
n +
1
2L0
(Φn+1 −Φn)2

.
(6)
It is useful to consider a continuum limit of this Hamilto-
nian where the size of a unit cell δx is taken to zero. For
this purpose, we write C0 = δx c0 and L0 = δx l0, with
c0 and l0 the capacitance and inductance per unit length,
respectively. Moreover, we deﬁne a continuum ﬂux ﬁeld
via Φ(xn) = Φn and charge density ﬁeld Q(xn) = Qn/δx.
We can subsequently take the continuum limit δx →0
while keeping d = N∆x constant to ﬁnd
H =
Z d
0
dx
 1
2c0
Q(x)2 + 1
2l0
[∂xΦ(x)]2

,
(7)
where we have used that ∂xΦ(xn) = limδx→0 (Φn+1 −
Φn)/δx.
In this expression, the charge Q(x, t)
=
c0∂tΦ(x, t) is the canonical momentum to the generalized
ﬂux Φ(x, t) =
R t
−∞dt′ V (x, t′), with V (x, t) the voltage
to ground on the center conductor.
Using Hamilton’s equations together with Eq. (7), we
ﬁnd that the propagation along the transmission line is
described by the wave equation
v2
0
∂2Φ(x, t)
∂x2
−∂2Φ(x, t)
∂t2
= 0,
(8)
with v0 = 1/√l0c0 the speed of light in the medium. The
solution to Eq. (8) can be expressed in terms of normal
modes
Φ(x, t) =
∞
X
m=0
um(x)Φm(t),
(9)
with ¨Φm = −ω2
mΦm a function of time oscillating at the
mode frequency ωm and
um(x) = Am cos [kmx + ϕm] ,
(10)
being the spatial proﬁle of the mode with amplitude
Am. The wavevector km = ωm/v0 and the phase ϕm
are set by the boundary conditions. For an open-ended
λ/2-resonator these are
I(x = 0, d) = −1
l0
∂Φ(x, t)
∂x

x=0,d
= 0,
(11)
corresponding to the fact that the current vanishes at the
two extremities. A λ/4-resonator is modeled by requir-
ing that the voltage V (x, t) = ∂tΦ(x, t) vanishes at the
grounded boundary. Asking for Eq. (11) to be satisﬁed for
every mode implies that ϕm = 0 and that the wavevector
is discrete with km = mπ/d. Finally, it is useful to choose
the normalization constant Am such that
1
d
Z d
0
dx um(x)um′(x) = δmm′,
(12)
resulting in Am =
√
2. This normalization implies that
the amplitude of the modes in a 1D resonator goes down
with the square root of the length d.
Using this normal mode decomposition in Eq. (7), the
Hamiltonian can now be expressed in the simpler form
H =
∞
X
m=0
Q2
m
2Cr
+ 1
2Crω2
mΦ2
m

,
(13)
where Cr = dc0 is the total capacitance of the resonator
and Qm = Cr ˙Φm the charge conjugate to Φm. We im-
mediately recognize this Hamiltonian to be a sum over
independent harmonic oscillators, cf. Eq. (1).
Following once more the quantization procedure of
Sec. II.A, the two conjugate variables Φm and Qm are
promoted to non-commuting operators
ˆΦm =
r
ℏZm
2
(ˆa†
m + ˆam),
(14)
ˆQm = i
r
ℏ
2Zm
(ˆa†
m −ˆam),
(15)
with Zm =
p
Lm/Cr the characteristic impedance of
mode m and L−1
m ≡Crω2
m. Using these expressions in
Eq. (13) immediately leads to the ﬁnal result
ˆH =
∞
X
m=0
ℏωmˆa†
mˆam,
(16)
with ωm = (m + 1)ω0 the mode frequency and ω0/2π =
v0/2d the fundamental frequency of the λ/2 transmission-
line resonator.
To simplify the discussion, we have assumed here that
the medium forming the resonator is homogenous. In
particular, we have ignored the presence of the input
and output port capacitors in the boundary condition
of Eq. (11). In addition to lowering the external quality
factor Qext, these capacitances modify the amplitude and
phase of the mode functions, as well as shift the mode
frequencies. In some contexts, it can also be useful to
introduce one or several Josephson junctions directly in
the center conductor of the resonator. As discussed in
Sec. II.D, this leads to a Kerr nonlinearity, −Kˆa†2ˆa2/2,
of the oscillator. Kerr nonlinear coplanar waveguide res-
onators have been used, for example, as near quantum-
limited linear ampliﬁers (Castellanos-Beltran et al., 2008),
bifurcation ampliﬁers (Metcalfe et al., 2007), and to study
phenomena such as quantum heating (Ong et al., 2013).
We discuss the importance of quantum-limited ampliﬁca-
tion for qubit measurement in Sec. V and applications of
the Kerr nonlinearity in the context of quantum optics in
Sec. VIII. A theoretical treatment of the resonator mode
functions, frequencies and Kerr nonlinearity in the pres-
ence of resonator inhomogeneities, including embedded
junctions, can be found in Bourassa et al. (2012) and is
discussed in Sec. III.D.
