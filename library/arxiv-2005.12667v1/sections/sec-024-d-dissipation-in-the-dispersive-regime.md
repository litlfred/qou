---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-024-d-dissipation-in-the-dispersive-regime
section_title: "D Dissipation in the dispersive regime"
section_number: null
pages: 23-24
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
We now turn to a description of dissipation for the
coupled transmon-resonator system of Sec. III. Assum-
ing that the transmon and the resonator are coupled to
independent baths as illustrated in Fig. 13, the master
equation for this composite system is (taking ¯nκ,γ →0
for simplicity)
˙ρ = −i[ ˆH, ρ] + κD[ˆa]ρ + γD[ˆb]ρ
+ 2γϕD[ˆb†ˆb]ρ,
(81)
where ρ is now a density matrix for the total system, and
ˆH describes the coupled system as in Eq. (32). Impor-
tantly, the above expression is only valid at small values
of g/(ωr, ωq). This is because energy decay occurs via
transitions between system eigenstates while the above
expression describes transitions between the uncoupled
bare states. A derivation of the master equation valid at
arbitrary g can be found, for example, in Beaudoin et al.
(2011).
More important to the present discussion is the fact
that, at ﬁrst glance, Eq. (81) gives the impression that
Φx
ωr
ωr
FIG. 13
Because the dressed states in the dispersive regime
are entangled qubit-cavity states, cavity damping at the rate
κ leads to qubit relaxation at the Purcell rate γκ. Conversely,
qubit relaxation leads to cavity decay at the rate inverse
Purcell rate κγ. Adding a Purcell ﬁlter (not shown) reduces
the cavity density of states at the qubit frequency and therefore
suppresses Purcell decay.
dissipative processes inﬂuence the transmon and the res-
onator in completely independent manners.
However,
because ˆH entangles the two systems, the loss, for exam-
ple, of a resonator photon can lead to qubit relaxation.
Moving to the dispersive regime, a more complete picture
of dissipation emerges after applying the unitary trans-
formation Eq. (47) not only on the Hamiltonian but also
on the above master equation. Neglecting fast rotating
terms and considering corrections to second order in λ
(which is consistent if κ, γ, γϕ = O(ECg2/∆2)), leads
to the dispersive master equation (Boissonneault et al.,
2009)
˙ρdisp = −i[ ˆHdisp, ρdisp]
+ (κ + κγ)D[ˆa]ρdisp + (γ + γκ)D[ˆb]ρdisp
+ 2γϕD[ˆb†ˆb]ρdisp
+ γ∆D[ˆa†ˆb]ρdisp + γ∆D[ˆb†ˆa]ρdisp,
(82)
where
γκ =
 g
∆
2
κ, κγ =
 g
∆
2
γ, γ∆= 2
 g
∆
2
γϕ, (83)
and ρdisp = ˆU †
dispρ ˆUdisp is the density matrix in the disper-
sive frame. This expression has three new rates, the ﬁrst
of which is known as the Purcell decay rate γκ (Purcell,
1946). This rate captures the fact that the qubit can relax
by emission of a resonator photon. It can be understood
simply following Eq. (39) from the form of the dressed
eigenstate |e, 0⟩∼|e, 0⟩+ (g/∆)|g, 1⟩which is closest to
a qubit excitation |e⟩. This state is the superposition of
the qubit ﬁrst excited state with no photon and, with
probability (g/∆)2, the qubit ground state with a photon
in the resonator. The latter component can decay at the
rate κ taking the dressed excited qubit to the ground state
|g, 0⟩with a rate γκ. A similar intuition also applies to
κγ, now associated with a resonator photon loss through
a qubit decay event.
The situation is more subtle for the last line of Eq. (82).
Following Boissonneault et al. (2008, 2009), an eﬀective
master equation for the transmon only can be obtained
from Eq. (82) by approximately eliminating the resonator
degrees of freedom. This results in transmon relaxation
and excitation rates given approximately by ¯nγ∆, with
¯n the average photon number in the resonator. Com-
monly known as dressed-dephasing, this leads to spurious
transitions during qubit measurement and can be inter-
preted as originating from dephasing noise at the detuning
frequency ∆that is up- or down-converted by readout
photons to cause spurious qubit state transitions.
Because we have taken the shortcut of applying the
dispersive transformation on the master equation, the
above discussion neglects the frequency dependence of
the various decay rates. In a more careful derivation, the
dispersive transformation is applied on the system plus
bath Hamiltonian, and only then is the master equation
derived (Boissonneault et al., 2009). The result has the
same form as Eq. (82), but with diﬀerent expressions for
the rates. Indeed, it is useful to write κ = κ(ωr) and
γ = γ(ωq) to recognize that, while photon relaxation
is probing the environment at the resonator frequency
ωr, qubit relaxation is probing the environment at ωq.
With this notation, the ﬁrst two rates of Eq. (83) become
in the more careful derivation γκ = (g/∆)2κ(ωq) and
κγ = (g/∆)2γ(ωr). In other words, Purcell decay occurs
by emitting a photon at the qubit frequency and not at
the resonator frequency as suggested by the completely
white noise model used to derive Eq. (83). In the same
way, it is useful to write the dephasing rate as γϕ =
γϕ(ω →0) to recognize the importance of low-frequency
noise. Using this notation, the rates in the last two terms
of Eq. (82) become, respectively, γ∆= 2(g/∆)2γϕ(∆) and
γ−∆= 2(g/∆)2γϕ(−∆) (Boissonneault et al., 2009). In
short, dressed dephasing probes the noise responsible for
dephasing at the transmon-resonator detuning frequency
∆. This observation was used to probe this noise at GHz
frequencies by Slichter et al. (2012).
It is important to note that the observations in this
section result from the qubit-oscillator dressing that oc-
curs under the Jaynes-Cummings Hamiltonian. For this
reason, the situation is very diﬀerent if the electric-dipole
interaction leading to the Jaynes-Cummings Hamiltonian
is replaced by a longitudinal interaction of the form of
Eq. (63). In this case, there is no light-matter dressing
and consequently no Purcell decay or dressed-dephasing
(Billangeon et al., 2015a; Kerman, 2013). This is one of
the advantages of this alternative light-matter coupling.
