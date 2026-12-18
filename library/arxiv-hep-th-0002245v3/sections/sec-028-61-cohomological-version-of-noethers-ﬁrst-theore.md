---
doc_id: arxiv-hep-th-0002245v3
doc_title: "arXiv:hep-th/0002245v3 13 Nov 2000"
section_id: sec-028-61-cohomological-version-of-noethers-ﬁrst-theore
section_title: "Cohomological version of Noether’s ﬁrst theorem"
section_number: 6.1
pages: 37-40
source_pdf: 0002245v3.pdf
source_sha256: 5ee9e6cfdd557a06
toc_source: inferred
---
In this section, the ﬁelds φi are the original classical ﬁelds and Li the Euler-Lagrange
derivatives of L with respect to φi. The corresponding jet-spaces are denoted by
J r(D), J ∞(D). In order to avoid cluttered formulas, we shall assume for s implicity
that the ﬁelds are all bosonic. The inclusion of fermionic ﬁe lds leads only to extra
sign factors in the formulas below.
An inﬁnitesimal ﬁeld transformation is characterized by lo cal functions δQφi =
Qi(x, [φ]), to which one associates the vector ﬁeld
⃗Q =
∑
l≥0
∂(µ1...µl)Qi ∂
∂φi
(µ1...µl)
on the jet-space J ∞(D). It commutes with the total derivative,
[∂µ,⃗Q] = 0. (6.1)
The Qi are called the “characteristics” of the ﬁeld transformatio n.
A symmetry of the theory is an inﬁnitesimal ﬁeld transformat ion leaving the
Lagrangian invariant up to a total derivative:
⃗QL ≡δQL =∂µkµ, (6.2)
for some local functions kµ. One can rewrite this equation using integrations by parts
as
QiLi +∂µjµ = 0, (6.3)
for some local vector density jµ. This equation can also be read as
∂µjµ ≈ 0, (6.4)
which means that jµ is a conserved current. This is just Noether’s result that to
every symmetry there corresponds a conserved current. Note that this current could
be zero in the case where Qi =M [ij]Lj (suchQi are examples of trivial symmetries, see
below), which means that the correspondence is not one to one . On the other hand,
one can associate to a given symmetry the family of currents jµ+∂νk[νµ], which means
that the correspondence is not onto either. As we now show, on e obtains bijectivity
by passing to appropriate quotient spaces.
Deﬁning ωn−1
0 = 1
(n−1)!dxµ1...dx µn−1ǫµ1...µnjµn, we can rewrite Eq. (6.4) in terms
of the antiﬁelds as
dωn−1
0 +δω n
1 = 0. (6.5)
This follows from lemma 5.1 and theorem 5.1, the superscript denoting the form
degree and the subscript the antiﬁeld number (we do not write the pure ghost number
because the ghosts do not enter at this stage; the pure ghost n umber is always zero
in this and the next subsection). Because δ and d anticommute, a whole class of
solutions to this equation is provided by
ωn−1
0 =dηn−2
0 +δη n−1
1 , (6.6)
withωn
1 =dηn−1
1 . This suggests to deﬁne equivalent conserved currents ωn−1
0 ∼ω′n−1
0
as conserved currents that diﬀer by terms of the form given in the right-hand side of
(6.6). In other words, equivalence classes of conserved cur rents are just the elements of
the cohomology group H n−1
0 (d|δ) (deﬁned through the cocycle condition (6.5) and the
coboundary condition (6.6)). Expliciting the coboundary c ondition in dual notation,
one thus identiﬁes conserved currents which diﬀer by identi cally conserved currents
of the form ∂νk[νµ] modulo weakly vanishing currents,
jµ ∼jµ +∂νk[νµ] +tµ, tµ ≈ 0. (6.7)
Equations (6.4) and (6.7) deﬁne the characteristic cohomol ogy H n−1
char in form degree
n − 1, which can thus be identiﬁed with H n−1
0 (d|δ).
Let us now turn to symmetries of the theory. In a gauge theory, gauge transfor-
mations do not change the physics. It is therefore natural to identify two symmetries
that diﬀer by a gauge transformation. A general gauge transf ormation involves not
only standard gauge transformations, but also, “trivial ga uge transformations” that
vanish on-shell [153, 83, 212] (for a recent discussion, see e.g. [134]).
A trivial, local, gauge symmetry reads
δMφi =
∑
m,k≥0
(−)k∂(µ1...µk)[M j(ν1...νm)i(µ1...µk)∂(ν1...νm)Lj], (6.8)
where the functions M j(ν1...νm)i(µ1...µk) are arbitrary local functions antisymmetric for
the exchange of the indices
M j(ν1...νm)i(µ1...µk) = −M i(µ1...µk)j(ν1...νm). (6.9)
It is direct to verify that trivial gauge symmetries leave th e Lagrangian invariant up
to a total derivative.
If
δfφi =
¯lα∑
l=0
Ri(µ1...µl)
α ∂(µ1...µl)f α, (6.10)
where thef α are arbitrary local functions, provides a complete set of no ntrivial gauge
symmetries in the sense of [134] 5, then, the most general gauge symmetry is given by
the sum of a transformation (6.10) and a trivial gauge transf ormation (6.8)
δf,Mφi =δfφi +δMφi. (6.11)
We thus deﬁne equivalent global symmetries as symmetries of the theory that diﬀer by
a gauge transformation of the form (6.11) with deﬁnite choic es of the local functions
f α and M j(ν1...νm)i(µ1...µk). The resulting quotient space is called the space of non
trivial global symmetries.
The Koszul-Tate diﬀerential is deﬁned through
δφ∗
i = Li, (6.12)
δC ∗
α =
¯lα∑
l=0
R+i(µ1...µl)
α ∂(µ1...µl)φ∗
i, (6.13)
where the R+i(µ1...µl)
α are deﬁned in terms of the Ri(µ1...µl)
α through
¯lα∑
l=0
(−)l∂(µ1...µl)[R+i(µ1...µl)
α f α] =
¯lα∑
l=0
Ri(µ1...µl)
α ∂(µ1...µl)f α (6.14)
and where the C ∗
α are the antiﬁelds conjugate to the ghosts. For instance, for pure
Yang-Mills theory, one has RI
µJ = ef I
KJ AK
µ = R+I
µJ , RIν
µJ = δν
µδI
J = −R+Iν
µJ and one
recovers from (6.13) the formula (2.8) for δC ∗
I .
To any inﬁnitesimal ﬁeld transformation Qi, one can associate a local n-form
linear in the antiﬁelds φ∗
i through the formula ωn
1 = dnxa 1 = dnxQ iφ∗
i . Con-
versely, given an arbitrary local n-form of antiﬁeld number one, ωn
1 = dnxa 1 =
dnx ∑
l≥0ai(µ1...µl)φ∗
i|(µ1...µl), one can add to it a d-exact term in order to remove the
derivatives ofφ∗
i . The coeﬃcient of φ∗
i in the resulting expression deﬁnes an inﬁnitesi-
mal transformation. Explicitly, Qi = δa1
δφ∗
i
= ∑
l≥0(−)l∂(µ1...µl)ai(µ1...µl). There is thus a
bijective correspondence between inﬁnitesimal ﬁeld trans formations and equivalence
classes of local n-forms of antiﬁeld number one (not involving the ghosts), wh ere one
identiﬁes two such local n-forms that diﬀer by a d-exact term.
Now, it is clear that Qi deﬁnes a symmetry of the theory if and only if the
corresponding ωn
1 ’s are δ-cocycles modulo d. In fact, one has
Lemma 6.1 Equivalence classes of global symmetries are in bijective c orrespondence
with the elements of H n
1 (δ|d).
Proof: The proof simply follows by expanding the most general local n-form a2 of
antiﬁeld number 2, computing δa2 and making integrations by parts. It is left to the
reader. We only remark that the antisymmetry in (6.9) follow s from the fact that
the antiﬁelds are Grassmann odd.
This cohomological set-up allows to prove Noether’s ﬁrst th eorem in the case of
(irreducible) gauge theories in a straightforward way, usi ng theorems 4.2 and 5.1.
5For more information on complete sets of gauge transformati ons, see appendix A.
Theorem 6.1 The cohomology groups H n
1 (δ|d) and H n−1
0 (d|δ) are isomorphic in
spacetime dimensions n > 1. In classical mechanics (n=1), they are isomorphic
up to the constants, H 1
1 (δ|d) ≃H 0
0 (d|δ)/R.6 In other words, there is an isomorphism
between equivalence classes of global symmetries and equiv alence classes of conserved
currents (modulo constant currents when n = 1).
Proof: The proof relies on the triviality of the (co)homologies of δ andd in appro-
priate degrees and follows a standard pattern. We deﬁne a map ping from H n
1 (δ|d) to
H n−1
0 (d|δ)/δn−1
0 R as follows. Let ωn
1 be a δ-cocycle modulo d in form-degree n and
antiﬁeld number 1,
δω n
1 +dωn−1
0 = 0 (6.15)
for some ωn−1
0 of form-degree ( n − 1) and antiﬁeld number 0. Note that ωn−1
0 is a
d-cocycle modulo δ. Furthermore, given ωn
1 , ωn−1
0 is deﬁned up to a d-closed term,
i.e., up to a d-exact term (n> 1) or a constant (n = 1) (algebraic Poincar´ e lemma). If
one changesωn
1 by a term which is δ-exact modulo d,ωn−1
0 is changed by a term which
is d-closed modulo δ. Formula (6.15) deﬁnes therefore a mapping from H n
1 (δ|d) to
H n−1
0 (d|δ)/δn−1
0 R. This mapping is surjective because (6.15) is the cocycle co ndition
both for H n
1 (δ|d) and for H n−1
0 (d|δ). It is also injective because H n
1 (δ) = 0.
