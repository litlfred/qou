---
doc_id: arxiv-hep-th-0002245v3
doc_title: "arXiv:hep-th/0002245v3 13 Nov 2000"
section_id: sec-073-111-assumptions
section_title: "Assumptions"
section_number: 11.1
pages: 96-98
source_pdf: 0002245v3.pdf
source_sha256: 5ee9e6cfdd557a06
toc_source: inferred
---
We shall now put the pieces together and determine H(s|d, Ω) completely in Yang-
Mills type theories for two cases:
Case I: Ω = {all local forms },
Case II: Ω = {Poincar´ e-invariant local forms}, (11.1)
on the following assumptions:
(a) the gauge group does not contain abelian gauge symmetrie s under which all
matter ﬁelds are uncharged – we shall call such special abeli an symmetries “free
abelian gauge symmetries” in the following;
(b) the spacetime dimension (denoted by n) is larger than 2;
(c) the theory is normal and the regularity conditions hold;
(d) in case II it is assumed that the Lagrangian itself is Poin car´ e-invariant (in
case I it need not be Poincar´ e-invariant).
Assumption (c) is a technical one and has been explained in Se ctions 5 and 6.
Assumptions (a) and (b) reﬂect special properties of free ab elian gauge symmetries
and 2-dimensional (pure) Yang-Mills theory which complica te somewhat the general
analysis. These special properties of free abelian gauge sy mmetries are illustrated
and dealt with in Section 13 where we compute the cohomology f or a set of free
abelian gauge ﬁelds. Two-dimensional pure Yang-Mills theo ry is treated separately
in the appendix to this Section. Note that assumption (a) doe s not exclude abelian
gauge symmetries. It excludes only the presence of free abel ian gauge ﬁelds, or of
abelian gauge ﬁelds that couple exclusively non-minimally to matter or gauge ﬁelds
(i.e., through the ﬁeld strengths and their derivatives onl y).
The space of all local forms is the direct product P ⊗ Ω( Rn) where P is the space
of local functions of the ﬁelds, antiﬁelds, and all their der ivatives, while Ω( Rn) is the
space of ordinary diﬀerential forms ω(x,dx ) in Rn. Depending on the context and
Lagrangian, P can be, for instance, the space of polynomials in the ﬁelds, a ntiﬁelds,
and all their derivatives (when the Lagrangian is polynomia l too), or it can be the
space of local forms that depend polynomially on the derivat ives of the ﬁelds and
antiﬁelds but may depend smoothly on (some of) the undiﬀeren tiated ﬁelds (when
the Lagrangian has the same property). The latter would be th e case for instance for
Yang-Mills theory coupled to a dilaton. It can also be the spa ce of formal power series
in the ﬁelds, antiﬁelds, and all their derivatives, with coe ﬃcients that depend on the
coupling constants (in the case of eﬀective theories). More generally speaking, the
results and their derivation apply whenever the various coh omological results derived
and discussed in the previous sections (especially those on H(s) and Hchar(d)) hold,
since these will be used within the computation below.
The space of Poincar´ e-invariant local forms is a subspace of P ⊗Ω( Rn). It contains
only those local forms which do not depend explicitly on the s pacetime coordinates xµ
and are Lorentz-invariant. Lorentz-invariance requires h ere simply that all Lorentz
indices (including the indices of derivatives and diﬀerent ials, and the spinor indices
of spacetime fermions) are contracted in an SO(1,n − 1)-invariant manner.
Two central ingredients in our computation of H(s|d) are the results on the char-
acteristic cohomology of d in Section 6 and on the cohomology of s in Section 8. We
shall repeat them here, for case I and case II, and reformulat e the result on H(s) since
we shall frequently use it in that formulation. For the chara cteristic cohomology of d
we have:
Corollary 11.1 H p
char(d, Ω) vanishes at all form-degrees 0 < p < n− 1 and is at
form-degree 0 represented by the constants,
0<p<n − 1 : dωp ≈ 0, ωp ∈ Ω ⇔ ωp ≈dωp−1, ωp−1 ∈ Ω ;
p = 0 : dω0 ≈ 0, ω0 ∈ Ω ⇔ ω0 ≈ constant. (11.2)
In case I this follows directly from the results of Section 6 t hanks to assumptions
(a), (b) and (c), where assumptions (a) and (b) are only neede d for the vanishing
of H n−2
char (d, Ω) ( H n−2
char (d, Ω) does not vanish when free abelian gauge symmetries are
present, and is not exhausted by the constants in 2-dimensio nal pure Yang-Mills
theory; this makes these two cases special). The analysis an d results of Section 6
extend to case II because both d andδ are Lorentz invariant according to the deﬁnition
of Lorentz invariance used here (i.e.,d andδ commute in Ω with SO(1,n −1)-rotations
of all Lorentz indices). This is obvious for d and holds for δ thanks to assumption
(d) because that assumption guarantees the Lorentz-covari ance of the equations of
motion.
The results on H(s) in section 8 can be reformulated as follows:
Corollary 11.2 Description of H(s, Ω) :
sω = 0, ω ∈ Ω ⇔ ω =I αΘ α +sη, Iα ∈ I, η ∈ Ω ; (11.3)
I αΘ α =sω, Iα ∈ I, ω ∈ Ω ⇔ I α ≈ 0 ∀α. (11.4)
Here, {Θ α} is a basis of all polynomials in the θr(C),
{Θ α} = {1,
∏
i=1,...,K
ri<ri+1
θri(C) : K = 1,..., rank(G)}, (11.5)
and I is the antiﬁeld independent gauge invariant subspace of Ω gi ven in the two
cases under study respectively by
Case I: I = {G-invariant local functions of F I
µν, ψi, DρF I
µν, Dρψi, . . . } ⊗ Ω( Rn)
Case II: I = {G-invariant and Lorentz-invariant local functions of
dxµ, F I
µν, ψi, DρF I
µν, Dρψi, . . . }. (11.6)
Again, the precise deﬁnition of “local functions” depends o n the context and La-
grangian.
Let us now brieﬂy explain how and why corollary 11.2 reformul ates the results in
Section 8. We ﬁrst treat case I. The results in Section 8 give ( using a notation as
in that section) H(s, Ω) = Ω( Rn) ⊗V X
ρ=0 ⊗ Λ( C)ρC =0 where V X
ρ=0 is the space of G-
invariant local functions of the X u
A speciﬁed in Section 8.3, and Λ( C)ρC =0 is the space
of polynomials in the θr(C). Now, one has Ω( Rn)⊗V X
ρ=0 ⊂ I and thus Ω( Rn)⊗V X
ρ=0 ⊗
Λ( C)ρC =0 ⊂ I ⊗ Λ( C)ρC =0. This yields the implication ⇒ in (11.3). The implication
⇐ holds because all elements of I ⊗ Λ( C)ρC =0 are s-closed. Furthermore, since
Ω( Rn) ⊗V X
ρ=0 is only a subspace of I, one has I = (Ω( Rn) ⊗V X
ρ=0) ⊕ (Ω( Rn) ⊗V X
ρ=0)⊤.
By the results in Section 8, all nonvanishing elements of Ω( Rn) ⊗V X
ρ=0 ⊗ Λ( C)ρC =0 are
nontrivial in H(s, Ω) whereas all elements of (Ω( Rn) ⊗V X
ρ=0)⊤ ⊗ Λ( C)ρC =0 are trivial
inH(s, Ω) and vanish on-shell. This gives (11.4).
We now turn to case II. Thanks to assumption (d), both δ and γ commute with
Lorentz transformations. Therefore the results of Section 8 hold analogously in the
Lorentz-invariant subspace of P ⊗ Ω( Rn). This gives in case II H(s, Ω) = V X,dx
ρ=0 ⊗
Λ( C)ρC =0 whereV X,dx
ρ=0 is the space of Lorentz-invariant and G-invariant local functions
of the X u
A and dxµ. Corollary 11.2 holds now by reasons analogous to case I.
Finally we shall often use the following immediate conseque nce of the isomorphism
(7.5) (cf. proof of that isomorphism):
Corollary 11.3 Ans-cocycle with nonnegative ghost number is s-exact whenever its
antiﬁeld independent part vanishes on-shell,
sω = 0, ω ∈ Ω , gh(ω) ≥ 0, ω0 ≈ 0 ⇒ ω =sK, K ∈ Ω
whereω0 is the antiﬁeld independent part of ω.
