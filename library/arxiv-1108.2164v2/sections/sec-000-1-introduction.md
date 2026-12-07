---
doc_id: arxiv-1108.2164v2
doc_title: "Lattice Green’s Functions of the Higher-Dimensional Face-Centered Cubic Lattices"
section_id: sec-000-1-introduction
section_title: "Introduction"
section_number: 1
pages: 1-2
source_pdf: arxiv-1108.2164v2.pdf
source_sha256: 7d04e08c5129d37a
toc_source: inferred
doc_brief: "Lattice Green’s Functions of the Higher-Dimensional Face-Centered Cubic Lattices — We study the face-centered cubic lattice (fcc) in up to six di mensions."
---
Random walks on lattices, such as the face-centered cubic lattice, are an impor-
tant concept in various applications in physics, chemistry, ecology, economics, and
computer science, when lattice vibration problems (phonons), diﬀu sion models, lumi-
nescence, Markov processes and other random processes are s tudied. A fundamental
object to investigate is the probability generating function of a latt ice, called the
lattice Green’s function (LGF). For example, the return probability of a lattice can
be expressed in terms of the LGF. The LGFs of three-dimensional la ttices have
been computed and analyzed in [1, 2], for higher-dimensional lattices see [3, 4]. We
present a completely diﬀerent approach to LGFs that is based on co mputer algebra
techniques, with which we are not only able to conﬁrm independently t he previously
known results, but also go beyond. We believe that this methodology can be applied
successfully to many other, yet unsolved problems of similar ﬂavor, and therefore
should be popularized in the community.
This article appeared in J. Phys. A: Math. Theor. 46 (2013) 125005.
DOI: 10.1088/1751-8113/46/12/125005, http:/ /iopscience.iop.org/1751-8121/46/12/125005
1
The paper is organized as follows. In Section 1 we explain the general setting
in which we work and introduce basic notions, such as Bravais lattice ( Section 1.1),
random walk (Section 1.2), and lattice Green’s function (Section 1.3) ; in Section 1.4
an approach to LGFs via diﬀerential equations is motivated. We deriv e the integral
representation of the LGF and show how a diﬀerential equation is co nnected to it.
Section 2 is dedicated to diﬀerent methods how to compute the ODE o f a LGF in a
nonrigorous way: Section 2.1 reviews the method for computing Tay lor coeﬃcients
used in [3, 4] and Sections 2.2 and 2.3 count random walks in order to ob tain suﬃ-
cient data to construct the ODE. The main contribution of our work is contained in
Section 3. The method of creative telescoping is described in Section 3.1; it enables
us to compute the desired ODEs in a mathematical rigorous way, inclu ding correct-
ness certiﬁcates. Applying this method to the LGF of the fcc lattice conﬁrms the
results of [3, 4] in dimensions four and ﬁve, and yields an ODE for the L GF of the
six-dimensional fcc lattice that was not known previously (see Sect ion 3.2).
