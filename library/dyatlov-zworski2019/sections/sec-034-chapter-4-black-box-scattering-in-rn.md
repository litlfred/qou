---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-034-chapter-4-black-box-scattering-in-rn
section_title: "Chapter 4. Black box scattering in Rn"
section_number: null
pages: 225-226
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
SCATTERING IN Rn
4.1 General assumptions
4.2 Meromorphic continuation
4.3 Upper bounds on the number of resonances
4.4 Plane waves and the scattering matrix
4.5 Complex scaling
4.6 Singularities and resonance free regions
4.7 Notes
4.8 Exercises
In Chapters 2 and 3 we studied general properties of resonances in scat-
tering by compactly supported potential. More general compactly supported
perturbations include metric perturbations and obstacle scattering. They of-
fer many new interesting and relevant physical features such as presence of
trapping – see Figure 4.1.
For general results of the type seen in the case of potential scattering it is
convenient to replace a speciﬁc perturbation by an abstractly deﬁned black
box perturbation. The table below shows the basic diﬀerences and analogies
in the case when n is odd.
Here P denotes a self-adjoint operator equal to −∆outside B(0, R0) –
see Section 4.1 for precise assumptions. The operator P is assumed to act on
a Hilbert space H with an orthogonal decomposition HR0⊕L2(Rn\B(0, R0)).
The orthogonal projection onto the ﬁrst component – the black box – is
denoted 1lB(0,R0).
225
226
4. BLACK BOX SCATTERING IN Rn
An example is given by a compactly supported metric perturbation.
More precisely, let g, gjk −δjk ∈C∞
c (Rn), be a metric on Rn and let P be
the corresponding Laplace–Beltrami operator:
P = −∆g := −
1
p
|g|
X
j,k
∂xj
p
|g|gjk∂xk,
(gjk) := (gjk)−1,
|g| := det(gjk).
−∆+ V
Black Box
Meromorphy of the resolvent
If 1lB(0,R0)(P −i)−1 is compact then
RV (λ) : L2
comp →L2
loc;
R(λ) : Hcomp →Hloc is meromorphic;
Theorem 3.8.
Theorem 4.4.
Upper bound on the number
Upper bounds using bounds for
of resonances, N(r) ≤Crn;
eigenvalues of a reference operator:
Theorem 3.27.
N(r) ≤Crn#; Theorem 4.13.
Trace formula for resonances;
Trace formulae hold if for some k
Theorem 3.53.
1lB(0,R0)(P −i)−k ∈L1(H, H);
[SZ94],[Zw97].
Pole free regions;
Geometric assumptions about
Theorem 3.10
the classical ﬂow are needed;
Theorems 4.43, 6.10, 6.16,
[Ma02b],[SZ07a, §3].
Resonance expansions of waves;
Delicate when there are no large pole
Theorem 3.11
free regions; Theorem 7.20, [TZ00].
