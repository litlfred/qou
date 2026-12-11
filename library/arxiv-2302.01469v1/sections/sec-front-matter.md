---
doc_id: arxiv-2302.01469v1
doc_title: "Ultraviolet superradiance from mega-networks of tryptophan in biological architectures"
section_id: sec-front-matter
section_title: "Front matter"
section_number: null
pages: 1-4
source_pdf: 2302.01469v1.pdf
source_sha256: 5be0952970fb1840
toc_source: outline
doc_brief: "Ultraviolet superradiance from mega-networks of tryptophan in biological architectures — 10 sections: Front matter; Simulations and Quantum Yield Meas; Discussion"
---
Ultraviolet superradiance from mega-networks of
tryptophan in biological architectures
N. S. Babcock,1 G. Montes-Cabrera,1,2 K. E. Oberhofer,3
M. Chergui,3 G. L. Celardo,4 P. Kurian1∗
1Quantum Biology Laboratory, Howard University, Washington DC, USA
2Institute of Physics, Benem´erita Universidad Aut´onoma de Puebla, Mexico
3Lausanne Centre for Ultrafast Science, ´Ecole Polytechnique F´ed´erale de Lausanne, Switzerland
4Department of Physics and Astronomy, CSDC and INFN, Florence Section, University of Florence, Italy
∗To whom correspondence should be addressed; E-mail: pkurian@howard.edu.
Networks of tryptophan — an aromatic amino acid with strong ﬂuorescent re-
sponse — are ubiquitous in biological systems, forming diverse architectures in
transmembrane proteins, cytoskeletal ﬁlaments, sub-neuronal elements, pho-
toreceptor complexes, virion capsids, and other cellular structures. We ana-
lyze the cooperative effects induced by ultraviolet (UV) excitation of several
biologically relevant tryptophan mega-networks, thus giving insight into novel
mechanisms for cellular signalling and control. Our theoretical analysis in
the single-excitation manifold predicts the formation of strongly superradiant
states due to collective interactions among organized arrangements of up to
more than 105 tryptophan UV-excited transition dipoles in microtubule archi-
tectures, which leads to an enhancement of the ﬂuorescence quantum yield
that is conﬁrmed by our experiments. We demonstrate the observed conse-
quences of this superradiant behavior in the ﬂuorescence quantum yield for
1
arXiv:2302.01469v1  [quant-ph]  3 Feb 2023
hierarchically organized tubulin structures, which increases in different geo-
metric regimes at thermal equilibrium before saturation — highlighting the
effect’s persistence in the presence of disorder.
Introduction
Tryptophan is the only amino acid with an indole moiety, making it a suitable precursor for
a number of metabolites involved in biological signalling, most notably kynurenine and the
neurotransmitter serotonin (1), which share tryptophan’s highly aromatic character. It is an
ideal ﬂuorescent reporter of biomolecular dynamics, given its natural occurrence in proteins, its
strong ultraviolet absorption, and its signiﬁcant absorption-emission Stokes shift that is highly
sensitive to the protein, solvent, and electrostatic environments. As a matter of fact, in recent
years tryptophan has been used as a reporter of the Stark effect in photoactivated proteins (2,
3), to monitor protein folding kinetics (4), as the operative chromophore in resonance energy
transfer networks of UV-speciﬁc photoreceptor complexes (5,6), as a reporter of charge-transfer
states in proteins (7, 8) and of solvation dynamics at lipid-water and protein-water interfaces
(9,10), to track local electrostatic changes in diverse classes of proteins (11), and as a probe for
conformational ensembles of proteins in solution (12), among other applications.
Tryptophan residues are often found in transmembrane proteins, situated at the lipid-water
interface. Multi-tryptophan proteins have been widely studied, including myoglobin, hemoglobin,
cytochrome-c oxidase, and cytochrome P-450 (13), as well as in the photoreceptors cryp-
tochrome (14), bacteriorhodopsin (2, 3), and UVR8 (5, 6). Large, organized tryptophan net-
works occur in these transmembrane proteins, receptors, and other macromolecular aggregates,
lending essential structural and functional value to living systems.
In particular, microtubules (MTs) are macromolecular aggregates of the protein tubulin and
represent mesoscale networks of tryptophan residues. MTs are spiral-cylindrical tubulin aggre-
2
gates that self-assemble to enable cellular reorganization and remodeling for mitosis, differenti-
ation, transport, habitat exploration, and apoptosis (15), and they have been found to reorganize
structurally under UV irradiation (16,17). In addition, other evolutionarily conserved structures
consist of MT architectures, including the centriole, a vortex arrangement generally made of
nine “slats” of MT triplets (see Fig. 1), which has been the subject of several studies (18–21)
examining cellular orientation to a light stimulus.
Figure 1: Hierarchical mega-architectures of tryptophan form in protein aggregates of
functional biological signiﬁcance. Panels depict a hierarchy of tubulin structures composed
of α and β tubulin (shown in blue and red ), where panel a) shows an individual tubulin dimer,
b) shows a microtubule segment of three dimer-deﬁned spirals, c) shows a centriole geometry
formed from nine triplets of microtubules, and d) shows a hexagonal bundle of 19 microtubules
from a typical mammalian axon. Panels a) and b) were generated with Chimera. Panels c) and
d) were produced using Visual Molecular Dynamics on the Argonne Leadership Computing
Facility mainframe.
3
These ﬁndings suggest the potential for photophysical and photochemical control of MT
dynamics, which have been correlated with the regulation and partitioning of reactive oxygen
species (ROS) in living cells (22). Endogenous, optical ultraweak photon emissions (UPEs)
from living organisms are well-documented (23,24) in the context of ROS-mediated oxidative
stress. Stress-induced ultraviolet UPEs are more prominent during the exponential growth phase
of the cellular cycle (25,26), implicating them in potential biophotonic signaling along aromatic
networks during oxidative metabolism (27). However, the link between cellular metabolic ac-
tivity, UPEs, and tryptophan network optical dynamics remains far from clear, leaving a critical
gap in our knowledge.
Here, we explore the role of photoexcitation in mesoscale tryptophan networks present in
several biological architectures. We show that mega-networks of tryptophan can exhibit a col-
lective optical response in the UV. By analyzing several architectures containing more than 105
tryptophan chromophores—ranging from centrioles to microtubule bundles found in neuronal
axons—we predict that strongly superradiant (paired with subradiant) states are often present
in their spectra. Combining numerical results and scaling analysis, we determine the strength
of the collective response in biological structures of realistic size. The effects of physiological
disorder are considered by including ﬂuctuations of the tryptophan excitation energies, demon-
strating that the effects of superradiance can survive even at thermal equilibrium. Our predic-
tions are conﬁrmed by our experimental observations of larger quantum yields with increasing
tryptophan network size.
