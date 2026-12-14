---
doc_id: arxiv-1706.08520
doc_title: "Operator bases, S-matrices, and their partition functions"
section_id: sec-012-pages-61-65
section_title: "pages 61-65"
pages: 61-65
source_file: JHEP102017199.pdf.txt
source_sha256: ac22c2d0e3ec11f1
toc_source: none (split by page, agent manual ingest)
text_source: supplied-text
doc_brief: "Operator bases, S-matrices, and their partition functions — 19 sections: pages 1-5; pages 6-10; pages 11-15"
---
t→1
= 192
The O(4) Hilbert series for n = 5 identical scalars is given in table 1; in particular, the
numerator indicates there are 6 secondary invariants. Therefore, the number of tensor
structures is equal to 192/6 = 32 = 25.
The number of tensor structures is simply the number of independent helicity amplitudes. Intuitively, when setting up a scattering experiment one picks a helicity state
for each external particle; therefore, the number of independent helicity configurations is
bounded by N
(n)
h,max ≡
Qn
i=1 hi
, where hiis the number of possible helicity states for the
ith particle. Symmetry may relate configurations and reduce this number, as long as the
symmetry operation preserves the kinematics of the scattering configuration.
An explicit counting of the independent helicity amplitudes is straightforward to obtain
by using momentum conservation and Lorentz transformations to fix a scattering config-
– 63 –

JHEP10(2017)199
uration [32] — see appendix F where we re-derive the results of [32]. If our interest is in
low-dimensional field theories, then the most applicable result is the intuitive one:
If n > d > 4 : #tensor structures = N
(n)
h,max =
Yn
i=1
hi. (6.26)
The reason every helicity configuration is independent in this case is because we exhaust
all of the symmetry by rotating the momenta into some configuration. When n = d > 4,
parity can still act on the polarization tensors, and this will leave us with N
(n)
h,max/2 or
(N
(n)
h,max + 1)/2, for N
(n)
h,max even or odd, independent tensor structures in O(d). These
results and the other cases are explained in appendix F.
6.4 Quantifying the effects of EOM, IBP, and Gram redundancy
It is interesting to explore some basic quantification of the effects of EOM, IBP, and Gram
redundancy. For concreteness, we do this in the context of the EFT of a real scalar field.
Asymptotic behavior of the full partition function of scalar field theory is known —
for a free scalar in d-dimensions the number of all operators of mass dimension ∆ grows
exponentially at large ∆ [61],
ρ
(d)
all ops(∆) ≈ ad(∆) exp 
βd∆1−1/d. (6.27)
One can show that the density of scalar operators, as well as scalar primaries, have the same
exponential growth but differ in the prefactor (which is a power law in ∆). This implies
that enforcing Lorentz invariance (scalar operators) and then momentum conservation
(primaries) leads to power law suppression of the overall number of operators. However,
note that enforcing finite rank conditions leads to exponential suppression: not accounting
for linear dependencies amounts to taking d → ∞ in the above equation.
We can already illustrate the comparison between the polynomial suppression of EOM
and IBP with the exponential suppression of Gram constraints by explicit evaluation of the
Hilbert series up to moderately high orders. To illustrate the Gram constraints, we take two
extreme cases: d = 2 and d → ∞. For the d = 2 case we evaluate the formulas we presented
above, including or omitting EOM and IBP redundancies through inclusion/omission of
the shortening of the character of the scalar field and inclusion/omission of the momentum
(1/P) factor in the integrand. For the d → ∞ we apply Molien’s formula as in [64, 78].
In order to make a reasonable comparison, we choose to work away from the canonical
scaling dimension [φ] = (d − 2)/2 and grade the Hilbert series with [φ] = 1 and [∂] = 1 for
both d = 2 and d → ∞ and evaluate up to grading dimension 80. For the d = 2 case we
do this with and without parity invariance; for the d → ∞ case, both SO(d) and O(d) give
equivalent results.
The results of this are plotted in figure 2, and exhibit the expected exponential suppression between the d → ∞ (red) results and the d = 2 (green (O(2)), blue (SO(2)))
results. This is in contrast with the polynomial suppression that is apparent between the
curves enforcing neither EOM or IBP (dotted), EOM only (dashed), and EOM and IBP
– 64 –

JHEP10(2017)199
10 20 30 40 50 60 70 80
1022
1020
1018
1016
1014
1012
1010
108
106
104
102
1
Grading dimension H Φ=@1D, ¶=@1D L
No. of operators
Figure 2. Growth of the number of independent scalar operators with grading dimension ([φ] = 1
and [∂] = 1) in the EFT of a real scalar field, up to dimension 80. Red curves are when spacetime
rank conditions (Gram conditions) are not enforced, which is equivalent to considering spacetime
dimension d  1; green and blue curves include these rank conditions in d = 2 dimensions, with and
without parity (O(2) and SO(2)) imposed on the operator basis, respectively. The solid curves are
after imposing both EOM and IBP redundancy; the dashed curves are after only imposing EOM;
the dotted curves are without EOM and IBP imposed.
(solid).40 We leave a more detailed analysis of the precise scaling (i.e. coefficients ad and
βd in eq. (6.27)) to future work.
7 Non-linear realizations
The formalism for computing the Hilbert series described in section 4 was based on the
assumption that the fields Φi transform linearly under the internal symmetry group G.
However, many phenomenological theories are built from a non-linear realization of G,
most famously chiral perturbation theory [79–84], in which the building blocks of the
Lagrangian transform in a more complicated way under G.
As mentioned in section 2.4, for theories of pions, scattering in the soft limit places
an additional requirement on the fields interpolating the single particle states such that
they vanish with momentum. We expect these considerations to lead directly to the single particle module Ru in eq. (2.18). In section 7.1 we give a derivation of Ru using
40That the d = 2 dotted curve looks exponentially bigger than the dashed and solid curves is an artifact
of taking [φ] = 1 in our comparison. The canonical dimension [φ] = 0 leads to an infinity of operators at
any mass dimension; removing the (1 − φ)
−1
zero mode in the Hilbert series and then using [φ] = 0 gives
d = 2 curves with the same exponential behavior and relative polynomial suppression.
– 65 –

JHEP10(2017)199
the CCWZ [37, 48] description of non-linearly realized symmetries, providing a concrete
justification for the form of this single particle module.
This module forms the starting point for building the Hilbert series; section 7.2 presents
the derivation mirroring the approach taken in section 4. We first construct the enlarged
operator space J by taking tensor products of the modules. In going from J to K, however,
we can no longer straightforwardly appeal to conformal representation theory, as in this
case Ru does not correspond to a conformal representation. Instead we use the differential
form technique described in [39] as an alternative approach to compute the Hilbert series.
We have applied our non-linear realization counting formalism to the chiral Lagrangian
under the symmetry breaking scenario of G = SU(N)L ×SU(N)R broken to H = SU(N)V .
We found a smaller number of O(p
6
) operators compared with the results in [84]. It turns
out that there is a redundancy in the list of operators presented in [84]. We will report the
details elsewhere.
7.1 Linearly transforming building blocks
Consider a spontaneous symmetry breaking G → H ⊂ G, with Xi ∈ g/h denoting the
broken generators. We are interested in the EFT of the Goldstone bosons π
i
(x). In a nonlinear realization, the building block of the EFT Lagrangian is the unitary representation
matrix [37, 48]
ξ(x) = e
iπi(x)Xi/fπ
, (7.1)
and its derivatives; namely, the Lagrangian is a G-invariant polynomial of ξ, ξ−1, and their
derivatives.
As a non-linear realization, under a transformation g ∈ G, ξ is stipulated to transform as
gξ = ξ
0h(g, ξ), i.e. ξ → ξ0 = gξh−1
(g, ξ), (7.2)
where we require h(g, ξ) ∈ H. In this section, we only consider global transformations g.
However, observe that h(g, ξ) is local, as it depends on ξ(x). To better see what polynomials
are invariant under the transformation eq. (7.2), it is helpful to define the Maurer-Cartan
form
wµ ≡ ξ
−1
∂µξ = u
i
µXi + v
a
µT
a = uµ + vµ, (7.3)
with T
a ∈ h denoting the unbroken generators.41 Note in particular that wµ is valued in
the Lie algebra g, with vµ ∈ h belonging to the unbroken algebra and uµ ∈ g/h in the coset
space. Following eq. (7.2), it is easy to see that the Maurer-Cartan form transforms as
wµ → hwµh
−1 + h(∂µh−1
). (7.4)
Since h(∂µh
−1
) ∈ h, the components of wµ must transform as
uµ → huµh
−1
, (7.5a)
vµ → hvµh
−1 + h(∂µh−1
). (7.5b)
41The typical convention includes a factor of i in the definition, wµ = −iuµ − ivµ, so that uµ and vµ are
Hermitian. Formulas that follow are easily modified to adhere to the standard convention.
– 66 –

JHEP10(2017)199
We see that uµ transforms homogeneously while the transformation of vµ is inhomogeneous,
similar to a gauge field. If we put vµ together with the derivative ∂µ, namely if we define
Dµ ≡ ∂µ + vµ,
then the transformation of Dµ is homogeneous:
Dµ → hDµh
−1
.
This can be understood from a different perspective by regarding the transformation of ξ
in eq. (7.2) as a bi-linear transformation under a larger group G × H, with G global and
H local. From this point of view, vµ is the gauge field for the local group H, and Dµ
the covariant derivative. As usual, the covariant derivative also leads to a field strength
Fµν ≡ [Dµ, Dν] which transforms homogeneously.
Now we see that the linearly transforming building blocks of the Lagrangian are ξ, uµ,
Dµ, and Fµν, with their transformation properties under the group G × H as
ξ → gξh−1, (7.6a)
uµ → huµh
−1
, (7.6b)
Dµ → hDµh
−1
, (7.6c)
Fµν → hFµνh
−1
. (7.6d)
Note that ξ is the only component that retains explicit dependence on g ∈ G under a
transformation. However, eq. (7.3) implies we can always trade derivatives of ξ for products
of ξ and uµ,
Dµξ = ∂µξ − ξvµ = ξuµ,
Dµξ
−1 = ∂µξ−1 + vµξ−1 = −uµξ−1
,
i.e. ξ only enters without derivatives. Then to make invariant terms under G, we have to
form the combination ξ
−1
ξ. But since ξ
−1
ξ = 1, ξ drops out of the Lagrangian. Therefore,
we are left with the building blocks uµ, Dµ, and Fµν. Because these building blocks only
transform under H, imposing H-invariance is equivalent to the original G-invariance.
It seems that we have converted the original non-linear realization theory of the global
symmetry G into a linearly realized theory of the local group H with a “matter field”
uµ, covariant derivative Dµ, and field strength Fµν. However, a crucial feature is that —
contrary to a usual gauge theory — the gauge field vµ (and hence the field strength Fµν)
is actually not an independent degree of freedom from the field uµ. To see this, consider
the identity of the Maurer-Cartan form
∂µwν − ∂νwµ + [wµ, wν] = 0, (7.7)
which trivially follows from ∂µ(ξ
−1
ξ) = 0. In terms of uµ, Dµ, and Fµν this reads
Dµuν − Dνuµ + [uµ, uν] + Fµν = 0. (7.8)
– 67 –

JHEP10(2017)199
Recalling that
[T
a
, Tb] ∈ h,
[T
a
, Xi] ∈ g/h,
we clearly have Fµν ∈ h and Dµuν −Dνuµ ∈ g/h. But [uµ, uν] could have both components:
[uµ, uν] = [uµ, uν]h + [uµ, uν]g/h.
Splitting into components, eq. (7.8) reads42
Fµν = −[uµ, uν]h, (7.9a)
Dµuν − Dνuµ = −[uµ, uν]g/h. (7.9b)
Eq. (7.9a) shows that the field strength Fµν is fully determined by the field uµ. This
result is expected. Recall that H is considered as a local group because in the transformation eq. (7.2), h(g, ξ) is local, as it depends on ξ(x). However, this also means that while the
group H is considered as “gauged”, its local transformation parameter is not introduced
as a free parameter, but instead fully fixed by the field ξ(x). Therefore, the gauge field
should not be expected as an independent field from the “matter” field uµ.
To sum up, in a non-linear realization of the global symmetry G, all local operators
can be built from just two building blocks, uµ and the covariant derivative Dµ. These
objects transform linearly under the unbroken group H. By forming operators invariant
under the unbroken group H, we are guaranteed that these are G-invariant as well.
7.2 Computing the Hilbert series
We identified above the building blocks of operators to be the linearly transforming objects
uµ and Dµ. By virtue of eq. (7.9a), antisymmetric combinations of the covariant derivatives
can always be eliminated for polynomials in the uµ. Moreover, (7.9b) implies a similar
result for the curl of uµ. So, up to equation of motion, all operators are built from uµ and
symmetrized derivatives acting on uµ, i.e. out of uµ, D(µ1uµ2), D(µ1 Dµ2 uµ3), etc.
The equation of motion for uµ is
Dµuµ = 0, (7.10)
which can obtained from variation of the action with respect to ξ (see appendix G). Given
that the divergence and curl (eq. (7.9)) of the field uµ are constrained, we can expect its
harmonic behavior to be determined. Concretely, the EOM and eq. (7.9) imply that D2uµ
42If G/H is a symmetric space, [X, X] ∼ T ∈ h, then [uµ, uν]g/h = 0, and this further simplifies to
Fµν = −[uµ, uν],
Dµuν − Dνuµ = 0.
Note that the usual chiral symmetry breaking patterns are symmetric spaces.
– 68 –

JHEP10(2017)199
can always be eliminated in favor of polynomials of uµ and D{µuν}.
43 Below we will use
cohomology to address IBP redundancy; we point out here that we can discuss cohomology
with the covariant derivative D instead of the usual derivatives ∂ because D ∧ D can be
rewritten using uµ and therefore effectively be treated as zero in our analysis.
The character generating function Z(u, q, x, y) for J . The above considerations
lead us to the following single particle module
Ru =


uµ
D{µ1uµ2}
D{µ1Dµ2uµ3}
.
.
.


. (7.12)
The corresponding weighted character can be constructed as follows. First consider the
block Dkuµ ≡ D{µ1· · · Dµk}uµ. As [uµ] = 1, this block possesses mass dimension k + 1. If
we introduce the weight variable q to keep track of the mass dimension, the appropriately
q-weighted SO(d) character of this block should be
χu,k(q, x, y) = q
k+1χ(k+1,0,··· ,0)(x)χH,u(y), (7.13)
where following the notation in section 4, we have used χH,u(y) to denote the character of
uµ under the internal symmetry group H. Then, the q-weighted SO(d) character for the
full generating tower Ru can be obtained by summing over k:
χu(q, x, y) = X∞
k=0
χu,k(q, x, y) = (1 − q
2
)P(q; x) − 1

χH,u(y), (7.14)
where we have used eq. (3.17). Therefore, the generating function for the operator space
J =
L∞
n=0 symn
(Ru) is
Z(u, q, x, y) = X∞
n=0
u
nχsymn(Ru)
(q, x, y) = PE [uχu(q, x, y)] , (7.15)
where we have assigned a weight u to the field uµ.
IBP addressed by Hodge theory. The operator basis K consists of operators in J that
are (1) Lorentz scalars, (2) invariant under the unbroken group H, and (3) independent
under integration by parts. With the SO(d) character generating function Z(u, q, x, y) at
hand, the first two conditions are straightforward to impose (by integrating over SO(d)
and H). Now we explain how to address IBP redundancy by counting differential form
operators in J . This method has its footing in Hodge theory.
43The general expression is straightforward to obtain, although the final result is not very enlightening.
However, for a symmetric space it takes a simple form:
symmetric coset: D
2
uµ =

u
ν

uν, uµ
. (7.11)
– 69 –

JHEP10(2017)199
IBP redundancy imposes an equivalence relation among the scalar operators in J ,
O
a
0 ∼ Ob0
if O
a
0 = O
b
0 + ∂ · Oc1
, (7.16)
where, anticipating our language, the subscript denotes that scalars are 0-forms, taken
equivalent up to the divergence of a 1-form. The wording of this equivalence relation
becomes more familiar by taking the Hodge dual.44 The dual of any 0-form is a d-form.
The dual of a scalar which is the divergence of a 1-form is an exact d-form, i.e. it is given
by the exterior derivative d acting on a (d − 1)-form. In the dual picture, the equivalence
relation (7.16) reads
Oea
d ∼ Oebd
if Oea
d = Oebd + dOecd−1
, (7.17)
where ωed−k = ∗ωk denotes the Hodge dual. In words: two d-forms are taken equivalent if
they differ by an exact d-form. So the precise statement about IBP redundancy (formulated
in the dual picture) is that operators in the basis are closed but not exact d-forms.
To proceed, we need a little more terminology. The exterior derivative takes a kform to a (k + 1)-form. Hodge duality gives a natural adjoint to d: the codifferential
δ = ∗d∗ (we are ignoring minus signs in definitions), which takes a k-form to a (k − 1)-
form. Intuitively, one thinks of δ as taking a divergence, similar to the intuition that d
takes a curl. Unsurprisingly, δ
2 = 0 (the double divergence of some form vanishes by
antisymmetry). If δωk = 0, then ωk is said to be co-closed. If ωk = δβk+1, in which case
δωk = 0 follows trivially, ωk is said to be co-exact.
With this language, eq. (7.16) reads Oa
0 ∼ Ob0
if Oa
0 = Ob0+δOc1
. Now we can formulate
the IBP redundancy in the original picture (as opposed to the dual picture): the operator
basis K consists of all 0-forms that are not co-exact. Namely, for counting we have
#

operators= #0-forms− #

co-exact 0-forms. (7.18)
Co-exact 0-forms come from 1-forms that do not vanish when acting with δ, i.e. 1-forms
that are not co-closed:
# (co-exact 0-forms) = # (1-forms) − # (co-closed 1-forms) (7.19)
= # (1-forms) − # (co-closed but not co-exact 1-forms)
− # (co-exact 1-forms). (7.20)
We can iterate the logic for # (co-exact 1-forms), ultimately arriving at the sequence:
#

operators=
(X
d
k=0
(−1)k#

k-forms
)
+
(X
d
k=1
(−1)k+1#

co-closed but not co-exact k-forms
)
.
44A k-form ωk on a d-dimensional manifold in coordinates is ωk =
1
k!
ωµ1...µk dx
µ1 ∧· · ·∧dxµk . The Hodge
dual ∗ωk is a (d − k)-form,
∗ωk =
1
k!
ωµ1...µk∗

dx
µ1 ∧ · · · ∧ dxµk

=
1
k!(d − k)!ωµ1...µk

µ1...µk
µ1...µkµk+1...µd
dx
µk+1 ∧ · · · ∧ dxµd
,
i.e. the (d − k)-form ∗ωk is essentially obtained by contraction with the epsilon tensor. Minus signs, tensor
densities, raised/lowered indices, etc. are not important for our discussion, so we will ignore these.
– 70 –

JHEP10(2017)199
rank operators contributions to ∆H
1-forms u and ∗

∧
d−1u

p
2uχH,u and pdud−1 ∧d−1
(χH,u)
2-forms ∗

∧
d−2u

(−1)3p
dud−2 ∧d−2
(χH,u)
3-forms ∗

∧
d−3u

(−1)4p
dud−3 ∧d−3
(χH,u)
.
.
.
.
.
.
.
.
.
k-forms ∗

∧
d−ku

(−1)k+1p
dud−k ∧d−k
(χH,u)
.
.
.
.
.
.
.
.
.
d-forms ∗1 (−1)d+1p
d
Table 4. Co-closed but not co-exact k-forms, k = 1, . . . , d, for non-linear realizations and their
contributions to ∆H.
As indicated in the equation, the counting is naturally divided into two sets: one which
counts all possible forms (with appropriate signs) and another which corrects exceptional
cases misidentified in the first set. This leads to splitting the Hilbert series into two pieces:
H(u, p) = H0(u, p) + ∆H(u, p),
exactly as in eq. (4.36). We additionally gain the interpretation of ∆H as counting co-closed
but not co-exact k-form operators.
For the H0 piece, it is straightforward to count all k-forms which appear in Z(u, q, x, y)
using SO(d) character orthogonality. Note that we also need to include a factor p
k
in front of
the number of k-forms to properly weight the mass dimension. Therefore, while integrating
over the SO(d) Haar measure, we should multiply Z(u, q, x, y) by the factor
X
d
k=0
p
k
(−1)kχ∧k()(x) = 1
P(p; x)
, (7.21)
where we have used eq. (4.11). To further project out invariants of the unbroken group H,
we integrate over the Haar measure dµH(y). So in the end, H0 is given by
H0(u, p) = ZdµH(y)
Z
dµSO(d)(x)
1
P(p; x)
Z(u, p, x, y), (7.22)
which is structurally identical to eq. (4.37).
To compute the ∆H piece, we enumerate all the co-closed but not co-exact forms. For
each rank k, the type of these forms and their contributions to ∆H are listed in table 4. The
1-form u is co-closed (i.e. its divergence is zero) due to the equation of motion Dµuµ = 0.
The Hodge dual of the wedge products, ∗

∧
d−ku

, are co-closed essentially because the
curl of uµ vanishes:
Dµ1(
µ1···µd−kν1···νk uν1
· · · uνk) = X
k
i=1

µ1···µd−kν1···νk uν1
· · · uνi−1(Dµ1 uνi) uνi+1 · · · uνk = 0.
– 71 –

JHEP10(2017)199
Finally, ∗1 is co-closed as it is a constant whose divergence must be zero. Clearly, none of
the operators in the list can be written as a divergence of another operator, simply because
there is no derivative involved in any of these operators. So they are all co-closed but not
co-exact forms. We do not have a proof that this list exhausts all the possibilities, but we
conjecture this is the case.
In the contributions to ∆H column, the antisymmetric product of the character function ∧
k

χH,u(y)

gives the character of the representation ∧
k
(RH,u). The power of u is
given by the power of uµ in the corresponding operator, while the power of p is given by
the mass dimension of the operator plus the rank of the form (the number of divergences
needed to bring it into a 0-form). Putting all the listed contributions together, we get
∆H(u, p) = ZdµH(y)
"
p
2uχH,u(y) + pdX
d
k=1
(−1)k+1u
d−k ∧d−k

χH,u(y)

#
. (7.23)
Clearly, ∆H only contains operators with mass dimension ≤ d.
7.3 Summary
For a non-linearly realized theory of a global symmetry G broken to a subgroup H, the
single particle module takes the form
Ru =


uµ
D{µ1uµ2}
D{µ1Dµ2uµ3}
.
.
.


, (7.24)
where uµ transforms linearly under the subgroup H and Dµ is the covariant derivative.
Ru is structurally identical to the single particle module of a scalar field, Rφ, but without
the “top” component φ ∈ Rφ. This structure follows from the CCWZ formalism and is
physically related to soft limits of pion amplitudes.
The character χu(q, x, y) for Ru and the generating function Z(u, q, x, y) for the operator space J are
χu(q, x, y) = (1 − q
2
)P(q; x) − 1

χH,u(y), (7.25)
Z(u, q, x, y) = PE [uχu(q, x, y)] , (7.26)
where χH,u(y) is the character of uµ under the unbroken group H.
Making use of differential forms, the IBP redundancy is recast as an equivalence of
scalar (0-form) operators up to a co-exact 0-form. Counting the number of such equivalence
classes leads to a natural splitting of the Hilbert series as
H(u, p) = H0(u, p) + ∆H(u, p), (7.27)
where
H0(u, p) = ZdµH(y)
Z
dµSO(d)(x)
1
P(p; x)
Z(u, p, x, y), (7.28a)
∆H(u, p) = ZdµH(y)
"
p
2uχH,u(y) + pdX
d
k=1
(−1)k+1u
d−k ∧d−k

χH,u(y)

#
. (7.28b)
– 72 –

JHEP10(2017)199
The splitting H = H0 + ∆H and the formula for H0 are universally valid, arising from
a natural inclusion/exclusion accounting of IBP redundancy. In the general case, the
derivation of these results also tells us that ∆H counts co-closed by not co-exact k-form
operators, k = 1, . . . , d. The formula for ∆H in eq. (7.28b) is specific to a theory consisting
solely of pions which non-linearly realize G. We explicitly identified the operators in ∆H
associated to each term in the integrand of eq. (7.28b), and we conjecture these are the
only such operators.
8 Discussion
In this paper we have introduced a number of systematic techniques that allowed us to study
and eliminate redundancies in the operator bases of relativistic EFTs. Most particularly,
we have shown how to treat the redundancies associated with EOM and IBP identities;
in this way we detailed the construction of operator bases that properly account for the
independence of all (in-principle) physical measurements one can make in a relativistic
quantum theory. This can be seen as a final squeeze of the EFT approach — making full
use of all a priori kinematic selection rules arising from the full Poincar´e symmetry of the
S-matrix.
We presented quite general results for EFTs in d dimensions, with scalars, fermions,
and d/2-form fields, and detailed the inclusion of parity invariance on the theory. Our
results easily include invariances under linear internal/gauge groups, and we included a
discussion of how to deal with non-linearly realized internal symmetries. Throughout the
paper we made use of character theory; we found a direct and useful connection to conformal
representation theory in the case of linearly realized symmetries, and a slight modification
of these ideas for the non-linear story.
After making use of Poincar´e invariance of the S-matrix to construct the operator
basis, the natural question is: what do unitarity and analyticity of the S-matrix imply?
This transitions us beyond pure kinematics into the realm of dynamics. In this context,
the constraint of causality/analyticity has been shown to enforce positivity constraints on
Wilson coefficients, see [65] and e.g. [85, 86].
Through requiring locality, and by further considering the behavior of scattering amplitudes in the soft limit, a systematic classification of Lorentz invariant single scalar EFTs
in d < 6 dimensions has also been recently obtained [55, 56]. This suggests that it should
be possible to impose such behavior at the level of the single particle module, as discussed
in section 2. This would be in the vein of imposing a priori requirements of shift symmetries on theories. We did not follow this line of thought here, instead identifying the
building blocks that form the single particle modules for non-linear theories via a CCWZ
construction, but it would be interesting to make this connection.
Of course, a whole wealth of new structure appears in going from considering the
operator basis to the full, dynamical EFT. It would, for instance, be interesting to study
the phenomena of the holomorphy of the SM EFT [87], and general non-renormalization
theorems [88] in our operator basis language.
– 73 –

JHEP10(2017)199
The formulation in terms of a polynomial ring of kinematic variables that we developed
for scalar fields was very useful for explicitly constructing the operator basis (or equivalently, constructing the independent Feynman rules). We believe that developing a similar
ring picture for spinning particles would be very useful to understand more about the
structure of these amplitudes; this would go beyond the more basic counting of the tensor
and Mandelstam structures that was presented in section 6.
Finally, as far as the enumeration of operators in bases is concerned, much remains to
study about the Hilbert series. Can we obtain a fully closed form for a relativistic theory
in d > 1 dimensions? What can we learn from asymptotics? One motivation to explore
along these lines is to capture analytic properties that are not evident in any truncated
EFT expansion, similar to the recursion relations and properties found in d = 1 dimensions
in our previous work [38]. As with the other facets of the operator basis evidenced in this
paper, here too one expects a richer structure as we move from quantum mechanics to
quantum field theory.
Note added. During the finalization of this manuscript, the preprints [89, 90] appeared,
with some overlap with the ideas of this paper.
Acknowledgments
We would like to thank Hsin-Chia Cheng, Ben Gripaios, Zuhair Khandker, Aneesh
Manohar, Adam Martin, David Poland, Kyoji Saito, Andy Stergiou, Jed Thompson, and
Junpu Wang for useful discussions. BH is grateful to Walter Goldberger, Siddarth Prabhu,
and Witek Skiba for conversations. And we thank Francis Dolan, whose off the beaten path
ingenuity we sadly never got to know personally, for lifting us from one to d-dimensions.
XL is supported by DOE grant DE-SC0009999; TM is supported by U.S. DOE grant
DE-AC02-05CH11231, and by WPI, MEXT, Japan; TM also acknowledges computational
resources provided through ERC grant number 291377: LHCtheory. HM was supported
by the U.S. DOE under Contract DE-AC02-05CH11231, and by the NSF under grants
PHY-1316783 and PHY-1638509. HM was also supported by the JSPS Grant-in-Aid for
Scientific Research (C) (No. 26400241 and 17K05409), MEXT Grant-in-Aid for Scientific
Research on Innovative Areas (No. 15H05887, 15K21733), and by WPI, MEXT, Japan.
– 74 –

JHEP10(2017)199
A Character formulae for classical Lie groups
The Weyl character formula (WCF) provides an explicit formula to obtain the characters
of irreducible representations. The WCF is covered in most group theory textbooks, for
example [91, 92]; here, we only review the bare bones of the formula and then specify
directly to SO(d) characters.
Let G be a compact, connected Lie group of rank r. We denote the coordinates of the
torus by x = (x1, . . . , xr). Let l = (l1, . . . , lr) be the highest weight vector — in the orthonormal basis — of an irreducible representation. Let ρ be the half-sum of positive roots,
ρ =
1
2
X
α∈rt+(G)
α. (A.1)
The WCF then gives the character for the irreducible representation to be
χl(x) = Aρ+l
Aρ
, (A.2)
where Aλ is an antisymmetric sum of the Weyl group W acting on the vector λ,
Aλ =
X
w∈W
(−1)wx
w(λ)
, (A.3)
where (−1)w = sgn(w) is the sign of group element w ∈ W.
Aρ in eq. (A.2) can be shown to be equal to a certain product over the positive roots
(this is sometimes referred to as Weyl’s denominator formula):
Aρ =
Y
α∈rt+(G)
(x
α/2 − x−α/2
) = x
ρ Y
α∈rt+(G)
(1 − x
−α
), (A.4)
where the second equality follows from the definition of ρ, eq. (A.1). In particular, the product A∗
ρAρ = A−ρAρ is equal to the Jacobian factor that shows up in the Weyl integration
formula,
A
∗
ρAρ =
Y
α∈rt+(G)
(1 − x
α
)(1 − x
−α
) = Y
α∈rt(G)
(1 − x
α
). (A.5)
The WCF for the classical groups can be cast into a more “user-friendly” expression
involving determinants. The basic identity is that the anti-symmetric sum of permutations
gives a determinant,
X
σ∈Sr
(−1)σx
λ1
σ(1) . . . xλrσ(r) = det(x
λj
i
). (A.6)
Since the Weyl group contains the permutation group, this allows us to rewrite the sum
over W in eq. (A.3) in terms of various determinants. For further details on how to obtain
these, as well as other useful formulas, see [91].
– 75 –

JHEP10(2017)199
WCF for SO(d). For even dimensions, d = 2r, the Weyl group consists of permutations together with an even number of sign flips: WSO(2r) = Sr n (Z
r
2
/Z2) where the Z
r
2
are the r different sign flips we can perform on λ = (λ1, . . . , λr) and the modding out
by Z2 is requiring only even numbers of sign flips. The half-sum on positive roots is
ρ = (r − 1, r − 2, . . . , 0).
The numerator A
SO(2r)
ρ+l
can be computed from eq. (A.3) by first summing over the sign
flips and then the permutations in the Weyl group [91]:
A
SO(2r)
λ =
X
σ∈Sr
(−1)σ X
even flips
x
λ1
σ(1) ···x
λr
σ(r)
=
X
σ∈Sr
(−1)σ
1
2


X
all flips
x
λ1
σ(1) ···x
λr
σ(r)+


X
even flips
−
X
odd flips

x
λ1
σ(1) ···x
λr
σ(r)


=
1
2
X
σ∈Sr
(−1)σ
hx
λ1
σ(1)+x
−λ1
σ(1)
···x
λr
σ(r)+x
−λr
σ(r)

+

x
λ1
σ(1)−x
−λ1
σ(1)
···x
λr
σ(r)−x
−λr
σ(r)
i
=
1
2

detx
λj
i +x
−λj
i

+detx
λj
i −x
−λj
i


, (A.7)
where λ = ρ + l, and we have applied the determinant formula eq. (A.6). Note that the
second determinant above vanishes if lr = 0. Using the special case l = (0, · · · , 0) in the
above, we obtain the denominator:
A
SO(2r)
ρ =
1
2
detx
ρj
i + x
−ρj
i

=
