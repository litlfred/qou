---
doc_id: arxiv-hep-th-0002245v3
doc_title: "arXiv:hep-th/0002245v3 13 Nov 2000"
section_id: sec-067-105-cohomology-of-s-in-the-small-algebra
section_title: "Cohomology of s in the small algebra"
section_number: 10.5
pages: 87-88
source_pdf: 0002245v3.pdf
source_sha256: 5ee9e6cfdd557a06
toc_source: inferred
---
(10.14) induces a basis of H(s, B) thanks to corollary 10.2. However, this basis is
not best suited for our ultimate goal, the determination of H(s|d, B), because it is
not split into what we called h0
ir , e0
αs and ˆhir in theorem 9.1. Therefore we will now
construct a better suited basis, using (10.14) as a starting point. For this purpose we
order the Casimirs according to their degrees in the F ’s, namely, we assume that the
Casimir labels r = 1,...,R are such that, for any two such labels r and r′,
r<r ′ ⇒ m(r) ≤m(r′) . (10.15)
Note that the ordering (10.15) is ambiguous if two or more Cas imir operators have the
same order. This ambiguity will not matter, i.e., any orderi ng that satisﬁes (10.15)
is suitable for our purposes.
The set of all monomials (10.14) is now split into three subse ts. The ﬁrst subset
is just given by {1}. The second subset contains all those monomials which have t he
property that the lowest appearing Casimir label is carried by a θ. These monomials
are denoted by Mr1...rK |s1...sN (θ,f ),
Mr1...rK |s1...sN (θ,f ) = θr1 · · ·θrKfs1 · · ·fsN ,
K ≥ 1 , N ≥ 0 , ri <r i+1 , si ≤si+1 , r1 = min{ri,s i} . (10.16)
Note that r1 = min {ri,s i} requires r1 ≤ s1 if N ⁄= 0 while it does not impose an
extra condition if N = 0 (it is already implied by ri <r i+1 if N = 0).
The third subset contains all remaining monomials. In these monomials at least
one of thef ’s has a lower Casimir label than all the θ’s. Denoting the lowest occurring
label again by r1, the monomials of the third set can thus be written as
¯Nr1...rK s1...sN (θ,f ) = fr1θr2 · · ·θrKfs1 · · ·fsN ,
K ≥ 1 , N ≥ 0 , ri <r i+1 , si ≤si+1 , r1 = min{ri,s i} . (10.17)
Thus, for instance, in the case of G =U(1) ×SU (2), there are two f ’s and two θ’s,
namely, f1 = F u(1), f2 = Tr su(2)F 2, θ1 = C u(1) and θ2 = Tr su(2)C 3. The monomial
θ1f2 belongs to the second subset, i.e., it is an “ M”, because the label on θ is clearly
smaller than that on f . The monomial θ2f1, by contrast, belongs to the third set. We
shall see that θ1f2 is non trivial in H(s|d) – and can be regarded as an h0
ir –, while
θ2f1 is s-exact modulo d and is a ˆhir (it arises as an obstruction in the lift of θ1θ2).
We now deﬁne the following polynomials:
Nr1...rK s1...sN (θ,f ) =
∑
r: m(r)=m(r1)
fr
∂Mr1...rK |s1...sN (θ,f )
∂θr
. (10.18)
Nr1...rK s1...sN is the sum of ¯Nr1...rK s1...sN and a linear combination of M’s,
Nr1...rK s1...sN (θ,f ) = ¯Nr1...rK s1...sN (θ,f ) −
∑
i: i≥2,
m(ri)=m(r1)
(−)iMr1...ˆri...rK |ris1...sN (θ,f )
where ˆri means omission of ri. This shows that the set of all M’s and N’s, supple-
mented by the number 1, is a basis of polynomials in the θr andfr (as the same holds
for the M’s and ¯N’s). Due to lemma 10.3 this provides also a basis of H(sA, A) after
substituting the θr(CA) and fr(FA) for the θr and fr:
Corollary 10.4 A basis of H(sA, A) is given by
{Bα} = {1, Mr1...rK |s1...sN (θ(CA),f (FA)), Nr1...rK s1...sN (θ(CA),f (FA))}. (10.19)
Again, ”basis” is meant here in the cohomological sense: (i) every sA-closed el-
ement of A is a linear combination of the Bα up to an sA-exact element ( sAa = 0
⇔ a =λαBα +sAa′); (ii) no nonvanishing linear combination of the Bα is sA-exact
(λαBα =sAa ⇒ λα = 0 ∀α).
Note that each Bα has a deﬁnite p-degree pα which equals twice its degree in
the F I
A. Hence, by corollary 10.2, those Bα with pα ≤ n provide a basis of H(s, B).
The requirement pα ≤ n selects those Mr1...rK |s1...sN with Σ N
i=12m(si) ≤ n and those
Nr1...rK s1...sN with 2m(r1) + Σ N
i=12m(si) ≤n. We conclude:
Corollary 10.5 A basis of H(s, B) is given by {1, Ma, Ni} where
{Ma} ≡ { Mr1...rK |s1...sN (θ(C),f (F )) : Σ N
i=12m(si) ≤n},
{Ni} ≡ { Nr1...rK s1...sN (θ(C),f (F )) : 2m(r1) + Σ N
i=12m(si) ≤n}. (10.20)
