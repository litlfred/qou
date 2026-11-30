---
doc_id: arxiv-1601.08181v3
doc_title: "LOCAL MIRROR SYMMETRY AND THE SUNSET FEYNMAN INTEGRAL"
section_id: sec-014-54-middle-homology-of-xf
section_title: "Middle homology of XF"
section_number: 5.4
pages: 29-33
source_pdf: arxiv-1601.08181v3.pdf
source_sha256: 85aaa63b54897a5c
toc_source: outline
doc_brief: "LOCAL MIRROR SYMMETRY AND THE SUNSET FEYNMAN INTEGRAL — — We study the sunset Feynman integral deﬁned as the scalar two-point self-energy at two-loop order in a two dimensional space-time."
---
thatai>0 andz0 are suﬃciently small. Write𝓁(θ) resp. 𝓁∗(θ) for the number of integral
points in a polytopeθ resp. its interior. We have
h3,0(XF ) =𝓁∗( ˆ∆) = 1
since ˆ∆ is reﬂexive, with the (unique up to scale) holomorphic 3-form given by
ΩF = 1
(2πi)3ResXF
(dx/x∧dy/y∧du/u∧dv/v
F
)
∈ Ω3(XF ).
30 SPENCER BLOCH, MATT KERR & PIERRE V ANHOVE
We have also the Batyrev formula [Bat]
h2,1(XF ) =𝓁( ˆ∆)−
∑
σ facet
of ˆ∆
𝓁∗(σ) +
∑
θ 2-face
of ˆ∆
𝓁∗(θ)𝓁∗(θ◦)− 5
={𝓁(∆) + 6}− 1 + 2 + 0− 5
=𝓁(∆)− 2
=r− 1.
Now we shall use the structure of the elliptic ﬁbration to exhibit abasis ofH3(XF, Q).
(In what follows we often drop subscriptsa,z0,F, etc.; moreover, some steps are only
sketched).
The basic observation is that
KE := ker{H1(E∗)→H1(G2
m)} = ker{H1(E∗)→H1(G2
m\D∗)}
and
KD := ker{H1(D∗)→H1(G2
m)} = ker{H1(D∗)→H1(G2
m\E∗)}
are (r− 1)-dimensional spaces. (For instance, to see the second equality forKE, take
z0 small enough that D lies inside an ϵ-neighborhood U of D∆, and replace E∗ by
E\{E∩U}.) Moreover, we have two obvious 3-cyclesTα andTβ consisting of parallel
translates ofα resp. β over T :={|x| =|y| = 1}. We will show that, together with
these, certain cycles built fromKE andKD yield 2r independent 3-cycles onXF.
To construct these cycles, let{ϕ} =
{
{ϕ(i)
0}r−2
i=1,ϕ 1
}
⊂K E be a basis (with{ϕ(i)
0}
all being homologous to oneϕ0 on E). Choose for each ϕ a 2-chain Γϕ⊂ G2
m\D∗
with ∂Γϕ = ϕ; and letMα(ϕ) be a continuous family of 1-cycles of class[α] over Γϕ
collapsing to a point overp. We take ΦE⊂ H3(π−1(G2
m\D∗)) to be the span of the
{[Mα(ϕ)]}, and similarlyΦD = span{[Mβ(ϕ)]}ϕ∈KD⊂H3(ρ−1(G2
m\E∗)).
We may computeHD
3 :=H3(ρ−1(G2
m\D∗)) via the relative homology sequence
···→ H3(ρ−1E∗)
ψE
→HD
3 →H3
(
ρ−1(G2
m\D∗),π−1E∗)
(5.5)
θE
→H2(ρ−1E∗)→··· ,
in which
im(ψE)∼= im
{
H1(E∗)→H1(G2
m\D∗)
}
⊗ [E]∼=
n.c.
H1(G2
m).
The second isomorphism is not canonical. WritingH1 for (R1ρ∗Q)∨, the Leray spectral
sequence yields
0→H1(G2
m\D∗,E∗)⊗ [E] (5.6)
→ ker(θE)→H2(G2
m\D∗,E∗;H1)
θ′
E
→H1(E∗,H1/⟨α⟩)
31
so that (5.5) becomes
0→H1(G2
m\D∗)⊗ [E]→HD
3 → ker(θ′
E)→ 0. (5.7)
Using the exact sequences
0→H2(Gm\D∗)→H2(G2
m\D∗,E∗)→K E→ 0
0→H1(D∗)
Tube
→H2(G2
m\D∗)→H2(G2
m)→ 0,
and writing T := Q⟨[Tα], [Tβ]⟩⊂ HD
3 and ΨD := Tube(H1(D∗))⊗ [β], one can then
show (with some work) thatT⊕ΨD⊕ΦE maps isomorphically toker(θ′
E). Repeat this
whole argument withD and E (and α and β) swapped to computeHE
3 .
Next, one explicitly checks thatH2(ρ−1(G2
m\{D∗∪E∗})) =:HDE
2 injects intoHD
2 ⊕
HE
2 , so that
H3(ρ−1G2
m)∼= HD
3 ⊕HE
3
im{HDE
3 }. (5.8)
The Leray spectral sequence forρ yields
0→H1(G2
m\{D∗∪E∗})⊗ [E] (5.9)
→HDE
3 →H2(G2
m\{D∗∪E∗};H1)→ 0,
which (comparing with (5.7)) breaks the computation of the quotient (5.8) into two
pieces: for the “left-hand” piece, we have
H1(G2
m\D∗)⊕H1(G2
m\E∗)
im{H1(G2
m\{D∗∪E∗})} ⊗ [E]∼=H1(G2
m)⊗ [E].
For the “right-hand” piece, the quotient ofker(θ′
E) by the right-hand term of (5.9),
which is an extension
0→ ΨD⊕ ΨE→H2(G2
m\{D∗∪E∗};H1)→ T→ 0,
is evidently isomorphic toΦE⊕ ΦD⊕ T.
Finally, we consider the cohomology of the normal crossing divisor
ρ−1D∆ = ∪Ri; here the Ri are rational surfaces (meeting along P1’s) indexed by
Z-points of ˆ∆◦ with (x,y )⁄= (0, 0) and not in the interior of a facet. By studying
the part of the 2-skeleton of tr(∂ ˆ∆◦) meeting these points, we compute the spectral
sequence converging toH∗(ρ−1D∆), withE1 page⏐⏐⏐⏐⏐⏐⏐⏐⏐⏐
⊕H4(Ri)
0
⊕H2(Ri)
ε
→ ⊕H2(Rij)
0 0
⊕H0(Ri) → ⊕H0(Rij) → ⊕H0(Rijk).
The cohomology ranks of the bottom row are just the Betti numbers 1, 1, 0 of the
2-skeleton, so thatH1(D)→ H1(ρ−1D)
Tube
→ H4(X\ρ−1D∆) are isomorphisms (all of
32 SPENCER BLOCH, MATT KERR & PIERRE V ANHOVE
rank 1, with Tube hittingT⊗ [E]). One also deduces from this thatker{⊕H2(Rij)→
⊕H4(Ri)}, hence coker(ε) andH3(ρ−1D∆), have rank 1; it follows thatH3(ρ−1D∆)
Tube
→
H2(X\ρ−1D∆) is injective, with Tube hittingT⊗ [pt.]. Moreover, we have



rank(⊕H4(Ri)) = 30r◦ +ν
rank(⊕H2(Ri)) = 120r◦ + 5ν
rank(⊕H2(Rij)) = 90r◦ + 4ν
and so conclude thath2(π−1D∆) = 120r◦ + 5ν− (90r◦ + 4ν) + 1 = 30r◦ +ν + 1. Now
by Batyrev [Bat]
h4(X) =h2(X) =𝓁( ˆ∆◦)−
∑
σ◦ facet
of ˆ∆◦
𝓁∗(σ◦) +
∑
θ◦ 2-face
of ˆ∆◦
𝓁∗(θ◦)𝓁∗(θ)− 5
= (31r◦ + 7)− (r◦−ν + 3)− 5
= 30r◦ +ν− 1.
By the exact sequence
0→H4(X)→H2(ρ−1D∆)
Tube
→ H3(X\ρ−1D∆)→H3(X)→ 0
we now have rank(Tube) = h2(ρ−1D∆)−h4(X) = 2. Since H1(G2
m)⊗ [E] is evidently
in the image of Tube, thisis im(Tube) and thus
H3(X) = ΦD⊕ ΦE⊕ T. (5.10)
5.5. Degeneration asz0→ 0. — We shall need to replacez0 byt, which amounts
to pullback byt↦→ t5. Set b = c = t, a = 1 in (5.1). Write Xa,t (or just Xt) for the
corresponding Calabi-Yau 3-fold; ﬁx ana and disk ∆ about 0, such thatXa→ ∆ (with
ﬁbersXa,t) is smooth away from{0}. For the singular ﬁbers write
Xa,0 =∪i≥0Wi,
where
W0 =Y :={fa(x,y ) +uv = 0}⊂ P ˆ∆
and Wi>0 are the components ofD ˆ∆ corresponding to integer points ofˆ∆◦ contained
in the interiors of the 2-face6∆◦× (−2,−3) and of the facetsf◦
b and f◦
c. WriteI∆◦ for
the index (sub)set correspondingjust to the interior points of6∆◦× (−2,−3).
The singular locus of the total space is contained inXa,0; more precisely, it consists
of the intersections Wi∩Wj∩ Xa,t⁄=0 ∼= P1 with i,j ∈ I∆◦. Let P′
ˆ∆
B
↠ P ˆ∆ denote
the blow-up along the smooth rational surfaces{Wi∩ Xa,t⁄=0}i∈I∆◦, in any order, and
X′↠X the proper transform underB×id∆. Note thatX′ is smooth, with ﬁbers over
∆∗ unchanged, and X′
a,0 =∪W′
i having noadditional irreducible components. Indeed,
33
the only change is that some irreducible components ofX0 have been blown up along
some P1’s. WriteD′
ˆ∆, Y
′
, etc. for proper transforms.
Furthermore, X0 and X′
0 are smooth normal crossing divisors inP ˆ∆ and P′
ˆ∆ respec-
tively, and X′
0 is a reduced strict normal crossing divisors inX′ — i.e. X′→ ∆ is a
semistable degeneration. Because this is a “partial” toric degeneration (i.e.X0⁄= D ˆ∆),
these facts are not automatic. The normal crossing divisors property is checked by
computations in local coordinate systems associated to the individual tetrahedra in
tr(f◦
b) and tr(f◦
c); it holds for the triangulation described in §5.2, but not for another
triangulation we considered. Also visible in these local coordinates is the fact that the
equation ofX′ takes the formt =∏M
i=1fi(X) (M≤ 4) where the⃗∇fi(X) are indepen-
dent along intersections of the respective components. (Since these computations are
both lengthy and straightforward, we omit them.)
We describe the degenerated elliptic ﬁbrationX0
ρ
→ P∆, noting that as t → 0
(z0→ 0),Da,z0→Da,0 = D∆. Over P∆, there are 5 components (includingY), forming
anI5 over G2
m\E∗ and anI6 overE∗. Over eachP1⊂ D∆, X0 has 11 components; while
over each point inS∆, there are 14. Y itself is generically a P1-bundle, whose ﬁber
breaks into 2 P1’s (joined at(u,v ) = (0, 0)) overE∗ and 8 P1’s overD∆\{S∆∪ B∆},
whileρ−1(B∆)∩Y is a conﬁguration of 5 rational surfaces (in addtion to the 11 which
lie over every point ofD∆\S∆). This description does not change forX′
0.
