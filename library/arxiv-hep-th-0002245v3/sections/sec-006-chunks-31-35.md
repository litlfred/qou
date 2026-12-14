---
doc_id: arxiv-hep-th-0002245v3
doc_title: "Local BRST cohomology in gauge theories"
section_id: sec-006-chunks-31-35
section_title: "chunk of 120 liness 31-35"
pages: 31-35
source_file: 0002245v3.pdf.txt
source_sha256: be719287c2bcfc85
toc_source: none (split by chunk of 120 lines, agent manual ingest)
text_source: supplied-text
doc_brief: "Local BRST cohomology in gauge theories — 21 sections: chunk of 120 liness 1-5; chunk of 120 liness 6-10; chunk of 120 liness 11-15"
---
an appropriate number of times yield δa2 + ∂µ( )µ = 0. Hence, cycles of Hn
2
(δ|d)
correspond to global reducibility identities and vice versa.
We still have to show that an element of Hn
2
(δ|d) is trivial iff the corresponding
global reducibility identity is trivial. The term b3 in the coboundary condition a2 =
δb3+∂µ( )µ
contains terms with one C
∗ and one φ∗ and terms trilinear in φ∗
’s. Taking
the Euler-Lagrange derivative with respect to C
∗
α
of the coboundary condition implies
f
α ≈ 0, or fα = δgα
1
. Conversely, f
α = δgα
1
implies that a2 − δ(C
∗
α
g
α
1
) is a δ-cycle
modulo a total derivative in antifield number 2, which does not depend on C
∗
α
. Part
(ii) of theorems 6.5 or 6.6 then implies that a2 − δ(C
∗
α
g
α
1
) is a δ-boundary modulo a
total derivative, and thus that d
nxa2 is trivial in Hn
2
(δ|d).
The same result applies to effective field theories since one can then use theorem
6.5.
6.4.5 Results for Yang-Mills gauge models
For irreducible normal gauge theories, we have entirely reduced the computation of
the higher order characteristic cohomology groups to properties of the gauge transformations.
We now perform explicitly the calculation of the global reducibility identities in
the case of gauge theories of the Yang-Mills type, which are irreducible. We start
with free electromagnetism, which has a non vanishing Hn
2
(δ|d). The Koszul-Tate
differential is defined on the generators by δAµ = 0, δA∗µ = ∂νF
νµ
, δC∗ = −∂µA∗µ.
Theorem 6.8 For a free abelian gauge field with Lagrangian L = −
1
4
FµνF
µν in
dimensions n > 2, Hn
2
(δ|d) is represented by d
nxC∗
. A corresponding representative
of the characteristic cohomology H
n−2
char is ⋆F =
1
(n−2)!2 dxµ1
. . .dxµn−2 ǫµ1...µn F
µn−1µn .
46

Proof: According to theorem 6.7, Hn
2
(δ|d) is determined by the nontrivial global
reducibility conditions. A necessary condition for the existence of a global reducibility
condition is that a gauge transformation δfAµ = ∂µf vanishes weakly, i.e. df ≈ 0.
Hence, f is a cocycle of H0
0
(d|δ). By the isomorphisms (6.17) we have H0
0
(d|δ) ≃
Hn
n
(δ|d) +R. Hn
n
(δ|d) vanishes for n > 2 according to part (i) of theorem 6.5. Hence,
if n > 2, we conclude f ≈ constant, i.e. the nontrivial global reducibility conditions
are exhausted by constant f. The nontrivial representatives of Hn
2
(δ|d) can thus be
taken proportional to d
nxC∗
if n > 2 which proves the first part of the theorem. The
second part of the theorem follows from the chain of equations δC∗ + ∂µA
∗µ = 0,
δA∗µ −∂νF
νµ = 0 by the isomorphisms (6.16) (see also proof of these isomorphisms).
The reason that there is a non-trivial group Hn
2
(δ|d) for free electromagnetism is
that there is in that case a global reducibility identity associated with gauge transformations with constant gauge parameter. As the proof of the theorem shows, this
property remains true if one includes gauge-invariant self-couplings of the Born-Infeld
or Euler-Heisenberg type. The corresponding representatives of H
n−2
char are obtained
through the descent equations. Furthermore the result extends straightforwardly to
models with a set of abelian gauge fields AI
µ
, I = 1, 2, . . .: then Hn
2
(δ|d) is represented
by d
nxC∗
I
, I = 1, 2, . . .
However, if one turns on self-couplings of the Yang-Mills type, which are not
invariant under the abelian gauge symmetries, or if one includes minimal couplings
to charged matter fields, the situation changes: there is no non-trivial reducibility
identity any more. Indeed, gauge transformations leaving the Yang-Mills field AI
µ
and
the matter fields ψ
i
invariant on-shell fulfill
Dµf
I ≈ 0, fITi
Ijψ
j ≈ 0 (6.26)
whose only solution f
I
([A], [ψ]) is f
I ≈ 0. By theorem 6.7, Hn
2
(δ|d) vanishes in those
cases. To summarize, we get the following result.
Corollary 6.2 For normal theories of the Yang-Mills type in dimensions n > 2, the
cohomology groups Hn
k
(δ|d) vanish for k > 2. The group Hn
2
(δ|d) also vanishes, unless
there are abelian gauge symmetries under which all matter fields are uncharged, in
which case Hn
2
(δ|d) is represented by those d
nxC∗
I which correspond to these abelian
gauge symmetries.
This theorem covers pure Chern-Simons theory in three dimensions, pure YangMills theory, the standard model as well as effective theories of the Yang-Mills type
(this list is not exhaustive).
Finally, the group Hn
1
(δ|d) is related to the standard conserved currents through
theorem 6.1. Its dimension depends on the specific form of the Lagrangian, which
may or may not have non trivial global symmetries. The complete calculation of
Hn
1
(δ|d) is a question that must be investigated on a case by case basis. For free
theories, there is an infinite number of conserved currents. At the other extreme, for
effective theories, which include all possible terms compatible with gauge symmetry
and a definite set of global symmetries (such as Lorentz invariance), the only global
symmetries and conservation laws should be the prescribed ones.
47

6.5 Comments
The characteristic cohomology associated with a system of partial differential equations has been investigated in the mathematical literature for some time [215, 207,
216, 72]. The connection with the Koszul-Tate differential is more recent [23]. This
new point of view has even enabled one to strengthen and generalize some results
on the characteristic cohomology, such as the result on H
n−2
0
(d|δ) (isomorphic to
Hn
2
(δ|d)). The connection with the reducibility properties of the gauge transformations was also worked out in this more recent work and turns out to be quite important
for p-form gauge theories, where higher order homology groups Hn
k
(δ|d) are non-zero
[138, 213].
The relation to the characteristic cohomology provides a physical interpretation
of the nontrivial homology groups H(δ|d) in terms of conservation laws. In particular
it establishes a useful cohomological formulation of Noether’s first theorem and a
direct interpretation of the (nontrivial) homology groups Hn
1
(δ|d) in terms of the
(nontrivial) global symmetries. Technically, the use of the antifields allows one, among
other things, to deal with trivial symmetries in a very efficient way. For instance
the rather cumbersome antisymmetry property (6.9) of on-shell trivial symmetries
is automatically reproduced through the coboundary condition in Hn
1
(δ|d) thanks to
the odd Grassmann parity of the antifields.
6.6 Appendix 6.A: Noether’s second theorem
We discuss in this appendix the general relationship between Noether identities, gauge
symmetries and “dependent” field equations.
In order to do so, it is convenient to extend the jet-spaces by introducing a new
field ǫ. A gauge symmetry on the enlarged jet-space is defined to be an infinitesimal
field transformation Q~ (ǫ) leaving the Lagrangian invariant up to a total derivative,
Q~ (ǫ)L0 + ∂µj
′µ
(ǫ) = 0. (6.27)
The characteristic Qi(ǫ) = P
l≥0 Qi(µ1...µl)
ǫ(µ1...µl) depends linearly and homogeneously
on ǫ and its derivatives ǫ(µ1...µl) up to some finite order.
A “Noether operator” is a differential operator Ni(µ1...µl)∂(µ1...µl) that yields an
identity between the equations of motion,
X
l≥0
N
i(µ1...µl)
∂(µ1...µl)Li = 0. (6.28)
We consider theories described by a Lagrangian that fulfills regularity conditions
as described in section 5.1.3 (“irreducible gauge theories”). Namely, the original
equations of motion are equivalent to a set of independent equations {La} (which can
be taken as coordinates in a new coordinate system on the jet-space) and to a set of
dependent equations {L∆} (which hold as a consequence of the independent ones).
Explicitly, ∂(µ1...µl)Li = L∆N ∆
(µ1...µl)i + LaN a(µ1...µl)i
, where the matrix N M
(µ1...µl)i
, with
M = {a, ∆} is invertible.
48

Furthermore, we assume that the dependent equations are generated by a finite
set {Lα} of equations (living on finite dimensional jet-spaces) through repeated differentiations, {L∆} ≡ {Lα, ∂ρLα, ∂(ρ1ρ2)Lα, . . .}, and that these successive derivatives
are independent among themselves. For instance, the split {L∆, La} made in section
5.1.3 in the pure Yang-Mills case corresponds to {Lα} ≡ {∂0L
0
I
}.
Lemma 6.2 Associated to the dependent equations of motions, there exists a set
of Noether operators {
P¯lα
l≥0 R
+i(µ1...µl)
α ∂(µ1...µl)}, which are non trivial, in the sense
that they do not vanish weakly, and which are irreducible, in the sense that if
P
m≥0 Z
+α(ν1...νm)∂(ν1...νm)◦[
P¯lα
l≥0 R
+i(µ1...µl)
α ∂(µ1...µl)
] ≈ 0 (as an operator identity) then
P
m≥0 Z
+α(ν1...νm)∂(ν1...νm) ≈ 0 (i.e. all Z’s vanish weakly).
Proof: Applying the equivalent of lemma 5.1 to the equations Lα, we get Lα = La¯k
a¯
α
where {La¯} is a finite subset of {La}. These are Noether identities whose left hand
sides can be written in terms of the original equations of motion,
X¯lα
l≥0
R
+i(µ1...µl)
α ∂(µ1...µl)Li = Lα − La¯k
a¯
α
, (6.29)
for some R
+i(µ1...µl)
α . Note that the expression on the right hand side takes the form
Lα − La¯k
a¯
α = R
+β
α Lβ + R
+¯a
α La¯, (6.30)
where R+β
α = δ
β
α and R+¯aα = −k
a¯
α
, i.e., R
+i(µ1...µl)
α ≡ (R+β
α
, R+¯a
α
). The presence of δ
β
α
then implies the first part of the lemma.
Taking derivatives ∂(ρ1...ρm), m = 0, 1, . . ., of (6.29) we get the identities
∂(ρ1...ρm)[R
+i(µ1...µl)
α ∂(µ1...µl)Li
] = [L∆ − Lak
a
∆]M∆(ρ1...ρm)α
, (6.31)
for some functions k
a
∆ and for an invertible matrix M∆
(ρ1...ρm)α
analogous to the one in
(5.3). The Noether identities L∆ − Lak
a
∆ = 0 are equivalent to R
+Γ
∆ LΓ + R
+a
∆ La = 0,
where R
+Γ
∆ = δ
Γ
∆ and R
+a
∆ = −k
a
∆.
Thus, because of δ
Γ
∆, if Z
+∆(R
+Γ
∆ , R+a∆ ) ≈ 0 then Z
+∆ ≈ 0. The lemma follows
from the (6.31), the fact that Z
+∆ is related to Z+α(ρ1...ρm)
, m = 0, 1, . . . through the
invertible matrix M∆
(ρ1...ρm)α
and the fact that the (L∆, La) are related to ∂(µ1...µl)Li
through the invertible matrix N M
(µ1...µl)i
.
In terms of the equations L∆ = 0 and La = 0, the acyclicity of the Koszul-Tate
operator δC∗
∆ = φ
∗
∆ − φ
∗
ak
a
∆, δφ∗∆ = L∆, δφ∗
a = La follows directly by introducing new
generators φ˜∗
∆ = φ
∗
∆ − φ
∗
ak
a
∆. Using both matrices N M
(µ1...µl)i
and M∆
(ρ1...ρm)α
, one can
verify that the Koszul-Tate operator is given in terms of the original equations by
(6.13).
49

Lemma 6.3 The irreducible set of Noether operators associated to the dependent
equations of motion is a generating set of non trivial Noether identities in the following sense: every Noether operator P
m≥0 Ni(µ1...µm)∂(µ1...µm) can be decomposed into
the direct sum of
X
n≥0
Z
+α(ρ1...ρn)
∂(ρ1...ρn) ◦ [
¯ X
l
l≥0
R
+i(λ1...λl)
α ∂(λ1...λl)
] (6.32)
with Z
+α(ρ1...ρn) 6≈ 0, n = 0, 1, . . . and the weakly vanishing piece
X
m,n≥0
Mj(ν1...νn)i(µ1...µm)[∂(ν1...νn)Lj]∂(µ1...µm), (6.33)
where Mj(ν1...νn)i(µ1...µm)is antisymmetric in the exchange of j(ν1 . . . νn) and
i(µ1 . . .µm).
Proof: Every Noether identity can be written as a δ cycle in antifield number 1, δ(
P
m Ni(µ1...µm)φ
∗
i|(µ1...µm)
) = 0, which implies because of theorem 5.1 that
P
m Ni(µ1...µm)φ
∗
i|(µ1...µm) = δb2 with
b2 =
X
n≥0
C
∗
α|(ρ1...ρn)Z
+α(ρ1...ρn) +
1
2
X
n,m≥0
φ
∗
j(ν1...νn)φ
∗
i(µ1...µm)Mj(ν1...νn)i(µ1...µm)
, (6.34)
or explicitly
X
m≥0
N
i(µ1...µm)φ∗
i|(µ1...µm) =
X
n≥0
Z
+α(ρ1...ρn)
∂(ρ1...ρn)[
¯X
lα
l≥0
R
+i(λ1...λl)
α φ
∗
i(λ1...λl)
]
+
X
m,n≥0
Mj(ν1...νn)i(µ1...µm)[∂(ν1...νn)Lj]φ
∗
i(µ1...µm)
. (6.35)
Identification of the coefficients of the independent φ
∗
i|(µ1...µm)
gives the result that
every Noether operator can be written as the sum of (6.32) and (6.33). In order to
prove that the decomposition is direct for non weakly vanishing Z
+α(ρ1...ρn)
, we have
to show that every weakly vanishing Noether identity can be written as in (6.33)
(and in particular we have to show this for a Noether identity of the form (6.32),
without sum over n and Z
+α(ρ1...ρn) ≈ 0 for this n). Using the set of indices (a, ∆), a
weakly vanishing Noether identity is defined by NaLa + N ∆L∆ = 0 with Na ≈ 0 and
N ∆ ≈ 0. The last equation implies as in the proof of lemma 5.1, that N ∆ = l
∆aLa
so that the Noether identity becomes (Na + L∆l
∆a
)La = 0. In terms of the new
generators φ˜∗
∆ = φ
∗
∆ −k
a
∆φ
∗
a
, φ˜∗
a = φ
∗
a
the Koszul-Tate differential δ = La
∂
∂φ˜∗
a
+ φ˜∗
∆
∂
∂C∗
∆
involves only the contractible pairs. The Noether identity δ[(Na + L∆l
∆a
)φ˜∗
a
] = 0
then implies (Na + L∆l
∆a
)φ˜∗
a = δ[
1
2
φ˜∗
bφ˜∗
aµ
[ba]
]. This proves the corollary, because we
get Na = µ
[ba]Lb − L∆l∆a and N ∆ = l∆aLa.
50

Theorem 6.9 (Noether’s second theorem) To every Noether operator
P
l≥0 Ni(µ1...µl)∂(µ1...µl) there corresponds a gauge symmetry Q~ (ǫ) given by
Qi(ǫ) = P
l≥0
(−)
l∂(µ1...µl)
[Ni(µ1...µl)ǫ] and, vice versa, to every gauge symmetry
Qi(ǫ), there corresponds the Noether operator defined by P
l≥0 Q+i(ν1...νl)∂(ν1...νl) ≡
P
l≥0
(−)
l∂(µ1...µl)
[Qi(µ1...µl)
· ].
Proof: The first part follows by multiplying the Noether identity
X
l≥0
N
i(µ1...µl)
∂(µ1...µl)Li (6.36)
by ǫ and then removing the derivatives from the equations of motion by integrations
by parts to get P
l≥0
(−)
l∂(µ1...µl)
[ǫNi(µ1...µl)]Li + ∂µj
µ = 0, which can be transformed
to (6.27).
The second part follows by starting from (6.27) and doing the reverse integrations by parts to get ǫ(
P
l≥0
(−)
l∂(µ1...µl)
[Qi(µ1...µl)Li]) + ∂µj
′′µ = 0. Taking the EulerLagrange derivatives with respect to ǫ, which annihilates the total derivative according to theorem 4.1, proves the theorem.
The gauge transformations associated with a generating (or “complete”) set of
Noether identities are said to form a generating (or complete) set of gauge symmetries.
Trivial gauge symmetries are defined as those that correspond to weakly vanishing
Noether operators:
Q
i
T
(ǫ) = X
m,k≥0
(−)
k
∂(µ1...µk)[∂(ν1...νm)LjMj(ν1...νm)i(µ1...µk)ǫ]
=
X
m,n≥0
M+j(ν1...νm)i(λ1...λn)∂(ν1...νm)Lj ǫ(λ1...λn), (6.37)
where the last equation serves as the definition of the functions M+j(ν1...νm)i(λ1...λn).
Note that trivial gauge symmetries do not only vanish weakly, they are moreover
related to antisymmetric combinations of equations of motions through integrations
by parts.
Non trivial gauge transformations are defined as gauge transformations corresponding to non weakly vanishing Noether identities. In particular, the gauge transformations corresponding to the generating set constructed above are given by
R
i
α
(ǫ) =
¯X
lα
l≥0
(−)
l
∂(µ1...µl)
[R
+i(µ1...µl)
α
ǫ] =
¯X
lα
l≥0
R
i(µ1...µl)
α ∂(µ1...µl)ǫ . (6.38)
The operator Z
+α ≡
P
m≥0 Z
+α(ρ1...ρm)∂(ρ1...ρm) ≈ 0 iff the operator Zα ≡
P
m≥0
(−)
m∂(ρ1...ρm)◦Z+α(ρ1...ρm) ≈ 0. A direct consequence of theorem 6.9 and lemma
6.3 is then
Corollary 6.3 Every gauge symmetry Qi(ǫ) can be decomposed into the direct sum
Qi(ǫ) = Ri
α
(Z
α
(ǫ)) + Qi
T
(ǫ), where the operator Z
α
is not weakly vanishing, while
Qi
