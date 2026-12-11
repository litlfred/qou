---
doc_id: arxiv-q-alg-9606021v4
doc_title: "arXiv:q-alg/9606021v4 3 Jun 1999"
section_id: sec-014-5-just-for-completeness
section_title: "Just for completeness"
section_number: 5
pages: 22-24
source_pdf: 9606021v4.pdf
source_sha256: e87d99469d6e8214
toc_source: inferred
doc_brief: "arXiv:q-alg/9606021v4 3 Jun 1999 — We present a formalism within which the relationship (discovered by Drinfel’d in [Dr1, Dr2]) between associators (for quasi-triangular quasi-Hopf algebras) and (a"
---
For completeness, this section contains a description of the group law of \
GRT, a descrip-
tion of its action on [
ASS, and similar descriptions for the group d
GT. This information is
not needed in the main part of this paper. Throughout this section one can replace unipotent
completions by unipotent quotients (GRT(m), ASS(m), Apb(m), etc.) with no change to the
results.
Proposition 5.1. The group law × of \
GRT is expressed in terms of the Γ’s (of Proposi-
tion 4.8) as
Γ1 × Γ2 = Γ1 ·

Γ2|t12→Γ−1
1 t12Γ1, t13→(Γ−1
1 )132t13Γ132
1
, t23→t23

,
(10)
where “·” is the product of ˆ
Apb, Γ−1
1
is interpreted in ˆ
Apb, and the substitution above means:
replace every occurrence of t12 in Γ2 by Γ−1
1 t12Γ1, etc. (In particular, we claim that this
substitution is well deﬁned on ˆ
Apb).
ASSOCIATORS AND THE GROTHENDIECK-TEICHMULLER GROUP
23
Proof. ˆ
Apb
3
can be identiﬁed with the algebra of self-morphisms in \
PaCD of the object
(•(••)). Let Γ denote the self-morphism corresponding to a Γ ∈ˆ
Apb
3 . We have Γ · a = a ◦Γ,
and hence (with Γ 7→GΓ denoting the identiﬁcation in Proposition 4.8)
a◦Γ1×Γ2 = GΓ1×Γ2(a) = GΓ1(GΓ2(a)) = GΓ1(a◦Γ2) = GΓ1(a)◦GΓ1(Γ2) = a◦Γ1◦GΓ1(Γ2).
(11)
To compute GΓ1(Γ2) we need to write Γ2 in terms of the generators of \
PaCD. This we do
by replacing every t12 appearing in Γ2 by t12 = a−1 ◦d3H ◦a, every t13 by t13 = d0X ◦a−1 ◦
d3H ◦a ◦d0X, and every t23 by t23 = d0H. By the deﬁnition of the action of GΓ1 on the
generators of \
PaCD, we ﬁnd that it maps t12 to Γ−1
1 t12Γ1, t13 to (Γ−1
1 )132t13Γ132
1
and t23 to
t23. Combining this and (11) we get (10).
✷
Similar reasoning leads to the following:
Proposition 5.2. The action of \
GRT on [
ASS, written in terms of Γ’s and Φ’s, is given
by
Γ(Φ) = Γ ·

Φ|t12→Γ−1
1 t12Γ1, t13→(Γ−1
1 )132t13Γ132
1
, t23→t23

,
with products and inverses taken in ˆ
Apb
3 .
✷
The group d
GT admits a similar description. Any element of d
GT maps a to a limit of
formal sums of parenthesized braids whose skeleton is a. Such a limit is of the form a ◦Σ,
where Σ is a self-morphism whose skeleton is the identity of the object (•(••)) of [
PaB,
regarded as an element of d
PB3. Let σ1 and σ2 be the standard generators
and
of the (non-pure) braid group B3 on 3 strands. Every Σ ∈d
PB3 is a limit of formal sums of
combinations of σ1,2.
Proposition 5.3.
1. d
GT can be identiﬁed as the group of all group-like non-degenerate
Σ ∈d
PB3 satisfying:
• The pentagon for pure braids, in d
PB4:
d4Σ · d2Σ · d0Σ = d1Σ · d3Σ
(with the obvious interpretation for the di’s).
• The hexagons for pure braids, in ˆB3, the unipotent completion of B3:
σ2σ1 = Σ · σ2 · Σ−1 · σ1 · Σ.
2. The group law is given by
Σ1 × Σ2 = Σ1 ·

Σ2|σ1→Σ−1σ1Σ, σ2→σ2

,
with products and inverses taken in ˆB3.
3. The action on [
ASS is given by
(Φ, Σ) 7→ΦΣ = Φ ·

Σ|σ1→Φ−1et12/2X1Φ, σ2→et23/2X2

.
This formula makes sense in ˆ
Apb
3 ⋊S3, with X1 = (12) and X2 = (23) the standard
generators of the permutation group S3 which acts on ˆ
Apb
3 as in Deﬁnition 2.8. Implicitly
we claim that this formula is well deﬁned and valued in ˆ
Apb
3 ⊂ˆ
Apb
3 ⋊S3.
✷
24
DROR BAR-NATAN
