---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-039-1-bad-cavity-limit
section_title: "Bad-cavity limit"
section_number: 1
pages: 35-35
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
We ﬁrst consider the bad-cavity limit realized when
the cavity decay rate overwhelms the coupling g which
is itself larger than the qubit linewidth: κ > g ≫γ2.
This situation corresponds to an overdamped oscillator
and, at qubit-oscillator resonance, leads to rapid decay
of the qubit. A simple model for this process is obtained
using the truncated Hilbert space discussed above where
we now drop the cavity drive for simplicity. Because of
the very large decay rate κ, we can asume the oscillator
to rapidly reach its steady-state ∂t⟨ˆa⟩= 0. Using the
resulting expression for ⟨ˆa⟩in Eq. (123) immediately leads
to
⟨˙ˆσ−⟩= −
γ1 + γ′
k
2
+ γϕ

⟨ˆσ−⟩,
(125)
where we have deﬁned the Purcell decay rate γ′
κ = 4g2/κ.
The expression for this rate has a rather diﬀerent form
than the Purcell rate γκ = (g/∆)2κ given in Eq. (83).
These two results are, however, not incompatible but have
been obtained in very diﬀerent regimes. An expression
for the Purcell rate that interpolates between the two
above expressions can be obtained and takes the form
κg2/[(κ/2)2 + ∆2] (Sete et al., 2014).
The situation described here is illustrated for κ/g = 10
and γ1 = 0 in Fig. 20(a) which shows the probability
for the qubit to be in its excited state versus time after
initializing the qubit in its excited state and the resonator
in vacuum. Even in the absence of qubit T1, the qubit
is seen to quickly relax to its ground state something
which, as discussed in Sec. IV.D, is due to qubit-oscillator
hybridization. Figure 20(b) shows the transmitted power
versus drive frequency in the presence of a very weak
coherent tone populating the cavity with ¯n ≪1 photons.
The response shows a broad Lorentzian peak of width
κ together with a narrow electromagnetically induced
transparency (EIT)-like window of width γ′
κ (Mlynek
et al., 2014; Rice and Brecha, 1996). This eﬀect which is
due to interference between the intra-cavity ﬁeld and the
probe tone vanishes in the presence of qubit dephasing.
Although not the main regime of interest in circuit QED,
the bad-cavity limit oﬀers an opportunity to engineer the
dissipation seen by the qubit. For example, this regime
has been used to control the lifetime of long-lived donor
spins in silicon in a hybrid quantum system (Bienfait
et al., 2016).
