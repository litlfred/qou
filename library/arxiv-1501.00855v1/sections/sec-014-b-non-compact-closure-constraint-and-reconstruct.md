---
doc_id: arxiv-1501.00855v1
doc_title: "Closure constraints for hyperbolic tetrahedra"
section_id: sec-014-b-non-compact-closure-constraint-and-reconstruct
section_title: "B Non-compact closure constraint and reconstruction"
section_number: null
pages: 18-20
source_pdf: arxiv-1501.00855v1.pdf
source_sha256: f5da871cbb1c94a1
toc_source: outline
doc_brief: "Closure constraints for hyperbolic tetrahedra — 19 sections: Front matter; Introduction; I The flat tetrahedron from normal"
---
We consider a hyperbolic tetrahedron formed by the 4 points a,b,c,d , with the four triangles ( abc), (bcd), (cda)
and (dab). Looking more closely at one triangle, say ( abc), its three vertices and deﬁned by three translations 𝓁a,b,c,
from which we deﬁned the hyperbolic translation vectors along the three edges as SB(2 , C) elements, which satisfy
the triangle closure constraint:
⏐⏐⏐⏐⏐⏐
𝓁ab =𝓁−1
a 𝓁b
𝓁ac =𝓁−1
a 𝓁c
𝓁bc =𝓁−1
b 𝓁c
satisfying 𝓁ab𝓁bc =𝓁ac, or equivalently 𝓁ab𝓁bc𝓁−1
ac = I. (63)
We deﬁne the SB(2, C) normal to the triangle as:
Labc≡ 𝓁−1
ab𝓁bc = 𝓁−1
b 𝓁a𝓁−1
b 𝓁c. (64)
Since the edge vectors𝓁ab and𝓁bc describe the edge displacements on the 3-hyperboloid,Labc is algebraically similar to
a wedge product between edge vectors. Moreover, we could translate the 𝓁’s in terms of boosts, with boost parameters
giving the edge lengths and boost directions giving the edge tangent directions, and this would allow to express Labc
in terms of geometrical observables. But we haven’t identiﬁed any simple geometrical interpretation similarly to the
fact that the rotation angle of the normal rotation giving the area of the hyperbolic triangle. On the other hand, this
deﬁnition of the SB(2, C) normal to the triangle allows for a very simple non-compact closure constraint.
Indeed, let us choose a deﬁnite path along the tetrahedron vertices (see ﬁg.10)., say ( abcd) following alphabetical
order for the sake of simplicity, and let us consider the SB(2 , C) normal to the triangles following the path’s order:
⏐⏐⏐⏐⏐⏐⏐⏐
Labc = 𝓁−1
ab𝓁bc
Lbcd = 𝓁−1
bc 𝓁cd
Lcda = 𝓁−1
cd𝓁−1
ad
Ldab = 𝓁ad𝓁ab
∈SB(2, C) (65)
And these SB(2, C) normals obviously satisfy the following closure relation by construction:
LabcLbcdLcdaLdab = I. (66)
a
b
c
d
FIG. 10: The closure requires the choice of a path on the tetrahedron.
Let us now prove that reversely this non-compact closure relation in terms of SB(2 , C) group element uniquely
determines the tetrahedron (up to global translations). So let us start with four SB(2 , C) group elements, Labc,Lbcd,
Lcda and Ldab, such as the closure condition is satisﬁed. We would like to reconstruct all the six edge translations,
𝓁ab and so on, from the L’s. Keeping in mind both the deﬁnition of the SB(2 , C) normals L’s and the triangle closure
constraints satisﬁed by the 𝓁’s by deﬁnition, we can directly reconstruct all the 𝓁’s from the L’s plus a single edge
vector, say,𝓁ab. Indeed the solution must be of the following type, in terms of a single 𝓁∈ SB(2, C) left to determine:



𝓁ab = 𝓁
𝓁bc = 𝓁Labc
𝓁cd = 𝓁LabcLbcd
𝓁ad = Ldab𝓁−1
𝓁ac = 𝓁ab𝓁bc =𝓁2Labc
𝓁bd = 𝓁bc𝓁cd =𝓁Labc𝓁LabcLbcd
(67)
where𝓁bc is given by the deﬁnition of the normalLabc,𝓁cd is then given by the deﬁnition ofLbcd,𝓁ad is in turn deduced
from the deﬁnition of Ldab, 𝓁ac is determined by the triangle closure constraint on ( abc) and ﬁnally 𝓁bd is obtained
using the closure constraint on (bcd).
There remain a single equation left to impose: the triangle closure constraint on ( cda) (or equivalently on (dab)).
This translates to a non-linear equation on 𝓁:
𝓁cd =𝓁ca𝓁ad =𝓁−1
ac𝓁ad =⇒ 𝓁LabcLbcd =L−1
abc𝓁−2Ldab𝓁−1. (68)
This equation can be written in a smoother way as:
𝓁−1Ldab𝓁−1L−1
bcd =𝓁Labc𝓁Labc (69)
Writing this explicitly as 2×2 triangular matrices, we ﬁnd that there is a unique solution for 𝓁. The interested reader
can see the derivation in details in the appendix B. Explicitly, we get:
λ =
(µdabµ−1
bcd
µ2
abc
) 1
4
(70)
z = λ2αbcd−µ−1
bcdαbad−µabcαabc−λ−2αabc
λµ2
abc +λ−1(1 +µdabµ−1
bcd) +λµ−1
dabµ−1
bcd
(71)
where we have parametrized the SB(2, C) normals as
Ni =
(µi 0
αi µ−1
i
)
. (72)
Finally, one can check that this solution for 𝓁 does lead to a correct solutions for all the six edge translations, 𝓁ab and
so on, satisfying the triangle closure constraints and deﬁning the correct given SB(2 , C) normals.
This allows to conclude that our proposed non-compact closure condition does actually totally deﬁne the hyperbolic
tetrahedron uniquely up to a global translation. It must be somehow equivalent to the compact closure constraints
deﬁned in terms of the normal rotation, although a direct link is not yet clear to us.
