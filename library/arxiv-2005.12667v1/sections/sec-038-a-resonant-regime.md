---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-038-a-resonant-regime
section_title: "A Resonant regime"
section_number: null
pages: 35-35
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
The low-energy physics of the Jaynes-Cummings model
is well described by the ground state |g, 0⟩= |g, 0⟩and
ﬁrst two excited states
|g, 1⟩= (|g, 1⟩−|e, 0⟩)/
√
2,
|e, 0⟩= (|g, 1⟩+ |e, 0⟩)/
√
2,
(121)
which, as already illustrated in Fig. 8, are split in fre-
quency by 2g. As discussed in Sec. V.C in the context
of the dispersive readout, the coupled qubit-resonator
system can be probed by applying a coherent microwave
tone to the input of the resonator and measuring the
transmitted or reﬂected signal.
To arrive at an expression for the expected signal in such
an experiment, we consider the equations of motion for
the ﬁeld and qubit annihilation operators in the presence
of a coherent drive of amplitude ε and frequency ωd on
the resonator’s input port. In a frame rotating at the
drive frequency, these equations take the form
⟨˙ˆa⟩= −
κ
2 + iδr

⟨ˆa⟩−ig⟨ˆσ−⟩−iε,
(122)
⟨˙ˆσ−⟩= −(γ2 + iδq) ⟨ˆσ−⟩+ ig⟨ˆaˆσz⟩,
(123)
with δr = ωr −ωd and δq = ωq −ωd, and where γ2 is
deﬁned in Eq. (80b). These expressions are obtained us-
ing ∂t⟨ˆO⟩= Tr ˙ρ ˆO and the master equations of Eqs. (68)
and (79) at zero temperature and in the two-level approx-
imation for the transmon. Alternatively, the expression
for ∂t⟨ˆa⟩is simply the average of Eq. (75) with ˆHS the
Jayne-Cummings Hamiltonian.
At very low excitation amplitude ε, it is reasonable
to truncate the Hilbert space to the ﬁrst three levels
deﬁned above.
In this subspace, ⟨ˆaˆσz⟩= −⟨ˆa⟩since
ˆa acts nontrivially only if the qubit is in the ground
state (Kimble, 1994). It is then simple to compute the
steady-state transmitted homodyne power by solving the
above expressions with ∂t⟨ˆa⟩= ∂t⟨σ−⟩= 0 and using
Eq. (112) to ﬁnd
|A|2 =
εVIF
2
2 

δq −iγ2
(δq −iγ2)(δr −iκ/2) −g2

2
.
(124)
This expression is exact in the low excitation power limit.
Taking the qubit and the oscillator to be on resonance,
∆= ωq −ωr = 0, we now consider the result of cavity
transmission measurements in three diﬀerent regimes of
qubit-cavity interaction.
