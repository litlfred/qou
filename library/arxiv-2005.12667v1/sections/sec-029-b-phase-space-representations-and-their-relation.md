---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-029-b-phase-space-representations-and-their-relation
section_title: "B Phase-space representations and their relation to field detection"
section_number: null
pages: 28-29
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
detection
In the context of ﬁeld detection, it is particularly useful
to represent the quantum state of the electromagnetic ﬁeld
using phase-space representations. There exists several
such representations and here we focus on the Wigner
function and the Husimi-Q distribution (Carmichael, 2002;
Haroche and Raimond, 2006). This discussion applies
equality well to the intra-cavity ﬁeld ˆa as to the ﬁltered
output ﬁeld ˆaf.
The Wigner function is a quasiprobability distribution
given by the Fourier transform
Wρ(x, p) = 1
π2
ZZ ∞
−∞
dx′dp′Cρ(x′, p′)e2i(px′−xp′)
(100)
of the characteristic function
Cρ(x, p) = Tr
n
ρ e2i(p ˆ
X−x ˆ
P )o
.
(101)
With ρ the state of the electromagnetic ﬁeld, Cρ(x, p) can
be understood as the expectation value of the displace-
ment operator
ˆD(α) = e2i(p ˆ
X−x ˆ
P ) = eαˆa†−α∗ˆa,
(102)
with α = x + ip, see Eq. (86).
Coherent states, already introduced in Eq. (85), have
particularly simple Wigner functions. Indeed, as illus-
trated schematically in Fig. 17, the Wigner function
X
P
Xφ
φ
Xφ+π/2
Xφ
P(Xφ)
FIG. 17
Pictorial phase-space distribution of a coherent state
and its marginal along an axis Xφ rotated by φ from X.
W|β⟩(α) of the coherent state |β⟩is simply a Gaussian
centered at β in phase space:
W|β⟩(α) = 2
π e−2|α−β|2.
(103)
The width 1/
√
2 of the Gaussian is a signature of quantum
noise and implies that coherent states saturate the Heisen-
berg inequality, ∆X∆P = 1/2 with ∆O2 = ⟨ˆO2⟩−⟨ˆO⟩2.
We note that, in contrast to Eq. (103), Wigner functions
take negative values for non-classical states of the ﬁeld.
In the context of dispersive qubit measurements, the
Wigner function is particularly useful because it is related
to the probability distribution for the outcome of measure-
ments of the quadratures ˆX and ˆP. Indeed, the marginals
P(x) and P(p), obtained by integrating Wρ(x, p) along
the orthogonal quadrature, are simply given by
P(x) =
Z ∞
−∞
dp Wρ(x, p) = ⟨x|ρ|x⟩,
(104a)
P(p) =
Z ∞
−∞
dx Wρ(x, p) = ⟨p|ρ|p⟩,
(104b)
where |x⟩and |p⟩are the eigenstate of ˆX and ˆP, re-
spectively. This immediately implies that the probabil-
ity distribution of the outcomes of an ideal homodyne
measurement of the quadrature ˆXφ is given by P(xφ)
obtained by integrating the Wigner function Wρ(α) along
the orthogonal quadrature ˆXφ+π/2. This is schematically
illustrated for a coherent state in Fig. 17.
Another useful phase-space function is the Husimi-Q
distribution which, for a state ρ, takes the simple form
Qρ(α) = 1
π ⟨α|ρ|α⟩.
(105)
This function represents the probability distribution of
ﬁnding ρ in the coherent state |α⟩and, in contrast to
Wρ(α), it is therefore always positive.
Since Qρ(α) and Wρ(α) are both complete descrip-
tions of the state ρ, it is not surprising that one can
be expressed in terms of the other.
For example, in
terms of the Wigner function, the Q-function takes the
form (Carmichael, 2002)
Qρ(α) = 2
π
Z ∞
−∞
d2β Wρ(β)e−2|α−β|2 = Wρ(α) ∗W|0⟩(α).
(106)
The Husimi-Q distribution Qρ(α) is thus obtained by con-
volution of the Wigner function with a Gaussian, and is
therefore smoother than Wρ(α). As made clear by the sec-
ond equality, this Gaussian is in fact the Wigner function
of the vacuum state, W|0⟩(α), obtained from Eq. (103)
with β = 0. In other words, the Q-function for ρ is ob-
tained from the Wigner function of the same state after
adding vacuum noise. As already illustrated in Fig. 16,
heterodyne detection with an IQ mixer adds (ideally)
vaccum noise to the signal before detection. This leads
to the conclusion that the probability distributions for
the simultaneous measurement of two orthogonal quadra-
tures in heterodyne detection is given by the marginals
of the Husimi-Q distribution rather than of the Wigner
function (Caves et al., 2012).
