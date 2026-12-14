---
doc_id: arxiv-hep-th-0002245v3
doc_title: "Local BRST cohomology in gauge theories"
section_id: sec-016-chunks-81-85
section_title: "chunk of 120 liness 81-85"
pages: 81-85
source_file: 0002245v3.pdf.txt
source_sha256: be719287c2bcfc85
toc_source: none (split by chunk of 120 lines, agent manual ingest)
text_source: supplied-text
doc_brief: "Local BRST cohomology in gauge theories — 21 sections: chunk of 120 liness 1-5; chunk of 120 liness 6-10; chunk of 120 liness 11-15"
---
s[I
αΘα]1 + d[IαΘα]0 = 0,
s[I
αΘα]0 = 0,
where [I
αΘα]p
is the p-form contained in I
α
(⋆C˜∗)Θα(˜q),
I
α
(⋆C˜∗)Θα(˜q) = X
2
p=0
[I
αΘα]p
.
Every I
α
(F01)Θα = [I
αΘα]0
can thus indeed be lifted to solutions of the consistency
condition with form-degrees 1 and 2.
It is now easy to complete the analysis. sω1+dω0 = 0 yields s(ω
1−[IαΘα]1−dη0
) =
0. By the result on H(s), the general solution of sω1 + dω0 = 0 is accordingly
ω
1 = [IαΘα]1 + dxµ
I
α
µ
(x, F01)Θα + sη1 + dη0(11.81)
where the I
α
µ
(x, F01) are arbitrary G-invariant local functions of the F01I and the x
µ
.
We know already that every [I
αΘα]1
can be lifted to [I
αΘα]2
. In order to lift an ω
1
as in Eq. (11.81), it is therefore necessary that the piece ˆω
1
:= dxµI
α
µ
(x, F01)Θα can be
lifted too. By arguments analogous to those used above, this requires dxωˆ
1 = 0 where
dx = dxµ∂/∂xµ. Since H1(dx) is trivial (ordinary Poincar´e lemma in R
2
), this gives
ωˆ
1 = dxJα
(x, F01)Θα for some G-invariant local functions J
α
(x, F01). This implies
that ˆω
1
is trivial in H(s|d). Indeed, using DµF01I = δ(ǫµνA
∗ν
I
), the G-invariance of
I
α and Jα
, and Eq. (11.13), one obtains
dxJ
α
(x, F01)Θα = d[J
α
(x, F01)Θα] − (dxµDµF01I )
∂Jα(x, F01)
∂F01I
Θα − J
α
(x, F01)dΘα
= d[J
α
(x, F01)Θα] + s

⋆A∗
I
∂Jα(x, F01)
∂F01I
Θα + J
α
(x, F01)A
I
∂Θα
∂CI

.
Hence, those solutions ω
1 which can be lifted are of the form [IαΘα]1 + sη′1 + dη′0
.
Inserting this in sω2 + dω1 = 0 yields s(ω
2 − [IαΘα]2 − dη′1
) = 0. Every element of
H(s) with form-degree 2 is dx-closed and thus dx-exact, due to H2(dx) = 0. Using
arguments as before, one concludes that the general solution of sω2 + dω1 = 0 is
ω
2 = [IαΘα]2 + sη′′2 + dη′′1
. (11.82)
Remark. Using the isomorphism H0
char(d, Ω) ≃ H2
2
(δ|d, Ω)⊕R ≃ H−2,2(s|d, Ω)⊕R
(see theorems 6.2 and 7.1), one deduces from the above result that H0
char(d, Ω) and
H0
char(d, I) are represented by arbitrary G-invariant polynomials in the F01I . These
cohomological groups are thus infinite dimensional. This explains the different results
as compared to higher dimensions where the nontrivial representatives of H
n−2
char (d, Ω)
correspond one-to-one to the free abelian gauge symmetries.
112

12 Discussion of the results for Yang-Mills type
theories
Theorem 11.1 gives the general solution of the consistency condition sa + db = 0
at all form-degrees and ghost numbers for theories of the Yang-Mills type without
free abelian gauge symmetries (in the sense of subsection 11.1) and in spacetime
dimensions greater than 2. The case of free abelian symmetries is treated in the next
section. In this section, we spell out the physical implications of the theorem by
expliciting the results in the relevant ghost numbers.
To that end we shall use the notation f([F, ψ]D) for functions that depend only
on the Yang-Mills field strengths, the matter fields and their covariant derivatives,
f([F, ψ]D) ≡ f(F
I
µν , DρF
I
µν , DρDσF
I
µν , . . ., ψi
, Dµψ
i
, DµDνψ
i
, . . .).
We recall that the results are valid for general Lagrangians of the Yang-Mills type,
provided these fulfill the technicality assumptions of “regularity” and “normality”
explained above. The results cover in particular the standard model and effective
gauge theories.
12.1 H−1,n(s|d): Global symmetries and Noether currents
12.1.1 Solutions of the consistency condition at negative ghost number
We start with the discussion of the results at negative ghost number. First, we
recall that the groups H−q,n(s|d) are trivial for q > 1. This implies that there is no
characteristic cohomology in form degree < n − 1, i.e., no non trivial higher order
conservation law. Any conserved local antisymmetric tensor Aµ1···µq (q > 1) is trivial,
i.e., equal on-shell to the divergence of a local antisymmetric tensor with one more
index,
q > 1 : ∂µ1A
µ1...µq ≈ 0, Aµ1...µq = A
[µ1...µq]
⇒ A
µ1...µq ≈ ∂µ0B
µ0µ1...µq
, Bµ0µ1...µq = B
[µ0µ1...µq]
.
We stress again that the important point in this statement is that the Bµ0µ1···µq
are local functions; the statement would otherwise be somewhat empty due to the
ordinary Poincar´e lemma for R
n
.
The only non-vanishising group at negative ghost number is H−1,n(s|d, Ω). The
nontrivial representatives of H−1,n(s|d, Ω) are the generators of the nontrivial global
symmetries, denoted by K∆ and KA in the previous section. Indeed, one must set
Θα = 1 in order that Eqs. (11.21) and (11.33) yield solutions with ghost number −1.
The general solution of the consistency condition with ghost number −1 is thus
ω
−1,n ∼ λ∆K∆ + λAKA,
in form-degree n, where K∆ and KA are related to the gauge invariant conserved
currents j∆ and to the characteristic classes PA(F) respectively, through
sK∆ + dj∆ = 0, j∆ ∈ I ,
sKA + dIn−1
A = PA(F), In−1A ∈ I .
113

That is, the coefficients of the antifields A
∗µ
I
and ψ
∗
i
in the K’s determine the transformations of the corresponding field in the global symmetry associated with the
conserved Noether currents.
12.1.2 Structure of global symmetries and conserved currents.
A determination of a complete set of gauge invariant nontrivial conserved currents j∆
depends on the specific model under study. It also depends on the detailed form of the
Lagrangian whether or not invariants I
n−1
A
exist which are related to characteristic
classes by Eq. (11.23). However, we can make the description of the K∆ and KA a
little more precise without specifying L. Namely, as we prove in the appendix to this
section, one can always choose the j∆ and I
n−1
A
such that all K∆ and KA take the
form
K∆ = d
nx

A
∗µ
I Q
I
∆µ
(x, [F, ψ]D) + ψ
∗
i Q
i
∆(x, [F, ψ]D)

(12.1)
KA = d
nx

A
∗µ
I Q
I
Aµ(x, [F, ψ]D) + ψ
∗
i Q
i
A(x, [F, ψ]D)

(12.2)
where the QI
∆µ
(x, [F, ψ]D) transform under G according to the coadjoint representation and the Qi
∆(x, [F, ψ]D) according to the same representation as the ψ
i
. We
assume here that we work in the space of all local forms (case I). An analogous statement holds in the space of Poincar´e invariant local forms (case II) where (12.1) and
(12.2) hold with Poincar´e invariant K’s.
This result, and the relationship between the K’s and the conserved currents,
enables us to draw the following conclusions (in Yang-Mills type theories without
free abelian gauge symmetries, when the spacetime dimension exceeds 2):
1. In odd dimensional spacetime, every nontrivial conserved current is equivalent
to a gauge invariant conserved current,
n = 2k + 1 : ∂µj
µ ≈ 0 ⇒ jµ ∼ j
µ
inv(x, [F, ψ]D)
where j
µ
inv(x, [F, ψ]D) is G-invariant and ∼ means “equal modulo trivial conserved currents”,
j
µ ∼ hµ
:⇔ j
µ ≈ hµ + ∂νm[νµ]
.
2. In even dimensional spacetime a nontrivial conserved current is either equivalent
to a completely gauge invariant current or to a current that is gauge invariant
except for a Chern-Simons term,
n = 2k : ∂µj
µ ≈ 0 ⇒ jµ ∼



j
µ
inv(x, [F, ψ]D)
or
I
µ
inv(x, [F, ψ]D) + q
µ
CS(A, ∂A)
where j
µ
inv(x, [F, ψ]D) and I
µ
inv(x, [F, ψ]D) are G-invariant, and q
µ
CS(A, ∂A) is dual
to a Chern-Simons (n − 1)-form, i.e.,
q
µ
CS(A, ∂A) = ǫ
µν1µ2ν2...µkνk dI1...IkA
I1
ν1
∂µ2A
I2
ν2
. . .∂µkA
Ik
νk + . . .
114

One can choose the basis of inequivalent conserved currents such that those
currents which contain Chern-Simons terms correspond one-to-one to the characteristic classes PA(F) which are trivial in the equivariant characteristic cohomology. In particular, all conserved currents can be made strictly gauge
invariant when no characteristic class is trivial in the equivariant characteristic
cohomology.17
3. Every nontrivial global symmetry can be brought to a gauge covariant form.
More precisely, let δQ be the generator of a global symmetry whose characteristics δQA
I
µ = QIµ and δQψ
i = Qi
are local functions of the fields (QI
µ or Qi may
depend explicitly on the x
µ
). Then one can bring δQ to a form (by subtracting
trivial symmetries if necessary) such that the characteristics depend only on
the x
µ
, the Yang-Mills field strengths and their covariant derivatives, and the
matter fields and their covariant derivatives,
δQA
I
µ = Q
I
µ
(x, [F, ψ]D), δQψ
i = Qi
(x, [F, ψ]D),
where the QI
µ
transform under the coadjoint representation of G and the Qi
transform under the same representation of G as the ψ
i
.
Note that the gauge covariant global symmetries commute with the gauge transformations (2.4): for instance, one has
[δQ, δǫ]A
I
µ = δQ(∂µǫ
I + e fJK
IA
J
µ
ǫ
K) − δǫQI
µ
= e fJK
IQ
J
µ
ǫ
K − (−e ǫKfKJ
IQ
J
µ
) = 0.
Here we used δQǫ
I = 0 where ǫI are arbitrary fields. Of course, in general δQ would
not commute with a special gauge transformation obtained by substituting functions
of the AI
µ
, ψ
i and their derivatives for ǫI
.
12.1.3 Examples.
1. It should be noted that the gauge covariant form of a global symmetry is not
always its most familiar version. In order to make a global symmetry gauge
covariant, it may be necessary to add a trivial symmetry to it. We illustrate this
feature now for conformal transformations. Consider 4-dimensional massless
scalar electrodynamics,
n = 4, L = −
1
4
FµνF
µν −
1
2
(Dµϕ)D
µϕ¯
17To our knowledge, it is still an open problem whether in standard Yang-Mills theory characteristic classes P(F) with form-degree n can be trivial in Hchar(d, I). (The problem occurs only in the
space of forms with explict x
µ-dependence.) In Section 13 of [23], we have claimed that the answer
is negative for a polynomial dependence on x
µ. However, the proof of the assertion given there is
incorrect because the sl(n)-decomposition of the equations of motion used there does not yield pieces
which are all weakly zero separately. If the answer were positive (contrary to our expectations), it
would mean that non covariantizable currents could occur in standard Yang-Mills theory, contrary
to the claim in theorem 2 in [22].
115

where ϕ is a complex scalar field, ¯ϕ is the complex conjugate of ϕ, and
Fµν = ∂µAν − ∂νAµ , Dµϕ = ∂µϕ + ieAµϕ , Dµϕ¯ = ∂µϕ¯ − ieAµϕ . ¯
The action is invariant under the following infinitesimal conformal transformations
δconfAµ = ξ
ν
∂νAµ + (∂µξ
ν
)Aν ,
δconfϕ = ξ
ν
∂νϕ +
1
4
(∂νξ
ν
)ϕ ,
ξ
µ = aµ + ω[µν]xν + λxµ + b
µxνxν − 2xµ
b
νxν
where the a
µ
, ω
[µν]
, λ and b
µ are constant parameters of conformal transformations and xµ = ηµνx
ν
. δconf is not gauge covariant. To make it gauge covariant
we add a trivial global symmetry to it, namely a special gauge transformation with “gauge parameter” ǫ = −ξ
νAν . This special gauge transformation
is δtrivialAµ = ∂µ(−ξ
νAν), δtrivialϕ = ieξνAνϕ.
ˆδconf = δconf + δtrivial is gauge
covariant,
ˆδconfAµ = ξ
νFνµ ,
ˆδconfϕ = ξ
νDνϕ +
1
4
(∂νξ
ν
)ϕ .
Since ˆδconf and δconf differ only by a special gauge transformation, they are
equivalent and yield the same variation of the Lagrangian,
ˆδconfL = δconfL = ∂µ(ξ
µL − bµϕϕ¯).
The Noether current corresponding to ˆδconf is gauge invariant,
j
µ
inv(x, [F, ϕ, ϕ¯]D) = X
Φ=Aν,ϕ,ϕ¯
(
ˆδconfΦ) ∂L
∂(∂µΦ) − ξ
µL + bµϕϕ . ¯
2. We shall now illustrate the unusual situation in which a nontrivial Noether
current contains a Chern-Simons term. As a first example we consider 4-
dimensional Yang-Mills theory with gauge group SU(2) coupled nonminimally
to a real SU(2)-singlet scalar field φ via the following Lagrangian,
n = 4, L = −
1
4
F
I
µνF
µνJ δIJ −
1
2
(∂µφ)∂
µφ +
1
4
φǫµνρσF
I
µνF
J
ρσδIJ
where
F
I
µν = ∂µA
I
ν − ∂νA
I
µ + e ǫIJKA
J
µA
K
ν
.
The action is invariant under constant shifts of φ,
δshiftφ = −1 , δshiftAI
µ = 0 ⇒ δshiftL = −∂µq
µ
CS(A, ∂A),
q
µ
CS(A, ∂A) = ǫ
µνρσ(δIJAI
ν∂ρAJ
σ +
1
3
e ǫIJKAI
νAJρAKσ
).
δshift is obviously nontrivial and gauge covariant. The corresponding Noether
current contains the Chern-Simons term q
µ
CS(A, ∂A) and is otherwise gauge
invariant,
j
µ = ∂µφ + q
µ
CS(A, ∂A) .
116

3. A variant of the previous example arises when one replaces the scalar field by
the time coordinate x
0
,
n = 4, L = −
1
4
F
I
µνF
µνJ δIJ +
1
4
x
0
ǫ
µνρσFI
µνF
J
ρσδIJ
with F
I
µν as in the previous example. This example breaks of course Lorentz
invariance and is given only for illustrative purposes. One can get rid of x
0 by
integrating by parts the last term, at the price of introducing an undifferentiated
Aµ. The action is therefore invariant under temporal translations,
δtimeA
I
µ = F
I
0µ ⇒ δtimeL = ∂0L − ∂µq
µ
CS(A, ∂A)
with q
µ
CS(A, ∂A) as in the previous example. δtimeA
I
µ = F
I
0µ
is already the gauge
covariant version of temporal translations (one has δtimeAI
µ = ∂0AIµ + δtrivialAIµ
where δtrivialAI
µ
is a special gauge transformation with ǫ
I = −AI
0
). Note that we
used δtimex
0 = 0, i.e., we transformed only the fields. The conserved Noether
current corresponding to δtime is the component ν = 0 of the energy momentum
tensor Tν
µ
. In the present case, it cannot be made fully gauge invariant but
contains the Chern-Simons term q
µ
CS(A, ∂A),
T0
µ = FI
0ν
∂L
∂(∂µAI
ν
)
− δ
µ
0L + q
µ
CS(A, ∂A).
12.2 H0,n(s|d): Deformations and BRST-invariant counterterms
We now turn to the local BRST cohomology at ghost number zero. This case covers
deformations of the action and controls therefore the stability of the theory. We first
make the results of theorem 11.1 more explicit for the particular value 0 of the ghost
number; we then discuss the implications.
The most general solution of the consistency condition with ghost number 0 and
form-degree n is
ω
0,n ∼ In + B0,n + V0,n + W0,n
where:
1. I
n ∈ I, i.e., In
is a strictly gauge invariant n-form,
Case I: I
n = dnxIinv(x, [F, ψ]D)
Case II: I
n = dnxIinv([F, ψ]D).
(we recall that in case I, one computes the cohomology in the algebra of forms
having a possible explicit x-dependence; while the forms in case II have no
explicit x-dependence and are Lorentz-invariant)
2. B0,n is a linear combination of the independent Chern-Simons n-forms, see Eq.
(10.40). Solutions B0,n can thus only exist in odd spacetime dimensions.
117
