---
doc_id: arxiv-hep-th-0002245v3
doc_title: "arXiv:hep-th/0002245v3 13 Nov 2000"
section_id: sec-025-52-koszul-tate-resolution
section_title: "Koszul-Tate resolution"
section_number: 5.2
pages: 34-36
source_pdf: 0002245v3.pdf
source_sha256: 5ee9e6cfdd557a06
toc_source: inferred
---
Forms deﬁned on the stationary surface can be viewed as equiv alence classes of forms
deﬁned on the whole of jet-space modulo forms that vanish whe n the equations of
motion hold. It turns out that the homology of δ is precisely given, in degree zero, by
this quotient space. Furthermore, its homology in all other degrees is trivial. This is
why one says that the Koszul-Tate diﬀerential implements th e equations of motion.
More precisely, one has
Theorem 5.1 (Homology of δ in the algebra Ω F of local forms involving the original
ﬁelds, the ghosts and the antiﬁelds)
The homology of δ in antiﬁeld number 0 is given by the equivalence classes of local
forms ( ∈ Ω E) modulo weakly vanishing ones, H0(δ, Ω F ) = {[ω0]}, with ω0 ∼ ω′
0 if
ω0 −ω′
0 ≈ 0.
The homology of δ in strictly positive antiﬁeld number is trivial, Hm(δ, Ω F ) = 0
for m> 0.
In mathematical terminology, one says that the Koszul-Tate complex provides a
“resolution” of the algebra of local forms deﬁned on the stat ionary surface.
Proof The idea is to exhibit appropriate contractible pairs using the regularity con-
ditions. First, one can replace the jet-space coordinates AI
µ,ψ i and their derivatives
byyA and La. As we have seen, this change of variables is smooth and inver tible.
In the notation ( a, ∆), the antiﬁelds A∗I
µ ,ψ ∗
i and their derivatives are ( φ∗
a,φ ∗
∆ )
with δφ∗
a =La and δφ∗
∆ =L∆ . The second step is to redeﬁne the antiﬁelds φ∗
∆ using
the matrix M∆
(ν1...νk)I for the Noether identities (5.1) analogous to the matrix in ( 5.3)
for the pure Yang-Mills case. One deﬁnes ˜φ∗
(ν1...νk)I := (φ∗
∆ −φ∗
aka
∆ )M∆
(ν1...νk)I. This
deﬁnition makes the action of the Koszul-Tate diﬀerential p articularly simple since
one has δ ˜φ∗
(ν1...νk)I = 0. Indeed ( L∆ −Laka
∆ )M∆
(ν1...νk)I identically vanishes by the
Noether identity. In fact, one has ˜φ∗
(ν1...νk)I =δC ∗
I|(ν1...νk).
In terms of the new variables, the Koszul-Tate diﬀerential r eads
δ =La
∂
∂φ∗a
+
∑
k≥0
˜φ∗
(ν1...νk)I
∂
∂C ∗
I|(ν1...νk)
,
which makes it clear that La,φ ∗
a, ˜φ∗
(ν1...νk)I andC ∗
I|(ν1...νk) form contractible pairs drop-
ping from the homology. This leaves only the variables yA, as well as the ghosts C I
and their derivatives, as generators of the homology of δ. In particular, the anti-
ﬁelds disappear from the homology and there is thus no homolo gy in strictly positive
antiﬁeld number.
A crucial ingredient of the proof is the fact that the Noether identities are inde-
pendent and exhaust all the independent Noether identities . This is what guaranteed
the change of variables used in the proof of the theorem to be i nvertible. It allows
one to generalize the theorem to theories fulﬁlling regular ity conditions analogous
to those of the Yang-Mills case. For theories with “dependen t” Noether identities
(“reducible case”), one must add further antiﬁelds at highe r antiﬁeld number. With
these additional variables, the theorem still holds. The ho mological rationale for the
antiﬁeld spectrum is explained in [105, 106].
Remarks: (i) We stress that the equations of motion that appear in the t heorem are
the gauge-covariant equations of motion derived from the ga uge-invariant Lagrangian
L (and not any gauge-ﬁxed form of these equations).
(ii) When the Lagrangian is Lorentz-invariant, it is natura l to regard the anti-
ﬁelds A∗µ
I , ψ∗
i and C ∗
I as transforming in the representation of the Lorentz group
contragredient to the representation of AI
µ, ψi and C I, respectively. Thus, the A∗µ
I
are Lorentz vectors while the C ∗
I are Lorentz scalars. Because δA∗µ
I , δψ ∗
i and δC ∗
I
have the same transformation properties as A∗µ
I , ψ∗
i and C ∗
I , δ commutes with the
action of the Lorentz group. One can consider the homology of δ in the algebra
of Lorentz-invariant local forms. Using that the Lorentz gr oup is semi-simple, one
checks that this homology is trivial in strictly positive an tiﬁeld number, and given
by the equivalence classes of Lorentz-invariant local form s modulo weakly vanishing
ones in antiﬁeld number zero (alternatively one may verify t his directly be means of
the properties of the contracting homotopy used in the proof ). Similar considerations
apply to other linearly realized global symmetries of the La grangian.
(iii) Again, if the equations of motion are polynomial, theo rem 5.1 holds in the
algebra of local, polynomial forms.
