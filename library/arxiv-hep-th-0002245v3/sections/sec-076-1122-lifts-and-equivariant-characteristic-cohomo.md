---
doc_id: arxiv-hep-th-0002245v3
doc_title: "arXiv:hep-th/0002245v3 13 Nov 2000"
section_id: sec-076-1122-lifts-and-equivariant-characteristic-cohomo
section_title: "Lifts and equivariant characteristic cohomology"
section_number: 11.2.2
pages: 99-101
source_pdf: 0002245v3.pdf
source_sha256: 5ee9e6cfdd557a06
toc_source: inferred
---
The solutions with a non trivial descent are those for which i t is impossible to make
ωp−1 vanish in (11.7) through the addition of trivial solutions. Their determination
is more diﬃcult. In particular it calls for the solution of a c ohomological problem
that we have not discussed so far. Namely, one has to determin e the characteristic
cohomology in the space I deﬁned in (11.6). This cohomology is well deﬁned because
dI ⊂ I . Indeed, for I ∈ I , one has dI = DI , where D = dxµDµ, with Dµ the
covariant derivative on the ﬁelds and Dµxν =δν
µ. Furthermore DI is G-invariant. We
call this cohomology the “equivariant characteristic coho mology” and denote it by
Hchar(d, I). It is related to, but diﬀerent from the ordinary character istic cohomology
discussed in Section 6.
To understand the diﬀerence, assume that I ∈ I is weakly d-exact in Ω, i.e., I ≈
dω for some ω ∈ Ω. The equivariant characteristic cohomology poses the fol lowing
question: is it possible to choose ω ∈ I ? We shall answer this question in the
aﬃrmative with the exception when I contains a “characteristic class”. Abusing
slightly standard terminology, a characteristic class is i n this context a G-invariant
polynomial in the curvature 2-forms F I and is thus, in particular, an element of
the small algebra. 11 Furthermore, we shall show that no characteristic class wit h
form-degree<n is trivial in Hchar(d, I) (at form-degree n there may be exceptions).
Hence,Hchar(d, I) is the sum of a subspace of Hchar(d, Ω) (given by Hchar(d, Ω) ∩I )
and of the space of characteristic classes. Using corollary 11.1, one thus gets that
11It is a semantic coincidence that the word “characteristic” is used in the literature both in the
context of the polynomials P (F ) and to term the weak cohomology of d. The invariant cohomology
of d without antiﬁelds and use of the equations of motion has been investigated in [61, 62, 101]. The
fact that it contains only the characteristic classes has be en called the “covariant Poincar´ e lemma”
in [61, 62].
Hchar(d, I) is at all form-degrees <n − 1 solely represented by characteristic classes
(at form-degree n − 2 this is due to assumptions (a) and (b)). In contrast, there
are in general additional nontrivial representatives of Hchar(d, I) at form-degrees n
and n − 1.12 At form-degree n they are present because an n-form is automatically
d-closed but not necessarily weakly d-exact. The additional representatives at form-
degreen − 1 are gauge-invariant nontrivial Noether currents written as (n − 1)-forms.
The result onHchar(d, I) is interesting in itself and a cornerstone of the local BRST
cohomology in Yang-Mills type theories. The technical assu mption of “normality”
assumed throughout the calculation is made in order to be abl e to characterize com-
pletely Hchar(d, I). The properties of Hchar(d, I) are at the origin of the importance
of the small algebra for the cohomology, as we now explain.
The equivariant characteristic cohomology arises as follo ws when discussing the
descent equations. One has
sωp +dωp−1 = 0 , sωp−1 +dωp−2 = 0 , ... , sωm = 0.
Without loss of generality, one can assume that the bottom fo rm ωm is a nontrivial
solution of the consistency condition. It is thus a solution with a trivial descent and
can be taken of the form
ωm =I m αΘ α , I m α ∈ I . (11.10)
In the case of a nontrivial descent, ωm satisﬁes additionally
sωm+1 +dωm = 0 (11.11)
which is the last but one descent equation. It turns out that t his equation is a very
restrictive condition on the bottom ωm. Few bottoms can be lifted at least once. In
order to be “liftable”, all I m α must be representatives of the equivariant characteristic
cohomology.
Indeed, one has
d(I m αΘ α) = (dI m α)Θ α −s(I m α[Θ α]1) (11.12)
where we used sI m α = 0 (which holds due to I m α ∈ I ) and
dΘ α +s[Θ α]1 = 0, [Θ α]1 =AI ∂Θ α
∂C I . (11.13)
(11.13) is nothing but the equation with q = 1 contained in Eqs. (10.28), for the
particular case Mr1...rK |s1...sN ≡Mr1...rK .
Now, (11.10) through (11.12) imply ( dI m α)Θ α = s(... ). By corollary 11.2 this
implies that all dI m α vanish weakly,
∀α : dI m α ≈ 0. (11.14)
12An exception is 3-dimensional pure Chern-Simons theory (wi th semisimple gauge group) where
Hchar(d, I) vanishes even in form-degrees n = 3 and n − 1 = 2, see Section 14.
Furthermore, if I m α ≈ dI m−1 for some I m−1 ∈ I and some α, the piece I m αΘ α (no
sum over α here) can be removed by subtracting a trivial term from ωm. Indeed,
I m α ≈ dI m−1 implies that I m α = dI m−1 +sK m for some K m by corollary 11.3 and
thus that I m αΘ α is trivial, I m αΘ α = d(I m−1Θ α) + s(I m−1[Θ α]1 +K mΘ α) (no sum
overα). Hence, without loss of generality one can assume that
∀α : I m α ⁄≈dI m−1 α, I m−1 α ∈ I . (11.15)
By Eqs. (11.14) and (11.15), every I m α is a nontrivial representative of the equiv-
ariant characteristic cohomology. This cohomology qualiﬁ es thus to some extent the
bottom forms that appear in nontrivial descents: all those I m α with m < n − 1
can be assumed to be characteristic classes P (F ), while those with m = n − 1 can
additionally contain nontrivial gauge-invariant Noether currents (in the special case
n = 2 or when free gauge symmetries are present, there can be bot tom forms of yet
another type with form-degree n − 2).
