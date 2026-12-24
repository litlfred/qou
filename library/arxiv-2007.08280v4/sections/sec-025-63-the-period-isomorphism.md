---
doc_id: arxiv-2007.08280v4
doc_title: "EXPONENTIAL PERIODS AND O-MINIMALITY"
section_id: sec-025-63-the-period-isomorphism
section_title: "The period isomorphism"
section_number: 6.3
pages: 41-43
source_pdf: 2007.08280v4.pdf
source_sha256: c482d3abac6921cb
toc_source: outline
---
tence of a canonical isomorphism
Hn
rd(X,f )⊗Q C→Hn
dR(X,f )⊗k C
for smooth aﬃne varieties X, see [HR08, Theorem 2.7]. It is also explained
and extended to the relative case for any variety X and closed subvariety
Y by Fres´ an and Jossen, see [FJ20, Theorem 7.6.1]. We refer to it as the
period isomorphism. It induces a period pairing
(6) ⟨−,−⟩: Hn
dR(X,Y,f )×H rd
n (X,Y,f )→ C.
We will go through the details in Section 9.
Deﬁnition 6.10. LetX be a variety,f∈O (X) a regular function, Y⊂X
a closed subvariety,n∈ N0. The elements in the image of the period pairing
(6) are called the (cohomological) exponential periods of (X,Y,f,n ).
We denote by Pcoh(k) the set of cohomological exponential periods for
varying (X,Y,f,n ) overk. We denote byPlog(k) the subset of cohomological
exponential periods for varying (X,Y,f,n ) such that (X,Y ) is a log-pair.
We record for later use:
Lemma 6.11. LetK/k be an algebraic extension. Then
Pcoh(K) =Pcoh(k).
Proof. The same argument as in the classical case, [HMS17, Corollary 11.3.5],
also applies in the exponential case. □
42 JOHAN COMMELIN, PHILIPP HABEGGER, AND ANNETTE HUBER
The construction of the period map is non-trivial. At this po int, we only
need its explicit description in a special case. See Deﬁniti on 9.13 for the
general case.
Deﬁnition 6.12. LetX be smooth aﬃne. We deﬁne a pairing
Ωn(X)×Srd
n (X an,f )→ C
by mapping (ω,σ ) to ∫
σ
e−fωan.
Lemma 6.13. The pairing is well-deﬁned and induces a morphism of com-
plexes
Ω∗(X,f )→ Hom(Srd
∗ (X an,f ), C).
On cohomology it induces the pairing (6).
Proof. Let ω∈ Ωn(X) and σ an n-dimensional C 1-simplex in Srd
n (X an,f ).
The smooth form ωan on X an deﬁnes a smooth form e −fωan on B◦(X,f ).
(Note that e−fωan vanishes to any order on∂B ◦(X,f ). So it can be extended
by 0 to a neighbourhood of the boundary). Hence the integral is well-deﬁned.
The compatibility with the boundary map translates as∫
σ
e−fdfωan =
∫
∂σ
e−fωan
which holds by Stokes’s formula (see Theorem 1.5) becausedfω =dω−df∧ω.
The construction is the one of [FJ20, Chapter 7.2.7], only wi th ourS∗(X)
instead of their complex, see Remark 6.7. □
By taking double complexes, this extends to general X and Y . We will
discuss this in detail in Section 9. At this point, we handle t he simplest
case.
Example 6.14. Let X be a smooth aﬃne variety, Y ⊂X a smooth closed
subvariety,f∈O (X). Then relative twisted de Rham cohomology is com-
puted by the complex
RΓdR(X,Y,f ) = Cone (Ω∗(X)→ Ω∗(Y )) [−1]
=
[
Ω0(X)→ Ω1(X)⊕ Ω0(Y )→ Ω2(X)⊕ Ω1(Y )→...
]
with diﬀerential induced by df and restriction. Its rapid decay homology is
computed by the complex
Srd
∗ (X,Y,f ) = Cone
(
Srd
∗ (Y,f )→Srd
∗ (X,f )
)
.
Explicitly: let ¯X be a good compactiﬁcation of X relative to f in the sense
of Section 1.3 such that the closure ¯Y ofY in ¯X is a good compactiﬁcation
as well. Then
Cone(Srd
∗ (Y,f )→Srd
∗ (X,f )) =
[Srd
0 (X,f )←Srd
1 (X,f )⊕Srd
0 (Y,f )←Srd
2 (X,f )⊕Srd
1 (Y,f )←... ].
Let σ be a cycle in Srd
n (X,Y,f ), i.e., a chain σX on X such that ∂σX =σY
is supported on Y . In the second incarnation, we identify it with
(σX,−σY )∈Srd
n (X,f )⊕Srd
n−1(X,f ).
EXPONENTIAL PERIODS AND O-MINIMALITY 43
Let ω be a cocycle in RΓdR(X,Y,f ), i.e., a pair of diﬀerential forms
(ωX,ωY )∈ Ωn(X)⊕ Ωn−1(Y )
such that dωX = 0 and dωY =ωX|Y . Their period is
⟨[ω], [σ]⟩ =
∫
σX
ωX−
∫
σY
ωY.
