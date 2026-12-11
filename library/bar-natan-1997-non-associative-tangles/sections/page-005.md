---
doc_id: bar-natan-1997-non-associative-tangles
doc_title: "Non-associative tangles"
section_id: page-005
section_title: "Page 5"
section_number: null
pages: 5-5
source_pdf: bar-natan-1997-non-associative-tangles.pdf
source_sha256: e0dc094cec9aab7f
toc_source: undetermined
doc_brief: "Non-associative tangles — Following Drinfel’d, Kontsevich and Piunikhin, we study the iterated integral expression for the holonomy of the formal Knizhnik-Zamolodchikov con- nection, ﬁnding that by"
---
NON-ASSOCIATIVE TANGLES
5
(ii) Braiding morphism: Here we may ignore all strands other than the two being
braided, as they are all parallel and too far to interfere with the important two.
And the contribution R from diagrams in which all chords connect the two strands
being braided is easily computable — it is simply the holonomy of the 2 variable
KZ connection, which is an Abelian connection.
(iii) Associativity morphism: Here something slightly more complicated happens.
The basic holonomy to compute here is that of
.
(2)
Compute this holonomy once and for all and call the result Φ. (the computation
might be hard — the connection here is not Abelian. But we need to do it only
once3). More typically, we will meet an associativity morphism like
a
b
e
ϵ2
ϵ
1
d
c
ϵ3
((((ab)c)d)e)
↑
(((ab)(cd))e)
.
(3)
Luckily, the above holonomy is easily computable from Φ — clearly, as all other
strands are parallel, the only non-vanishing contributions are from diagrams all of
whose chords begin (or end) on the strand labeled c. Clearly, chords whose other
end is on e give a negligible contribution, as e is too far to matter. Also, in as
much as c is concerned, strands a and b are equivalent — c is always too far from
them to tell them apart. Therefore, chords ending on a give (almost) the same
contribution as chords ending on b, and (almost) the same contribution as in (2).
Thus the integral corresponding to (3) is computable from Φ.
With the above considerations in mind, it seems natural to replace tangles by
non-associative tangles, tangles that come equipped with further ‘associativity’ in-
formation, as in our ‘wiser’ representation of the trefoil knot. The rest of this paper
is organized as follows: In section 2 we realize this idea by introducing the category
NAT of non-associative tangles and by listing the relations generating the ‘kernel’ of
the obvious forgetful functor For : NAT →PT, where PT is a minor variation of
the usual category of tangles. In section 3 we use an arbitrary solution (R, Φ) to the
relations generating the ‘kernel’ of For to construct a functor on NAT with values
in some category of chord diagrams, and use that functor to construct a universal
Vassiliev tangle invariant. The following two sections are devoted to the construction
of such a solution, with section 4 giving some necessary cohomological preliminaries
3The magnanimous reader will be forgiving to the fact that this holonomy diverges as ϵ →0.
There is an easy way to ﬁx it but it would take us too far aside to describe it. Drinfel’d’s Φ, as
described in [8], is precisely the result of this ﬁx.
