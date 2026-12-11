---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-069-1-classical-gate-voltage
section_title: "Classical gate voltage"
section_number: 1
pages: 62-63
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
Consider ﬁrst the circuit shown in Fig. 34(a), illustrat-
ing a transmon biased by an external voltage Vg. Follow-
ing Vool and Devoret (2017), we start by associating a
branch ﬂux Φi(t) =
R t
−∞dt′ Vi(t′) to each branch of the
circuit, with Vi the voltage across branch i = A, B, C
indicated in Fig. 34(a). Because Kirchoﬀ’s laws impose
constraints between the branch ﬂuxes, these ﬂuxes are not
independent variables and are therefore not independent
degrees of freedom of the circuit. Indeed, Kirchoﬀ’s volt-
age law dictates that VC + VB + VA = Vg + ˙ΦB + ˙ΦA = 0
where we have used the sign convention dictated by the
(arbitrarily chosen) orientation of the arrows in Fig. 34(a).
This constraint allows us to eliminate ΦB in favor of ΦA.
Moreover, following Kirchoﬀ’s current law, the currents
IA and IB ﬂowing into and out of the node indicated
by the black dot in Fig. 34(a) obey IA = IB. This con-
straint can be expressed in terms of the branch ﬂuxes
using the constitutive relations for the capacitances Cg
and CΣ = CS + CJ
QA = CΣ ˙ΦA,
QB = Cg ˙ΦB,
(A1)
as well as the Josephson current relation
IJ = Ic sin ϕA,
(A2)
where ϕA = (2π/Φ0)ΦA and Ic is the critical current. We
can thus write IA = ˙QA + IJ = CΣ ¨ΦA + Ic sin ϕA and
IB = ˙QB = Cg ¨ΦB. Combining the above expressions, we
arrive at
CΣ ¨ΦA + Ic sin ϕA = −Cg(¨ΦA + ¨ΦC).
(A3)
Here, ˙ΦC = Vg is the applied bias voltage and the only
dynamical variable in the above equation is thus ΦA. As
can easily be veriﬁed, this equation of motion for ΦA can
equivalently be derived from the Euler-Lagrange equation
for ΦA with the Lagrangian
LT = CΣ
2
˙Φ2
A + Cg
2 ( ˙ΦA + ˙ΦC)2 + EJ cos ϕA,
(A4)
where EJ = (Φ0/2π)Ic.
The corresponding Hamiltonian can be found by ﬁrst
identifying the canonical momentum associated to the
coordinate ΦA, QA = ∂LT /∂˙ΦA = (CΣ +Cg) ˙ΦA +Cg ˙ΦC,
and performing a Legendre transform to obtain (Goldstein
et al., 2001)
HT = QA ˙ΦA −LT = (QA −CgVg)2
2(CΣ + Cg)
−EJ cos ϕA, (A5)
where we have made the replacement ˙ΦC = Vg and
dropped the term CgV 2
g /2 which only leads to an overall
shift of the energies. Promoting the conjugate variables
to non-commuting operators [ˆΦA, ˆQA] = iℏ, we arrive
at Eq. (20) where we have assumed that Cg ≪CΣ to
simplify the notation.
