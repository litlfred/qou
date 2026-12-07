---
doc_id: arxiv-math-0108152v4
doc_title: "arXiv:math/0108152v4 [math.DG] 28 Jan 2002"
section_id: page-017
section_title: "Page 17"
section_number: null
pages: 17-17
source_pdf: math-0108152v4.pdf
source_sha256: 255412eeae3bcf77
toc_source: undetermined
doc_brief: "arXiv:math/0108152v4 [math.DG] 28 Jan 2002 — 30 sections: Page 1; Page 2; Page 3"
---
G-BUNDLES, ISOMONODROMY AND QUANTUM WEYL GROUPS
17
The proof is a straightforward calculation. This is precisely the Ug valued one-form
appearing in [36]; Given a representation V of g and thus an algebra homomorphism
ρ : Ug →End(V ), the ﬂat connection of De Concini–Millson–Toledano Laredo (whose
holonomy is conjectured to give the quantum Weyl group actions) is
d −hρ(φ(̟
))
on the trivial vector bundle over treg with ﬁbre V , where h ∈C is constant.
Appendix A. Proofs for Section 2
In the GLn(C) case these results appear in the paper [7] of Balser, Jurkat and Lutz,
which in turn uses a theorem of Sibuya (that the map taking the Stokes multipliers
is surjective) and the main asymptotic existence theorem of Wasow [37] (in order to
construct fundamental solutions). Here we will follow the scheme of [7] wherever possible,
but notable exceptions arise in the use of both the above theorems: 1) The reduction to
the asymptotic existence theorem is completely diﬀerent (see proof of Lemma 7). Also
an independent construction of fundamental solutions is given using ‘multisummation’
rather than the asymptotic existence theorem. 2) For surjectivity, we instead follow the
approach of Malgrange [27] involving a ∂-problem which extends easily to general groups.
Note that we must adapt the proofs from the GLn(C) case (rather than simply choosing
a faithful representation g֒ →gln(C) and using existing results) because there are not
representations taking elements of treg into regular diagonal elements of gln(C) in general.
Example 20. The standard representation of g = so4(C) is equivalent to writing
g ∼= {X ∈gl4(C)
 XTJ + JX = 0} ⊂gl4(C)
where J = ( 0 I
I 0 ) and I is the 2 × 2 identity matrix. This description is chosen so that we
may take t = {diag(a, b, −a, −b)
 a, b ∈C}. Now the regular elements of t (as a Cartan
subalgebra of g) are precisely those with both a + b and a −b nonzero. However they will
not be regular for gl4(C) unless we also impose a̸ = 0 and b̸ = 0 as well.
One still may feel that for suﬃciently generic values of the parameters one may always
reduce to the GLn(C) case. Let us dispel this feeling:
Lemma 21. There are reductive groups G with the following property: If A0 ∈treg is
any regular element of a Cartan subalgebra of g = Lie(G) and ρ : g →End(V ) is any
nontrivial representation of g then ρ(A0) does not have pairwise distinct eigenvalues.
Proof.
If ρ(A0) has pairwise distinct eigenvalues clearly each weight space of V is one-
dimensional; V is a multiplicity one representation. However if for example G = E8 then
g has no nontrivial multiplicity one representations.
□
Thus there are groups for which one may never reduce to the GLn(C) case via a repre-
sentation.
For the purposes of this appendix we will use the notion of ‘Stokes directions’ as well as
the anti-Stokes directions already deﬁned: σ ∈S1 is a Stokes direction iff σ−π/(2k−2) is
