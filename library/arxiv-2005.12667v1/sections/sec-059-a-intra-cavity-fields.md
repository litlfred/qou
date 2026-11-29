---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-059-a-intra-cavity-fields
section_title: "A Intra-cavity fields"
section_number: null
pages: 54-54
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
Because superconducting qubits can rapidly be tuned
over a wide frequency range, it is possible to bring them
in and out of resonance with a cavity mode on a time
scale which is fast with respect to 1/g, the inverse of the
qubit-cavity coupling strength. For all practical purposes,
this is equivalent to the thought experiment of moving
an atom in and out of the cavity in cavity QED. An
experiment by Hofheinz et al. (2008) took advantage
of this possibility to prepare the cavity in Fock states
up to |n = 6⟩. With the qubit and the cavity in their
respective ground states and the two systems largely
detuned, their approach is to ﬁrst π-pulse the qubit to
its excited state. The qubit frequency is then suddenly
brought in resonance with the cavity for a time 1/2g such
as to swap the qubit excitation to a cavity photon as the
system evolves under the Jaynes-Cummings Hamiltonian
Eq. (34). The interaction is then eﬀectively stopped by
moving the qubits to its original frequency, after which the
cycle is repeated until n excitations have been swapped in
this way. Crucially, because the swap frequency between
the states |e, n −1⟩and |g, n⟩is proportional to √n, the
time during which qubit and cavity are kept in resonance
must be adjusted accordingly at each cycle. The same
√n dependence is then used to probe the cavity state
using the qubit as a probe (Brune et al., 1996; Hofheinz
et al., 2008).
Building on this technique and using a protocol pro-
posed by Law and Eberly (1996) for cavity QED, the
same authors have demonstrated the preparation of ar-
bitrary states of the cavity ﬁeld and characterized these
states by measuring the cavity Wigner function (Hofheinz
et al., 2009). Figure 32 shows the result of this Wigner
tomography for superpositions involving up to six cavity
photons (top row: theory, bottom row: data). As noted
in Hofheinz et al. (2008), a downside of this sequential
method is that the preparation time rapidly becomes com-
parable to the Fock state lifetime, limiting the Fock states
which can be reached and the ﬁdelity of the resulting
states.
Taking advantage of the very large χ/κ which can be
reached in 3D cavities, an alternative to create such states
is to cause qubit transitions conditioned on the Fock state
of the cavity. Together with cavity displacements, these
photon-number dependent qubit transitions can be used
to prepare arbitrary cavity states (Heeres et al., 2015;
Krastanov et al., 2015).
Combining these ideas with
numerical optimal control has allowed Heeres et al. (2017)
to synthesize cavity states with high ﬁdelity such as Fock
states up to |n = 6⟩and four-legged cat states.
The long photon lifetime that is possible in 3D super-
conducting cavities together with the possibility to realize
a single-photon Kerr nonlinearity which overwhelms the
cavity decay, K/κ > 1, has enabled a number of similar
experiments such as the observation of collapse and re-
vival of a coherent state in a Kerr medium (Kirchmair
et al., 2013) and the preparation of cat states with nearly
30 photons (Vlastakis et al., 2013). Another striking ex-
ample is the experimental encoding of qubits in oscillator
states already discussed in Sec. VII.C.
