---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-008-d-the-transmon-artificial-atom
section_title: "D The transmon artificial atom"
section_number: null
pages: 9-12
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
Although the oscillators discussed in the previous sec-
tion can be prepared in their quantum mechanical ground
state, it is challenging to observe clear quantum behavior
with such linear systems. Indeed, harmonic oscillators are
always in the correspondence limit and some degree of non-
linearity is therefore essential to encode and manipulate
quantum information in these systems (Leggett, 1984a).
Fortunately, superconductivity allows to introduce non-
linearity in quantum electrical circuits while avoiding
losses. Indeed, the Josephson junction is a nonlinear cir-
cuit element that is compatible with the requirements
for very high quality factors and operation at millikelvin
temperatures. The physics of these junctions was ﬁrst un-
derstood in 1962 by Brian Josephson, then a 22-year-old
PhD candidate (Josephson, 1962; McDonald, 2001).
Contrary to expectations (Bardeen, 1962), Josephson
showed that a dissipationless current, i.e. a supercurrent,
could ﬂow between two superconducting electrodes sep-
arated by a thin insulating barrier. More precisely, he
showed that this supercurrent is given by I = Ic sin ϕ,
where Ic is the junction’s critical current and ϕ the phase
diﬀerence between the superconducting condensates on
either sides of the junction (Tinkham, 1996). The critical
current, whose magnitude is determined by the junction
size and material parameters, is the maximum current
that can be supported before Cooper pairs are broken.
Once this happens, dissipation kicks in and a ﬁnite voltage
develops across the junction accompanied by a resistive
current. Clearly, operation in the quantum regime re-
quires currents well below this critical current. Josephson
also showed that the time dependence of the phase dif-
ference ϕ is related to the voltage across the junction
according to dϕ/dt = 2πV/Φ0, with Φ0 = h/2e the ﬂux
quantum. It is useful to write this expression as ϕ(t) =
2πΦ(t)/Φ0 (mod 2π) = 2π
R
dt′ V (t′)/Φ0 (mod 2π), with
Φ(t) the ﬂux variable already introduced in Sec. II.A.
The mod 2π in the previous equalities takes into account
the fact that the superconducting phase ϕ is a compact
variable on the unit circle, ϕ = ϕ + 2π, while Φ can take
arbitrary real values.
Taken together, the two Josephson relations make it
clear that a Josephson junction relates current I to ﬂux Φ.
This is akin to a geometric inductance whose constitutive
relation Φ = LI also links these two quantities. For this
reason, it is useful to deﬁne the Josephson inductance
LJ(Φ) =
 ∂I
∂Φ
−1
= Φ0
2πIc
1
cos(2πΦ/Φ0).
(18)
In contrast to geometric inductances, LJ depends on the
ﬂux. As a result, when operated below the critical current,
the Josephson junction can be thought of as a nonlinear
inductor.
Replacing the geometric inductance L of the LC os-
cillator discussed in Sec. II.A by a Josephson junction,
as in Fig. 5(b), therefore renders the circuit nonlinear.
In this situation, the energy levels of the circuit are no
longer equidistant. If the nonlinearity and the quality
factor of the junction are large enough, the energy spec-
trum resembles that of an atom, with well-resolved and
nonuniformly spread spectral lines. We therefore often
refer to this circuit as an artiﬁcial atom (Clarke et al.,
1988). In many situations, and as is the focus of much
of this review, we can furthermore restrict our attention
to only two energy levels, typically the ground and ﬁrst
excited states, forming a qubit.
To make this discussion more precise, it is useful to see
how the Hamiltonian of the circuit of Fig. 5(b) is modiﬁed
by the presence of the Josephson junction taking the place
of the linear inductor. While the energy stored in a linear
inductor is E =
R
dt V (t)I(t) =
R
dt (dΦ/dt)I = Φ2/2L,
where we have used Φ = LI in the last equality, the
energy of the nonlinear inductance rather takes the form
E = Ic
Z
dt
dΦ
dt

sin
 2π
Φ0
Φ

= −EJ cos
 2π
Φ0
Φ

,
(19)
with EJ = Φ0Ic/2π the Josephson energy. This quantity
is proportional the rate of tunnelling of Cooper pairs
across the junction. Taking into account this contribution,
the quantized Hamiltonian of the capacitively shunted
Josephson junction therefore reads (see Appendix A)
ˆHT = ( ˆQ −Qg)2
2CΣ
−EJ cos
 2π
Φ0
ˆΦ

= 4EC(ˆn −ng)2 −EJ cos ˆϕ.
(20)
In this expression, CΣ = CJ +CS is the total capacitance,
including the junction’s capacitance CJ and the shunt
−2
0
2
ϕ
Φx
CS
EJ
EC
|g
|e
|f
ωq
V (ϕ) (arb. units)
(a)
(b)
(c)
FIG. 5
(a) Cosine potential well of the transmon qubit (full
line) compared to the quadratic potential of the LC oscillator
(dashed lines). The spectrum of the former as eigenstates
labelled {|g⟩, |e⟩, |f⟩, |h⟩. . .} and is characterized by an anhar-
monicity −EC. (b) Circuit for the ﬁxed-frequency transmon
qubit. The square with a cross represents a Josephson junction
with Josephson energy EJ and junction capacitance CJ. (c)
By using a SQUID rather than a single junction, the frequency
of the transmon qubit becomes ﬂux tunable.
capacitance CS. In the second line, we have deﬁned the
charge number operator ˆn = ˆQ/2e, the phase operator
ˆϕ = (2π/Φ0)ˆΦ (mod 2π) and the charging energy EC =
e2/2CΣ. We have also included a possible oﬀset charge
ng = Qg/2e due to capacitive coupling of the transmon
to external charges. The oﬀset charge can arise from
spurious unwanted degrees of freedom in the transmon’s
environment or from an external gate voltage Vg = Qg/Cg.
As we show below, the choice of EJ and EC is crucial in
determining the system’s sensitivity to the oﬀset charge.
The spectrum of ˆHT is controlled by the ratio EJ/EC,
with diﬀerent values of this ratio corresponding to dif-
ferent types of superconducting qubits; see for example
the reviews (Clarke and Wilhelm, 2008; Kjaergaard et al.,
2019; Makhlin et al., 2001; Zagoskin and Blais, 2007). Re-
gardless of the parameter regime, one can always express
the Hamiltonian in the diagonal form ˆH = P
j ℏωj|j⟩⟨j|
in terms of its eigenfrequencies ωj and eigenstates |j⟩.
In the literature, two notations are commonly used to
label these eigenstates: {|g⟩, |e⟩, |f⟩, |h⟩. . .} and, when
there is not risk of confusion with resonator Fock states,
{|0⟩, |1⟩, |2⟩. . .}. Depending on the context, we will use
both notation in this review. Figure 6 shows the energy
diﬀerence ωj −ω0 for the three lowest energy levels for
diﬀerent ratios EJ/EC as obtained from numerical diago-
nalization of Eq. (20). If the charging energy dominates,
EJ/EC < 1, the eigenstates of the Hamiltonian are ap-
proximately given by eigenstates of the charge operator,
|j⟩≃|n⟩, with ˆn|n⟩= n|n⟩. In this situation, a change
in gate charge ng has a large impact on the transition
frequency of the device. As a result, unavoidable charge
ﬂuctuations in the circuit’s environment lead to corre-
sponding ﬂuctuations in the qubit transition frequency
−1
0
1
ng
0.0
2.5
5.0
7.5
10.0
Energy (GHz)
−1
0
1
ng
−1
0
1
ng
EJ/EC = 2
EJ/EC = 10
EJ/EC = 50
FIG. 6 Frequency diﬀerence ωj −ω0 for the ﬁrst three energy
levels of the transmon Hamiltonian obtained from numeri-
cal diagonalization of Eq. (20) expressed in the charge basis
{|n⟩} for diﬀerent EJ/EC ratios and a ﬁxed plasma frequency
ωp/2π = 5 GHz. For large values of EJ/EC the energy levels
become insensitive to the oﬀset charge ng.
and consequently to dephasing.
To mitigate this problem, a solution is to work in the
transmon regime where the ratio EJ/EC is large (Koch
et al., 2007; Schreier et al., 2008). Typical values are
EJ/EC ∼20 −80. In this situation, the charge degree of
freedom is highly delocalized due to the large Josephson
energy. For this reason, and as clearly visible in Fig. 6(c),
the ﬁrst energy levels of the device become essentially
independent of the the gate charge. It can in fact be
shown that the charge dispersion, which describes the
variation of the energy levels with gate charge, decreases
exponentially with EJ/EC in the transmon regime (Koch
et al., 2007). The net result is that the coherence time
of the device is much larger than at small EJ/EC. How-
ever, as is also clear from Fig. 6, the price to pay for
this increased coherence is the reduced anharmonicity of
the transmon, anharmonicity that is required to control
the qubit without causing unwanted transitions to higher
excited states. Fortunately, while charge dispersion is
exponentially small with EJ/EC, the loss of anharmonic-
ity has a much weaker dependence on this ratio given by
∼(EJ/EC)−1/2. As will be discussed in more detail in
Sec. VII, because of the gain in coherence, the reduction
in anharmonicity is not an impediment to controlling the
transmon state with high ﬁdelity.
While the variance of the charge degree of freedom
is large when EJ/EC ≫1, the variance of its conju-
gate variable ˆϕ is correspondingly small, with ∆ˆϕ =
p
⟨ˆϕ2⟩−⟨ˆϕ⟩2 ≪1. In this situation, it is instructive to
rewrite Eq. (20) as
ˆHT = 4ECˆn2 + 1
2EJ ˆϕ2 −EJ

cos ˆϕ + 1
2 ˆϕ2

,
(21)
the ﬁrst two terms corresponding to an LC circuit of
capacitance CΣ and inductance E−1
J (Φ0/2π)2, the linear
part of the Josephson inductance Eq. (18).
We have
dropped the oﬀset charge ng in Eq. (21) on the basis
that the frequency of the relevant low-lying energy levels
is insensitive to this parameter. Importantly, although
these energies are not sensitive to variations in ng, it is
still possible to use an external oscillating voltage source
to cause transition between the transmon states. We
come back to this later. The last term of Eq. (21) is the
nonlinear correction to this harmonic potential which, for
EJ/EC ≫1 and therefore ∆ˆϕ ≪1 can be truncated to
its ﬁrst nonlinear correction
ˆHq = 4ECˆn2 + 1
2EJ ˆϕ2 −1
4!EJ ˆϕ4.
(22)
As expected from the above discussion, the transmon is
thus a weakly anharmonic oscillator. Note that in this
approximation, the phase ˆϕ is treated as a continuous
variable with eigenvalues extending to arbitrary real val-
ues, rather than enforcing 2π-periodicity. This is allowed
as long as the device is in a regime where ˆϕ is suﬃciently
localized, which holds for low-lying energy eigenstates in
the transmon regime with EJ/EC ≫1.
Following the previous section, it is then useful to
introduce creation and annihilation operators chosen to
diagonalize the ﬁrst two terms of Eq. (22). Denoting these
operators ˆb† and ˆb, in analogy to Eq. (4) we have
ˆϕ =
2EC
EJ
1/4
(ˆb† + ˆb),
(23)
ˆn = i
2
 EJ
2EC
1/4
(ˆb† −ˆb).
(24)
This form makes it quite clear that ﬂuctuations of the
phase ˆϕ decrease with EJ/EC, while the reverse is true
for the conjugate charge ˆn. Using these expressions in
Eq. (22) ﬁnally leads to1
ˆHq =
p
8ECEJˆb†ˆb −EC
12 (ˆb† + ˆb)4
≈ℏωqˆb†ˆb −EC
2
ˆb†ˆb†ˆbˆb,
(25)
where ℏωq = √8ECEJ −EC. In the second line, we have
kept only terms that have the same number of creation
and annihilation operators. This is reasonable because,
in a frame rotating at ωq, any terms with an unequal
number of ˆb and ˆb† will be oscillating. If the frequency
of these oscillations is larger than the prefactor of the
oscillating term, then this term rapidly averages out and
can be neglected (Cohen-Tannoudji et al., 1977). This
rotating-wave approximation (RWA) is valid here if ℏωq ≫
EC/4, an inequality that is easily satisﬁed in the transmon
regime.
1 The approximate Hamiltonian Eq. (25) is not bounded from below
– an artefact of the truncation of the cosine operator. Care should
therefore be taken when using this form, and it should strictly
speaking only be used in a truncated subspace of the original
Hilbert space.
The particular combination ωp = √8ECEJ/ℏis known
as the Josephson plasma frequency and corresponds to
the frequency of small oscillations of the eﬀective particle
of mass C at the bottom of a well of the cosine potential
of the Josephson junction. In the transmon regime, this
frequency is renormalized by a ‘Lamb shift’ equal to the
charging energy EC such that ωq = ωp −EC/ℏis the tran-
sition frequency between ground and ﬁrst excited state.
Finally, the last term of Eq. (25) is a Kerr nonlinearity,
with EC/ℏplaying the role of Kerr frequency shift per
excitation of the nonlinear oscillator (Walls and Milburn,
2008). To see this even more clearly, it can be useful
to rewrite Eq. (25) as Hq = ℏ˜ωq(ˆb†ˆb)ˆb†ˆb, where the fre-
quency ˜ωq(ˆb†ˆb) = ωq −EC(ˆb†ˆb−1)/2ℏof the oscillator is a
decreasing function of the excitation number ˆb†ˆb. Consid-
ering only the ﬁrst few levels of the transmon, this simply
means that the e–f transition frequency is smaller by EC
than the g–e transition frequency, see Fig. 5(a). In other
words, in the regime of validity of the approximation made
to obtain Eq. (22), the anharmonicity of the transmon is
−EC with a typical value of EC/h ∼100–400 MHz (Koch
et al., 2007). Corrections to the anharmonicity from −EC
can be obtained numerically or by keeping higher-order
terms in the expansion of Eq. (22).
While the nonlinearity EC/ℏis small with respect to the
oscillator frequency ωq, it is in practice much larger than
the spectral linewidth that can routinely be obtained for
these artiﬁcial atoms and can therefore easily be spectrally
resolved. As a result, and in contrast to more traditional
realizations of Kerr nonlinearities in quantum optics, it is
possible with superconducting quantum circuits to have
a large Kerr nonlinearity even at the single-photon level.
Some of the many implications of this observation will be
discussed further in this review. For quantum information
processing, the presence of this nonlinearity is necessary
to address only the ground and ﬁrst excited state without
unwanted transition to other states. In this case, the
transmon acts as a two-level system, or qubit. However,
it is important to keep in mind that the transmon is a
multilevel system and that it is often necessary to include
higher levels in the description of the device to quantita-
tively explain experimental observations. These higher
levels can also be used to considerable advantage in some
cases (Elder et al., 2020; Ma et al., 2019; Reinhold et al.,
2019; Rosenblum et al., 2018).
