---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-005-b-2d-resonators
section_title: "B 2D resonators"
section_number: null
pages: 5-7
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
Quantum harmonic oscillators come in many shapes and
sizes, the LC oscillator being just one example. Other
types of harmonic oscillators that feature centrally in
circuit QED are microwave resonators where the elec-
tromagnetic ﬁeld is conﬁned either in a planar, essen-
tially two-dimensional structure (2D resonators) or in a
three-dimensional volume (3D resonators). The boundary
conditions imposed by the geometry of these diﬀerent
resonators lead to a discretization of the electromagnetic
ﬁeld into a set of modes with distinct frequencies, where
each mode can be thought of as an independent harmonic
oscillator. Conversely (especially for the 2D case) one can
think of these modes as nearly dissipationless acoustic
plasma modes of superconductors.
Early experiments in circuit QED were motivated by the
observation of large quality factors in coplanar waveguide
(b)
(c)
(a)
s
t
w
E
B
0
10
20
30
Frequency (GHz)
0.0
0.5
1.0
Transmission, |S21|
d
s
w
FIG. 2 (a) Schematic layout of a λ/2 coplanar waveguide
resonator of length d, center conductor width w, ground plane
separation s, together with its capacitively coupled input
and output ports.
The cosine shape of the second mode
function (m = 1) is illustrated with pink arrows. Also shown
is the equivalent lumped element circuit model.
Adapted
from Blais et al. (2004). (b) Cross-section cut of the coplanar
waveguide resonator showing the substrate (dark blue), the
two ground planes and the center conductor (light blue) as well
as schematic representations of the E and B ﬁeld distributions.
(c) Transmission versus frequency for an overcoupled resonator.
The ﬁrst three resonances of frequencies fm = (m + 1)f0
are illustrated with f0 = v0/2d ∼10 GHz and linewidth
κm/2π = fm/Q.
resonators in experiments for radiation detectors (Day
et al., 2003) and by the understanding of the importance
of presenting a clean electromagnetic environment to the
qubits. Early circuit QED experiments were performed
with these 2D coplanar waveguide resonators (Wallraﬀ
et al., 2004), which remains one of the most commonly
used architectures today.
A coplanar waveguide resonator consist of a coplanar
waveguide of ﬁnite length formed by a center conductor
of width w and thickness t, separated on both sides by a
distance s from a ground plane of the same thickness, see
Fig. 2(a) (Pozar, 2012; Simons, 2001). Both conductors
are typically deposited on a low-loss dielectric substrate of
permittivity ε and thickness much larger than the dimen-
sions w, s, t. This planar structure acts as a transmission
line along which signals are transmitted in a way analo-
gous to a conventional coaxial cable. As in a coaxial cable,
the coplanar waveguide conﬁnes the electromagnetic ﬁeld
to a small volume between its center conductor and the
ground, see Fig. 2(b). The dimensions of the center con-
ductor, the gaps, and the thickness of the dielectric are
chosen such that the ﬁeld is concentrated between the
center conductor and ground, and radiation in other direc-
tions is minimized. This structure supports a quasi-TEM
mode (Wen, 1969), with the electromagnetic ﬁeld partly
in the dielectric substrate and in the vacuum (or other
dielectric) above the substrate, and with the largest con-
centration in the gaps between the center conductor and
the ground planes. In practice, the coplanar waveguide
can be treated as an essentially dispersion-free, linear
dielectric medium. Ideally, the loss of coplanar waveg-
uides is only limited by the conductivity of the center
conductor and the ground plane, and by the loss tangent
of the dielectric. To minimize losses, superconducting
metals such as aluminum, niobium or niobium titanium
nitride (NbTiN), are used in combination with dielectrics
of low loss tangent, such as sapphire or high-resistivity
silicon.
Similarly to the lumped LC oscillator, the electromag-
netic properties of a coplanar waveguide resonator are de-
scribed by its characteristic impedance Zr =
p
l0/c0 and
the speed of light in the waveguide v0 = 1/√l0c0, where
we have introduced the capacitance to ground c0 and in-
ductance l0 per unit length (Simons, 2001). Typical values
of these parameters are Zr ∼50 Ωand v0 ∼1.3×108 m/s,
or about a third of the speed of light in vacuum (G¨oppl
et al., 2008). For a given substrate, metal thickness and
center conductor width, the characteristic impedance can
be adjusted by varying the parameters w, s and t of the
waveguide (Simons, 2001). In the coplanar waveguide
geometry, transmission lines of constant impedance Zr
can therefore be realized for varying center conductor
width w by keeping the ratio of w/s close to a constant
(Simons, 2001). This allows the experimenter to fabricate
a device with large w at the edges for convenient inter-
facing, and small w away from the edges to minimize the
mode volume or simply for miniaturization.
A resonator is formed from a coplanar waveguide by
imposing boundary conditions of either zero current or
zero voltage at the two endpoints separated by a distance
d. Zero current is achieved by micro-fabricating a gap in
the center conductor (open boundary), while zero volt-
age can be achieved by grounding an end point (shorted
boundary). A resonator with open boundary conditions
at both ends, as illustrated in Fig. 2(a), has a fundamental
frequency f0 = v0/2d with harmonics at fm = (m + 1)f0,
and is known as a λ/2 resonator. On the other hand, λ/4
resonators with fundamental frequency f0 = v0/4d are
obtained with one open end and one grounded end.
A typical example is a λ/2 resonator of length 1.0 cm
and speed of light 1.3 × 108 m/s corresponding to a fun-
damental frequency of 6.5 GHz. This coplanar waveguide
geometry is very ﬂexible and a large range of frequen-
cies can be achieved. In practice, however, the useful
frequency range is restricted from above by the supercon-
ducting gap of the metal from which the resonator is made
(82 GHz for aluminum). Above this energy, losses due to
quasiparticles increase dramatically. Low frequency res-
onators can be made by using long, meandering, coplanar
waveguides. For example, in Sundaresan et al. (2015), a
resonator was realized with a length of 0.68 m and a fun-
damental frequency of f0 = 92 MHz. With this frequency
corresponding to a temperature of 4.4 mK, the low fre-
quency modes of such long resonators are, however, not in
the vacuum state. Indeed, according to the Bose-Einstein
distribution, the thermal occupation of the fundamental
mode frequency at 10 mK is ¯nκ = 1/(ehf0/kBT −1) ∼1.8.
Typical circuit QED experiments rather work with res-
onators in the range of 5–15 GHz where, conveniently,
microwave electronics is well developed.
As already mentioned, entering the quantum regime for
a given mode m requires more than ℏωm ≫kBT. It is
also important that the linewidth κm be small compared
to the mode frequency ωm. As for the LC oscillator, the
linewidth can be expressed in terms of the quality factor
Qm of the resonator mode as κm = ωm/Qm. An expres-
sion for the linewidth in terms of circuit parameters is
given in Sec. IV. There are multiple sources of losses and
it is common to distinguish between internal losses due
to coupling to uncontrolled degrees of freedom (dielec-
tric and conductor losses at the surfaces and interfaces,
substrate dielectric losses, non-equilibrium quasiparticles,
vortices, two-level ﬂuctuators. . . ) and external losses due
to coupling to the input and output ports used to couple
signals in and out of the resonator (G¨oppl et al., 2008).
In terms of these two contributions, the total dissipation
rate of mode m is κm = κext,m + κint,m and the total,
or loaded, quality factor of the resonator is therefore
QL,m = (Q−1
ext,m + Q−1
int,m)−1. It is always advantageous
to maximize the internal quality factor and much eﬀort
have been invested in improving resonator fabrication
such that values of Qint ∼105 are routinely achieved. A
dominant source of internal losses in superconducting res-
onators at low power are believed to be two-level systems
(TLSs) that reside in the bulk dielectric, in the metal sub-
strate, and in the metal-vacuum and substrate-vacuum
interfaces where the electric ﬁeld is large (Sage et al.,
2011; Wang et al., 2015). Internal quality factors over
106 can be achieved by careful fabrication minimizing the
occurrence of TLSs and by etching techniques to avoid
substrate-vacuum interfaces in regions of high electric
ﬁelds (Bruno et al., 2015; Calusine et al., 2018; Megrant
et al., 2012; Vissers et al., 2010).
On the other hand, the external quality factor can
be adjusted by designing the capacitive coupling at the
open ends of the resonator to input/output transmission
lines. In coplanar waveguide resonators, these input and
output coupling capacitors are frequently chosen either as
a simple gap of a deﬁned width in the center conductor,
as illustrated in Fig. 2(a), or formed by interdigitated
capacitors (G¨oppl et al., 2008). The choice Qext ≪Qint
corresponding to an ‘overcoupled’ resonator is ideal for
fast qubit measurement, which is discussed in more detail
in Sec. V. On the other hand, undercoupled resonators,
Qext ≫Qint, where dissipation is only limited by internal
losses which are kept as small as possible, can serve as
quantum memories to store microwave photons for long
times. Using diﬀerent modes of the same resonator (Leek
et al., 2010), or combinations of resonators (Johnson et al.,
2010; Kirchmair et al., 2013), both regimes of high and
low external losses can also be combined in the same
circuit QED device. A general approach to describe losses
in quantum systems is described in Sec. IV.
Finally, the magnitude of the vacuum ﬂuctuations of the
electric ﬁeld in coplanar waveguide resonators is related
to the mode volume. While the longitudinal dimension
of the mode is limited by the length of the resonator,
which also sets the fundamental frequency d ∼λ/2, the
transverse dimension can be adjusted over a broad range.
Commonly chosen transverse dimensions are on the order
of w ∼10 µm and s ∼5 µm (Wallraﬀet al., 2004). If
desired, the transverse dimension of the center conductor
may be reduced to the sub-micron scale, up to a limit
set by the penetration depth of the superconducting thin
ﬁlms which is typically of the order of 100 to 200 nm.
When combining the typical separation s ∼5 µm with the
magnitude of the voltage ﬂuctuations ∆V0 ∼1 µV already
expected from the discussion of the LC circuit, we ﬁnd
that the zero-point electric ﬁeld in coplanar resonator can
be as large as ∆E0 = ∆V0/s ∼0.2 V/m. This is at least
two orders of magnitude larger than the typical amplitude
of ∆E0 in the 3D cavities used in cavity QED (Haroche
and Raimond, 2006). As will become clear later, together
with the large size of superconducting artiﬁcial atoms, this
will lead to the very large light-matter coupling strengths
which are characteristic of circuit QED.
