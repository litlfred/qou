---
doc_id: bar-natan-1997-non-associative-tangles
doc_title: "Non-associative tangles"
section_id: page-025
section_title: "Page 25"
section_number: null
pages: 25-25
source_pdf: bar-natan-1997-non-associative-tangles.pdf
source_sha256: e0dc094cec9aab7f
toc_source: undetermined
doc_brief: "Non-associative tangles — Following Drinfel’d, Kontsevich and Piunikhin, we study the iterated integral expression for the holonomy of the formal Knizhnik-Zamolodchikov con- nection, ﬁnding that by"
---
NON-ASSOCIATIVE TANGLES
25
Υ = {1, . . . , n}) which is isomorphic to the space Asl of the same paper. Asl with
Υ = {1, . . . , n} is just a diﬀerent name for our APn. Summarizing, we have that
Cn(AP) =
M
k
Cn(k, Rk).
(8)
Rereading remark 4.13, we see that the above isomorphisms respect the coface maps,
the diﬀerentials, and the Sn actions on the two sides of (8).
Proof of proposition 4.5. Simply repeat the constructions and considerations lead-
ing to the proof of proposition 4.4, only always ignoring the (n + 1)st strand/basis
vector/color.
Proof of proposition 4.11. Use the same techniques as in the proof of (8) to reduce
the problem to a problem about the kernel of d ⊗d acting on (F2)⊗k. The vector
space (F2)⊗k is naturally isomorphic to the space ⟨x, y⟩k of degree k polynomials in
two non-commuting variables x and y. Introduce new non-commuting variables x1,2
and y1,2, and for any polynomial p in the variables x, x1,2, y, and y1,2 deﬁne
dxp = p|x→x2 −p|x→x1+x2 + p|x→x1 ,
dyp = p|y→y2 −p|y→y1+y2 + p|y→y1 ,
and
pT = p|x↔y .
It is easy to check that using this language, the operators d ⊗1, 1 ⊗d, d ⊗d and
ρ 7→ρT become dx, dy, dx ◦dy, and p 7→pT respectively, all restricted to ⟨x, y⟩k, and
that the condition “ρ is non-degenerate” becomes “p ∈⟨x, y⟩k vanishes if either x or
y is set to 0”. To ﬁnish the proof of the proposition, simply notice that ker dx (ker dy)
is the linear span of the monomials of degree exactly 1 in x (y), and that ker dx ◦dy
is the linear span of the monomials of degree exactly 1 in either x or y.
5. Solving the pentagon and the hexagons
In this section we will present our inductive prescription for solving the pentagon
and the hexagons. A similar (and about as complicated) prescription can be read
from Drinfel’d’s [9, proposition 3.1]. Our prescription (suggested by [9, remark 2 fol-
lowing proposition 5.8]) uses the vanishing of a ‘smaller’ cohomology, H4
Harr, whereas
Drinfel’d’s uses the vanishing of the bigger H4
sym. In our case, both groups indeed
vanish as proven in the previous section. But it may be that in some similar but
diﬀerent circumstances, (see e.g. section 6.1), the inclusion H4
Harr ⊂H4
sym is proper
and only the smaller of the two vanishes.
The algebras in which the pentagon
and the hexagons
± are written are graded,
and thus we may hope to solve
and
± degree by degree. Let us start with a
deﬁnition:
Deﬁnition 5.1. Let M be a graded module. Denote by GmM the degree m piece of
M and set FmM =
Lm
i=0 GiM and RmM =
L
i>m GiM.
