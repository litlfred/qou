---
doc_id: arxiv-hep-th-0002245v3
doc_title: "Local BRST cohomology in gauge theories"
section_id: sec-004-chunks-21-25
section_title: "chunk of 120 liness 21-25"
pages: 21-25
source_file: 0002245v3.pdf.txt
source_sha256: be719287c2bcfc85
toc_source: none (split by chunk of 120 lines, agent manual ingest)
text_source: supplied-text
doc_brief: "Local BRST cohomology in gauge theories — 21 sections: chunk of 120 liness 1-5; chunk of 120 liness 6-10; chunk of 120 liness 11-15"
---
, φ˜∗
(ν1...νk)I
and C
∗
I|(ν1...νk)
form contractible pairs dropping from the homology. This leaves only the variables yA, as well as the ghosts C
I
and their derivatives, as generators of the homology of δ. In particular, the antifields disappear from the homology and there is thus no homology in strictly positive
antifield number.
A crucial ingredient of the proof is the fact that the Noether identities are independent and exhaust all the independent Noether identities. This is what guaranteed
the change of variables used in the proof of the theorem to be invertible. It allows
one to generalize the theorem to theories fulfilling regularity conditions analogous
to those of the Yang-Mills case. For theories with “dependent” Noether identities
(“reducible case”), one must add further antifields at higher antifield number. With
these additional variables, the theorem still holds. The homological rationale for the
antifield spectrum is explained in [105, 106].
Remarks: (i) We stress that the equations of motion that appear in the theorem are
the gauge-covariant equations of motion derived from the gauge-invariant Lagrangian
L (and not any gauge-fixed form of these equations).
(ii) When the Lagrangian is Lorentz-invariant, it is natural to regard the antifields A
∗µ
I
, ψ
∗
i and C
∗
I
as transforming in the representation of the Lorentz group
contragredient to the representation of AI
µ
, ψ
i and CI
, respectively. Thus, the A
∗µ
I
are Lorentz vectors while the C
∗
I
are Lorentz scalars. Because δA∗µ
I
, δψ∗
i and δC∗
I
have the same transformation properties as A
∗µ
I
, ψ
∗
i
and C
∗
I
, δ commutes with the
action of the Lorentz group. One can consider the homology of δ in the algebra
of Lorentz-invariant local forms. Using that the Lorentz group is semi-simple, one
checks that this homology is trivial in strictly positive antifield number, and given
by the equivalence classes of Lorentz-invariant local forms modulo weakly vanishing
ones in antifield number zero (alternatively one may verify this directly be means of
the properties of the contracting homotopy used in the proof). Similar considerations
apply to other linearly realized global symmetries of the Lagrangian.
34

(iii) Again, if the equations of motion are polynomial, theorem 5.1 holds in the
algebra of local, polynomial forms.
5.3 Effective field theories
The results for the homology of δ in the Yang-Mills case extends to the analysis of
effective field theories. The problem is to compute the homology of δ in the space of
formal power series in the free parameters, generically denoted by gα, with coefficients
that are local forms. We normalize the fields so that they have canonical dimensions.
This means, in particular, that the Lagrangian takes the form
L = L0 + O(gα) (5.16)
where the zeroth order Lagrangian L0 is the free Lagrangian and is the sum of the
standard kinetic term for free massless vector fields and of the free Klein-Gordon or
Dirac Lagrangians.
Corresponding to this decomposition of L, there is a decomposition of δ,
δ = δ0 + O(gα), (5.17)
where δ0 is the Koszul-Tate differential of the free theory. Now, δ0 is acyclic (no
homology) in positive antifield number. The point is that this property passes on
to the complete δ. Indeed, let a be a form which is δ-closed, δa = 0, and has
positive antifield number. Expand a according to the degree in the parameters,
a = ai + ai+1 + . . .. Since there are many parameters, ajis in fact the sum of
independent monomials of degree j in the gα’s. The terms ai of lowest order in the
parameters must be δ0-closed, δ0ai = 0. But then, they are δ0-exact, ai = δ0bi, where
biis a local form (since ai has positive antifield number by assumption). This implies
that a − δbi starts at some higher order i
′
(i
′ > i) if it does not vanish. By repeating
the reasoning at order i
′
, and then successively at the higher orders, one sees that a is
indeed equal to the δ of a (in general infinite, formal) power series in the parameters,
where each coefficient is a local form.
Similarly, at antifield number zero, a formal power series is δ-exact if and only
if it is a combination of the Euler-Lagrange derivatives of L (such forms may be
called “weakly vanishing formal power series”). Thus Theorem 5.1 holds also in the
algebra of formal power series in the parameters with coefficients that are local forms,
relevant to effective field theories. In that sense, effective theories fulfill the regularity
conditions because the leading term L0 does.
35

6 Conservation laws and symmetries: H(δ|d)
In this chapter, we relate H(δ|d) to the characteristic cohomology of the theory. The
argument is quite general and not restricted to gauge theories of the Yang-Mills type.
It only relies on the fact that the Koszul-Tate complex provides a resolution of the
algebra of local p-forms defined on the stationary surface, so that lemma 5.1 and
theorem 5.1 hold for the gauge theory under study.
We then compute this cohomology for irreducible gauge theories in antifield number higher than 2 on various assumptions and specialize the results to the Yang-Mills
case.
6.1 Cohomological version of Noether’s first theorem
In this section, the fields φ
i are the original classical fields and Li the Euler-Lagrange
derivatives of L with respect to φ
i
. The corresponding jet-spaces are denoted by
J
r
(D), J
∞(D). In order to avoid cluttered formulas, we shall assume for simplicity
that the fields are all bosonic. The inclusion of fermionic fields leads only to extra
sign factors in the formulas below.
An infinitesimal field transformation is characterized by local functions δQφ
i =
Qi(x, [φ]), to which one associates the vector field
Q~ =
X
l≥0
∂(µ1...µl)Q
i
∂
∂φi
(µ1...µl)
on the jet-space J
∞(D). It commutes with the total derivative,
[∂µ, Q~ ] = 0. (6.1)
The Qiare called the “characteristics” of the field transformation.
A symmetry of the theory is an infinitesimal field transformation leaving the
Lagrangian invariant up to a total derivative:
QL~ ≡ δQL = ∂µk
µ
, (6.2)
for some local functions k
µ
. One can rewrite this equation using integrations by parts
as
Q
iLi + ∂µjµ = 0, (6.3)
for some local vector density j
µ
. This equation can also be read as
∂µj
µ ≈ 0, (6.4)
which means that j
µ
is a conserved current. This is just Noether’s result that to
every symmetry there corresponds a conserved current. Note that this current could
be zero in the case where Qi = M[ij]Lj (such Qiare examples of trivial symmetries, see
below), which means that the correspondence is not one to one. On the other hand,
one can associate to a given symmetry the family of currents j
µ+∂ν k[νµ]
, which means
36

that the correspondence is not onto either. As we now show, one obtains bijectivity
by passing to appropriate quotient spaces.
Defining ω
n−1
0 =
1
(n−1)! dxµ1
. . .dxµn−1 ǫµ1...µnj
µn , we can rewrite Eq. (6.4) in terms
of the antifields as
dωn−1
0 + δωn1 = 0. (6.5)
This follows from lemma 5.1 and theorem 5.1, the superscript denoting the form
degree and the subscript the antifield number (we do not write the pure ghost number
because the ghosts do not enter at this stage; the pure ghost number is always zero
in this and the next subsection). Because δ and d anticommute, a whole class of
solutions to this equation is provided by
ω
n−1
0 = dηn−20 + δηn−11
, (6.6)
with ω
n
1 = dηn−1
1
. This suggests to define equivalent conserved currents ω
n−1
0 ∼ ω
′n−1
0
as conserved currents that differ by terms of the form given in the right-hand side of
(6.6). In other words, equivalence classes of conserved currents are just the elements of
the cohomology group H
n−1
0
(d|δ) (defined through the cocycle condition (6.5) and the
coboundary condition (6.6)). Expliciting the coboundary condition in dual notation,
one thus identifies conserved currents which differ by identically conserved currents
of the form ∂ν k
[νµ] modulo weakly vanishing currents,
j
µ ∼ jµ + ∂νk[νµ] + tµ
, tµ ≈ 0. (6.7)
Equations (6.4) and (6.7) define the characteristic cohomology H
n−1
char in form degree
n − 1, which can thus be identified with H
n−1
0
(d|δ).
Let us now turn to symmetries of the theory. In a gauge theory, gauge transformations do not change the physics. It is therefore natural to identify two symmetries
that differ by a gauge transformation. A general gauge transformation involves not
only standard gauge transformations, but also, “trivial gauge transformations” that
vanish on-shell [153, 83, 212] (for a recent discussion, see e.g. [134]).
A trivial, local, gauge symmetry reads
δMφ
i =
X
m,k≥0
(−)
k
∂(µ1...µk)[Mj(ν1...νm)i(µ1...µk)∂(ν1...νm)Lj], (6.8)
where the functions Mj(ν1...νm)i(µ1...µk) are arbitrary local functions antisymmetric for
the exchange of the indices
Mj(ν1...νm)i(µ1...µk) = −Mi(µ1...µk)j(ν1...νm). (6.9)
It is direct to verify that trivial gauge symmetries leave the Lagrangian invariant up
to a total derivative.
If
δfφ
i =
X¯lα
l=0
R
i(µ1...µl)
α ∂(µ1...µl)f
α
, (6.10)
37

where the f
α
are arbitrary local functions, provides a complete set of nontrivial gauge
symmetries in the sense of [134]5, then, the most general gauge symmetry is given by
the sum of a transformation (6.10) and a trivial gauge transformation (6.8)
δf,M φ
i = δfφi + δM φi
. (6.11)
We thus define equivalent global symmetries as symmetries of the theory that differ by
a gauge transformation of the form (6.11) with definite choices of the local functions
f
α and Mj(ν1...νm)i(µ1...µk)
. The resulting quotient space is called the space of non
trivial global symmetries.
The Koszul-Tate differential is defined through
δφ∗
i = Li
, (6.12)
δC∗
α =
X¯lα
l=0
R
+i(µ1...µl)
α ∂(µ1...µl)φ
∗
i
, (6.13)
where the R
+i(µ1...µl)
α are defined in terms of the R
i(µ1...µl)
α through
¯X
lα
l=0
(−)
l
∂(µ1...µl)[R
+i(µ1...µl)
α
f
α
] =
¯X
lα
l=0
R
i(µ1...µl)
α ∂(µ1...µl)f
α
(6.14)
and where the C
∗
α
are the antifields conjugate to the ghosts. For instance, for pure
Yang-Mills theory, one has RI
µJ = ef I
KJ AK
µ = R
+I
µJ , RIν
µJ = δ
ν
µ
δ
I
J = −R
+Iν
µJ and one
recovers from (6.13) the formula (2.8) for δC∗
I
.
To any infinitesimal field transformation Qi, one can associate a local n-form
linear in the antifields φ
∗
i
through the formula ω
n
1 = d
nxa1 = dnxQiφ∗
i
. Conversely, given an arbitrary local n-form of antifield number one, ω
n
1 = d
nxa1 =
d
nx
P
l≥0
a
i(µ1...µl)φ∗
i|(µ1...µl)
, one can add to it a d-exact term in order to remove the
derivatives of φ
∗
i
. The coefficient of φ
∗
i
in the resulting expression defines an infinitesimal transformation. Explicitly, Qi =
δa1
δφ∗
i
=
P
l≥0
(−)
l∂(µ1...µl)ai(µ1...µl)
. There is thus a
bijective correspondence between infinitesimal field transformations and equivalence
classes of local n-forms of antifield number one (not involving the ghosts), where one
identifies two such local n-forms that differ by a d-exact term.
Now, it is clear that Qi defines a symmetry of the theory if and only if the
corresponding ω
n
1
’s are δ-cocycles modulo d. In fact, one has
Lemma 6.1 Equivalence classes of global symmetries are in bijective correspondence
with the elements of Hn
1
(δ|d).
Proof: The proof simply follows by expanding the most general local n-form a2 of
antifield number 2, computing δa2 and making integrations by parts. It is left to the
reader. We only remark that the antisymmetry in (6.9) follows from the fact that
the antifields are Grassmann odd.
This cohomological set-up allows to prove Noether’s first theorem in the case of
(irreducible) gauge theories in a straightforward way, using theorems 4.2 and 5.1.
5For more information on complete sets of gauge transformations, see appendix A.
38

Theorem 6.1 The cohomology groups Hn
1
(δ|d) and H
n−1
0
(d|δ) are isomorphic in
spacetime dimensions n > 1. In classical mechanics (n=1), they are isomorphic
up to the constants, H1
1
(δ|d) ≃ H0
0
(d|δ)/R.
6
In other words, there is an isomorphism
between equivalence classes of global symmetries and equivalence classes of conserved
currents (modulo constant currents when n = 1).
Proof: The proof relies on the triviality of the (co)homologies of δ and d in appropriate degrees and follows a standard pattern. We define a mapping from Hn
1
(δ|d) to
H
n−1
0
(d|δ)/δn−1
0 R as follows. Let ω
n
1 be a δ-cocycle modulo d in form-degree n and
antifield number 1,
δωn
1 + dωn−10 = 0 (6.15)
for some ω
n−1
0 of form-degree (n − 1) and antifield number 0. Note that ω
n−1
0
is a
d-cocycle modulo δ. Furthermore, given ω
n
1
, ω
n−1
0
is defined up to a d-closed term,
i.e., up to a d-exact term (n > 1) or a constant (n = 1) (algebraic Poincar´e lemma). If
one changes ω
n
1 by a term which is δ-exact modulo d, ω
n−1
0
is changed by a term which
is d-closed modulo δ. Formula (6.15) defines therefore a mapping from Hn
1
(δ|d) to
H
n−1
0
(d|δ)/δn−1
0 R. This mapping is surjective because (6.15) is the cocycle condition
both for Hn
1
(δ|d) and for H
n−1
0
(d|δ). It is also injective because Hn
1
(δ) = 0.
6.2 Characteristic cohomology and H(δ|d)
We now consider the cohomology groups H
n−p
0
(d|δ) for all values p = 1, . . ., n, and
not just for p = 1. Using again lemma 5.1 and theorem 5.1, these groups can be
described independently of the antifields. In that context, they are known as the
“characteristic cohomology groups” H
n−p
char of the stationary surface Σ∞ and define
the “higher order conservation laws”. For instance, for p = 2, they are given, in dual
notation, by “supercurrents” k
[µν]
such that ∂µk
[µν] ≈ 0, where two such supercurrents
are identified if they differ on shell by an identically conserved supercurrent: k
[µν] ∼
k
[µν] + ∂λl[λµν] + t[µν]
, where t
[µν] ≈ 0.
In the same way, one generalizes non-trivial global symmetries by considering the
cohomology groups Hn
k
(δ|d), for k = 1, 2, . . .. These groups are referred to as “higher
order (non-trivial) global symmetries”.
The definitions are such that the isomorphism between higher order conserved
currents and higher order symmetries still holds:
Theorem 6.2 One has the following isomorphisms
k < n : H
n
k
(δ|d) ≃ H
n−1
k−1
(δ|d) ≃ . . . ≃ H
n−k+1
1
(δ|d) ≃ H
n−k
0
(d|δ) ; (6.16)
H
n
n
(δ|d) ≃ H
n−1
n−1
(δ|d) ≃ . . . ≃ H
1
1
(δ|d) ≃ H
0
0
(d|δ)/R ; (6.17)
k > n : H
n
k
(δ|d) ≃ H
n−1
k−1
(δ|d) ≃ . . . ≃ H
1
k−n+1(δ|d) ≃ H
0
k−n
(δ) = 0 . (6.18)
6We derive and write cohomological results systematically for the case that the cohomology under
study is computed over R. They hold analogously over C.
39

and
H
p
k
(δ|d) ≃ H
p−1
k−1
(d|δ) for k > 1 and 0 < p ≤ n. (6.19)
In particular, the cohomology groups Hn
k
(δ|d) (1 ≤ k ≤ n) are isomorphic to the
characteristic cohomology groups H
n−k
0
(d|δ) (modulo the constants for k = n).
Proof: One proves equation (6.19) and the last isomorphisms in (6.16), (6.17) as
Theorem 6.1. The last equality in (6.18) holds because of the acyclicity of δ in all
positive antifield numbers (see Section 5). The proof of the remaining isomorphisms
illustrates the general technique of the descent equations of which we shall make
ample use in the sequel. Let a
i
j be a δ-cocycle modulo d, δaij + dai−1j−1 = 0, i > 1,
j > 1. Then, dδai−1
j−1 = 0, from which one infers, using the triviality of d in formdegree i−1 (0 < i−1 < n) that δai−1
j−1 +dai−2j−2 = 0 for some a
i−2
j−2
. Thus, a
i−1
j−1
is also a
δ-cocycle modulo d. If a
i
j
is modified by trivial terms (a
i
j → a
i
j + δbij+1 + dbi−1
j
), then,
a
i−1
j−1
is also modified by trivial terms. This follows again from Hi−1(d) = 0. Thus the
“descent” [a
i
j
] → [a
i−1
j−1
] from the class of a
i
j
in Hi
j
(δ|d) to the class of a
i−1
j−1
in H
i−1
j−1
(δ|d)
defines a well-defined application from Hi
j
(δ|d) to H
i−1
j−1
(δ|d). This application is both
injective (because Hj (δ) = 0) and surjective (because Hj−1(δ) = 0). Hence, the
groups Hi
j
(δ|d) and H
i−1
j−1
(δ|d) are isomorphic.
Remark: The isomorphism H
n−k+1
1
(δ|d) ≃ H
n−k
0
(d|δ) (n > k) uses Hn−k(d) = 0,
which is true only in the space of forms with an explicit x-dependence. If one does
not allow for an explicit x-dependence, Hn−k(d) is isomorphic to the space ∧
n−kR of
constant forms. The last equality in (6.16) reads then H
n−k+1
1
(δ|d) ≃ H
n−k
