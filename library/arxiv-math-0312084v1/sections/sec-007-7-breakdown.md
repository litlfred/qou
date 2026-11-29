---
doc_id: arxiv-math-0312084v1
doc_title: "Noncommutative Hypergeometry"
section_id: sec-007-7-breakdown
section_title: "Breakdown"
section_number: 7
pages: 7-12
source_pdf: 0312084.pdf
source_sha256: c075407b261434de
toc_source: outline
doc_brief: "Noncommutative Hypergeometry — A certain special function of the generalized hypergeometric vari- ety is shown to fulﬁll a host of useful noncommutative identities."
---
An explanation is indeed in order and not just of where Sch¨utzenberger ﬁts in all
this, but, more broadly, of how that all-important exponential property (14) could
be derived step by step rather than, as above, pulled out of the hat. Let us, then,
rederive it in that sort of heuristic q-algebraic style typical of the subject.
Recall (or rederive) that operators e −2iπz and e τ d/dz satisfy Weyl’s relation
e −2iπze τ d/dz = q 2 e τ d/dze −2iπz
and, for now, forget all else. That is, consider instead formal operators u and v
only subject to the relation
(i)
uv = q 2vu .
8
A. YU. VOLKOV
Apply the latter repeatedly to show that
(u −uv + v)(1 −q 2v)(1 −q 4v)(1 −q 6v) . . .
= (1 −q 2v)(u −q 2uv + v)(1 −q 4v)(1 −q 6v) . . .
= (1 −q 2v)(1 −q 4v)(u −q 4uv + v)(1 −q 6v) . . .
= · · · = (1 −q 2v)(1 −q 4v)(1 −q 6v) . . . (u + v) ,
that is (u −uv + v)(q 2v; q 2)∞= (q 2v; q 2)∞(u + v), and similarly that (u + v) ×
(q 2u; q 2)∞= (q 2u; q 2)∞(u −uv + v), and therefore
(u + v)(q 2u; q 2)∞(q 2v; q 2)∞= (q 2u; q 2)∞(u −uv + v)(q 2v; q 2)∞
= (q 2u; q 2)∞(q 2v; q 2)∞(u + v) .
Thus, (q 2u; q 2)∞(q 2v; q 2)∞commutes with u + v, and must therefore be its func-
tion. Call it F and set u = 0 and v = w – which is permitted by relation (i) of
course – to see that
F(w) = F(0 + w) = (0; q 2)∞(q 2w; q 2)∞= (q 2w; q 2)∞.
Hence what actually was Sch¨utzenberger’s discovery:5
(q 2(u + v); q 2)∞= (q 2u; q 2)∞(q 2v; q 2)∞,
or in words, the numerators alone already satisfy Sch¨utzenberger’s equation.
Turning to the denominators, we seem to be stuck, because formal operators
may only be raised to positive integer powers – which 1/τ is not. Still, note that
for positive integers we have
umvn = q 2mnvnum,
and assume, for lack of a better idea, that this somehow remains true if one or both
powers are no longer integer. Then, whatever u 1/τ and v 1/τ might really be, they
are bound, on one hand, to satisfy Weyl’s relation with q −1/τ 2 instead of q,
(ii)
v 1/τu 1/τ = q −2/τ 2u 1/τv 1/τ,
and on the other, to commute with u and v:
(iii)
uv 1/τ = q 2/τv 1/τu = e 2iπτ/τv 1/τu = v 1/τu
and
u 1/τv = · · · = vu 1/τ.
But what about (u + v) 1/τ then? Note that
(uv−1)(u + v) = q 2(u + v)(uv−1),
and therefore, by the same little trick that gave us relations (iii), we have
(uv−1)(u + v) 1/τ = q 2/τ(u + v)n(uv−1) = (u + v) 1/τ(uv−1) .
Thus, (u + v) 1/τ commutes with something that is not (a series in) u + v, and
therefore with both u and v separately. Then it is a series in u 1/τ and v 1/τ, but
the only such series to scale right is u 1/τ + v 1/τ. Hence
(iv)
(u + v) 1/τ = u 1/τ + v 1/τ,
and the rest is straightforward. By relation (ii) and the same argument as for the
numerators we have
(v 1/τ + u 1/τ; q −2/τ 2)∞= (v 1/τ; q −2/τ 2)∞(u 1/τ; q −2/τ 2)∞,
5By the way, the crucial group-likeness property of Drinfel’d’s universal sl2 R-matrix,
∆⊗id(R) = R13R23
and
id ⊗∆(R) = R13R12,
is really just this formula in fancy disguise. See (Faddeev 2000) and (Bytsko Teschner 2003) for
more on the Quantum Group connection.
NONCOMMUTATIVE HYPERGEOMETRY
9
then relation (iv) turns this into
((u + v) 1/τ; q −2/τ 2)∞= (v 1/τ; q −2/τ 2)∞(u 1/τ; q −2/τ 2)∞,
and in their turn relations (iii) allow to reunite the numerators with denominators
and obtain
X(u + v) = X(u)X(v) ,
as we want. It only remains, therefore, to ﬁnd out if those hypothetical relations
(ii-iv) actually hold good if formal u and v are replaced back by
u = e −2iπz
and
v = e τ d/dz.
But obviously6
u 1/τ = e −2iπz/τ
and
v 1/τ = e d/dz,
and therefore relation (ii) holds as good as (i), relations (iii) are checked trivially,
and, ﬁnally, (iv) has already been established back in Section 1 (relation (4)). So
we are done – but another important point now needs clearing up.
As we have just learnt, the numerators alone already satisfy Sch¨utzenberger’s
equation – and with it in fact all the other noncommutative identities in question
and a full complement of so called q-hypergeometric sums very similar to our in-
tegral identities, only much older.7 So, what we have actually shown so far is that
adding suitable denominators does no harm. But what good does it do? The an-
swer is already apparent in Figure 1. Note that if |τ| = 1,8 then, on top of central
symmetry, zeros and poles of the γ-function are mirror symmetric to each other
about the line passing through 1 and τ, and as a result |γ(z)| = 1 everywhere on
that line – none of which can be said of the numerator because it has no poles in
the ﬁrst place. So, if we are to go beyond formal algebra and develop any kind of
a unitary theory, then, as it was ﬁrst realized by L. Faddeev, we really need the
whole of the γ-function, and |τ| = 1 is the case to look into.9
8. Case |τ| = 1
For convenience, let us adjust the ‘reference frame’ so that the aforementioned
symmetry axis becomes the real line. To this end, ﬁx “Planck’s constant” ℏand
oﬀset ω′′, set ω =
p
−πℏ/2τ and ω′ =
p
−πℏτ/2 – so that conversely
ℏ= −2ωω′
π
and
τ = ω′
ω ,
and redeﬁne the γ-function like this:
γnew(z) = γold
z + ω′′
2ω

.
In these terms, the original setup corresponds to ω′′ = 0 and ℏ= −τ/2π, but now
we opt instead for ω′′ = ω + ω′ and some positive ℏ, say, ℏ= 1/2π for a change.
The inﬁnite product expansion and deﬁning equations then read
γ(z) = (1 + e −iπ(z−ω′)/ω)(1 + e −iπ(z−3ω′)/ω)(1 + e −iπ(z−5ω′)/ω) . . .
(1 + e −iπ(z+ω)/ω′)(1 + e −iπ(z+3ω)/ω′)(1 + e −iπ(z+5ω)/ω′) . . . ,
(16)
γ(z + ω′)
γ(z −ω′) = 1 + e −iπz/ω
and
γ(z + ω)
γ(z −ω) = 1 + e −iπz/ω′,
(17)
zeros/poles are located at the points z = kω + lω′ with k and l positive/negative
odd integers, and γ(z) ∼1 as z →∞in the sector | arg z| < arg ω = (π −arg τ)/2
6See footnote to Lemma 2 below.
7See (Koornwinder 1996) for details and history.
8Not to be mistaken for |q | = 1.
9In fact, the limit case when τ > 0 would do as well, but we have to choose something.
10
A. YU. VOLKOV
❙
❙
❙
❙
❙
❙
❙
❙
❙
❙
r
τ
r
1
❜
❜
❜
❜
❜
❜
❜
❜
❜
❜
❜
❜
❜
❜
❜
❜
❜
❜
❜
❜
❜
❜
×
×
×
×
×
×
×
×
×
×
×
×
×
×
×
×
×
×
×
×
×
×
✲
R
✛
ω′′
❜
❜
❜
❜
❜
❜
❜
❜
❜
❜
❜
❜
❜
❜
❜
❜
❜
❜
❜
❜
❜
❜
❜
❜
×
×
×
×
×
×
×
×
×
×
×
×
×
×
×
×
×
×
×
×
×
×
×
×
Figure 2. Case |τ| = 1 in old and new frames.
or in particular as z →+∞. In their turn, the reﬂection formula (5), tau-gamma
integral (6) and tau-binomial theorem (7) become
γ(z)γ(−z) = α e iπz2,
(18)
γ(z + ω′′) = β
Z
∞
−∞
dζ
e −2iπζz
γ(ω′′ −ζ) ,
(19)
γ(y)γ(z + ω′′)
γ(y + z)
= β
Z
∞
−∞
dζ e −2iπζz γ(y −ζ)
γ(ω′′ −ζ)
,
(20)
where in both integral the real line is suitably indented,10 and, if you must know,
α = −τ e −iπω′′2 γ(ω −ω′)2 and β = γ(ω −ω′)/2ω, and in its turn, γ(ω −ω′) is
what used to be γ(1) (see Sections 2 and 4). And, of course, on top of all this we
have the proto-unitarity property
|γ(z)| = 1
for all z ∈R,
which implies that operator γ(A) is unitary whenever A is self-adjoint, and allows
to restate our ﬁndings so far as follows. Identities (12) and (13) become
Theorem 1. Let q and p be (the self-adjoint closures in L2(R) of) Schr¨odinger’s
position and momentum operators
qf(z) = zf(z)
and
pf(z) = f ′(z)
2iπ
or a unitary equivalent pair. Then operators γ(±q), γ(p) and γ(p + q) are all
unitary and satisfy the ‘3 = 4 identity’
(21)
γ(−q)γ(p)γ(q) = γ(p)γ(−q)γ(q)γ(p)
and ‘pentagon identity’
(22)
γ(p)γ(q) = γ(q)γ(p + q)γ(p) .
Relation (4) becomes
Lemma 2. Let u(t) and v(t) be Weyl–Stone–von–Neumann’s operators
u(t) = e 2iπtq
and
v(t) = e 2iπtp,
and let
u ≡u(2ω′) = e −iπq/ω
and
v ≡v(2ω′) = e −iπp/ω.
Then
u 1/τ = u(2ω) = e −iπq/ω′
and
v 1/τ = v(2ω) = e −iπp/ω′,
and furthermore
(23)
(u + v) 1/τ = u 1/τ + v 1/τ,
10See footnote to (7).
NONCOMMUTATIVE HYPERGEOMETRY
11
provided the branch is so chosen that (e −iπz/ω) 1/τ = e −iπz/ω′ for all z ∈R.11
Finally, identities (14) and (15) become
Theorem 3. If function X is such that X(e −iπz/ω) = γ(z) for all z ∈R, that is
X(w) =
(1 + qw)(1 + q 3w)(1 + q 5w) . . .
1 + q −1/τ 2w 1/τ1 + q −3/τ 2w 1/τ1 + q −5/τ 2w 1/τ
. . .
with the same proviso about the branch, then operators X(u), X(v), X(u + v) and
X(u + qvu + v) are all unitary and satisfy ‘Sch¨utzenberger’s identity’
(24)
X(u + v) = X(u)X(v)
and the other way around identity
(25)
X(v)X(u) = X(u + qvu + v) .
It is straightforward to upgrade the arguments of Section 6 to the level of strict
proofs.12 It should be noted though that it was mostly for demonstration purposes
that in that Section every identity was independently derived all the way from the
tau-binomial theorem. It would be more practical to derive only one of them and
then transform it into the remaining three by purely ‘noncommutative’ techniques.
For instance, the pentagon identity (22) can be easily transformed into 3 = 4 by
either of the following ways.
Recall
Lemma 4 (folklore). Operators
σ1 = α e iq2/2ℏ
and
σ2 = α e ip2/2ℏ
satisfy Artin’s braid group relation13
(26)
σ1σ2σ1 = σ2σ1σ2 .
Proof. By the product diﬀerentiation rule we have
p e iq2/2ℏ= e iq2/2ℏ(p + q) ,
and by unitary equivalence
(p + q) e ip2/2ℏ= e ip2/2ℏq .
Hence
p e iq2/2ℏe ip2/2ℏ= e iq2/2ℏe ip2/2ℏq ,
and the result follows at once.
□
Now, ‘divide’ Artin’s relation by the pentagon identity (22),14
1
γ(q)
1
γ(p) σ1σ2σ1 =
1
γ(p)
1
γ(p + q)
1
γ(q) σ2σ1σ2 ,
then use the product diﬀerentiation rule (see the above proof) and reﬂection for-
mula (18) to simplify the left hand side like this:
α3
1
γ(q)
1
γ(p) e iq2/2ℏe ip2/2ℏe iq2/2ℏ
= α3 e iq2/2ℏ
γ(q)
e ip2/2ℏe iq2/2ℏ
γ(q)
= γ(−q)γ(p)γ(−p)γ(−q) ,
11Fittingly, such a branch only fails to exist if ω is real – which it is absolutely not.
12See also (Woronowicz 2000) and (Bytsko Teschner 2003) for alternative takes on the subject.
13By the way, these two triple products equal not only each other in fact, but also (
√
i times)
Fourier transform understood as a unitary operator in L2(R), that is
√
i e iπ(q2+p2−1/2π). I leave
it to the reader to ﬁgure this out.
14I write A/B for AB−1 whenever A and B commute.
12
A. YU. VOLKOV
and the right hand side like this:
α3
1
γ(p)
1
γ(p + q)
1
γ(q) e ip2/2ℏe iq2/2ℏe ip2/2ℏ
= α3 e ip2/2ℏ
γ(p)
e iq2/2ℏ
γ(q)
e ip2/2ℏ
γ(−p) = γ(−p)γ(−q)γ(p) .
Hence γ(−p)γ(−q)γ(p) = γ(−q)γ(p)γ(−p)γ(−q), which is the 3 = 4 identity (12)
modulo unitary equivalence. So, one way to transform the pentagon identity (22)
into 3 = 4, or vise versa for that matter, is use the formula
(3 = 4 identity) = (pentagon identity)−1(Artin’s relation) .
The other transformation is, in contrast, one way only, and it goes like this:
γ(−q)γ(p)γ(q) = γ(−q)γ(q)γ(p + q)γ(p) = γ(q)γ(−q)γ(p + q)γ(p)
= γ(q)γ(p + q)γ(p)γ(−q) = γ(p)γ(−q)γ(q)γ(p) .
This time all is done with the pentagon relation, which is ﬁrst used ‘as is’, then in
its unitary equivalent form
γ(−q)γ(p + q) = γ(p + q)γ(p)γ(−q),
and then again ‘as is’.
