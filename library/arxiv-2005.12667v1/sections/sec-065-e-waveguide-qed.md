---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-065-e-waveguide-qed
section_title: "E Waveguide QED"
section_number: null
pages: 59-60
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
The bulk of this review is concerned with the strong
coupling of artiﬁcial atoms to the conﬁned electromagnetic
ﬁeld of a cavity.
Strong light-matter coupling is also
possible in free space with an atom or large dipole-moment
molecule by tightly conﬁning an optical ﬁeld in the vicinity
of the atom or molecule (Schuller et al., 2010). A signature
of strong coupling in this setting is the extinction of the
transmitted light by the single atom or molecule acting
as a scatterer. This extinction results from destructive
interference of the light beam with the collinearly emitted
radiation from the scatterer. Ideally, this results in 100%
reﬂection. In practice, because the scatterer emits in all
directions, there is poor mode matching with the focused
beam and reﬂection of ∼10% is observed with a single
atom (Tey et al., 2008) and ∼30% with a single molecule
(Maser et al., 2016).
Mode matching can, however, be made to be close to
ideal with electromagnetic ﬁelds in 1D superconducting
transmission lines and superconducting artiﬁcial atoms
where the artiﬁcial atoms can be engineered to essentially
only emit in the forward and backward directions along
the line (Shen and Fan, 2005). In the ﬁrst realization of
this idea in superconducting quantum circuits, Astaﬁev
et al. (2010) observed extinction of the transmitted signal
by as much as 94% by coupling a single ﬂux qubit to a
superconducting transmission line. Experiments with a
transmon qubit have seen extinction as large as 99.6%
(Hoi et al., 2011). Pure dephasing and non-radiative de-
cay into other modes than the transmission line are the
cause of the small departure from ideal behavior in these
experiments. Nevertheless, the large observed extinction
is a clear signature that radiative decay in the transmis-
sion line γr (i.e. Purcell decay) overwhelms non-radiative
decay γnr. In short, in this cavity-free system referred to
as waveguide QED, γr/γnr ≫1 is the appropriate deﬁ-
nition of strong coupling and is associated with a clear
experimental signature: the extinction of transmission by
a single scatterer.
Despite its apparent simplicity, waveguide QED is a rich
toolbox with which a number of physical phenomena have
been investigated (Roy et al., 2017). This includes Autler-
Townes splitting (Abdumalikov et al., 2010), single-photon
routing (Hoi et al., 2011), the generation of propagating
nonclassical microwave states (Hoi et al., 2012), as well
as large cross-Kerr phase shifts at the single-photon level
(Hoi et al., 2013).
In another experiment, Hoi et al. (2015) studied the
radiative decay of an artiﬁcial atom placed in front of a
mirror, here formed by a short to ground of the waveg-
uide’s center conductor. In the presence of a weak drive
ﬁeld applied to the waveguide, the atom relaxes by emit-
ting a photon in both directions of the waveguide. The
radiation emitted towards the mirror, assumed here to
be on the left of the atom, is reﬂected back to interact
again with the atom after having acquired a phase shift
θ = 2×2πl/λ+π, where l is the atom-mirror distance and
λ the wavelength of the emitted radiation. The additional
phase factor of π accounts for the hard reﬂection at the
mirror. Taking into account the resulting multiple round
trips, this modiﬁes the atomic radiative decay rate which
takes the form γ(θ) = 2γr cos2(θ/2) (Glaetzle et al., 2010;
Hoi et al., 2015; Koshino and Nakamura, 2012).
For l/λ = 1/2, the radiative decay rate vanishes corre-
sponding to destructive interference of the right-moving
ﬁeld and the left-moving ﬁeld after multiple reﬂections
on the mirror. In contrast, for l/λ = 1/4, these ﬁelds
interfere constructively leading to enhanced radiative re-
laxation with γ(θ) = 2γr. The ratio l/λ can be modi-
ﬁed by shorting the waveguide’s center conductor with
a SQUID. In this case, the ﬂux threading the SQUID
can be used to change the boundary condition seen by
the qubit, eﬀectively changing the distance l (Sandberg
et al., 2008). The experiment of Hoi et al. (2015) rather
relied on ﬂux-tuning of the qubit transition frequency,
thereby changing λ. In this way, a modulation of the
qubit decay rate by a factor close to 10 was observed. A
similar experiment has been reported with a trapped ion
in front of a movable mirror (Eschner et al., 2001).
Engineering vacuum ﬂuctuations in this system has
been pushed even further by creating microwave photonic
bandgaps in waveguides to which transmon qubits are
coupled (Liu and Houck, 2016; Mirhosseini et al., 2018).
For example, Mirhosseini et al. (2018) have coupled a
transmon qubit to a metamaterial formed by periodically
loading the waveguide with lumped-element microwave
resonators. By tuning the transmon frequency in the band
gap where there is zero or only little density of states to
accept photons emitted by the qubit, an increase by a
factor of 24 of the qubit lifetime was observed.
An interpretation of the ‘atom in front of a mirror’
experiments is that the atom interacts with its mirror
image. Rather than using a boundary condition (i.e. a
mirror) to study the resulting constructive and destructing
interferences and change in the radiative decay rate, it
is also possible to couple a second atom to the same
waveguide (Lalumi`ere et al., 2013; van Loo et al., 2013).
In this case, photons (real or virtual) emitted by one
atom can be absorbed by the second atom leading to
interactions between the atoms separated by a distance
2l. Similar to the case of a single atom in front of a
mirror, when the separation between the atoms is such
that 2l/λ = 1/2, correlated decay of the pair of atoms
at the enhanced rate 2γ1 is expected (Chang et al., 2012;
Lalumi`ere et al., 2013) and experimentally observed (van
Loo et al., 2013). On the other hand, at a separation
of 2l/λ = 3/4, correlated decay is replaced by coherent
energy exchange between the two atoms mediated by
virtual photons (Chang et al., 2012; Lalumi`ere et al.,
2013; van Loo et al., 2013). We note that the experiments
of van Loo et al. (2013) with transmon qubits agree with
a Markovian model of the interaction of the qubits with
the waveguide (Chang et al., 2012; Lalumi`ere et al., 2013;
Lehmberg, 1970). Deviations from these predictions are
expected as the distance between the atoms increases
(Zheng and Baranger, 2013).
Finally, following a proposal by Chang et al. (2012),
an experiment by Mirhosseini et al. (2019) used a pair
of transmon qubits to act as an eﬀective cavity for a
third transmon qubit, all qubits being coupled to the
same waveguide. In this way, vacuum Rabi oscillations
between the dark state of the eﬀective cavity and the qubit
playing the role of atom were observed, conﬁrming that
the strong-coupling regime of cavity QED was achieved.
