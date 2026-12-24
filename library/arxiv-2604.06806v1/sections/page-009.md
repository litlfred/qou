---
doc_id: arxiv-2604.06806v1
doc_title: "Perturbative hydrogenic Lamb shifts and radiative decay rates -- an so(4,2)-based algebraic approach"
section_id: page-009
section_title: "Page 9"
section_number: null
pages: 9-9
source_pdf: 2604.06806v1.pdf
source_sha256: b2ebc43f9942b018
toc_source: undetermined
doc_brief: "Perturbative hydrogenic Lamb shifts and radiative decay rates -- an so(4,2)-based algebraic approach — 21 sections: Page 1; Page 2; Page 3"
---
time evolution operator entering (24) and (25). In particular, it is demonstrated in detail in appendix C that taking
advantage of a well known Baker-Campbell-Hausdorff relation for the groupSU(1,1) [31, 32] yields the final result
(NLM;a N|e−iΓ0(aNeΦ)T|NLM;a N) = (f(T,ϕ)) −2N
2F1(L+ 1−N,−L−N; 1; 1−|f(T,Φ)| 2) =
e−i2Nχ(T,Φ) (1−z(T,Φ)) LP (0,−1−2L)
N+L
1 +z(T,Φ)
1−z(T,Φ)

,
f(T,Φ) =|f(T,Φ)|e iχ(T,Φ) = cos(T/2) +isin(T/2) cosh Φ,
z(T,Φ) = 1−|f(T,Φ)| 2 =−sin 2(T/2) sinh2 Φ (29)
with the hypergeometric functions 2F1(a,b;c;z) and the Jacobi polynomialsP (α,β)
n (w). In order to establish the
relation between these hypergeometric functions and the Jacobi polynomials we have used the identity 2F1(L+ 1−
N,−L−N; 1,z) = (1−z) L+N 2F1(−N−L,N−L; 1;z/(z−1) =P (0,−1−2L)
N+L ((1 +z)/(1−z)) [33].
V. EVALUATION OF HYDROGENIC LAMB SHIFTS AND RADIATIVE DECAY RATES
For numerical evaluations of hydrogenic Lamb shifts and radiative decay rates based on the results of the previous
section it is convenient to circumvent potential problems arising from the oscillatoryT-dependence of the integrands
of (23) and (25). For large values of the principal quantum numberNsuch oscillations may cause significant numerical
problems. For holomorphic functions problems arising from rapidly oscillating integrands can be circumvented with
the help of Cauchy’s integral theorem by deforming the relevant integration path in appropriate ways. In particular,
in the case of theT-integrations involved in (23) and (25) this can be achieved by noting thatQ NLM (T,Φ) of (24)
is a holomorphic function ofTin the lower complexT-plane and that it involves both exponentially increasing
and exponentially decreasing functions ofTin this region. Thus, it is convenient to separate these two types of
contributions by expandingQ NLM (T,Φ) into a power series in the exponential functionse −inT , i.e.
QNLM (T,Φ) = ˜QNLM (T,Φ) +
N−1X
n=L
e−inTR(N,L)
n (cosh Φ) (30)
with
R(N,L)
n (cosh Φ) = 1
2|(NLM;a N|eiΦG4|nLM;a N)| 2−1
4|(NLM;a N|eiΦG4|(n+ 1)LM;a N)| 2−
1
4|(NLM;a N|eiΦG4|(n−1)LM;a N)| 2,(31)
so that ˜Q(T,ϕ) contains all exponential terms withn≥N. The matrix elements involved in (30) can be obtained
directly from (C18) and (C26) of appendix C or alternatively by a power series expansion with respect to the variable
e−iT with the help of algebraic programs, such as Mathematica [34]. Thus, using contour integration and noting that
the contribution of ˜QNLM (T,Φ) vanishes along a semicircle at infinity in the lower complexT-plane, (25) can be
rewritten in the equivalent form
∆ENLM =− 4mec2α0(Zα0)2
3πN 2
Z ∞
0
dΦ−1 +
p
1 + 2(Zα0/N)2eΦ sinh Φp
1 + 2(Zα0/N)2eΦ sinh Φ
×
 Z ∞
0
dτ eτNe−Φd ˜QNLM
dτ (T=−iτ,Φ) +
N−1X
n=L
nR(N,L)
n (cosh Φ)
 P
Ne−Φ−n −iπδ(Ne −Φ−n)
!
(32)
withPindicating that in the principal value of the Φ-integration has to be taken. Analogous expressions can easily
be obtained for the other equivalent representations of ∆E NML in (23) or (25).
The last term of (32) involving theδ-distribution is purely imaginary and yields the total radiative decay rate
ΓNLM of the hydrogenic energy eigenstate|NLM⟩to all radiatively coupled lower lying energy eigenstates with
principal quantum numbers 1≤n≤N−1. The partial radiative decay rate due to radiative transitions from the
hydrogenic state|NLM⟩to energetically lower lying energy eigenstates with a particular principal quantum number
n(irrespective of the helicity of the spontaneously emitted photon) is given by
Γ(NLM)
n =−2π 4α0
3πN 2R(NL)
n (cosh Φ0)−1 +
p
1 + 2(Zα0/N)2eΦ0 sinh Φ0p
1 + 2(Zα0/N)2eΦ0 sinh Φ0
mec2(Zα0)2
ℏ

(33)
