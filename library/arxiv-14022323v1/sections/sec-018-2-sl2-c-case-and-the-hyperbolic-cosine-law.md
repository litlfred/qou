---
doc_id: arxiv-14022323v1
doc_title: "Deformed phase space for 3d loop gravity and hyperbolic discrete geometries"
section_id: sec-018-2-sl2-c-case-and-the-hyperbolic-cosine-law
section_title: "SL(2, C) case and the hyperbolic cosine law"
section_number: 2
pages: 17-19
source_pdf: arxiv-1402.2323v1.pdf
source_sha256: f1882e3b56971717
toc_source: inferred
doc_brief: "Deformed phase space for 3d loop gravity and hyperbolic discrete geometries — 22 sections: Front matter; Introduction; LQG phase space and its deformatio"
---
Beside the Iwasawa decomposition, the Cartan decomposition of SL(2 , C) is also available. It will provide the key
to identify the analogue of the normal vectors. This decomposition states that any element can be written as the
product of a boost and a rotation. When dealing with the momentum variable 𝓁, we have
𝓁 =Bh−1,h∈ SU(2), B =e−⃗ σ·⃗b,
where B∈ SL(2, C) is a pure boost in the Lorentz group, that is uniquely characterized as a 2 ×2 Hermitian matrix
satisfying B =B† and detB = 1. The main advantage is that the set of pure boosts is stable under conjugation by
SU(2) group elements, unlike triangular matrices. Moreover, B and 𝓁 deﬁne the same vector T = Tr𝓁𝓁†⃗ σ/(2κ), since
L =DD† =𝓁𝓁† =BB†.
It will also be useful to have the explicit formula for the boost B = coshb1− sinhb (ˆb·⃗ σ) in its spinorial form, with
rapidity 2b and boost direction ˆb expressed in terms of λ and z:
B =
(
cosh(b)− sinh(b)ˆbz − sinh(b)ˆb−
− sinh(b)ˆb+ cosh(b) + sinh(b)ˆbz
)
(95)
with cosh(2 b) = 1 +λ2(λ2 +|z|2)
2λ2 , ˆb+ sinh(2b) =−λz, sinh(2b)ˆbz = λ−2 +|z|2−λ2
2 .
Let us also remark that hBh−1, which is still a pure boost and which enters the deﬁnition of Top = 1
2κ Tr(𝓁†𝓁⃗ σ) =
1
2κ Tr(hB†Bh−1⃗ σ), has the simple expression
hBh−1 = 1√2 + 2κT0
(1 +𝓁†𝓁) = 1√2 + 2κT0
(1 +Lop) (96)
We want to show now that the Gauss law on a 3-valent vertex contains exactly the information to construct a
hyperbolic triangle. Note that unlike the ﬂat case, a hyperbolic triangle t is totally speciﬁed by its three angles or its
three lengths.
We consider three incoming edges, so that G = 𝓁1𝓁2𝓁3, as in the Figure 4. We use the Cartan decomposition
𝓁 =Bh−1, with B a boost and h a rotation, to get
𝓁1𝓁2𝓁3 = B1 B2 B3H−1 = 1, (97)
with
B1 =B1, B2 =h−1
1 B2h1, B3 =h−1
1 h−1
2 B3h2h1, H =h3h2h1. (98)
We take one Bi to the right hand side, say B1B2 =HB−1
3 , and multiply on the left by the adjoint equation to get
rid of the rotation H, which gives
𝓁†
2𝓁†
1𝓁1𝓁2 = (𝓁3𝓁†
3)−1⇔ B2B2
1B2 = (B−1
3 )2 (99)
By taking the trace, we get the following three equations,
TrB2
1 B2
2 = TrB2
3, TrB2
2 B2
3 = TrB2
1, TrB2
3H−1 B2
1H = TrB2
2. (100)
By writing
B = coshb/2 1 + sinhb/2 ˆb·⃗ σ, (101)
where ˆb is the normalized direction of the boost, we get explicitly
coshb1 coshb2 + sinhb1 sinhb2 ˆb1·R(h−1
1 )ˆb2 = coshb3,
coshb2 coshb3 + sinhb2 sinhb3 ˆb2·R(h−1
2 )ˆb3 = coshb1,
coshb3 coshb1 + sinhb3 sinhb1 ˆb3·R(h−1
3 )ˆb1 = coshb2.
(102)
Here R(h) denotes the rotation h in the vector representation, i.e. a 3D rotation. There is a nice way to rewrite the
scalar products ˆbi·R(h−1
i )ˆbj in terms of the vector variables T, Top. First note that ˆb is the normalized vector T,
and R(h)ˆb is the normalized Top,
sinhb ˆb = 1
2 TrB2⃗ σ= 1
2 Tr𝓁𝓁†⃗ σ= T, (103)
sinhb R(h)ˆb = 1
2 TrB2h−1⃗ σh= 1
2 Tr𝓁†𝓁⃗ σ= Top, (104)
i.e. the rotation h maps T to Top. This suggests to deﬁne ˆbop = Top/|Top|, such that ˆbop =R(h)ˆb, and
cosφij≡− ˆbop
i · ˆbj, (ij) = (12), (23), (31), (105)
so that φij is the angle between i and j in the hyperbolic triangle deﬁned by the lengths κb1,κb 2,κb 3. Indeed, the
equations (102) take the form of the hyperbolic cosine law
coshbi coshbj− sinhbi sinhbj cosφij = coshbk, (106)
FIG. 5: This represents the way the vectors ˆbe, ˆbop
e are assigned to the dashed lines of the ribbon vertex.
where i,j,k are such that ϵijk = 1. The ribbon vertex corresponds to a triangle whose boundary is composed of
oriented dashed edges carrying 𝓁1,𝓁 2,𝓁 3. The angles φij are associated to the corners of this triangle. On the dashed
line i, we associate ˆbi to its target vertex and ˆbop
i to its source vertex, and the rotation h−1
i maps the former to the
latter. This is summarized in the Figure 5. ˆbop
i is interpreted as the normal vector to the edge i at the meeting point
of i and j, and ˆb as the normal vector at the meeting point of i and k (still with the convention ϵijk = 1).
If one edge e incident to the ribbon vertex is outgoing, we get ˜𝓁−1
e in the Gauss law. By writing ˜𝓁−1 = ˜B˜h−1, we
deﬁne
− sinh˜b ˆ˜b = 1
2 Tr ˜B−2 ˜h−1⃗ σ˜h = 1
2 Tr ˜𝓁˜𝓁†⃗ σ= ˜T, (107)
− sinh˜b R(˜h−1)ˆ˜bop = 1
2 Tr ˜B−2⃗ σ= 1
2 Tr ˜𝓁†˜𝓁⃗ σ= ˜Top, (108)
and then ﬁnd that the angles φij are evaluated through the scalar products with ˆ˜be instead of ˆbe at the target vertex
of the dashed line ˜𝓁e and with ˆ˜bop
e instead of ˆbop
e at the source vertex of the dashed line. Moreover, the relation
between both is now
ˆ˜bop =R(˜h−1) ˆ˜b. (109)
