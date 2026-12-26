---
doc_id: arxiv-2305.18229v1
doc_title: "Dynamical Symmetries of the H Atom, One of the Most Important Tools Of Modern Physics: SO(4) to SO(4,2), Background, Theory, and Use in Calculating Radiative Shifts"
section_id: sec-front-matter
section_title: "Front matter"
section_number: null
pages: 1-3
source_pdf: 2305.18229v1.pdf
source_sha256: 5436037262882357
toc_source: outline
doc_brief: "Dynamical Symmetries of the H Atom, One of the Most Important Tools Of Modern Physics: SO(4) to SO(4,2), Background, Theory, and Use in Calculating Radiative Shifts — Understanding the hydrogen atom"
---
symmetryS S
Review
Dynamical Symmetries of the H Atom, One of the
Most Important Tools Of Modern Physics: SO(4) to
SO(4,2), Background, Theory, and Use in Calculating
Radiative Shifts
G. Jordan Maclay
Quantum Fields LLC, St. Charles, IL 60174 USA; Emeritus, University of Illinois at Chicago, Chicago, IL 60607
jordanmaclay@quantumfields.com
Received: 2020; Published: 2020; Updated 2023
/gid00030/gid00035/gid00032/gid00030/gid00038/gid00001/gid00033/gid00042/gid00045/gid00001
/gid00048/gid00043/gid00031/gid00028/gid00047/gid00032/gid00046
Abstract: Understanding the hydrogen atom has been at the heart of modern physics. Exploring the
symmetry of the most fundamental two body system has led to advances in atomic physics, quantum
mechanics, quantum electrodynamics, and elementary particle physics. In this pedagogic review
we present an integrated treatment of the symmetries of the Schrodinger hydrogen atom, including
the classical atom, the SO(4) degeneracy group, the non-invariance group or spectrum generating
group SO(4,1) and the expanded group SO(4,2). After giving a brief history of these discoveries,
most of which took place from 1935-1975, we focus on the physics of the hydrogen atom, providing
a background discussion of the symmetries, providing explicit expressions for all the manifestly
Hermitian generators in terms of position and momenta operators in a Cartesian space, explaining
the action of the generators on the basis states, and giving a unified treatment of the bound and
continuum states in terms of eigenfunctions that have the same quantum numbers as the ordinary
bound states. We present some new results from SO(4,2) group theory that are useful in a practical
application, the computation of the first order Lamb shift in the hydrogen atom. By using SO(4,2)
methods, we are able to obtain a generating function for the radiative shift for all levels. Students,
non-experts and the new generation of scientists may find the clearer, integrated presentation of the
symmetries of the hydrogen atom helpful and illuminating. Experts will find new perspectives, even
some surprises.
Keywords: symmetry, H atom, hydrogen atom, group theory, SO(4), SO(4,2), dynamical symmetry,
non-invariance group, spectrum generating algebra, Runge-Lenz, Coulomb potential, Lie algebra,
radiative shift, Lamb shift
Contents
1 Introduction 3
1.1 Objective of this paper . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3
1.2 Outline of this Paper . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4
1.3 Brief History of Symmetry in Quantum Mechanics and its Role in Understanding the
Schrodinger Hydrogen Atom . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5
1.4 The Dirac Hydrogen Atom . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9
2 Background 10
2.1 The Relationship between Symmetry and Conserved Quantities . . . . . . . . . . . . . . 10
2.2 Non-Invariance Groups and Spectrum Generating Group . . . . . . . . . . . . . . . . . . 11
Symmetry 2023, 00, 0; doi:10.3390/sym00000000 www.mdpi.com/journal/symmetry
arXiv:2305.18229v1  [quant-ph]  24 May 2023
Symmetry 2023, 00, 0 2 of 68
2.3 Basic Idea of Eigenstates of Z alpha-1 . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13
2.4 Degeneracy Groups for Schrodinger, Dirac and Klein-Gordon Equations . . . . . . . . . 14
3 Classical Theory of the H Atom 15
3.1 Orbit in Configuration Space . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15
3.2 The Period . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17
3.3 Group Structure SO(4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18
3.4 The Classical Hydrogen Atom in Momentum Space . . . . . . . . . . . . . . . . . . . . . 19
3.5 Four-dimensional Stereographic Projection in Momentum Space . . . . . . . . . . . . . . 21
3.6 Orbit in U space . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23
3.7 Classical Time Dependence of Orbital Motion . . . . . . . . . . . . . . . . . . . . . . . . . 24
3.7.1 Remark on Harmonic Oscillator . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26
4 The Hydrogenlike Atom in Quantum Mechanics; Eigenstates of the Inverse of the Coupling
Constant 26
4.1 The Degeneracy Group SO(4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27
4.2 Derivation of the Energy Levels . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27
4.3 Relativistic and Semi-relativistic Spinless Particles in the Coulomb Potential and
Klein-Gordon Equation . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29
4.4 Eigenstates of the Inverse Coupling Constant Z alpha -1 . . . . . . . . . . . . . . . . . . . 29
4.5 Another set of Eigenstates of Z alpha -1 . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32
4.6 Transformation of A and L to the New Basis States . . . . . . . . . . . . . . . . . . . . . . 32
4.7 The <U’| Representation . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33
4.7.1 Action of A and L on <U’| . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34
5 Wave Functions for the Hydrogenlike Atom 35
5.1 Transformation Properties of the Wave Functions under the Symmetry Operations . . . 35
5.2 Differential equation for the Four Dimensional Spherical Harmonics Ynlm(U’) . . . . . 36
5.3 Energy Eigenfunctions in Momentum Space . . . . . . . . . . . . . . . . . . . . . . . . . 36
5.4 Explicit Form for the Spherical Harmonics . . . . . . . . . . . . . . . . . . . . . . . . . . . 37
5.5 Wave Functions in the Classical Limit . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37
5.5.1 Rydberg Atoms . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37
5.5.2 Wave functions in the Semi-classical Limit . . . . . . . . . . . . . . . . . . . . . . 39
5.6 Quantized Semiclassical Orbits . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42
5.7 Four-dimensional Vector Model of the Atom . . . . . . . . . . . . . . . . . . . . . . . . . 44
6 The Spectrum Generating Group SO(4,1) for the Hydrogenlike Atom 44
6.1 Motivation for Introducing the Spectrum Generating Group Group SO(4,1) . . . . . . . 44
6.2 Casimir Operators . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46
6.3 Relationship of the Dynamical Group SO(4,1) to the Conformal Group in Momentum
Space . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47
7 The Group SO(4,2) 49
7.1 Motivation for Introducing SO(4,2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49
7.2 Casimir Operators . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50
7.3 Some Group Theoretical Results . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53
7.4 Subgroups of SO(4,2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55
7.5 Time Dependence of SO(4,2) Generators . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56
7.6 Expressing the Schrodinger Equation in Terms of the Generators of SO(4,2) . . . . . . . 57
Symmetry 2023, 00, 0 3 of 68
8 SO(4,2) Calculation of the Radiative Shift for the Schrodinger Hydrogen Atom 57
8.1 Generating Function for the Shifts . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60
8.2 The Shift Between Degenerate Levels . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61
9 Conclusion and Future Research 63
References 63
