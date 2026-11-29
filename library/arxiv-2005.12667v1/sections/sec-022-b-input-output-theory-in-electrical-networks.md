---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-022-b-input-output-theory-in-electrical-networks
section_title: "B Input-output theory in electrical networks"
section_number: null
pages: 21-22
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
While the master equation describes the system’s
damped dynamics, it provides no information on the ﬁelds
radiated by the system. Since radiated signals are what
are measured experimentally, it is of practical importance
to include those in our model.
This is known as the input-output theory for which two
standard approaches exist. The ﬁrst is to work directly
with Eq. (67) and consider Heisenberg picture equations
of motion for the system and ﬁeld annihilation opera-
tors ˆa and ˆbω. This is the route taken by Gardiner and
Collett, which is widely used in the quantum optics liter-
ature (Collett and Gardiner, 1984; Gardiner and Collett,
1985).
An alternative approach is to introduce a decomposition
of the transmission line modes in terms of left- and right-
moving ﬁelds, linked by a boundary condition at the
position of the oscillator which we take to be x = 0 with
the transmission line at x ≥0 (Yurke and Denker, 1984).
The advantage of this approch is that the oscillator’s
input and output ﬁelds are then deﬁned in terms of easily
identiﬁable left- (ˆbLω) and right-moving (ˆbRω) radiation
ﬁeld components propagating along the transmission line.
To achieve this, we replace the modes cos(ωx/v)ˆbω in
Eqs. (65a) and (65b) by (ˆbRωeiωx/v+ˆbLωe−iωx/v)/2. Since
the number of degrees of freedom of the transmission
line has seemingly doubled, the modes ˆbL/Rω cannot be
independent. Indeed, the dynamics of one set of modes
is fully determined by the other set through a boundary
condition linking the left- and right-movers at x = 0.
To see this, it is useful to ﬁrst decompose the voltage
ˆV (x, t) = ˙ˆΦtml(x, t) at x = 0 into left-moving (input) and
right-moving (output) contributions as ˆV (t) = ˆV (x =
0, t) = ˆVin(t) + ˆVout(t), where
ˆVin/out(t) = i
Z ∞
0
dω
r
ℏω
4πcv eiωtˆb†
L/Rω + H.c.
(70)
The boundary condition at x = 0 follows from Kirchhoﬀ’s
current law
ˆI(t) =
ˆVout(t) −ˆVin(t)
Ztml
,
(71)
where the left-hand side ˆI(t) = (Cκ/Cr) ˙ˆQr(t) is the
current injected by the sample, with ˆQr the oscillator
charge (see Appendix C for a derivation), while the right-
hand side is the transmission line voltage diﬀerence at
x = 0.6 A mode expansions of the operators involved
6 Note that if instead we have a boundary condition of zero current
in Eq. (71) leads to the standard input-output relation
(see Appendix C for details)
ˆbout(t) −ˆbin(t) = √κˆa(t),
(72)
where the input and output ﬁelds are deﬁned as
ˆbin(t) =
−i
√
2π
Z ∞
−∞
dω ˆbLωe−i(ω−ωr)t,
(73)
ˆbout(t) =
−i
√
2π
Z ∞
−∞
dω ˆbRωe−i(ω−ωr)t
(74)
and satisfy the commutation relations [ˆbin(t),ˆb†
in(t′)] =
[ˆbout(t),ˆb†
out(t′)] = δ(t −t′). To arrive at Eq. (72), terms
rotating at ω + ωr have been dropped based on the al-
ready mentioned assumption that the system only re-
sponds to frequencies ω ≃ωr such that these terms are
fast rotating (Yurke, 2004). In turn, this approximation
allows to extend the range of integration from (0, ∞) to
(−∞, ∞) in Eqs. (73) and (74). We have also approxi-
mated λ(ω) ≃λ(ωr) over the relevant frequency range.
These approximations are compatible with those used to
arrive at the Lindblad-form Markovian master equation
of Eq. (68).
The same expressions and approximations can be used
to obtain the equation of motion for the resonator ﬁeld ˆa(t)
in the Heisenberg picture, which takes the form (see Ap-
pendix C for details)
˙ˆa(t) = i[ ˆHS, ˆa(t)] −κ
2 ˆa(t) + √κˆbin(t).
(75)
This expression shows that the resonator dynamics is
determined by the input ﬁeld (in practice, noise or drive),
while Eq. (72) shows how the output can, in turn, be found
from the input and the system dynamics. The output ﬁeld
thus holds information about the system’s response to the
input and which can be measured to, indirectly, give us
access to information about the dynamics of the system.
As will be discussed in more detail in Sec. V, this can
be done, for example, by measuring the voltage at some
x > 0 away from the oscillator. Under the approximations
used above, this voltage can be expressed as
ˆV (x, t) ≃
r
ℏωrZtml
2

eiωrx/v−iωrtˆbout(t)
+ e−iωrx/v−iωrtˆbin(t) + H.c.

.
(76)
Note that this approximate expression assumes that all
relevant frequencies are near ωr and furthermore neglects
all non-Markovian time-delay eﬀects.
at x = 0, it would follow that ˆVin(t) = ˆVout(t), i.e. the endpoint
simply serves as a mirror reﬂecting the input signal.
ˆHS
Φx
FIG. 12
Transmon qubit capacitively coupled to a semi-
inﬁnite transmission line and inductively to a ﬂux line. These
ports are used to control the qubit state and to change its
transition frequency. They also lead to qubit decay into the
transmission line and to dephasing due to ﬂux noise.
In this section we have considered a particularly simple
setup: A single quantum system connected to the endpoint
of a semi-inﬁnite transmission line. More generally, quan-
tum systems can be made to interact by coupling them to
a common transmission line, and multiple transmission
lines can be used to form quantum networks. These more
complex setups can be treated using the SLH formalism,
which generalizes the results in this section (Combes et al.,
2016; Gough and James, 2009).
