---
doc_id: arxiv-0704.1503v2
doc_title: "A Diagrammatic Category for the Representation Theory of Uq(sln)"
section_id: sec-015-the-representation-functor
section_title: "The representation functor"
section_number: null
pages: 35-37
source_pdf: arxiv-0704.1503v2.pdf
source_sha256: 47347b0245fb35c7
toc_source: outline
---
The representation functor
Finally, everything is in place for a deﬁnition of the representation functor Rep : Symn →
SFundRepUq(sln). (Notice that we’re deﬁning the functor with target the strictiﬁcation
SFundRepUq(sln), as discussed in §3.4. To obtain the functor to the more usual represen-
tation theory FundRepUq(sln), you need to compose with the equivalences of categories
described in that section; of course, this is just the inclusion of a full subcategory!) First
deﬁne Rep′ on the free tensor category Tn, by
Rep′(a ∈{1, . . . , n −1}) = Va<n,
Rep′(a∗) = V ∗
a<n,
on objects, and
Rep′


= pa,
Rep′


= pa∗◦(τn ⊗1),
Rep′


= ca,
Rep′


= (Id ⊗τ −1
n ) ◦ca∗,
Rep′
 
!
= da,n,
Rep′
 
!
= d−1
a,n,
Rep′
 
!
= (−1)(n+1)ada,n,
Rep′
 
!
= (−1)(n+1)ad−1
a,n,
and
Rep′



= vn
a,b,c
Rep′



= wn
a,b,c
on morphisms.
30
Proposition 3.6.1. The functor Rep′ descends to a functor deﬁned on the quotient Symn →
SFundRepUq(sln).
This is proved in the next chapter; we could do it now, but the proof will read
more nicely once we have better diagrams available.
31
Chapter 4
