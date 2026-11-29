---
doc_id: arxiv-1302.3288v1
doc_title: "The nitrogen-vacancy colour centre in diamond"
section_id: sec-011-36-ab-initio-calculations-of-the-nv--electronic
section_title: "Ab initio calculations of the NV- electronic structure"
section_number: 3.6
pages: 39-42
source_pdf: 1302.3288v1.pdf
source_sha256: 4943c7b34c8838fe
toc_source: outline
doc_brief: "The nitrogen-vacancy colour centre in diamond — The nitrogen-vacancy (NV) colour centre in diamond is an im- portant physical system for emergent quantum technologies, includ- ing quantum metrology"
---
ture
The vast majority of calculations have been performed using density func-
tional theory (DFT) or a variant.
The key idea of DFT is to avoid the
computational complexity of directly solving for the many-body electronic
wavefunction and instead solve for the simpler ground state electronic charge
density ρ(⃗r). This idea is supported by the fact that many quantities can
be expressed as functionals of ρ(⃗r). For instance, the ground state electronic
energy of a system can be described by the functional
E[ρ] = Ts[ρ] +
Z
V (⃗r)ρ(⃗r)d⃗r +
1
8πǫ0
Z ρ(⃗r)ρ(⃗r′)
|⃗r −⃗r′| d⃗rd⃗r′ + Eexact
xc
[ρ]
(7)
where Ts[ρ] is the (calculable) kinetic energy of the non-interacting system
of electrons with the same density, V (⃗r) is the electrostatic electron-nucleus
attraction energy, the third term is the electrostatic electron-electron repul-
sion energy and Eexact
xc
[ρ] is the exact, albeit unknown, exchange-correlation
functional that captures all of the remaining contributions to the total elec-
tronic energy. The non-interacting electronic Kohn-Sham system [166] with
the same density is useful as its wavefunction is simple, being typically given
by one or a few Slater determinants constructed from a set of Kohn-Sham
orbitals φi(⃗r), and as its kinetic energy Ts[ρ] captures a large part of the un-
known kinetic energy of the interacting system. The central approximation
that is made in the application of DFT is the selection of an approximate
exchange-correlation functional Eapprox
xc
[ρ], such as the Local Spin Density
Approximation functional or the Becke-Perdew functional. Then the appli-
cation of DFT proceeds by the minimisation of E[ρ] with respect to ρ by
varying the orthonormal φi(⃗r), thereby resulting in the approximate total
energy and charge density of the electronic ground state.
Time-dependent DFT aims to go beyond ground state properties, ob-
taining information on excited states through studying the response to a
time-dependent potential V (⃗r, t). However the analogue to Eapprox
xc
is more
complex and, being a more recent development, has been less studied. Al-
ternatively, Gunnarsson and Lundqvist [167] have shown that DFT can be
extended beyond the overall ground state to the lowest state of each distinct
spin and spatial symmetry, e.g. allowing estimates of the 1E, 1A1 and 3E
states in addition to 3A2 in the NV centre. However though Exc[ρ] should
39
Table 7: Summary of ab initio calculations of the NV−electronic structure.
The Method column details the calculation method (DFT: Density Func-
tional Theory, TD-DFT: Time Dependent DFT, CI: Conﬁguration Interac-
tion, CASSCF: Complete Active Space Self Consistent Field, DFT-MBPT:
Combined DFT and Many Body Perturbation Theory) and exchange-
correlation functional for DFT methods (LSDA: Linear Spin Density Ap-
proximation, BP: Becke-Perdew, PBE: Perdew-Burke-Ernzerhof, GGA: Gen-
eralised Gradient Approximation, HSE - Hartree-Fock hybrid).
The Size
column details the number of carbon atoms (clusters) or total number of
atoms (supercells) in the geometries employed. All energies (except for those
denoted) were calculated in the ground state nuclear equilibrium geometry.
State
Reference
Method
Geometry
Size
Energy (eV)
1E
Goss [55]
DFT-LSDA
Cluster
36
0.44
Gali [59]
DFT-LSDA
Supercell
512
∼0.9
Delaney [65]
DFT-BP
Cluster
42,284
0.422,0.482
CI
Cluster
42
0.629-0.644c
Ma [68]
DFT-MBPT
Supercell
256
0.40
1A1
Goss [55]
DFT-LSDA
Cluster
36
1.67
Gali [59]
DFT-LSDA
Supercell
512
∼0.0
Delaney [65]
DFT-BP
Cluster
42,284
2.096,2.028
CI
Cluster
42
2.060
Ma [68]
DFT-MBPT
Supercell
256
0.99
3E
Goss [55]
DFT-LSDA
Cluster
36
1.77a
Larrson [58]
DFT-BP
Cluster
163,284
1.847,1.867
Gali [59]
DFT-LSDA
Supercell
512
1.91
Hossain [62]
DFT-GGA
Supercell
256
1.912
Lin [61]
TD-DFT
Cluster
85,89,104
2.17b
CI
Cluster
85,89,104
2.66b
CASSCF
Cluster
85,89,104
2.53b
Gali [64]
DFT-PBE
Supercell
512
1.910
DFT-HSE
Supercell
512
2.213
Delaney [65]
DFT-BP
Cluster
42,284
1.270,1.898
CI
Cluster
42
1.932-1.958c
Ma [68]
DFT-MBPT
Supercell
256
2.32
1E′
Larrson [58]
DFT-BP
Cluster
163,284
2.277,2.296
Gali [59]
DFT-LSDA
Supercell
512
∼2.41
Ma [68]
DFT-MBPT
Supercell
256
2.25
aZPL energy; baverage over cluster sizes; csplit level due to Cs symmetry
40
then depend on the symmetry no prescription was given for this dependence,
and codes typically implement symmetry-independent Exc[ρ] which can lead
to nonsensical results (e.g. for atomic carbon [168]). Fortunately, as explained
by von Barth [168], symmetry-independent Exc give reasonable results for
states which reduce in the non-interacting system to single Slater determi-
nants of Kohn-Sham orbitals. Now in the NV centre, the 3A2 (ms = ±1) and
3E states can be approximately written as single Slater determinants, en-
abling e.g. Goss’s 1.77 eV estimate of the NV−3A2 →3E vertical excitation
energy [50, 55]. However each of the non-interacting 3A2 (ms = 0), 1E and
1A1 wavefunctions needs two determinants. This is a common issue whenever
two electrons are to be distributed between two orthogonal spatial orbitals,
here ex and ey. von Barth also proposed to apply DFT to calculate the en-
ergy expectation values of non-eigenstate single Slater determinants formed
from well-deﬁned mixtures of symmetries, such as
1
√
2(1Ey+3A2(ms = 0)) or
1
√
2(1A1−1Ex). The energies of these orthogonal mixtures will give an average
of the desired energies of the components, and given the 3A2 energy those
of 1E and 1A1 follow. von Barth’s procedure has been applied a number
of times in calculations of the NV−centre’s electronic structure and, if the
calculation performed by Gali et al [59] is ignored, von Barth’s procedure has
enabled the intermediate singlet states to be correctly energetically ordered
by DFT calculations [55, 65].
The Conﬁguration Interaction (CI) method is a more rigorous means of
calculating the energies of excited states than DFT. CI attempts to directly
solve for the many-body wavefunction of each electronic state by expanding
the state in terms of the many Slater determinants formed from an expansive
basis of single electron orbitals. The method therefore avoids the inherent
restrictions of DFT and can in theory calculate the energy of any excited
state at the cost of a signiﬁcant increase in the required computational re-
sources. Consequently, CI calculations are currently limited to small cluster
models where the conﬁnement of the defect wavefunction potentially per-
turbs the calculated energies. Indeed, the eﬀects of conﬁnement are believed
responsible for 1A1 being predicted to have higher energy than 3E in the CI
calculation performed by Delaney et al [65] because the 3E energy was found
to be dependent on cluster size. The CI calculation performed by Delaney
et al obtained the correct ordering of the intermediate singlet levels, thereby
resolving the disagreement in the orderings estimated by applications of von
Barth’s DFT procedure. The correct ordering of the intermediate singlets
states has also been obtained using various quantum chemical methods em-
ployed by Zyubin et al [60] and post-DFT methods employed by Ma et al
[68].
41
The complementary nature of the diﬀerent theoretical methods and ex-
periment is clear in how the results of the current calculations support the
ordering the centre’s electronic states inferred from the molecular model [46]
and experiment [165]. Furthermore, ab initio calculations have provided a
direct means to conﬁrm the structure of the NV centre, its charge states, and
aspects of the molecular model, such as the number and symmetry of MOs
associated with the centre within the diamond bandgap.
It is important to note in interpreting the calculated energies of table 7
that they correspond to the energies of the electronic states in the ground
state nuclear equilibrium coordinates (i.e. vertical excitation energies) and
are not directly related to the observed optical and infrared ZPLs. To repro-
duce the ZPL energies, the Stokes and anti-Stokes shifts associated with the
correlated relaxations of nuclear coordinates with electronic transitions must
be considered. These shifts, alongside the other observed vibronic eﬀects in
the NV centre, will be discussed in the next section.
