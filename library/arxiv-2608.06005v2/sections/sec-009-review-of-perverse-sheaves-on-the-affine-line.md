---
doc_id: arxiv-2608.06005v2
doc_title: "Periods of E-operators"
section_id: sec-009-review-of-perverse-sheaves-on-the-affine-line
section_title: "Review of perverse sheaves on the affine line"
section_number: null
pages: 14-16
source_pdf: 2608.06005v2.pdf
source_sha256: 0720b2b66798c896
toc_source: outline
---
We briefly review some key results on perverse sheaves on the affine line.
LetF •∈D b
c(Q)be a complex ofQ-sheaves onA 1 such that the cohomology sheaves are constructible.
ThenF • is a perverse sheaf if and only if the following conditions hold:
•H i(F•) = 0unlessi∈{−1,0}.
•H −1(F•)has no non-zero global sections with finite support.
•H 0(F•)is a skyscraper sheaf.
The full subcategory Perv0 ⊂Perv consisting of the objects with zero cohomology admits a very tidy
description:
Proposition 3.1([KKP08, Thm. 2.29]).EveryF •∈Perv 0 has cohomology concentrated in degree−1. In
other words, the objects of Perv0 are precisely those of the formG[1]whereGis a constructible sheaf onA1
with vanishing cohomology.
Theorem 3.2(Artin’s vanishing theorem [Art73, Corollaire 3.2]).LetFbe a constructible sheaf on an
affine varietyXof dimensiond. ThenH i(X,F) = 0ifi>d.
We note the following definitions, which shall appear when we compare rapid decay cohomology to
so-calledperverse cohomology.
Definition 3.3(Additive convolution andΠ).For two complexes of constructible sheavesA,B∈D b
c(A1),
theiradditive convolutionis given by
A∗B:=Rsum ∗(A⊠B)∈D b
c(A1).(3.1)
where sum:A 2→A 1 is the summation map. The endofunctorΠ :Db
c(A1)→D b
c(A1)is defined by
A→A∗j !j−1C[1](3.2)
wherej:G m ,→A1.
14
Theorem 3.4([FJ20, Prop. 2.4.3]).•For anyA∈Perv,Π(A)∈Perv 0.
•Πis a left-adjoint to the inclusion Perv0 ,→Perv.
•For anyA∈Perv, the endofunctorB→A∗Bis exact with respect to the perverset-structure. In
particular,Πist-exact.
Definition 3.5.Lete iα be a unit vector. Thenearby fibre at infinity functor in the directioneiα is the
functorΨ eiα∞ :Perv 0→Vec C given on objects by
Ψeiα∞(F[1]) =colim
r→+∞
F(eiα·Sr)(3.3)
whereS r :={z∈C|Rez≥r}.
We record the following central result.
Theorem 3.6([Kat90, Thm. 12.6.6]).The category Perv 0 is tannakian with product given by additive
convolution. For anyα∈R, a fibre functor is given byΨeiα∞.
For eachi∈N 0, Fresán and Jossen construct a perverse sheaf associated to a variety with potential
(X,f:X→A 1)from which theith rapid decay cohomology can be recovered. The following argument does
not appear in exactly this form in [FJ20] but was communicated to the author at the seminar ‘Exponential
Motives’ in Oberwolfach, November 2024.
TakeXto be a smooth variety andf:X→A 1 a regular function, and let∆⊂A 1×A 1 denote the
diagonal. SettingΓ =Graph(f)⊂X×A 1, we have(f×id) −1(∆) = Γand thus
(f×id) −1Q[A2,∆] =Q [X×A 1,Γ].(3.4)
SinceA 1 is contractible, the inclusionΓ,→X×A 1 is a homotopy equivalence and this sheaf has zero
(global) cohomology. Note that it is also a constructible sheaf. Thus the associated spectral sequence of
the composition of left-exact functors
ModQ(X×A 1)
(p2)∗
−−−→ModQ(A1)
Γ(A1,·)
−−−−→VecQ (3.5)
converges to zero:
Eij
2 =R iΓ(A1,Rj(p2)∗Q[X×A 1,Γ]) =⇒0.(3.6)
However, sinceRj(p2)∗Q[X×A 1,Γ] is constructible, by Artin’s theorem,Eij
2 = 0ifi>1. Since the maps on
the second page of the spectral sequence are of the typeEij
2 →E i+2,j−1, all maps are zero and in particular,
the sequence degenerates on the second page. Since it converges to zero, all of its entries are zero, and we
have proven the following:
Proposition 3.7.R j(p2)∗Q[X×A 1,Γ] has vanishing cohomology, and in particular by Prop. 3.1,
Rj(p2)∗Q[X×A 1,Γ][1]∈Perv 0.(3.7)
Remark3.8.In [FJ20, Prop. 3.2.2], the authors demonstrate that there is a canonical isomorphism
Π
p
Hj(Rf∗Q)

≃R j(p2)∗Q[X×A 1,Γ][1].(3.8)
The left-hand side is the so-called perverse cohomology. It is this result we prove a version of in Proposition
5.1, where we generalise to a local systemLonGm with quasi-unipotent monodromy.
15
