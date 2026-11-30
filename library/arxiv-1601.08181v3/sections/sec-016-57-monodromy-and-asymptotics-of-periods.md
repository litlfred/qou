---
doc_id: arxiv-1601.08181v3
doc_title: "LOCAL MIRROR SYMMETRY AND THE SUNSET FEYNMAN INTEGRAL"
section_id: sec-016-57-monodromy-and-asymptotics-of-periods
section_title: "Monodromy and asymptotics of periods"
section_number: 5.7
pages: 35-39
source_pdf: arxiv-1601.08181v3.pdf
source_sha256: 85aaa63b54897a5c
toc_source: outline
doc_brief: "LOCAL MIRROR SYMMETRY AND THE SUNSET FEYNMAN INTEGRAL — — We study the sunset Feynman integral deﬁned as the scalar two-point self-energy at two-loop order in a two dimensional space-time."
---
nature of the limiting periods (i.e., by Theorem 5.3, periods onYa). Set
ηa := 1
(2πi)3ResYa
(dx/x∧dy/y∧du∧dv
fa(x,y ) +uv
)
= 1
(2πi)3
dx
x ∧ dy
y ∧ du
u
⏐⏐⏐⏐
Ya
∈ Ω3 (Ya).
Write
R{x,y} := log(x)dy
y − 2πi log(y)δTx (5.13)
(8)either by the computation of the basis in §5.4, or by the Remark below
36 SPENCER BLOCH, MATT KERR & PIERRE V ANHOVE
for the 1-current on G2
m, where log(x) is the (discontinuous) branch with argument
in (−π,π ), andTx = x−1(R−) (with R− oriented from−∞ to 0). For any invariant
3-cycle κ,
lim
t→0
ˆ
κ
Ωa,t =
ˆ
κ
ηa
which forκ =T is 1 and forκ =M(ϕ) is (according to [DK, §5.1])
1
(2πi)2
ˆ
Γϕ
dx
x ∧ dy
y = 1
(2πi)2
ˆ
ϕ
R{x,y}|E∗a =: 1
2πiRϕ(a). (5.14)
These “regulator periods” were computed in [DK, §5.2] for a speciﬁc choice(9) ofν− 2
{ϕ(i)
0} and with only those{aj} attached to vertices nonzero. If ∆ has ν = r (no
interior integral points on edges), then these{ϕ(i)
0} are “enough” (we needr− 2) and
no aj are set equal to0.
In that case, and with that choice of basis — to both of which we shall restrict for
the moment — we get an alternate proof of the independence of ther invariant cycles{
Mα(ϕ1),{Mα(ϕ(i)
0 )}r−2
i=1,τα
}
inH3
(lim)(Xt), which is simpler than constructing the full
basis ofH3(Xt). Namely, observe (cf. [DK, §5.2]) that



Rϕ(i)
0
(a)∼ log(zi) ( i = 1,...,r − 2)
Rϕ1(a)∼ 1
2πiQ (log(z1),..., log(zr−2))
(
Q quadratic,
with Q-coeﬀs.
) (5.15)
are independent functions asa varies; therefore, so are the
´
Mα(ϕ) Ωa,t and
´
τα
Ωa,t, and
independence of the cycle classes follows.
From (5.15) we also obtain information on the asymptotics of periods ofH3(XF )
which will be key for deﬁning the mirror map in §6.4. WritingTj for the monodromy
about zj = 0 (and Nj = log(Tj)),Tα is the cycle whose “Tube” (for all|zi|≪ ϵ) is
∩r−2
i=1{|zi| =ϵ}, hence is invariant by allTj. (In particular, we havelimt→0
´
Tα
ΩF = 1.)
Putting
˜ΩF := ΩF´
τα
ΩF
,
we deﬁne normalized B-model periods by
ΠB
γ (z) :=
ˆ
γ
˜ΩF (γ∈H3(XF, Z)).
Obviously ΠB
Tα is identically 1 whilst (using (5.14) and (5.15))
ΠMBα(ϕ(i)
0 )∼ 1
2πi log(zi) ( i> 0). (5.16)
(9)cf. p. 487 of [DK, §5.2], where these “distinguished vanishing cycles” are denotedϕ[i]
0 . Also see
[BKV, §4.1-2] for a brief introduction to regulator currents in the context of Feynman integrals.
37
Now when we take all{ai}i>0, hence all{zi}i>0, to zero, the equation forX becomes
bu3 + cv2 + auv +a0 = 0.
That is, we are left with an isotrivial family of elliptic curves∼=:Ez0 over G2
m (asρ−1E
andρ−1D have both collapsed toρ−1D), withρ−1D consisting of all 3-fold components
of D ˆ∆ associated to points of ˆ∆◦
Z dual to an edge or vertex of∆× (−1,−1). Clearly
Tα andTβ remain in the cohomology of this singular 3-fold, soTβ is invariant under
all{Tj}j>0. Taking ϖz0∈ Ω1(Ez0) to be normalized so that
´
αϖz0 = 1, the limiting
period
ΠB
Tβ(z0, 0) = 1
(2πi)2
ˆ
Tβ
dx
x ∧ dy
y ∧ϖz0 =
ˆ
β
ϖz0
is asymptotic to 5
2πi logt (sinceEz0 limits to anI5 at t = 0); therefore
ΠB
Tβ∼ 1
2πi log(z0). (5.17)
Remark that by (5.16), the{Mα(ϕ(i)
0 )}i⁄=j are invariant underTj for j >0; equiv-
alently, the membrane inG2
m\D∗ bounding on eachϕ(i)
0 ⊂ E∗ (i⁄= j) behaves well
in thezj→ 0 limit (under whichE and D become nodal rational curves in the same
linear system). Symmetrically, there are′ϕ(i)
0 ⊂ D∗ with the same properties. So for
j >0,
ker(Tj−I) = ker(Nj) =⟨Tα,Tβ,{Mα(ϕ(i)
0 )}i⁄=j,{Mβ(′ϕ(i)
0 )}i⁄=j⟩,
while as previously remarkedker(N0) =⟨Tα,{Mα(ϕ(i)
0 )}r−2
i=1,Mα(ϕ1)⟩. Combining this
with the fact thatMβ(ϕ1) is the only cycle in our basis pairing nontrivially withTα
(e.g., consider the abovez1,...,z r−2→ 0 limit), we can compute a basis forW 0
• :=
W (N0)•. Writing{ψI}r−3
i=1 for a basis ofker{KE→H1(E)}, so thatKE =⟨{ψi},ϕ (1)
0 ⟩,
we have
W 0
0 =⟨Tα⟩, W 0
2 =W 0
0 +⟨{Mα(ψi)}r−3
i=1,Tβ⟩,
W 0
3 =W 0
2 +⟨Mα(ϕ(1)
0 ),Mα(ϕ1)⟩,
W 0
4 =W 0
3 +⟨{Mβ(ϕ(i)
0 )}r−2
i=1⟩, W 0
6 =W 0
4 +⟨Mβ(ϕ1)⟩.
For the (Hodge-Tate) limit atz =0, we have (forW• =W (N0+··· +Nr−2)•)
W0 =⟨Tα⟩, W 2 =W0 +⟨Tβ,{Mα(ϕ(i)
0 )}r−2
i=1⟩,
W4 =W2 +⟨{Mβ(′ϕ(i)
0 )}r−2
i=1,Mα(ϕ1)⟩, W 6 =W4 +⟨Mβ(′ϕ1)⟩.
The otherW (Nj)•’s are more diﬃcult and will be computed via the A-model in §6.3.
We will say more about the specialization to the sunset case, where
fa =a0 +a1x +a2y +a3x−1y +a4x−1 +a5y−1 +a6xy−1,
38 SPENCER BLOCH, MATT KERR & PIERRE V ANHOVE
in the next section, but some preliminary remarks are in order. Writingˆϕ(i)
0 for the
vanishing cycle inH1(E∗
a) for ai→ 0, we have (with indices modulo 6)ϕ(j)
0 =− ˆϕ(j)
0 +
ˆϕ(j−1)
0 + ˆϕ(j+1)
0 , which all map to the same cycleϕ0∈H1(Ea), and
zj = aj+1aj−1
aja0
, j = 1,..., 6.
The apparent obstacle here is that althoughr =r◦ =ν = 6, the 4-dimensional cone
spanned by the vectors𝓁(j) of [DK] (𝓁(j)
j =−1, 𝓁(j)
j−1 = 𝓁(j)
j+1 = 1, 𝓁(j)
other = 0) is not
simplicial. Hence z1 thru z4 do not suﬃce to parametrize the resultingsingular local
parameter 4-space, andϕ1,{ϕ(j)
0 }4
j=1 spanKE rationally butnot integrally. (We need
all 6{zi} and all 6{ϕ(j)
0 }, and the relations on the{zi} produce the singularity.)
WritingR(m)⊆ Z6 for the set of “relations vectors”(𝓁1,...,𝓁 6) with∑𝓁j = m∈ N,∑𝓁jm(j) = 0, we have (j = 1,..., 6)
lim
z0→0
2πi· ΠB
Mα(ϕ(j)
0
=Rϕ(i)
0
(a) = log(zj) +H(a)
= log(zj) +
∑
m≥1
1
m
∑
𝓁∈R(m)
m!
𝓁1!··· 𝓁6!· a𝓁1
1··· a𝓁6
6
(−a0)m
for the limiting periods (cf. [DK, eqn (5.4)]).
Upon specializing to the “Feynman locus” where
fa = 1−sφ⊖, φ ⊖ := (−ξ2
1x−ξ2
2y +ξ2
3)(1−x−1−y−1), (5.18)
a small miracle occurs. The resulting substitutionsa = (ξ1,ξ 2,ξ 3,s ) yield
z1 =−ξ2
2s
a0
=z4, z 2 =−ξ2
1s
a0
=z5, z 3 =−ξ2
3s
a0
=z6, (5.19)
where a0 = 1−s∑ξ2
i, andR(j)
0 :=Rϕ(i)
0
(a) =
log(zj) +
∑
m≥1
1
m
∑
𝓁∈R(m)
(−1)𝓁3+𝓁6m!
𝓁1!··· 𝓁6! z𝓁2+𝓁3
1 z𝓁1+𝓁6
2 z𝓁4+𝓁5
3 , (5.20)
which will be considered as a function of(z1,z 2,z 3). In particular, we have
R(1)
0 =R(4)
0 , R (2)
0 =R(5)
0 , R (3)
0 =R(6)
0 ; (5.21)
in eﬀect, the specialization has replaced a singular 4-fold local parameter space by a
smooth 3-dimensional slice. From the standpoint of periods (ofR{x,y} onE∗, orη on
Y), the class
−ϕ(1)
0 +ϕ(4)
0 =ϕ(2)
0 −ϕ(5)
0 =−ϕ(3)
0 +ϕ(4)
0 (5.22)
inKE is now “trivial”, and the quotientKE ofKE by (5.22) is integrally spanned by
ϕ(1)
0 ,ϕ (2)
0 ,ϕ (3)
0 . Recalling thatker(N0)⊂H3
lim(X) is an extension
Q(0)→ ker(N0)→K E(−2),
39
the immediate consequence is that theQ(−1)⊂K E(−2) spanned by (5.22) lifts to a
Q(−1)⊂ ker(N0). It is the quotientker(N0) by this constant sub-variation of mixed
