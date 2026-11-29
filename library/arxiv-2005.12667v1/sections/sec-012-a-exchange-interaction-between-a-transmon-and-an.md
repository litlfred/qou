---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-012-a-exchange-interaction-between-a-transmon-and-an
section_title: "A Exchange interaction between a transmon and an oscillator"
section_number: null
pages: 13-14
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
oscillator
Having introduced the two main characters of this re-
view, the quantum harmonic oscillator and the transmon
artiﬁcial atom, we are now ready to consider their in-
teraction. Because of their large size coming from the
requirement of having a low charging energy (large capaci-
tance), transmon qubits can very naturally be capacitively
coupled to microwave resonators, see Fig. 7 for schematic
representations. With the resonator taking the place of
the classical voltage source Vg, capacitive coupling to a
resonator can be introduced in the transmon Hamilto-
nian Eq. (20) with a quantized gate voltage ng →−ˆnr,
representing the charge bias of the transmon due to the
resonator (the choice of sign is simply a common con-
vention in the literature that we will adopt here, see
Appendix A). The Hamiltonian of the combined system
is therefore (Blais et al., 2004)
ˆH = 4EC(ˆn + ˆnr)2 −EJ cos ˆϕ −
X
m
ℏωmˆa†
mˆam,
(29)
where ˆnr = P
m ˆnm with ˆnm = (Cg/Cm) ˆQm/2e the con-
tribution to the charge bias due to the mth resonator
mode. Here, Cg is the gate capacitance and Cm the as-
sociated resonator mode capacitance. To simplify these
expressions, we have assumed here that Cg ≪CΣ, Cm.
A derivation of the Hamiltonian of Eq. (29) that goes
beyond the simple replacement of ng by −ˆnr and without
the above assumption can be found in Appendix A for
the case of a single LC oscillator coupled to the transmon.
Assuming that the transmon frequency is much closer
to one of the resonator modes than all the other modes,
say |ω0 −ωq| ≪|ωm −ωq| for m ≥1, we truncate the
(b)
(c)
λ/4
E
Cg
(a)
∼300 µm
d ∼1 cm
FIG. 7 Schematic representation of a transmon qubit (green)
coupled to (a) a 1D transmission-line resonator, (b) a lumped-
element LC circuit and (c) a 3D coaxial cavity. Panel (a) is
adapted from Blais et al. (2004) and panel (c) from Reagor
et al. (2016).
sum over m in Eq. (29) to a single term. In this single-
mode approximation, the Hamiltonian reduces to a single
oscillator of frequency denoted ωr coupled to a transmon.
It is interesting to note that, regardless of the physical
nature of the oscillator—for example a single mode of a
2D or 3D resonator—it is possible to represent this Hamil-
tonian with an equivalent circuit where the transmon is
capacitively coupled to an LC oscillator as illustrated in
Fig. 7(b). This type of formal representation of complex
geometries in terms of equivalent lumped element circuits
is generally known as “black-box quantization” (Nigg
et al., 2012), and is explored in more detail in Sec. III.D.
As will be discussed in Sec. IV.E, there are many situations
of experimental relevance where ignoring the multi-mode
nature of the resonator leads to inaccurate predictions.
Using the creation and annihilation operators intro-
duced in the previous section, in the single-mode approxi-
mation Eq. (29) reduces to 3
ˆH ≈ℏωrˆa†ˆa + ℏωqˆb†ˆb −EC
2
ˆb†ˆb†ˆbˆb
−ℏg(ˆb† −ˆb)(ˆa† −ˆa),
(30)
3 One might worry about the term ˆn2
r arising from Eq. (29). How-
ever, this term can be absorbed in the charging energy term of
the resonator mode, see Eq. (1), and therefore leads to a renor-
malization of the resonator frequency which we omit here for
simplicity. See Eqs. (A9) and (A10) for further details.
where ωr is the frequency of the mode of interest and
g = ωr
Cg
CΣ
 EJ
2EC
1/4 r
πZr
RK
,
(31)
the oscillator-transmon, or light-matter, coupling con-
stant. Here, Zr is the characteristic impedance of the
resonator mode and RK = h/e2 ∼25.8 kΩthe resis-
tance quantum. The above Hamiltonian can be simpliﬁed
further in the experimentally relevant situation where
the coupling constant is much smaller than the system
frequencies, |g| ≪ωr, ωq. Invoking the rotating-wave
approximation, it simpliﬁes to
ˆH ≈ℏωrˆa†ˆa + ℏωqˆb†ˆb −EC
2
ˆb†ˆb†ˆbˆb
+ ℏg(ˆb†ˆa + ˆbˆa†).
(32)
As
can
be
seen
from
Eq.
(24),
the
prefactor
(EJ/2EC)1/4 in Eq. (31) is linked to the size of charge
ﬂuctuations in the transmon. By introducing a length
scale l corresponding to the distance a Cooper pair trav-
els when tunneling across the transmon’s junction, it
is tempting to interpret Eq. (31) as ℏg = d0E0 with
d0 = 2el(EJ/32EC)1/4 the dipole moment of the trans-
mon and E0 = (ωr/l)(Cg/CΣ)
p
ℏZr/2 the resonator’s
zero-point electric ﬁeld as seen by the transmon. Since
these two factors can be made large, especially so in the
transmon regime where d0 ≫2el, the electric-dipole in-
teraction strength g can be made very large, much more
so than with natural atoms in cavity QED. It is also
instructive to express Eq. (31) as
g = ωr
Cg
CΣ
 EJ
2EC
1/4 r
Zr
Zvac
√
2πα,
(33)
where α = Zvac/2RK is the ﬁne-structure constant and
Zvac =
p
µ0/ϵ0 ∼377 Ωthe impedance of vacuum with
ϵ0 the vacuum permittivity and µ0 the vacuum perme-
ability (Devoret et al., 2007). To ﬁnd α here should not
be surprising because this quantity characterizes the in-
teraction between the electromagnetic ﬁeld and charged
particles. Here, this interaction is reduced by the fact that
both Zr/Zvac and Cg/CΣ are smaller than unity. Very
large couplings can nevertheless be achieved by working
with large values of EJ/EC or, in other words, in the
transmon regime. Large g is therefore obtained at the
expense of reducing the transmon’s relative anharmonic-
ity −EC/ℏωq ≃−
p
EC/8EJ. We note that the coupling
can be increased by boosting the resonator’s impedance,
something that can be realized, for example, by replacing
the resonator’s center conductor with a junction array
(Andersen and Blais, 2017; Stockklauser et al., 2017).
Apart from a change in the details of the expression of
the coupling g, the above discussion holds for transmons
coupled to lumped, 2D or 3D resonators. Importantly, by
going from 2D to 3D, the resonator mode volume is made
signiﬁcantly larger leading to an important reduction in
the vacuum ﬂuctuations of the electric ﬁeld.
As ﬁrst
demonstrated in Paik et al. (2011), this can be made
without change in the magnitude of g simply by making
the transmon larger thereby increasing its dipole moment.
As illustrated in Fig. 7(c), the transmon then essentially
becomes an antenna that is optimally placed within the
3D resonator to strongly couple to one of the resonator
modes.
To strengthen the analogy with cavity QED even fur-
ther, it is useful to restrict the description of the transmon
to its ﬁrst two levels. This corresponds to making the
replacements ˆb† →ˆσ+ = |e⟩⟨g| and ˆb →ˆσ−= |g⟩⟨e|
in Eq. (30) to obtain the well-known Jaynes-Cummings
Hamiltonian (Blais et al., 2004; Haroche and Raimond,
2006)
ˆHJC = ℏωrˆa†ˆa + ℏωq
2 ˆσz + ℏg(ˆa†ˆσ−+ ˆaˆσ+),
(34)
where we use the convention ˆσz = |e⟩⟨e|−|g⟩⟨g|. The last
term of this Hamiltonian describes the coherent exchange
of a single quantum between light and matter, here real-
ized as a photon in the oscillator or an excitation of the
transmon.
