---
doc_id: arxiv-1703.10007v5
doc_title: "A Course in Interacting Particle Systems"
section_id: sec-006-phase-transitions
section_title: "Phase transitions"
section_number: null
pages: 20-22
source_pdf: arxiv-1703.10007v5.pdf
source_sha256: c2548d17b24c9c5f
toc_source: outline
doc_brief: "A Course in Interacting Particle Systems — 64 sections: Front matter; Preface; Introduction"
---
Figures 1.4 and 1.6 are examples of a phenomenon that is often observed in interacting
particle systems. As a parameter governing the dynamics crosses a particular value, the
system goes through an abrupt change in behavior. This is called aphase transitionand
the value of the parameter is called thepoint of the phase transitionor, in the mathematical
literature,critical point. As we will see in a moment, in the physics literature, the term critical
point has a more restricted meaning. The term “phase transition” of course also describes the
behavior that certain materials change from a gas, fluid, or solid phase into another phase at
a particular value of the temperature, pressure etc., and from the theoretical physicist’s point
of view, this is indeed the same phenomenon.
In both Figure 1.4 and 1.6, the point of the phase transition in fact separates two regimes,
one where the interacting particle systems (on the infinite lattice) has a unique invariant law
(below𝜆 c and𝛽 c) and another regime where there are more invariant laws (above𝜆 c and
𝛽c). Indeed, for the contact process, the delta measure on the empty configuration is always
an invariant law, but above𝜆 c, a second, nontrivial invariant law also appears. Potts models
have𝑞invariant laws (one corresponding to each color) above the critical point. 7 Multiple
invariant laws are a general phenomenon associated with phase transitions.
Phase transitions are classified intofirst orderandsecond orderphase transitions. 8 Second
order phase transitions are also calledcontinuousphase transitions. The phase transitions in
Figures 1.4 and 1.6 are both second order, since the functions𝜃and𝑚 ∗ are continuous at the
critical points𝜆 c and𝛽 c, respectively. Also, second order phase transitions are characterized
by the fact that at the critical point, there is only one invariant law. By contrast, if we would
draw the function𝑚∗(𝛽)of a Potts model for sufficiently large values of𝑞(in dimension two,
7 More precisely, they have𝑞invariant laws that have the additional property that they are also translation
invariant in space. Depending on the dimension, there may exist additional invariant laws that are not
translation invariant.
8 This terminology was introduced by Paul Ehrenfest. The idea is that in first order phase transitions, the first
derivative of the free energy has a discontinuity, while in a second order phase transitions, the first derivative
of the free energy is continuous and only the second derivative makes a jump.
1.5 Phase transitions11
space
time
0 100 200 300 400 500
0
500
1000
1500
2000
2500
space
time
0 100 200 300 400 500
0
500
1000
1500
2000
2500
Figure 1.7Time evolution of a one-dimensional voter model (above) and a
one-dimensional Potts model with a high value of𝛽(below).
for𝑞 >4), then the plot of𝑚 ∗ would make a jump at𝛽 c and the system would have multiple
invariant laws at this point, which means that this phase transition is first order.
It can be difficult to prove that a given phase transition is first or second order. While for
the two-dimensional Ising model, continuity of the magnetization follows from Onsager’s
solution [Ons44], the analogous statement for the three-dimensional Ising model was only
proved recently [ADS15] (70 years after Onsager!).
For the Ising model, it is known (but only partially proved) that
𝑚∗(𝛽)∝(𝛽−𝛽 c)𝑐 as𝛽↓𝛽 c,
where𝑐is acritical exponent, which is given by 9
𝑐=1/8 in dim 2, 𝑐≈0.326 in dim 3,and𝑐=1/2 in dim≥4.
9 This exponent is traditionally called𝛽. The values given here are taken from the Wikipedia pageIsing critical
exponents(retrieved 9.2.2025).
12Introduction
For the contact process, it has numerically been observed that
𝜃(𝜆)∝(𝜆−𝜆 c)𝑐 as𝜆↓𝜆 c,
with a critical exponent [HHL08, Table 4.3]
𝑐≈0.276 in dim 1, 𝑐≈0.583 in dim 2,
𝑐≈0.813 in dim 3,and𝑐=1 in dim≥4.
In theoretical physics, (nonrigorous)renormalization group theoryis used to explain these
critical exponents and calculate them. According to this theory, critical exponents areuniver-
sal. For example, the nearest-neighbor model and the range𝑅models with different values of
𝑅all have different values of the critical point, but the critical exponent𝑐has the same value
for all these models.10 Also, changing from the square lattice to, for example, the triangular
lattice has no effect on𝑐.
Critical exponents are associated only with second order phase transitions. At the critical
point of a second order phase transition, one observescritical behavior, which involves, for
example, power-law decay of correlations. For this reason, physicists use the term “critical
point” only for second order phase transitions.
So far, there is no mathematical theory that can explain critical behavior, except in high
dimensions (where one uses a technique called thelace expansion) and in a few two-
dimensional models (that have a conformally invariant scaling limit that can be described
using the Schramm-Loewner equation).
