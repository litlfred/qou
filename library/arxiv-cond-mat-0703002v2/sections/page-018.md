---
doc_id: arxiv-cond-mat-0703002v2
doc_title: "Charge insensitive qubit design derived from the Cooper pair box"
section_id: page-018
section_title: "Page 18"
section_number: null
pages: 18-18
source_pdf: 0703002v2.pdf
source_sha256: d46c9a6a9e5a1c09
toc_source: undetermined
doc_brief: "Charge insensitive qubit design derived from the Cooper pair box — 21 sections: Page 1; Page 2; Page 3"
---
FIG. 12: (Color online) (a) Full capacitance network for the
transmon device. (b) Simpliﬁed schematic of the transmon
device design (not to scale). (c) Reduced network.
ing only the eﬀective voltage V between bottom ground
plane and center pin.
By Th´evenin’s theorem, any single-port linear network
of impedances and voltage sources can be substituted
by an equivalent circuit consisting of one voltage source
V ′ and one impedance. In our particular case it is use-
ful to retain the original gate voltage source Vg in the
equivalent circuit. This can be accomplished by allow-
ing for one additional impedance, as shown in Fig. 12(c).
The two eﬀective capacitances can be interpreted as an
eﬀective gate capacitance Cg and an eﬀective shunting
capacitance CB. Together, they adjust for the correct
voltage seen from the Josephson-junction port via the
parameter β = Vab/Vg = Cg/CΣ and the total capaci-
tance CΣ = CB + Cg + CJ between the nodes a and b;
see Fig. 12(c). [In the following, we absorb the junction
capacitance into CB.]
The parameters β and CΣ are extracted from the full
capacitance network as follows. Each conducting island,
enumerated by i = 1, . . . , n, is associated with a certain
charge Qi and a potential φi (with respect to inﬁnity).
These obey the linear relation Qi = P
j Cijφj. For each
island, we know either its charge or its potential. Let
us choose the island enumeration such that for islands
i ≤i0, the charges Q∗
i are known, whereas for i > i0
the potentials φ∗
i are known. (Here, the additional star
signals that the quantity is known.) We thus have the
following system of linear equations:
Q∗
i =
X
j≤i0
Cijφj +
X
j>i0
Cijφ∗
j
for i ≤i0
(A1)
Qi =
X
j≤i0
Cijφj +
X
j>i0
Cijφ∗
j
for i > i0,
(A2)
from which we can determine the unknown quantities
φ1, . . . , φi0, Qi0+1, . . . , Qn. With the solution, we can im-
mediately calculate the voltage exhibited at the a−b port
by subtracting the corresponding island potentials. This
yields the splitting parameter β. The total capacitance
CΣ is obtained from the full network by substituting the
voltage source by a short and calculating the total charg-
ing energy of the network when applying a voltage VJ
across the junction. Equating the result with CΣV 2
J /2,
one obtains the parameter CΣ.
The treatment of the transmon embedded in a trans-
mission line resonator is only slightly more complicated.
Again, the use of Th´evenin’s theorem allows for the re-
duction of the capacitance network to a few eﬀective ca-
pacitances, see Fig. 1(a). Here, the eﬀect of the resonator
can be modeled by a local LC oscillator [19]. Following
the standard quantization procedure for circuits [20], we
obtain
ˆH =
ˆφ2
r
2Lr
+ (CB + Cg) ˆQ2
r
2C2∗
(A3)
+ (Cg + Cin + Cr) ˆQ2
J
2C2∗
−EJ cos
2π
ℏ
ˆφJ

+ Cg ˆQr ˆQJ
C2∗
+ (CBCin + CgCin) ˆQrVg + CgCin ˆQJVg
C2∗
For simplicity, we have absorbed the junction capaci-
tances into the parallel capacitance CB, and introduced
the abbreviation
C2
∗= CBCg + CBCin + CgCin + CBCr + CgCr.
In Eq. (A3) the ﬁrst two terms describe the local oscil-
lator of the resonator, the two terms in the second line
capture the qubit’s degrees of freedom and the terms in
line 3 give the coupling between the two of them and the
coupling to the gate electrode. Taking into account that
ˆV = V 0
rms(ˆa + ˆa†) and assuming that Cr ≫CB, Cin, Cg,
we recover the Hamiltonian (3.1).
APPENDIX B: MATHIEU SOLUTION FOR THE
CPB HAMILTONIAN
We brieﬂy review the solution of the Hamiltonian (2.1)
in terms of Mathieu functions, generalizing the results
from Refs. [6, 16] to arbitrary values of the eﬀective oﬀset
charge ng. In the phase basis, the stationary Schr¨odinger
equation is given by
"
4EC

−i d
dϕ −ng
2
−EJ cos ϕ
#
ψ(ϕ) = Eψ(ϕ),
(B1)
where the boundary condition is ψ(ϕ) = ψ(ϕ + 2π). We
can recast Schr¨odinger’s equation in the standard form of
Mathieu’s equation by introducing the function g(x) ≡
e−2ingxψ(2x), so that
g′′(x) +
 E
EC
+ EJ
EC
cos(2x)

g(x) = 0.
(B2)
