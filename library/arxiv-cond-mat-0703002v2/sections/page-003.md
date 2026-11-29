---
doc_id: arxiv-cond-mat-0703002v2
doc_title: "Charge insensitive qubit design derived from the Cooper pair box"
section_id: page-003
section_title: "Page 3"
section_number: null
pages: 3-3
source_pdf: 0703002v2.pdf
source_sha256: d46c9a6a9e5a1c09
toc_source: undetermined
doc_brief: "Charge insensitive qubit design derived from the Cooper pair box — 21 sections: Page 1; Page 2; Page 3"
---
trolled by a gate electrode capacitively coupled to the
island such that ng = Qr/2e + CgVg/2e. Here Vg and
Cg denote the gate voltage and capacitance, respectively,
and Qr represents the environment-induced oﬀset charge.
The crucial modiﬁcation distinguishing the transmon
from the CPB is a shunting connection of the two super-
conductors via a large capacitance CB, accompanied by
a similar increase in the gate capacitance Cg. As shown
in Appendix A, the eﬀective Hamiltonian can be reduced
to a form identical to that of the CPB system [20],
ˆH = 4EC (ˆn −ng)2 −EJ cos ˆϕ.
(2.1)
It describes the eﬀective circuit of Fig. 1(a) in the ab-
sence of coupling to the transmission line (i.e. disregard-
ing the resonator mode modeled by Lr and Cr), and can
be obtained from an analysis of the full network of cross
capacitances as presented in Appendix A. The symbols
ˆn and ˆϕ denote the number of Cooper pairs transferred
between the islands and the gauge-invariant phase dif-
ference between the superconductors, respectively.
By
means of the additional capacitance CB, the charging
energy EC = e2/2CΣ (CΣ = CJ + CB + Cg) can be
made small compared to the Josephson energy. In con-
trast to the CPB, the transmon is operated in the regime
EJ ≫EC.
The qubit Hamiltonian, Eq. (2.1), can be solved ex-
actly in the phase basis in terms of Mathieu functions,
see e.g. Refs. [6, 16]. The eigenenergies are given by
Em(ng) = EC a2[ng+k(m,ng)](−EJ/2EC),
(2.2)
where aν(q) denotes Mathieu’s characteristic value, and
k(m, ng) is a function appropriately sorting the eigen-
values; see Appendix B for details. Plots for the lowest
three energy levels E0, E1, and E2, as a function of the
eﬀective oﬀset charge ng, are shown in Fig. 2 for several
values of EJ/EC. One clearly observes (i) that the level
anharmonicity depends on EJ/EC, and (ii) that the to-
tal charge dispersion decreases very rapidly with EJ/EC.
Both factors (i) and (ii) inﬂuence the operation of the
system as a qubit. The charge dispersion immediately
translates into the sensitivity of the system with respect
to charge noise. A suﬃciently large anharmonicity is re-
quired for selective control of the transitions, and the
eﬀective separation of the Hilbert space into the relevant
qubit part and the rest, H = Hq ⊕Hrest. In the follow-
ing sections, we systematically investigate these two fac-
tors and show that there exists an optimal range of the
ratio EJ/EC with suﬃcient anharmonicity and charge
noise sensitivity drastically reduced when compared to
the conventional CPB.
B.
The charge dispersion of the transmon
The sensitivity of a qubit to noise can often be opti-
mized by operating the system at speciﬁc points in pa-
rameter space. An example for this type of setup is the
FIG. 2: (Color online) Eigenenergies Em (ﬁrst three levels,
m = 0, 1, 2) of the qubit Hamiltonian (2.1) as a function of the
eﬀective oﬀset charge ng for diﬀerent ratios EJ/EC. Energies
are given in units of the transition energy E01, evaluated at
the degeneracy point ng = 1/2. The zero point of energy is
chosen as the bottom of the m = 0 level. The vertical dashed
lines in (a) mark the charge sweet spots at half-integer ng.
“sweet spot” exploited in CPBs [21]. In this case, the sen-
sitivity to charge noise is reduced by biasing the system
to the charge-degeneracy point ng = 1/2, see Fig. 2(a).
Since the charge dispersion has no slope there, linear
noise contributions cannot change the qubit transition
frequency. With this procedure, the unfavorable sensi-
tivity of CPBs to charge noise can be improved signiﬁ-
cantly, potentially raising T2 times from the nanosecond
to the microsecond range. Unfortunately, the long-time
stability of CPBs at the sweet spot still suﬀers from large
ﬂuctuations which drive the system out of the sweet spot
and necessitate a resetting of the gate voltage.
Here, we show that an increase of the ratio EJ/EC
leads to an exponential decrease of the charge dispersion
and thus a qubit transition frequency that is extremely
stable with respect to charge noise; see Fig. 2(d). In fact,
with suﬃciently large EJ/EC, it is possible to perform
experiments without any feedback mechanism locking the
system to the charge degeneracy point. In two recent ex-
periments using transmon qubits, very good charge sta-
bility has been observed in the absence of gate tuning
[22, 23].
Away from the degeneracy point, charge noise yields
ﬁrst order corrections to the energy levels of the transmon
and the sensitivity of the device to ﬂuctuations of ng
is directly related to the diﬀerential charge dispersion
∂Eij/∂ng, as we will show in detail below. Here Eij ≡
Ej −Ei denotes the energy separation between the levels
i and j.
As expected from a tight-binding treatment,
the dispersion relation Em(ng) is well approximated by
