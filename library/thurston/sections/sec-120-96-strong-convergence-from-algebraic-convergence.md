---
doc_id: thurston
doc_title: "The Geometry and Topology of Three-Manifolds"
section_id: sec-120-96-strong-convergence-from-algebraic-convergence
section_title: "Strong convergence from algebraic convergence"
section_number: 9.6
pages: 273-277
source_pdf: Thurston.pdf
source_sha256: 33a111aea30336d9
toc_source: inferred
doc_brief: "The Geometry and Topology of Three-Manifolds — 128 sections: Front matter; Thurston — The Geometry and Topolo; Thurston — The Geometry and Topolo"
---
Formally, the proof of continuity is a straightforward generalization of the proof
of 9.5.7. The remark which is needed is that if S is a surface of curvature ≤−1 with
a (pathwise) isometric map to a hyperbolic surface homotopic to a homeomorphism,
then S is actually hyperbolic and the map is isometric—indeed, the area of S is not
greater than the area of the hyperbolic surface.
□
Remarks. 1. There is actually a canonical line of hyperbolic structures on S
joining those of Ut+ and Ut−, but it is not so obvious how to map them into E nicely.
9.51
2. An alternative approach to the construction of F is to make use of a sequence
of triangulations of S. Any two triangulations with the same number of vertices can
be joined by a sequence of elementary moves, as shown.
Although such an approach involves more familiar methods, the author brutally
chose to develop extra structure.
3. There should be a good analytic method of constructing F by using harmonic
mappings of hyperbolic surfaces. Realizations of geodesic laminations of a surface are
analogous to harmonic mappings coming from points at ∞in Teichm¨uller space. The
harmonic mappings corresponding to a family of hyperbolic structures on S moving
along a Teichm¨uller geodesic to ǫ(E) ought to move nicely out to ∞in E. A rigorous
proof might involve good estimates of the energy of a map, analogous to §9.3.
9.52
9.6. Strong convergence from algebraic convergence
We will take another step in our study of algebraic limits. Consider the space of
discrete faithful representations ρ of a ﬁxed torsion free group Γ in PSL2(C). The
set Πρ ⊂Γ of parabolics—i.e., elements γ ∈Γ such that ρ(γ) is parabolic—is an
important part of the picture; we shall assume that Πρ = Π is constant. When a
sequence ρi converges algebraically to a representation ρ where Π = Πρi is constant
by Πρ ⊃Π is strictly bigger, then elements γ ∈Πρ−Π are called accidental parabolics.
The incidence of accidental parabolics can create many interesting phenomena, which
we will study later.
Thurston — The Geometry and Topology of 3-Manifolds
257
9. ALGEBRAIC CONVERGENCE
One complication is that the quotient manifolds NρiΓ need not be homeomorphic;
and even when they are, the homotopy equivalence given by the isomorphism of fun-
damental groups need not be homotopic to a homeomorphism. For instance, consider
three-manifolds obtained by gluing several surfaces with boundary, of varying genus,
in a neighborhood of their boundary. If every component has negative Euler charac-
teristic, the result can easily be given a complete hyperbolic structure. The homotopy
type depends only on the identiﬁcations of the boundary components of the original
surfaces, but the homeomorphism type depends on the order of arrangement around
each image boundary curve.
9.53
As another example, consider a thickened surface of genus 2 union a torus as
shown.
It is also easy to give this a complete hyperbolic structure. The fundamental
group has a presentation
⟨a1, b1, a2, b2, c : [a1, b1] = [a2, b2],

[a1, b1] = c,

= 1⟩.
This group has an automorphism
a1 7→a1, b1 7→b1, c 7→c, a2 7→ca2c−1, b2 7→cb2c−1
which wraps the surface of genus two around the torus. No non-trivial power of this
automorphism is homotopic to a homeomorphism.
From an algebraic standpoint
there are inﬁnitely many distinct candidates for the peripheral subgroups.
One more potential complication is that even when a given homotopy equivalence
is homotopic to a homeomorphism, and even when the parabolic elements correspond,
258
Thurston — The Geometry and Topology of 3-Manifolds
9.6. STRONG CONVERGENCE FROM ALGEBRAIC CONVERGENCE
there might not be a homeomorphism which preserves cusps. This is easy to picture
for a closed surface group Γ: when Π is the set of conjugates of powers of a collection
of simple closed curves on the surface, there is not enough information in Π to say
which curves must correspond to cusps on which side of S.
Another example is
when Γ is a free group, and Π corresponds to a collection of simple closed curves on
the boundary of a handlebody with fundamental group Γ. The homotopy class of a
9.54
simple closed curve is a very weak invariant here.
Rather than entangle ourselves in cusps and handlebodies, we shall conﬁne our-
selves to the case of real interest, when the quotient spaces admit cusp-preserving
homeomorphisms.
We shall consider, then, geometrically tame hyperbolic manifolds which have a
common model, (N0, P0). N0 should be a compact manifold with boundary, and P0
(to be interpreted as the “parabolic locus”) should be a disjoint union of regular
neighborhoods of tori and annuli on ∂N0, with fundamental groups injecting into
π1N0. Each component of ∂N0 −P0 should be incompressible.
Theorem 9.6.1. Let (N0, P0) be as above. Suppose that ρi : π1N →PSL(2, C)
is a sequence of discrete, faithful representations whose quotient manifolds Ni are
geometrically tame and admit homeomorphisms (in the correct homotopy class) to
N0 taking horoball neighborhoods of cusps to P0. If {ρi} converges algebraically to
a representation ρ, then the limit manifold N is geometrically tame, and admits a
homeomorphism (in the correct homotopy class) to N0 which takes horoball neighbor-
hoods of cusps to P0.
We shall prove this ﬁrst with an additional hypothesis:
9.6.1a. Suppose also that no non-trivial non-peripheral simple curve of a com-
ponent of ∂N0 −P0 is homotopic (in N0) to P0.
9.55
Remarks. The proof of 9.6.1 (without the added hypothesis) will be given in
§9.8.
There is no §9.8.
The main case is really when all Ni are geometrically ﬁnite. One of the main
corollaries, from 8.12.4, is that ρ(π1N0) satisﬁes the property of Ahlfors: its limit set
has measure 0 or measure 1.
Proof of 9.6.1a. It will suﬃce to prove that every sequence {ρi} converging
algebraically to ρ has a subsequence converging strongly to ρ. Thus, we will pass to
subsequences whenever it is convenient.
Let S1, . . . , Sk be the components of ∂N0 −P0, each equipped with a complete
hyperbolic metric of ﬁnite area. (In other words, their boundary components are
made into punctures.) For each i, let Pi denote a union of horoball neighborhoods
Thurston — The Geometry and Topology of 3-Manifolds
259
9. ALGEBRAIC CONVERGENCE
of cusps of Ni, and let Ei,1, . . . , Ei,k denote the ends of Ni −Pi corresponding to
S1, . . . , Sk.
Some of the Ei,j may be geometrically ﬁnite, others geometrically inﬁnite. We
can pass (for peace of mind) to a subsequence so that for each i, the Ei,j are all
geometrically ﬁnite or all geometrically inﬁnite. We pass to a further subsequence so
the sequences of bending or ending laminations {βi,j}i or {ǫi,j}i converge in GL(Sj).
Let χj be the limit.
If χj is realizable in N, then all nearby laminations have realizations for all repre-
sentations near ρ, and the Ei,j must have been geometrically ﬁnite. An uncrumpled
surface U realizing χj is in the convex hull M of N and approximable by boundary
9.56
components of the convex hulls Mi Since the limit set cannot suddenly increase in
the algebraic limit (p. 9.8), U must be a boundary component.
If χj is not realizable in N, then it must be the ending lamination for some
geometrically inﬁnite tame end E of the covering space of N corresponding to π1Sj,
since we have hypothesized away the possibility that it represents a cusp. In view of
9.2.2 and 9.4.2, the image Ej of E in N −P is a geometrically tame end of N −P,
and π1E = π1Sj has ﬁnite index in π1Ej.
In either case, we obtain embeddings in N −P of oriented surfaces S′
j ﬁnitely
covered by Sj[ǫ,∞). We may assume (after an isotopy) that these embeddings are
disjoint, and each surface cuts oﬀ(at least) one piece of N −P which is homeomorphic
to the product S′
j×[0, ∞). Since (N, P) is homotopy equivalent to (N0, P0), the image
of the cycle P
Sj[ǫ,∞), ∂Sj[ǫ,∞)

in (N, P) bounds a chain C with compact support.
Except in a special case to be treated later, the S′
j are pairwise non-homotopic and
the fundamental group of each S′
j maps isomorphically to a unique side in N −P.
C has degree 0 “outside” each S′
j and degree some constant l elsewhere. Let N ′ be
the region of N −P where C has degree l. We see that N is geometrically tame, and
homotopy equivalent to N ′.
The Euler characteristic is a homotopy invariant, so χ(N) = χ(N ′) = χ(N0).
This imples χ(∂N ′) = χ(∂N0) (by the formula χ(∂M 3) = 2χ(M 3)) so in fact the
9.57
ﬁnite sheeted covering Sj[ǫ,∞) →S′
j has only one sheet—it is a homeomorphism.
Let Q be the geometric limit of any subsequence of the Ni. N is a covering space
of Q. Every boundary component of the convex hull M of N is the geometric limit
of boundary components of the Mi; consequently, M covers the convex hull of Q.
This covering can have only ﬁnitely many sheets, since M −P is made of a compact
part together with geometrically inﬁnite tame ends. Any element α ∈π1Q has some
ﬁnite power αk ∈π1N [k ≥1]. In any torsion-free subgroup of PSL(2, C), an element
has at most one k-th root (by consideration of axes). If we write α as the limit of
elements ρi(gi), gi ∈π1N0, by this remark, gi must be eventually constant so α is
actually in the algebraic limit π1N. Q = N, and ρi converges strongly to ρ.
260
Thurston — The Geometry and Topology of 3-Manifolds
