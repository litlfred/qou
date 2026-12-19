---
doc_id: arxiv-2305.18229v1
doc_title: "Dynamical Symmetries of the H Atom, One of the Most Important Tools Of Modern Physics: SO(4) to SO(4,2), Background, Theory, and Use in Calculating Radiative Shifts"
section_id: sec-049-so42-calculation-of-the-radiative-shift-for-the
section_title: "SO(4,2) Calculation of the Radiative Shift for the Schrodinger Hydrogen Atom"
section_number: null
pages: 57-60
source_pdf: 2305.18229v1.pdf
source_sha256: 5436037262882357
toc_source: outline
doc_brief: "Dynamical Symmetries of the H Atom, One of the Most Important Tools Of Modern Physics: SO(4) to SO(4,2), Background, Theory, and Use in Calculating Radiative Shifts — Understanding the hydrogen atom"
---
In the 1930’s it was generally believed that the Dirac equation predicted the energy levels of
the hydrogen atom with excellent accuracy, but there were some questions about the prediction that
the energy levels for a given principal quantum number and given total angular momentum were
independent of the orbital angular momentum. To finally resolve this issue, in 1947 Willis Lamb and
his student Robert Retherford at Columbia University in New York City employed rf spectroscopy
and exploited the metastability of the hydrogen 2s1/2 level in a beautiful experiment and determined
that the 2s1/2 and 2p1/2 levels were not degenerate and that the energy difference between the levels
was about 1050 MHz, or 1 part in 106 of the 2s1/2 level [145][146]. Shortly thereafter Hans Bethe [147]
published a ground breaking nonrelativistic quantum theoretical calculation of the shift assuming it
Symmetry 2023, 00, 0 58 of 68
was due to the interaction of the electron with the ground state electromagnetic field of the quantum
vacuum field. This radiative shift accounted for about 96% of the measured shift. The insight that
one needed to include the interaction of the atom with the vacuum fluctuations and how one could
actually do it ushered in the modern world of quantum electrodynamics[7]. Here we compute in the
non-relativistic dipole approximation and to first order in the radiation field, as did Bethe, the radiative
shift but we use group theoretical methods based on the SO(4,2) symmetry of the non-relativistic
hydrogen atom as developed in this paper. Bethe’s calculation required the numerical sum over
intermediate states to obtain the average value of the energy of the states contributing to the shift. In
our calculation, we do not use intermediate states, and we derive an integral equivalent to Bethe’s log,
and more generally derive the shift for all levels in terms of a double integral.
An expression for the radiative shift ∆NL for energy level EN of a hydrogen atom in a state|NL⟩
can be readily obtained using second order perturbation theory (to first order in α the radiation field)
[6][148][149][150]
∆NL = 2αc
3πm2
s
∑
n
Z ωc
0
dω (En− EN)⟨NL|pi|n⟩⟨n|pi|NL⟩
En− EN + ω− iϵ , (285)
where ωC is a cutoff frequency for the integration which we will take as ωc = m.
This expression, which is the same as Bethe’s, has been derived by inserting a complete set of
states|n⟩⟨n|, a step which we eliminate with our group theoretical approach:
∆NL = 2α
3πm2
Z ωc
0
dω⟨NL|pi
H− EN
H− (EN− ω)− iϵ pi|NL⟩ (286)
If we add and subtract ω from the numerator we find the real part of the shift is
Re∆NL = 2α
3πm2 Re
Z ωc
0
dω[⟨NL|p2|NL⟩− ωΩNL ] (287)
where
ΩNL =⟨NL|pi
1
H− EN + ω− iϵ pi|NL⟩ (288)
and
H = p2
2m− Zα
r . (289)
The imaginary part of the shift gives the width of the level[7].
The matrix element ΩNL can be converted to a matrix element of a function of the generators
ΓA taken between eigenstates|nlm ) of (Zα)−1. To do this we insert factors of 1 =√r 1√r and use the
definitions of the ΓA in terms of the canonical variables, Eqs. 254, 256, 258. Letting the parameter a
take the value aN we obtain the result
ΩNL = mν
N2 (NL|Γi Γn(ξ)− ν Γi|NL ) (290)
where
n0(ξ) = 2 + ξ
2√1 + ξ = cosh ϕ ni = 0 n4(ξ) =− ξ
2√1 + ξ =− sinh ϕ (291)
and
ξ = ω
|EN| ν = N√1 + ξ = Ne−ϕ. (292)
From the definitions we see ϕ = 1
2 ln(1 + ξ) > 0 and nA(ξ)nA(ξ) =−1. The quantity
ν = mZαp
−2m(EN− ω)
Symmetry 2023, 00, 0 59 of 68
may be considered the effective principal quantum number for a state of energy EN− ω. The
contraction over i in ΩNL may be evaluated using the group theoretical formula Eq. 252:
ΩNL =−2 mν2
N2
Z ∞
0
dseνs d
ds

sinh2 s
2 MNL (s)

− m ν
N2 (NL|Γ4
1
Γn(ξ)− ν Γ4|NL ) + m ν
N2 (NL|Γ0
1
Γn(ξ)− ν Γ0|NL )
(293)
where
MNL (s) = ( NL|e−Γn(ξ) s|NL ). (294)
In order to evaluate the last-two terms in ΩNL we can express the action of Γ4 on our states in terms of
Γn(ξ)− ν. Substituting the equation
Γ0|NL ) = N|NL ) (295)
into the expression for Γn(ξ)− ν, with n(ξ) given by Eq. 291, gives
Γ4 = N−
 1
sinh ϕ

(Γn(ξ)− ν) (296)
when acting on the state |NL). If we substitute Eq. 296 into the expression for the Re∆ENL Eq. 287,
using Eq. 293 for ΩNL, and simplify using the virial theorem
(NL|p2|NL ) = a2
N
we find that the term in p2 exactly cancels the last two terms in ΩNL, yielding the result
Re∆ENL = 4mα(Zα)4
3πN4
Z ϕc
0
dϕ sinh ϕeϕ
Z ∞
0
ds eνs d
ds

sinh2 s
2 MNL (s)

(297)
where
ϕc = 1
2 ln

1 + ωc
|EN|

= 1
2 ln

1 + 2N2
(Zα)2

(298)
and ωc = m.
Comparison to the Bethe Logarithm
The first order non-relativistic radiative shift is commonly given in terms of the Bethe logarithm
γ(N, L) which is interpreted as the weighted average over all states, including scattering states, of
ln|En−EN|
1
2 m(Zα)2 [148] :
γ(N, L) ∑S
n (En− EN)⟨N0|pi| n⟩⟨ n|pi| N0⟩
= ∑S
n (En− EN)⟨NL|pi| n⟩⟨ n|pi| NL⟩ ln|En−EN|
1
2 m(Zα)2
. (299)
We use the dipole sum rule
2
s
∑
n
(En− EN)⟨N|pi| n⟩⟨ n|pi| N⟩ =
D
N

∇2V

 N
E
(300)
and apply it for the Coulomb potential∇2V(r) = 4πZαδ(r). The use of the Bethe log allowed Bethe to
take the logarithmic expression obtained from the frequency integration outside the summation over
the states, and replace it with the average value. Only the S states contribute to the expectation value
in Eq. 300, giving from Eq. 285 an expression for the shift
Re ∆ENL =
 4m
3π α(Zα)4
 1
N3

δL0 ln 2
(Zα)2− γ(N, L)

. (301)
Symmetry 2023, 00, 0 60 of 68
Comparing the shift in terms of MNL Eq. 297 to the shift in terms of γ(N, L) we find that the Bethe log
is
γ(N, L) =−
Z ϕc
0
dϕ sinh ϕ eϕ
Z ∞
0
ds eνs d
ds

sinh2 s
2 MNL (s)

+ δL0ln 2
(Zα)2 (302)
