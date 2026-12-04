---
doc_id: arxiv-1001.0586v3
doc_title: "Dense Crystalline Dimer Packings of Regular Tetrahedra Elizabeth R. Chen ∗"
section_id: sec-008-a-motivation-and-methods
section_title: "A Motivation and methods"
section_number: null
pages: 8-8
source_pdf: arxiv-1001.0586v3.pdf
source_sha256: d04fd8d4f8c696ae
toc_source: outline
doc_brief: "Dense Crystalline Dimer Packings of Regular Tetrahedra Elizabeth R. Chen ∗ — 15 sections: Front matter; I Introduction; II Analytical construction"
---
The packing given in Theorem 1 is optimal under two assumptions: (1) the densest
tetrahedron packing is a double dimer packing, and (2) the packing is a conﬁguration in the
restricted parameter spaceP′′. To investigate the possibility of denser tetrahedron packings
– double dimer packings as well as diﬀerent types of packings – we rely on a numerical
search.
We use standard Monte Carlo simulation [25], which allows a system of tetrahedra to ﬁnd
dense packings by stochastically exploring all possible conﬁgurations subject to the laws of
statistical mechanics. An elementary simulation step consists of a random displacement
move within a ﬁnite simulation cell – taking into account periodic boundary conditions –
and a random rotation move of randomly chosen tetrahedra. The move is rejected if it
generates an overlap, or accepted otherwise. The starting conﬁguration is a dilute, random
arrangement. During the simulation run, the system is slowly compressed by rescaling the
size of the simulation cell. The compression is controlled by applying external forces in the
isobaric ensemble. Additionally, ﬂuctuations of cell shape by shearing the cell in random
directions by random amounts are allowed. A lattice reduction technique minimizes the
distortion of the simulation cell after each shear. For details of the tetrahedron overlap
detection algorithm we refer to method two in the Methods section of Ref. [21].
The Monte Carlo scheme samples the high-dimensional conﬁguration space stochastically,
and is not biased towards any particular type of packing. The only constraint is the number
of tetrahedra in the simulation cell, N, which does not change during the simulation. In the
following, the search is restricted to small cells, 1 ≤ N≤ 16, where eﬃcient compressions
are easily and rapidly possible to high accuracy.
