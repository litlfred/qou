---
doc_id: arxiv-1510.00971v4
doc_title: "AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS"
section_id: sec-027-63-absolutely-continuous-pure-point-and-singular
section_title: "Absolutely continuous, pure point, and singular continuous parts of the spectrum"
section_number: 6.3
pages: 50-55
source_pdf: 1510.00971v4.pdf
source_sha256: 456f1fff4cb8bf15
toc_source: outline
doc_brief: "AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS — The article surveys the main topics, techniques, and results of the theory of periodic operators arising in mathemati- cal physics and other areas."
---
ous parts of the spectrum. According to Theorem 6.9, one needs
to understand the spectrum of the operator A acting in L2(T∗) as mul-
tiplication by a continuous piece-wise analytic scalar function a(k)
(6.5)
(Af)(k) = a(k)f(k).
Theorem 6.10. The following holds:
(1) The singular continuous spectrum of the operator A is empty:
(6.6)
σsc(A) = ∅.
(2) The pure point spectrum consists of all values λ such that the
λ-level set of a(k) has positive measure. In particular, if there
is no positive measure “ﬂat piece” a = const, then σpp(A) = ∅
and thus the whole spectrum is absolutely continuous:
σ(A) = σac(A).
(3) For each λ ∈σpp(A), the function a(k) is constant on an open
set.
We thus get the following result:
Corollary 6.11. For any periodic self-adjoint elliptic operator H, one
has:
AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS
51
(1) The singular continuous spectrum is empty: σsc(A) = ∅.
(2) The pure point spectrum consists of all values λ such that the
λ-level set of some of λj(k) has positive measure.
(3) If the pure point spectrum is non-empty, then at least one of the
band functions λj is constant on an open set.
(4) The pure point spectrum consists of all values λ0, such the com-
plex Bloch variety BH,C contains the ﬂat component λ = λ0.
The last statement of this theorem follows from analyticity of the
Bloch variety (Theorem 5.14), which forces any small piece of a con-
stant branch to extend to the whole ﬂat component. Since Theorem
5.19 prohibits such a situation for the Schr¨odinger operator −∆+V (x),
one reaches the following conclusion:
Theorem 6.12. (Thomas [383]) Under the conditions of Theorem
5.19, the spectrum of the Schr¨odinger operator with periodic potential
is absolutely continuous.
As it was the case with Theorem 5.19, here the condition of bound-
edness of the periodic potential is a signiﬁcantly stronger than needed
(see, e.g., [333, Section VIII.16]). One, however, should not get over-
excited about dropping conditions on the coeﬃcients in the highest
order terms, since when they are going below those guaranteeing weak
uniqueness of continuation property, one can get point spectrum, as it
was shown by Filonov [145]. We will return to this discussion a little
bit further in the text.
Since the famous work [383] by L. Thomas, all proofs of the absolute
continuity of the spectra of periodic elliptic operators followed the same
scheme: proving absence of ﬂat components in the dispersion relation
(Bloch variety). Due to the usually hard technical work of many re-
searchers (Birman & Suslina, Danilov, Derguzov, Filonov, Friedlander,
Klopp, Krupchyk & Uhlmann, Kuchment & Levendorskii, Morame, Si-
mon, Shen, Shterenberg, Sobolev, Thomas, and many others), absolute
continuity of the spectrum has been proven for many (but still not
all) second order scalar elliptic periodic operators, as well as periodic
Pauli, Dirac, elasticity theory, and in some cases Maxwell operators,
see [39,44,45,47,48,87–97,151,161,170,171,196,217,228,238,245,253,
333,341,342,344,348,363,383,385] and references therein. However, the
following conjecture still remains unproven, even under assumption of
inﬁnite diﬀerentiability of the coeﬃcients of the operator:
Conjecture 6.13. The spectrum of any self-adjoint second order pe-
riodic elliptic scalar operator with “nice” (e.g., smooth) coeﬃcients is
absolutely continuous.
52
PETER KUCHMENT
In all works, except the Friedlander’s paper [161] and few papers
based upon it (e.g., [385]), the proof goes analogously to the one of The-
orem 5.19: dominating in the Fourier domain the lower order terms by
the principal part, which gets increasingly hard in presence of variable
coeﬃcients in the ﬁrst order terms (magnetic potential) and it does not
look feasible at all to treat variable coeﬃcients in the principal part of
the operator. The least technical approach, which beautifully avoids
these domination estimates and thus allows for variable coeﬃcients in
the second order terms, was due to Friedlander [161]. Regretfully, it
requires some symmetry condition on the operator, which seems to be
superﬂuous, but no one has succeeded in removing it.
There are also quite a few, often even more demanding, results on
absolute continuity for operators in periodic waveguides, on periodic
systems of curves and surfaces, etc. [24,99,130,148–150,162,208,209,
240,352,369,376,377,380].
Remark 6.14. Absolute continuity of the spectrum fails for some pe-
riodic elliptic operators of higher order.
Indeed, the Plis’ example [330] of a 4th order elliptic operator which
fails unique continuation property, i.e.
has a compactly supported
eigenfunction, can be easily massaged to produce a periodic example,
where σpp̸ = ∅[245].
This relation to the uniqueness of continuation theorems does not
seem accidental. As we have already mentioned, Filonov [145] con-
structed an example of a 2nd order periodic elliptic operator with non-
empty pure point spectrum, with the leading coeﬃcients falling just
below of what is needed for the weak uniqueness of continuation to
hold. Another evidence of this is the following result:
Theorem 6.15. [245, Theorems 4.1.5 and 4.1.6] Existence of an L2-
eigenfunction for a periodic elliptic operator is equivalent to existence
of a (diﬀerent) super-exponentially decaying eigenfunction, i.e. such
that
(6.7)
|u(x)| ≤Ce−|x|γ,
with some γ > 1 (depending on the order of the operator and dimension,
see details in [245, proof of Theorem 4.1.6]).
Conjecture 6.16. Existence of such a solution must violate some
“unique continuity at inﬁnity” property.
Regretfully, the only such result known that would apply to periodic
operators, due to Froese&Herbst& M.&T. Hoﬀman-Ostenhof [163] and
AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS
53
independently Meshkov [285], is not strong enough to lead to new ab-
solute continuity theorems. E.g., it does not allow variable coeﬃcients
in the terms of the ﬁrst and second orders.
Another conﬁrmation of the relation with the uniqueness of continu-
ation comes from equations on discrete or quantum graphs, where the
uniqueness of continuation does not hold. And sure enough, one can
ﬁnd compactly supported eigenfunctions for 2nd order elliptic periodic
operators on such graphs (see [28, and references therein] and Fig. 18).
Figure 18. A compactly supported eigenfunction on a
quantum graph.
6.3.1. Density of states. An important object in spectral theory and
solid state physics is the so called density of states of a self-adjoint
periodic elliptic operator H. Here is the idea: consider an “appropri-
ate” sequence of expanding when N →∞domains VN ⊂Rn, eventu-
ally covering the whole space. After imposing “appropriate” boundary
conditions on these domains, one can consider the counting function of
eigenvalues λj of the resulting operator with discrete spectrum:
(6.8)
#{λj < λ}.
Now one normalizes this function by the volume of the domain VN and
takes the limit when N →∞:
Deﬁnition 6.17. The integrated density of states (IDS) of the
operator H is
(6.9)
ρ(λ) := lim
N→∞
1
|VN|#{λj < λ}.
One certainly wonders whether the limit exists and is independent
of the choice of the expanding domains VN and boundary conditions
imposed. Under appropriate conditions on those, the answer is a “yes”
to both questions (see Shubin [353], where this is done even for almost
periodic coeﬃcients, and Adachi and Sunada [2] for a more general
discussion).
54
PETER KUCHMENT
Without listing the conditions, we just acknowledge that, assuming
that the lattice is transformed to Zn, this is true when one picks VN as
the sequence of cubes {x ∈Rn ||xj| ≤N, j = 1, . . . , n} for N ∈Z+ and
one imposes periodic boundary conditions on those (recall our previous
discussion of Born-Karman conditions).
Then a simple calculation shows that the density of states can be
described in terms of the dispersion relation λj(k) as follows:
Theorem 6.18.
(6.10)
ρ(λ) =
X
j
µ{k ∈T∗| λj(k) < λ},
where µ is the previously deﬁned Haar measure on the torus T∗.
Due to the analytic nature of the band functions we have studied,
one gets
Corollary 6.19.
(1) The IDS is a piecewise analytic function of λ.
(2) Unless a ﬂat band function λ = const is present, the IDS is
continuous.
(3) Singularities of the IDS can arise if λ is a singular or critical
value of the dispersion relation (Van Hove singularities).
Deﬁnition 6.20. The density of states (DS) is the Radon-Nikodim
derivative of the IDS with respect to the Lebesque measure:
(6.11)
g(λ) := dρ
dλ.
Theorem 6.21.
(6.12)
g(λ) = (2π)−n X
j
Z
λj=λ
ds
|∇kλj|.
The Figure 19 illustrates these notions17: Noticing that in (6.12)
one encounters the integral of a holomorphic form over a real cycle on
the Fermi surface Fλ, allows one to use powerful techniques of several
complex variables (see Gerard [168] and Gieseker&Kn¨orrer&Trubowitz
[173,174]), which we are unable to address here.
17The picture is borrowed from http://www.nature.com/srep/2014/140721/srep05709/images article/srep0570
f1.jpg
AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS
55
Figure 19. a) Dispersion relation. b) The correspond-
ing density of states.
