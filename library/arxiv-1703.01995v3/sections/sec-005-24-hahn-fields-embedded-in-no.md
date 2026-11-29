---
doc_id: arxiv-1703.01995v3
doc_title: "TRANSSERIES AS GERMS OF SURREAL FUNCTIONS"
section_id: sec-005-24-hahn-fields-embedded-in-no
section_title: "Hahn fields embedded in No"
section_number: 2.4
pages: 8-9
source_pdf: 1703.01995v3.pdf
source_sha256: e18a00c3f58c395a
toc_source: outline
doc_brief: "TRANSSERIES AS GERMS OF SURREAL FUNCTIONS — We show that Écalle’s transseries and their variants (LE and EL- series) can be interpreted as functions from positive inﬁnite surreal numbers to surreal"
---
tive subgroup Γ of the monomials M = eJ, we will sometimes be interested in
the class of all surreal numbers that can be written as a sum P rmm for rm ∈R
and m ∈Γ. Under suitable assumptions on R and Γ, this subclass of No can be
identiﬁed with the Hahn ﬁeld R((Γ)).
Proposition 2.16. Let Γ be a small multiplicative subgroup of M = eJ and R be
a truncation closed subﬁeld of No. If R < Γ>1, there is a unique ﬁeld embedding
R((Γ)) →No sending rm (as an element of R((Γ))) to rm (as an element of No)
and preserving inﬁnite sums.
Proof. Suppose that R < Γ>1.
It suﬃces to check that the embedding exists.
Without loss of generality, we may assume that R ⊆R, as the compositum R · R is
clearly truncation closed and it also satisﬁes R · R < Γ>1.
Let P rmm be an element of R((Γ)).
We wish to prove that (rmm ∈No :
rm̸ = 0) is summable.
Take an injective sequence (rmnmn)n∈N and a choice of
nn ∈Supp(rmnmn). We can write nn = mnon, where on ∈Supp(rmn). Note that
on ∈R, since R contains R and is closed under truncation.
After extracting a subsequence, we may assume that (mn)n∈N is strictly decreas-
ing. We can now easily check that (nn)n∈N is also strictly decreasing: indeed,
nn
nn+1
=
mn
mn+1
·
on
on+1
> 1,
as on+1
on
∈R < Γ>1.
□
Notation 2.17. By Proposition 2.16, given a small multiplicative group Γ of M = eJ
(the class of monomials of No) and a truncation closed subﬁeld R ⊆No such that
R < Γ>1, we can identify the ﬁeld R((Γ)) with the class of surreal numbers that
are of the form P rmm with rm ∈R and m ∈Γ.
Lemma 2.18. Let Γ1 and Γ2 be subgroups of a given ordered abelian multiplicative
group. Suppose Γ1 < Γ>1
2 . Then Γ1Γ2 is naturally isomorphic, as an ordered group,
to the direct product Γ1 × Γ2 with the reverse lexicographic order.
TRANSSERIES AS GERMS OF SURREAL FUNCTIONS
9
Proof. Clearly, Γ1 ∩Γ2 = {1}, so the map sending ab ∈Γ1Γ2 to (a, b) ∈Γ1 ×Γ2 is a
well-deﬁned isomorphism of abelian groups. We can easily verify that it preserves
the ordering. Indeed, let a, a′ ∈Γ1 and b, b′ ∈Γ2 be such that b < b′. It suﬃces
to show that ab < a′b′. This can be rewritten as a/a′ < b′/b. Since b′/b > 1, the
desired result follows by the hypothesis Γ1 < Γ>1
2 .
□
Using the above notation, Proposition 2.16, and Lemma 2.18, we can then deduce
the following well-known result (see for instance [DMM01, 1.4]). However, note
that the result contains an equality rather than just an isomorphism, thanks to the
identiﬁcations of Notation 2.17.
Corollary 2.19. Let Γ1, Γ2 be small subgroups of M. If Γ1 < Γ>1
2 , then we have
R((Γ1))((Γ2)) = R((Γ1Γ2)) ∼= R((Γ1 × Γ2)).
Proof. We ﬁrst note that R((Γ1)) < Γ>1
2 , from which it follows at once that
R((Γ1))((Γ2)) ⊆R((Γ1Γ2)) by Proposition 2.16.
On the other hand, let x =
P
m∈Γ1Γ2 rmm be an element of R((Γ1Γ2)). Since Γ1Γ2 ∼= Γ1 × Γ2, each m ∈Γ1Γ2
decomposes uniquely as a product m = no with n ∈Γ1 and o ∈Γ2. But then it is
easy to verify that
x =
X
m
rmm =
X
o∈Γ2
 X
n∈Γ1
rnon
!
o ∈R((Γ1))((Γ2)).
□
Remark 2.20. If one drops the assumption that Γ is small, then the conclusion of
2.16 holds with R((Γ))small in place of R((Γ)). In particular, we may canonically
identify R((Γ))small with a subﬁeld of No, as in Notation 2.17. As a special case,
one recovers the already mentioned identiﬁcation No = R((M))small of Fact 2.7(5).
The conclusion of Corollary 2.19 also holds, provided one uses R((Γi))small instead
of R((Γi)) for i = 1, 2.
