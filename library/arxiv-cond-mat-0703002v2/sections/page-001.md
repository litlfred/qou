---
doc_id: arxiv-cond-mat-0703002v2
doc_title: "Charge insensitive qubit design derived from the Cooper pair box"
section_id: page-001
section_title: "Page 1"
section_number: null
pages: 1-1
source_pdf: 0703002v2.pdf
source_sha256: d46c9a6a9e5a1c09
toc_source: undetermined
doc_brief: "Charge insensitive qubit design derived from the Cooper pair box — 21 sections: Page 1; Page 2; Page 3"
---
arXiv:cond-mat/0703002v2  [cond-mat.mes-hall]  26 Sep 2007
Charge insensitive qubit design derived from the Cooper pair box
Jens Koch,1 Terri M. Yu,1 Jay Gambetta,1 A. A. Houck,1 D. I. Schuster,1 J.
Majer,1 Alexandre Blais,2 M. H. Devoret,1 S. M. Girvin,1 and R. J. Schoelkopf1
1Departments of Physics and Applied Physics, Yale University, New Haven, Connecticut 06520, USA
2D´epartement de Physique et Regroupement Qu´eb´ecois sur les Mat´eriaux de Pointe,
Universit´e de Sherbrooke, Sherbrooke, Qu´ebec, Canada, J1K 2R1
(Dated: September 26, 2007)
Short dephasing times pose one of the main challenges in realizing a quantum computer. Diﬀerent
approaches have been devised to cure this problem for superconducting qubits, a prime example
being the operation of such devices at optimal working points, so-called “sweet spots.” This latter
approach led to signiﬁcant improvement of T2 times in Cooper pair box qubits [D. Vion et al., Science
296, 886 (2002)]. Here, we introduce a new type of superconducting qubit called the “transmon.”
Unlike the charge qubit, the transmon is designed to operate in a regime of signiﬁcantly increased
ratio of Josephson energy and charging energy EJ/EC. The transmon beneﬁts from the fact that its
charge dispersion decreases exponentially with EJ/EC, while its loss in anharmonicity is described
by a weak power law.
As a result, we predict a drastic reduction in sensitivity to charge noise
relative to the Cooper pair box and an increase in the qubit-photon coupling, while maintaining
suﬃcient anharmonicity for selective qubit control. Our detailed analysis of the full system shows
that this gain is not compromised by increased noise in other known channels.
PACS numbers: 03.67.Lx, 74.50.+r, 32.80.-t
I.
INTRODUCTION
Quantum information processing has emerged as a
rich, exciting ﬁeld due to both its potential applications
in cryptography [1] and computational speedup [2, 3, 4]
and its value in designing quantum systems that can be
used to study fundamental physics in previously inacces-
sible regimes of parameter space. A promising physical
paradigm for quantum computers is the superconduct-
ing Josephson junction qubit [5, 6, 7], which is clas-
siﬁed into three types according to their relevant de-
gree of freedom: charge [8, 9], ﬂux [10, 11], and phase
[12]. These systems have potentially excellent scalabil-
ity thanks to well-established fabrication techniques such
as photo and electron-beam lithography. Unfortunately,
superconducting qubits currently have coherence times
which are not yet suﬃcient for error correction and scal-
able quantum computation.
There are several diﬀerent strategies for enhancing the
dephasing times in superconducting qubits.
One ap-
proach [13] is to improve the properties of junctions and
materials to eliminate excess sources of 1/f noise, whose
origin remains unclear so far. This is a diﬃcult and costly
process, but it is likely to beneﬁt a wide range of qubit
designs when it is successful. A second approach is the
elimination of linear noise sensitivity by operating qubits
at optimal working points. So-called “sweet-spot” oper-
ation has already demonstrated [14] an increase in de-
phasing times over previous experiments [9] which could
be as large as three orders of magnitude, and illustrates
that simple tailoring of quantum circuit design can boost
qubit performance.
In the long run, a combination of
both strategies will probably be necessary to realize a
scalable design for superconducting quantum computing.
In this paper, we follow the second approach and pro-
pose a new superconducting qubit: a transmission-line
shunted plasma oscillation qubit, which we call the trans-
mon. In its design, it is closely related to the Cooper pair
box (CPB) qubit in Ref. [8]. However, the transmon is
operated at a signiﬁcantly diﬀerent ratio of Josephson
energy to charging energy. This design choice, as we will
show, should lead to dramatically improved dephasing
times.
Two quantities crucial to the operation of a CPB are
the anharmonicity and the charge dispersion of the en-
ergy levels. A suﬃciently large anharmonicity is needed
to prevent qubit operations from exciting other transi-
tions in the system. The charge dispersion describes the
variation of the energy levels with respect to environ-
mental oﬀset charge and gate voltage, and determines
the sensitivity of the CPB to charge noise: the smaller
the charge dispersion, the less the qubit frequency will
change in response to gate charge ﬂuctuations. The mag-
nitudes of charge dispersion and anharmonicity are both
determined by the ratio of the Josephson energy to the
charging energy EJ/EC. Increasing this ratio reduces the
(relative) energy level anharmonicity (which limits the
speed of qubit operations). However, it also decreases the
overall charge dispersion and thus the sensitivity of the
box to charge noise. This reduction is important, since
even with operation at the ﬁrst-order insensitive sweet
spot, the Cooper-pair box can be limited by higher-order
eﬀects of the 1/f charge noise [15], and by the problem
of quasiparticle poisoning, which can both shift the box
from its optimal point.
The transmon exploits a remarkable fact: the charge
dispersion reduces exponentially in EJ/EC, while the
anharmonicity only decreases algebraically with a slow
power law in EJ/EC [16]. Consequently, by operating
the transmon at a much larger EJ/EC ratio than the
