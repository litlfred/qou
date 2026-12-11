---
doc_id: bar-natan-1997-non-associative-tangles
doc_title: "Non-associative tangles"
section_id: page-022
section_title: "Page 22"
section_number: null
pages: 22-22
source_pdf: bar-natan-1997-non-associative-tangles.pdf
source_sha256: e0dc094cec9aab7f
toc_source: undetermined
doc_brief: "Non-associative tangles — Following Drinfel’d, Kontsevich and Piunikhin, we study the iterated integral expression for the holonomy of the formal Knizhnik-Zamolodchikov con- nection, ﬁnding that by"
---
22
DROR BAR-NATAN
Remark 4.9. The cofaces dn
i together with the strand removal operations si of page 14
make all of the complexes discussed here into cosimplicial sets. Thus by the normal-
ization theorem for simplicial cohomology the non-degenerate subcomplex of each of
these complexes, deﬁned by
˜Cn
• =
\
i
ker si|Cn
• ,
has the same cohomology as the original complex.
Finally, we will brieﬂy need the following deﬁnition and proposition:
Deﬁnition 4.10. Similarly to deﬁnition 4.2, deﬁne dn ⊗1 ⊗1 by “leaving the two
rightmost strands alone”, and 1⊗1⊗dn by “leaving the two leftmost strands alone”.
Finally deﬁne dp ⊗dq : APp+q →APp+q+2 by having dp act on the ﬁrst p strands and
dq act on the last q strands. For example, d1⊗d1 = (d⊗1⊗1)(1⊗d) = (1⊗1⊗d)(d⊗1).
Proposition 4.11. (Proof on page 25) The kernel Z11 of the map d ⊗d : AP2 →
AP4 is the (non direct) sum of the kernels of d⊗1 : AP2 →AP3 and 1⊗d : AP2 →
AP3. Furthermore, any antisymmetric element of Z11 is the antisymmetrization of
an element of ker(d ⊗1). I.e., if ρ ∈Z11 satisﬁes ρ + ρT = 0, then ρ = ¯ρ −¯ρT for
some non-degenerate ¯ρ ∈ker(d ⊗1).
4.2. Computing some of their cohomologies. Let us start by computing the
cohomology of a much simpler related complex.
Deﬁnition 4.12. Let Cn = Cn(F) be Fn, the vector space of dimension n over the
ﬁeld F. Let {ej}n
j=1 be the standard basis of Fn. Deﬁne coface maps dn
i : Cn →Cn+1
(0 ≤i ≤n + 1) by
dn
i (ej) =







ej+1
i < j
ej + ej+1
i = j
ej
i > j
,
and set dn =
Pn+1
i=0 (−1)idn
i . Let Hn(F) be the cohomology of the resulting complex.
Remark 4.13. Notice that if we draw the basis vector ej of Fn as a sequence of n
vertical strands with the j’th one marked by a bead (•),
e4 =
∈F5,
then the dn
i of the above deﬁnition correspond to the dn
i of deﬁnition 4.1; dn
i can be
viewed as adding one strand on the left, dn
n+1 as adding a strand on the right, and
otherwise dn
i can be viewed as doubling the i’th strand, summing over the possible
ways of marking the resulting two children strands in case the parent strand was
marked.
Lemma 4.14. dim H1(F) = 1, while dim Hn(F) = 0 for n > 1.
