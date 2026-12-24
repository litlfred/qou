---
doc_id: arxiv-2608.06005v2
doc_title: "Periods of E-operators"
section_id: sec-008-results
section_title: "Results"
section_number: null
pages: 11-14
source_pdf: 2608.06005v2.pdf
source_sha256: 0720b2b66798c896
toc_source: outline
---
We now begin the work that provides the foundations for the main results of this paper. From now on,
Lmod is considered as a sheaf ongGm.
Lemma 2.11.There is an isomorphism
coker(Lmod ,→L)≃
M
i
(ιSi
)∗Cri (2.28)
whereι Si
:Si ,→gGm is the inclusion.
Proof.At each non-anti Stokes directionσ∈∂ gGm, we have the Stokes decomposition
Lσ =⊕ i∈ISti
σ (2.29)
where Sti
σ consists of sections ofLwhose analytic continuations to the sectorSargσ,ε for someε>0are of
asymptotic growth∼e λiz. Ifι:Y→Xis a closed immersion of topological spaces,Fa local system of
C-vector spaces onX, then aC-linear morphismF→ι ∗Cis the datum of aC-linear mapΓ(Y,F)→C.
We identify by parallel transportLρi≡Γ(S i,L). Assumingρ i is not an anti-Stokes direction, we then define
a morphism
pi :L→(ι Si
)∗Cri (2.30)
by sending each summand Stj
ρi,j̸=ito zero and mapping St i
ρi isomorphically ontoCri. Ifθ i happens to
be an anti-Stokes direction, choose a pointρ′
i on∂ gGm very close toρi and apply the same procedure with
the Stokes decomposition atρ′
i. This is dependent on which side ofρi the chosen pointρ′
i lies, but in an
inconsequential way: by the discussion in Remark 2.7, carrying someφ∈Sti
ρ′
i
across the Stokes line gives
something of the form
f(z)eλiz +
X
l
gl(z)eλi(1−αl)z =e λiz
 
f(z) +
X
l
gl(z)e−αlλiz
!
(2.31)
withα l >0andf,g l analytic functions of moderate growth onSi. Thus on the whole sectorSi, the function
has asymptotic growth∼e λiz, which means the function has moderate growth nowhere on the sector. We
have therefore constructed a map
P:=
M
i
pi :L→
M
i∈I
(ιSi
)∗Cri (2.32)
The subsheafLmod lies in the kernel ofPsince if a stalk ofLmod had non-zero projection to some Sti
ρi at
a pointσ∈S i, it would have growth at least∼eρiz, which is not moderate at any point inSi. It remains
to prove thatPis surjective. Take someσ∈∂ gGm and some germ
s∈((i Si
)∗Cri)σ⊂
 M
i∈I
(ιSi
)∗Cri
!
σ
.(2.33)
We may considersas a germ atρ i via parallel transport along a path inSi. Sincep i|ρi :L ρi →C ri
is a projection onto a direct summand, it admits a canonical section. We use this to liftsto a function
φ∈St i
ρi⊂L ρi, which we then parallel transport back toσalong a path inSi.
We claim thatP| σ(φ) =s. To prove this, we must check that for any∗with S∗ ∋σ, the parallel
transport ofφtoρ ∗ along a path inS∗ has zero projection onto St∗
ρ∗. This can be checked by using Remark
2.7 and considering the growth of terms that might be ‘picked up’ as we analytically continue fromρi to
ρ∗: starting withφatρ i, the only terms that can be picked up due to the part∼eλiz have growth∼e λ′z
where∼ λ′ lies in the region below shaded green; meanwhile, the only terms that could pick up a term of
growth∼e λ∗z have growth∼e λ′′z whereλ′′ lies in the region shaded pink. Since it is clear that any terms
that are indeed picked up are likewise incapable of picking up a term of growth∼eλ∗, the claim is proved.
11
λ∗
λi
τ
τ
τ
ρi
ρ∗
We now make the following additional assumption:
Assumption2.12.Allλ j lie in a half-plane with boundary intersecting the origin, i.e. there exists an
α∈R/2πZwith
Re(eiαλj)>0for allj.(2.34)
Together with AssumptionA(resp.A qu), we denote this byA+ (resp.A qu
+ ).
Assumption 2.12 is equivalent to∩j∈ISj̸=∅. The intuitive meaning of this is that there is some point
in∂ gGm, namelyeiα·∞, at which no horizontal section ofEhas moderate growth whereas at the opposite
point,−e iα·∞, every horizontal section has moderate growth.
Theorem 2.13.AssumeE∈Mod(D Gm)satisfiesA + and letσ∈∩ j∈ISj. LetXbe smooth,f:X→G m
a morphism andY⊂Xa closed subvariety. We keep the notation from Lemma 2.10. Then there is a
canonical isomorphism
Hi
rd(X,Y,f ∗E)≃H i

eX,eY∪ ˜f−1(σ), ˜f−1L

,(2.35)
for alli≥0.
Proof.From Lemma 2.11, we have an exact sequence
0→L mod→L→
M
j
(iSj
)∗Crj→0.(2.36)
We apply the exact functor(·)[gGm,σ]. Noting that the stalkLmod
σ = 0, it is clear this operation leavesLmod
unchanged, resulting in
0→L mod→L [gGm,σ]→
M
j
Crj
[Sj,σ]→0.(2.37)
We apply the exact functorsef−1 and(·) [ eX, eY] to get yet another exact sequence
0→ ˜f−1Lmod
[ eX, eY] → ˜f−1L[ eX, eY∪ ˜f−1(σ)]→
M
j
Crj
[ ˜f−1(Sj), eY∪ ˜f−1(σ)]→0,(2.38)
12
where we have used Eqn. 1.8 several times. As the cohomology of the middle term is precisely the RHS of
(2.35), the theorem will follow if we show that the cohomology of the last term vanishes.
First we assumeY=∅. Note for example that if ˜f: gGm→gGm is the identity, the cohomology of the
last term vanishes sinceSi is contractible. Proposition 10.4 in [CHH20] essentially states that this lifts to
eX. We require that the inclusion˜f−1(σ)⊂ ˜f−1(Si)induces an isomorphism on cohomology. This is implied
by the cited proposition together with the fact that, in the notation of loc. cit., the inclusions
B◦
X(X,f),→B X(X), B #
X(X,f),→B X(X)(2.39)
are homotopy equivalences. This proves the result forY=∅.
Now assumeY⊂Xis non-empty. Using the above, it suffices by the long exact sequence in relative
cohomology to prove that the inclusion˜f−1(σ)∩ eY⊂ ˜f−1(Si)∩ eYinduces an isomorphism on cohomology.
Corollary 10.8 in loc. cit. gives the result we require as long asYis a divisor with simple normal crossings.
Thus we must reduce to this case.
We achieve this via a resolution of singularities and an excision argument. Below, we construct a
desingularisation(X B,YB,fB)with a proper mapτ:X B→Xsuch thatY B =τ −1(Y)has simple normal
crossings and such that there is commutative diagram
eXB eX
gGm
˜τ
˜fB
˜f
where˜τis proper and eXB and ˜fB have their obvious meanings. It suffices to demonstrate that
Hi(eX,eY,F)≃H i(eXB,eYB,˜τ−1F),(2.40)
for anyiand any sheafFon eX. This is because we can then chooseF=˜f−1Lmod or( ˜f−1L)[ eX, ˜f−1(σ)] for
the left- and right-hand sides of (2.35) respectively. This follows by excision; see the proof of Proposition
2.18 in [HMS17].
It remains only to construct˜τ. Recall that we denote by(Xc,fc :Xc→P 1)a good compactification of
(X,f). By resolution of singularities, we find a varietyXB,c equipped with a proper morphismτc :XB,c→
Xc such thatYB :=τ −1
c (Y)is a divisor with normal crossings andτ c|XB,c\YB
: XB,c\YB→ Xc\Yis
an isomorphism. Let fB,c = fc◦τ c. SettingX B =τ −1
c (X)andY B =τ −1
c (Y), we can decompose the
normal crossings divisorDB := XB,c\XB asP B∪HB, withP B andH B both normal crossings divisors
andP B =f−1
B,c(∞). Note thatHB =τ−1
c (H).
By [CHH20, Lemma 4.4], the mapτc induces a (proper) map˜τc : eXB,c→ eXc, satisfying˜τ−1
c (π−1(H)) =
π−1
B (HB). In particular, recalling thateX= eXc\π−1(H)and eXB = eXB,c\π−1
B (HB), we find via restriction
the required map˜τ.
Thm. 2.13 suggests the following definition of rapid decay cohomology for singular varieties in our
setting. It is analogous to the elementary definition of Fresán and Jossen and has the advantage of manifest
independence of a choice of compactification.
Definition 2.14(RDC for arbitrary varieties).LetS r ={z∈C ×|Rez≥r}. LetXbe a variety overk,
Y⊂Xa closed subvariety,f:X→G m a morphism and supposeEsatisfies 2.12 for someα. We define
the rapid decay cohomology of the quadruple(X,Y,f,E)as
Hi
rd(X,Y,f ∗E) :=colim
r→∞
Hi(X,Y∪f −1(eiαSr),f−1L).(2.41)
Here, ifXis singular,f ∗Eis to be understood in quotation marks. These groups do not depend on the
choice of (valid)αand agree with the previous definition, since for an alternative choiceα′ and large enough
r, the inclusions
f−1(s),→f −1(eiαSr∩eiα′
Sr),→f −1(eiαSr)(2.42)
are homotopy equivalences for anys∈e iαSr∩e iα′
Sr. This follows from Ehresmann’s fibration theorem
[FJ20, §3.1.2].
13
This definition is the one we use for the rest of this paper. Of course, ifXis nonsingular, it agrees with
the previous definition by Thm. 2.13.
Remark2.15.Thm. 2.13 shows that the dimension of the rapid decay cohomology groupsHi
rd(X,Y,f ∗E)
depends only on the local systemL.
Remark2.16.One can obtain the same result as in Thm. 2.13 even assuming onlyA, notA+. However,
the isomorphism is non-canonical and the proof is far messier. Nonetheless, it suffices to prove Remark 2.15
and also to prove the basic lemma in just the same way as is detailed below.
Forz∈G m in a small neighbourhood ofσ∈gGm, we have
Hi

eX,eY∪ ˜f−1(σ), ˜f−1L

≃H i

eX,eY∪f −1(z), ˜f−1L

≃H i 
X,Y∪f −1(z),f−1L

,(2.43)
where we use in the last isomorphism thatX ,→eXandY ,→ eYare homotopy equivalences. This gives us
the following.
Corollary 2.17.Continuing with the above notation, supposeEsatisfiesA + for someα∈R/2πZ. Let
z∈Cbe such that Ree iαz≫0. Then we have a canonical isomorphism
Hi
rd(X,Y,f ∗E)≃R i(p2)∗((f◦p 1)−1L)[X×A 1,Γ∪Y×A 1]

z.(2.44)
Note that the right hand side of this equation is (canonically equivalent to) a nearby fibre at infinity of
the perverse sheaf
Ri(p2)∗((f◦p 1)−1L)[X×A 1,Γ∪Y×A 1][1],
discussed in Section 4 (Lemma 4.2).
