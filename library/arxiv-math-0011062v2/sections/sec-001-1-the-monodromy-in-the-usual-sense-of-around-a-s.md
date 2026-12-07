---
doc_id: arxiv-math-0011062v2
doc_title: "arXiv:math/0011062v2 [math.DG] 10 Nov 2000"
section_id: sec-001-1-the-monodromy-in-the-usual-sense-of-around-a-s
section_title: "The monodromy (in the usual sense) of ∇around a simple positive loop in the punctured disc, is conjugate to"
section_number: 1
pages: 11-23
source_pdf: math-0011062v2.pdf
source_sha256: 72707817a2c78a2d
toc_source: inferred
doc_brief: "arXiv:math/0011062v2 [math.DG] 10 Nov 2000 — 3 sections: Front matter; The matrix of functions Σi( bF) ca; The monodromy (in the usual sense)"
---
punctured disc, is conjugate to
S−S+e2πiΛ ∈G.
2) For any t ∈T, the framed connection (∇, V, t ◦g0) has monodromy data (sS−s−1,
sS+s−1, Λ) where s := P −1tP ∈T.
Proof. 1) When continued in a positive sense, Φ0 becomes ΦlPS+P −1M0 on Sectl, which
will become Φ0PS−S+P −1M0 = Φ0PS−S+e2πiΛP −1 on continuing around, back to Sect0.
2) Observe that changing g0 to t ◦g0 corresponds to changing bF to t bFt−1 and so, by 3)
of Theorem 4, the canonical solution Φi changes to tΦit−1, whence the result is clear.
12
P. P. BOALCH
The Monodromy Map.
Combining the maps above we thus obtain a map g∗→
M(A), taking a matrix B to the monodromy data at 0 of the connection d −(A0/z2 +
B/z)dz. The ﬁnal step is to identify the monodromy manifold M(A0) with the Poisson
Lie group G∗. This is motivated by the following simple observation. Let O ⊂g∗be a
generic coadjoint orbit and C ⊂G the conjugacy class e2πiO ⊂G (where O is identiﬁed
with an adjoint orbit using the trace).
Lemma 19. If B ∈O then S−S+e2πiΛ ∈C, where (S+, S−, Λ) ∈M(A0) is the mon-
odromy data at 0 of the connection ∇= d −(A0/z2 + B/z)dz.
Proof. By Lemma 18 the local monodromy of ∇around zero is conjugate to S−S+e2πiΛ.
However ∇has only one other pole in P1: a ﬁrst order pole at ∞(logarithmic/regular
singularity). The connection ∇has residue B at inﬁnity and this implies it has local
monodromy conjugate to e−2πiB (see e.g. [24]). Clearly a simple positive loop around ∞
is a simple negative loop around 0.
Now recall from Lemma 4 that the symplectic leaves of the Poisson Lie group G∗are
obtained by ﬁxing the conjugacy class of b−1
−b+. Thus we are led to the following:
Deﬁnition 20. The isomorphism M(A0) ∼= G∗is deﬁned to be (S+, S−, Λ) 7→(b−, b+, Λ)
where b−= e−πiΛS−1
−, and b+ = e−πiΛS+e2πiΛ, so that b−1
−b+ = S−S+ exp(2πiΛ).
Thus we have completed the last step in the deﬁnition of the monodromy map ν as the
composition
g∗→M(A0)
∼
=
−→M(A0) ∼= G∗.
(This will be streamlined in Section 4.) In summary the above considerations lead us to:
Proposition 21. For each choice of irregular type A0, initial sector and branch of log(z),
the monodromy map is a holomorphic map ν : g∗→G∗such that:
1) Any generic symplectic leaf of g∗maps to a symplectic leaf of G∗,
2) If A0 and the initial sector are chosen such that the permutation matrix P = 1, then
ν is T-equivariant, where T acts on g∗by the coadjoint action and on G∗by the dressing
action, as described in (6).
Remark 22. In [7] we generalised the well-known Atiyah-Bott construction of symplectic
structures on moduli spaces of holomorphic connections on compact Riemann surfaces, to
the case of meromorphic connections with arbitrary order poles. (Holomorphic connec-
tions correspond to complex representations of the fundamental group of the surface—one
needs to incorporate Stokes data in the general meromorphic case.) If the surface has
boundary a Poisson structure is obtained on the moduli space, the symplectic leaves of
which are speciﬁed by ﬁxing monodromy conjugacy classes on each boundary component
(exactly as in the holomorphic case). On specialising to the closed unit disc, this gives
another a priori deﬁnition of the Poisson structure on M(A0).
One can show (as in
[7]) that the monodromy map is Poisson with respect to this Poisson structure. Hence
(by Theorem 1 and the above identiﬁcation M(A0) ∼= G∗) we obtain a gauge theoretic
construction of the standard Poisson Lie group structure on G∗.
STOKES MATRICES AND POISSON LIE GROUPS
13
4. The Monodromy Map is Poisson
The main step in the proof of Theorem 1 is to see that the monodromy map restricts to a
symplectic map between generic symplectic leaves, i.e. that it relates the Kirillov-Kostant
symplectic structure and the analogue (7) on the leaves in G∗.
Thus choose a generic matrix J ∈g (which at this stage only needs to have the property
that no pair of distinct eigenvalues diﬀer by an integer) and let O be the adjoint orbit of
J (which we identify with a coadjoint orbit using the trace and so O inherits a complex
symplectic structure). Let C = exp(2πiO) be the corresponding conjugacy class and let
L = π−1(C ∩G0) ⊂G∗be the symplectic leaf of G∗over C (more precisely each connected
component of L is a symplectic leaf). Take the symplectic form on L to be that given by
formula (7) but divided by 2πi.
Choose an irregular type A0 and initial sector and branch of log(z). (For notational
simplicity we will assume that these are chosen such that the corresponding permutation
matrix P is the identity—the extension to the general case is simple.)
We will now associate the following list of data to a matrix g ∈G:
• Matrices: B := gJg−1 ∈O and Λ := δ(B) ∈t,
• Meromorphic connections on the trivial rank n vector bundle over P1:
∇= d −A,
∇0 = d −A0,
∇∞= d −A∞
where
A =
A0
z2 + B
z

dz,
A0 =
A0
z2 + Λ
z

dz,
A∞= Jdz
z .
• Formal series:
bF ∈G[[z]] such that bF[A0] = A and bF(0) = 1 (see Lemma 14), and similarly:
bH ∈G[[z−1]] such that bH[A∞] = A and bH(∞) = g.
• Fundamental solutions of ∇:
Φ := Φ0 on Sect0,
Ψ := ΦleπiΛ on Sectl (see Deﬁnition 15) and
χ := HzJ on a neighbourhood of ∞slit along d1.
Here the ﬁrst anti-Stokes ray d1 is extended to ∞and the chosen branch of log(z) on
Sect0 is extended to P1 \ d1. The series bH is a formal isomorphism at z = ∞between ∇∞
and ∇and so is a series solution of Hom(∇∞, ∇); a connection with a simple pole at ∞.
This implies bH is actually convergent and deﬁnes a holomorphic map H : P1 \ {0} →G.
(See e.g. [24] for the existence, uniqueness and convergence of bH.) Finally we obtain:
• Monodromy data (b+, b−) ∈G∗and C ∈G relating these fundamental solutions, as
indicated schematically in Figure 1. (For example the arrow χ
C
−→Φ means that if χ is
extended along the arrow then χ = Φ · C in the domain of deﬁnition of Φ.)
The fact that a simple positive loop around 0 is also a simple negative loop around ∞
translates into the important monodromy relation:
b−1
−b+ = Ce2πiJC−1.
(12)
Note that b± only depend on B and not on all of g and that by deﬁnition ν(B) =
(b−, b+, Λ) ∈L ⊂G∗.
14
P. P. BOALCH
Φ
Ψ
d0
dl
dl+1
∞
χ
d1
θ
e2πiJ
b+
b−
C
−θ
0
Figure 1. Conﬁguration in P1
Proposition 23. The restricted monodromy map ν : O →L is a symplectic map.
Proof.
We will now vary the initial matrix g in the procedure above. Note that the
fundamental solutions (and therefore all the monodromy data) will vary holomorphically
with g ([5] Remark 1.8).
Choose X0, Y0 ∈g arbitrarily and suppose we have a two
parameter holomorphic family g(s, t) ∈G with ˙gg−1 = X0 and g′g−1 = Y0 at s = t = 0
(for example g = eX0t+Y0sg0). Generally we will write
˙M = ∂M
∂t and M′ = ∂M
∂s and will
exclusively be interested in the point s = t = 0; this will be tacitly assumed in all the
expressions below.
By deﬁnition ˙B = [X0, B] and B′ = [Y0, B] and the Kirillov-Kostant symplectic struc-
ture on O evaluated on these tangents is:
ωO([X0, B], [Y0, B]) = Tr([X0, Y0]B).
(13)
On the other side, on the leaf L ⊂G∗we have tangents
ν∗( ˙B) = (˙b−, ˙b+, ˙Λ) = (b−Z−, b+Z+, ˙Λ)
where (Z−, Z+) := (b−1
−˙b−, b−1
+ ˙b+) ∈Lie(G∗) (and similarly for ν∗(B′)). The monodromy
relation (12) implies that if we deﬁne X := −˙CC−1 ∈g then the value of the fundamental
vector ﬁeld of X under the right dressing action is ν∗( ˙B), i.e. σp(X) = ν∗( ˙B) where
p := (b−, b+, Λ) ∈G∗. Similarly σp(Y ) = ν∗(B′) with Y := −C′C−1. Thus formula (7)
(after rescaling) says
ωL(ν∗( ˙B), ν∗(B′)) =
1
2πiTr

(b−1
−˙b−−b−1
+ ˙b+)C′C−1
.
(14)
Our task is to show that (13) and (14) are equal. This will be accomplished via the
following intermediate expression:
Lemma 24.
1
2πi
I
∂∆
Tr

˙HH−1∇(H′H−1)

= Tr ([X0, Y0]B)
where ∆⊂P1 is the unit disc {z : |z| ≤1} with its natural orientation and ∇acts in the
adjoint representation: ∇(H′H−1) = d (H′H−1) −[A, H′H−1].
STOKES MATRICES AND POISSON LIE GROUPS
15
Proof.
Recall H is holomorphic on the opposite hemisphere ∆+ = P1 \ {z : |z| < 1}
and that H(w) = g + O(w) where w = z−1. A direct calculation then gives that, on ∆+:
Tr

˙HH−1∇(H′H−1)

= Tr

˙HH−1[B, H′H−1]
 dw
w + O(1)dw
= Tr (X0[B, Y0]) dw
w + O(1)dw.
The lemma now follows immediately from the residue theorem.
□
Remark 25. In other words this says that the map O →bO; B 7→∇|∂∆is symplectic,
where bO is the set of connections on the trivial bundle over the circle ∂∆that have
monodromy in the conjugacy class C.
bO can be naturally identiﬁed with a coadjoint
orbit of the central extension of the loop group of G and so inherits the Kirillov-Kostant
symplectic structure, which is (upto scale):
ωα(∇αφ, ∇αψ) =
1
2πi
I
∂∆
Tr(φ∇αψ).
In our situation α = A|∂∆= dχχ−1 and, since J is ﬁxed, ˙χχ−1 = ˙HH−1. Then it follows
that ˙α = ∇( ˙HH−1) and α′ = ∇(H′H−1).
The strategy now is to re-evaluate the integral in Lemma 24 in terms of the monodromy
data. First note that the integrand is a holomorphic one-form on C∗= P1 \ {0, ∞}, since
both H and ∇are holomorphic there.
Thus (by Cauchy’s theorem) the value of the
integral is independent of the radius of the circle we integrate around: we will calculate
the limit as the radius tends to zero, capitalising on the fact that we know the asymptotics
at 0 (in appropriate sectors) of Φ and Ψ.
Divide the circle ∂∆r (bounding the disc of radius r centred at 0) into two arcs a0
r, al
r by
breaking it at the points pr, qr of intersection with the directions θ and −θ respectively.
(Recall θ was deﬁned to bisect Sect(d1, dl).) a0
r is an arc in a positive sense from qr to pr
and is wholly contained in the supersector d
Sect0 (on which we know Φ ∼bFzΛeQ) and al
r
is a positive arc from pr to qr contained in d
Sectl (on which we know Ψ ∼bFzΛeQeπiΛ).
Deﬁne ϕ to be the holomorphic one-form
ϕ := −Tr

∇( ˙HH−1)H′H−1
on P1 \ {0, ∞}, so (by Stokes theorem and Leibniz)
1
2πi
H
∂∆ϕ appears in Lemma 24.
Lemma 26. On the supersector d
Sect0 we have
ϕ = −df0 + ε0,
f0 = Tr

F −1
0
˙F0Λ′ log0 z + 1
2
˙ΛΛ′(log0 z)2 + Φ−1 ˙ΦC′C−1

where we have continued F0 := Σ0( bF) and log0(z) = log(z) from Sect0 to d
Sect0, and ε0 is
a one-form such that
R
a0r ε0 →0 as r →0. Similarly on d
Sectl we have
ϕ = −dfl+εl, fl = Tr

F −1
l
˙FlΛ′(logl z + πi) + 1
2
˙ΛΛ′(logl z + πi)2 + Ψ−1 ˙Ψ(b−C)′(b−C)−1

16
P. P. BOALCH
where we have continued Fl := Σl( bF) and logl(z) = log(z) from Sectl to d
Sectl, and
R
alr εl →0 as r →0.
Proof.
First we recall (see e.g. [24]) that if ǫ is a holomorphic function on d
Sect0
with asymptotic expansion at 0 a power series ǫ ∼P∞
0 anzn, then
R
a0r ǫdz →0 as r →0.
Now H′H−1 = χ′χ−1 and χ = Φ · C (when χ is extended along C’s arrow) and so
−ϕ = Tr

∇( ˙ΦΦ−1)Φ′Φ−1
+ Tr

∇( ˙ΦΦ−1)ΦC′C−1Φ−1
.
The second term is dTr(Φ−1 ˙ΦC′C−1) by Leibniz and then a direct calculation substituting
the deﬁnition Φ := F0zΛeQ into the ﬁrst term, yields
−ϕ = df0 + Tr

d(F −1 ˙F)F −1F ′ + [F −1F ′, F −1 ˙F]A0 + F −1(F ′ ˙Λ −˙FΛ′)dz
z

where F = F0. Since F0 ∼bF in d
Sect0 it follows that the long expression here is indeed
negligible. This proves the ﬁrst statement and the second is analogous.
□
Thus
H
∂∆r ϕ = (−f0 + fl)

pr
qr+ǫr where ǫr →0 as r →0. If we write vr = log0(pr) then
log0(qr) = logl(qr) = vr −πi and logl(pr) = vr −2πi and we ﬁnd that
I
∂∆r
ϕ = Tr

Φ−1 ˙ΦC′C−1 −Ψ−1 ˙Ψ(b−C)′(b−C)−1 

qr
pr−πi(2vr −πi)Tr( ˙ΛΛ′) + ǫr.
(15)
Lemma 27. We have
Tr

Φ−1 ˙ΦC′C−1 −Ψ−1 ˙Ψ(b−C)′(b−C)−1
(qr) = Tr(b−1
−˙b−C′C−1) + πivrTr ˙ΛΛ′ + ǫr and
Tr

Φ−1 ˙ΦC′C−1 −Ψ−1 ˙Ψ(b−C)′(b−C)−1
(pr) = Tr(b−1
+ ˙b+C′C−1)−πi(vr −πi)Tr ˙ΛΛ′+ǫr
where each ǫr →0 as r →0.
Proof.
Along −θ we have Φ = Ψ · b−. Using this to remove Φ from the left-hand
side of the ﬁrst formula and expanding (b−C)′ yields:
Tr

b−1
−˙b−C′C−1
−Tr

Ψ−1 ˙Ψb′
−b−1
−

.
To deal with the second term here recall that the diagonal part of b−is e−πiΛ so b′
−b−1
−=
−πiΛ′+n−for some constant strictly lower triangular matrix n−. Now Ψ = FleΛ(πi+logl z)eQ
by deﬁnition and so
Tr

Ψ−1 ˙Ψb′
−b−1
−

= −πiTr(F −1
l
˙FlΛ′)+Tr

F −1
l
˙FlzΛeπiΛeQn−e−Qe−πiΛz−Λ
−πivrTr( ˙ΛΛ′).
The ﬁrst two terms on the right here tend to zero as z = qr →0 along −θ (see Lemma
17 for the second term) and so we have established the ﬁrst formula. The second formula
arises similarly (using the fact that Φ = Ψ·b+ along θ) once we note that the monodromy
relation (12) implies (b−C)′(b−C)−1 = (b+C)′(b+C)−1.
□
Substituting these into (15) we happily ﬁnd that the Tr( ˙ΛΛ′) terms cancel, so that
I
∂∆
ϕ
=
lim
r→0
I
∂∆r
ϕ
=
Tr

(b−1
−˙b−−b−1
+ ˙b+)C′C−1
STOKES MATRICES AND POISSON LIE GROUPS
17
thereby completing the proof of Proposition 23.
□
Remark 28. The method of Lemma 31 below can be used to also show that the restricted
monodromy map ν : O →L is injective.
Proof (of Theorem 1).
Let U ⊂g∗be the subset of all matrices having distinct eigenval-
ues mod Z. Thus U is a regular Poisson submanifold of g∗and each of its symplectic leaves
is a coadjoint orbit of the type appearing in Proposition 23. It follows then (using local
Darboux-Weinstein coordinates for example) that ν|U : U →G∗is a Poisson map (where
G∗has its canonical Poisson structure, as deﬁned in Section 2, but multiplied by 2πi).
Now choose arbitrary holomorphic functions f, g on G∗and consider the holomorphic
function
ν∗{f, g}G∗−{ν∗f, ν∗g}g∗
on g∗. We have shown this function vanishes on the dense subset U ⊂g∗and so it vanishes
everywhere.
□
5. Ginzburg-Weinstein Isomorphisms
In this section we will consider the restriction of the monodromy map to the skew-
Hermitian matrices and prove Theorem 2.
We will ﬁx the irregular type A0 to be purely imaginary, so that there are only two
anti-Stokes directions; the two halves of the imaginary axis. We will take Sect0 to be the
sector containing the positive real axis R+ and use the branch of log(z) which is real on
R+. Thus, by convention, on Sect1 (the opposite sector) log(z) has imaginary part −π on
the negative real axis.
In the previous section we explained how to associate monodromy data (b−, b+, Λ, C) ∈
G∗× G to a matrix g ∈G, given a choice of matrix J which has no distinct eigenvalues
diﬀering by an integer. In other words we have deﬁned a map
bν : G × g′′ →G∗× G;
bν(g, J) := (b−, b+, Λ, C).
where g′′ = {J ∈g

 if p̸ = q are eigenvalues of J then p −q /∈Z }. Note that the set of
skew-Hermitian matrices sits inside g′′ and that g′′ is open in g.
Lemma 29. The extended monodromy map bν is equivariant as follows:
bν(g−†, −J†) = (b−†
+ , b−†
−, −Λ, C−†)
where bν(g, J) := (b−, b+, Λ, C). In particular ν(−B†) = (b−†
+ , b−†
−, −Λ) where B = gJg−1,
so that if B is skew-Hermitian then ν(B) ∈K∗⊂G∗.
Proof.
Let i : P1 →P1 denote complex conjugation; z 7→z. If F : U →G is
a smooth map, where U = i(U) ⊂P1 is an open subset invariant under i, then deﬁne
F ι := i∗(F −†) : U →G. Similarly if ∇= d−A is a connection on the trivial rank n vector
bundle over U, deﬁne ∇ι = d −Aι where Aι := −i∗(A†). Since both i and † are anti-
holomorphic, ι takes holomorphic maps/connections to holomorphic maps/connections.
18
P. P. BOALCH
(Similarly for formal power series, meromorphic connections etc.) We will repeatedly use
the (easily veriﬁed) fact that (F[A])ι = F ι[Aι], where the square brackets denote the
gauge action. Note that if A =
  A0
z2 + B
z

dz then Aι =

A0
z2 −B†
z

dz. It follows then that
the list of data associated in Section 4 to (g−†, −J†) is (in terms of the corresponding data
associated to (g, J)):
(−B†, −Λ, ∇ι, (∇0)ι, (∇∞)ι, bF ι, bHι, Φι, Ψι, χι).
The only subtlety here involves the fundamental solution Ψ := Σ1( bF)zΛeQeπiΛ on Sect1.
By deﬁnition the new Ψ is Σ1( bF ι)z−ΛeQe−πiΛ. To see this is Ψι we just need to observe
that on Sect1 we have (zΛ)ι = z−Λe−2πiΛ. The lemma now follows immediately. For ex-
ample, since Φ = Ψb+ on the positive imaginary axis, we have Φι = Ψιbι
+ on the negative
imaginary axis, and b+ is constant so bι
+ = b−†
+ .
□
Remark 30. The involution on the monodromy data is much less attractive when written
in terms of the Stokes matrices; one is thus led to believe that G∗is a more natural
receptacle.
Next we examine the injectivity of ν|k∗.
Lemma 31. 1) For each J ∈g′′ the map bνJ : G →G∗× G; g 7→bν(g, J), is injective.
2) If h ∈G then bν(gh−1, hJh−1) = (b−, b+, Λ, Ch−1) where (b−, b+, Λ, C) := bν(g, J).
3) ν|k∗: k∗→K∗is injective and its derivative is bijective.
Proof.
Part 1) is similar to Theorem 5: Suppose bνJ(g1) = bνJ(g2). We will use
subscripts 1, 2 to denote the corresponding auxiliary data. Thus Φ1, Φ2 denote the corre-
sponding fundamental solutions on Sect0. Consider the holomorphic matrix X := Φ1Φ−1
2 .
X has asymptotic expansion bF1 bF −1
2
on the supersector d
Sect0. On continuation to Sect1,
we ﬁnd X := Ψ1Ψ−1
2 , since (b+)1 = (b+)2. Similarly X is unchanged on return to Sect0,
and on continuation to ∞it becomes χ1χ−1
2 . Thus X has no monodromy around 0 and has
the same asymptotic expansion bF1 bF −1
2
on d
Sect1. Riemann’s removable singularity theo-
rem then implies X is holomorphic across 0 and across ∞(with Taylor expansions bF1 bF −1
2
and bH1 bH−1
2
respectively). Thus X is a matrix of holomorphic functions on P1 and so is
constant. Its value at 0 is bF1(0) bF −1
2 (0) = 1 and its value at ∞is ( bH1 bH−1
2 )

z=∞= g1g−1
2 .
Part 2) is straightforward. For 3) we argue as follows. We have a commutative diagram:
G × g′′
−→
G∗× G × g′′;
(g, J)
7→
(b−, b+, Λ, C, J)
y
y
y
y
g′′
−→
G∗× g′′;
gJg−1
7→
(b−, b+, Λ, CJC−1)
(16)
where (b−, b+, Λ, C) := bν(g, J). The top map is injective by 1). Also 2) implies that the
top map takes ﬁbres of the left map into ﬁbres of the right map (so the bottom map
is well-deﬁned) and moreover distinct ﬁbres go to distinct ﬁbres (so the bottom map is
injective). Now if B = gJg−1 is skew-Hermitian then so is R := CJC−1 by Lemma 29.
The monodromy relation (12) says b−1
−b+ = e2πiR, so we see R is determined by (b−, b+);
STOKES MATRICES AND POISSON LIE GROUPS
19
the unique Hermitian logarithm of b−1
−b+ is 2πiR. Thus restricting the bottom map to
k∗⊂g′′ and ‘forgetting R’ on the right-hand side yields an injective map k∗→G∗. This
is of course the restriction of the monodromy map to k∗.
Finally we must show that ν|k∗is bijective on tangent vectors. First observe the above
argument extends to show that there is an open subset U ⊂g′′ which contains k∗and
on which the monodromy map is injective. (The unique choice of logarithm on the Her-
mitian matrices extends uniquely to matrices suﬃciently close to being Hermitian.) Thus
ν|U : U →G∗is an injective holomorphic map between equi-dimensional complex man-
ifolds. This implies it is biholomorphic onto its image (see e.g. [22] Theorem 2.14). It
follows immediately that dν|k∗is bijective.
□
All that is left is to consider surjectivity and the Poisson structures:
Proof (of Theorem 2).
Choose any point b ∈K∗and let L ⊂K∗be its symplectic leaf
(dressing orbit of K). The fact that we can diagonalise the Hermitian matrix b†b implies
we can choose a diagonal element of L, which we will write as eπiJ (with J diagonal and
purely imaginary). It is straightforward to see that ν|k∗(J) = eπiJ ∈K∗.
Now let O ⊂k∗be the K-coadjoint orbit of J.
By the monodromy relation (12)
and Lemma 29 we deduce ν(O) ⊂L. Thus ν|O is a smooth map between two equi-
dimensional compact connected manifolds. As such it has a well-deﬁned degree which,
since it is injective, is ±1. This implies ν(O) = L since non-surjective maps have degree
zero (c.f. [8]). Thus the monodromy map ν maps k∗onto K∗, as b was arbitrary.
Now we will examine the symplectic structures of O and L. Let B ∈k∗be the skew-
Hermitian matrix with ν(B) = b and choose g ∈K such that B = gJg−1. Thus given
arbitrary X0, Y0 ∈k, Proposition 23 says that
Tr([X0, Y0]B) =
1
2πiTr((Z+ −Z−)Y ) = 1
πImTr(ZY )
where Z = Z+ and the rest of the notation is as in Proposition 23. In other words (recall-
ing Lemma 10) ν|O : O →L is symplectic (if we divide the symplectic form on L by π).
Arguing as for Theorem 1 it follows that ν|k∗is Poisson (provided we multiply the Poisson
structure on K∗by π). Finally since we have also proved the derivative of ν|k∗: k∗→K∗
is bijective we deduce this map is indeed a Poisson diﬀeomorphism.
□
Remark 32. The behaviour of the coadjoint action of the maximal diagonal torus TK of
K under the restricted monodromy map ν|k∗: k∗→K∗follows from Lemma 18 and
Proposition 21: If the irregular type A0 is such that the permutation matrix P = 1 then
TK acts on K∗by the dressing action (6). In general one needs to permute this action as
indicated in Lemma 18.
6.
Kostant’s Non-linear Convexity Theorem and the Theorem of
Duistermaat
Let p be the set of n × n Hermitian matrices and P = exp(p) the set of positive deﬁnite
Hermitian matrices. Multiplying by √−1 identiﬁes p with the skew-Hermitian matrices
20
P. P. BOALCH
k. In turn k ∼= k∗via the trace, so p inherits the standard Poisson structure from k∗.
The symplectic leaves O ⊂p are the Ad(K) orbits, consisting of matrices with the same
n-tuple of eigenvalues. The map taking the diagonal part
δ : p −→Rn
is a moment map for the adjoint action of the (maximal) diagonal torus TK of K.
Schur and Horn proved classically that the set of diagonal entries appearing in a ﬁxed
orbit O is a convex polytope; δ(O) is the convex hull of the Symn orbit of the n-tuple of
eigenvalues of O. Kostant [16] extended this to arbitrary semisimple groups. Subsequently
Atiyah, Guillemin and Sternberg [2, 14] put these results into the very general context
of convexity of the images of moment maps for Hamiltonian torus actions on compact
symplectic manifolds.
Now for the non-linear version: Let C = exp(O) ⊂P be a set of positive deﬁnite
Hermitian matrices with ﬁxed eigenvalues. The Iwasawa projection bδ : G →Rn is the
map
g = kan 7−→log(a),
where kan is the Iwasawa (Gram-Schmidt) decomposition of g ∈G = GLn(C) into the
product of a unitary matrix k and diagonal positive real matrix a and a unipotent upper-
triangular complex matrix n. Clearly C ⊂G. Kostant’s non-linear convexity theorem [16]
says that on C the image of the (non-linear) Iwasawa projection is the same as the convex
polytope appearing above: bδ(C) = δ(O).
What one would like to have is a map η : p →P taking each orbit O to C = exp(O)
and converting δ into bδ—i.e. such that following diagram commutes:
p
δ
−→
Rn
yη

P
bδ
−→
Rn.
(17)
Clearly taking η(X) = eX maps the orbits correctly, but then the diagram does not
commute. However one may ‘twist’ the exponential map appropriately:
Theorem 6 (Duistermaat [12]).
There is a real analytic map ψ : p →K such that for each X ∈p:
1) bδ
 ψ(X)−1 · exp(X) · ψ(X)

= δ(X), and
2) The map φX : k 7→k · ψ(k−1Xk) is a diﬀeomorphism from K onto K.
Duistermaat’s motivation was to reparameterise certain integrals over K, converting
terms involving bδ into terms involving the linear map δ. The proof of the existence of
such maps ψ in [12] is for connected real semisimple groups G (with ﬁnite centre) and
involves an indirect homotopy argument. Our work in the previous sections immediately
gives a new proof (in the case G = GLn(C)); one may take ψ to be the inverse of the
connection matrix C:
Proof (of Theorem 6).
Given X ∈p, let J := X/(πi). Then we have monodromy data
(b−, b+, Λ, C) := bν(1, J) as deﬁned in Section 5, (taking g = 1). By Lemma 29, since J is
STOKES MATRICES AND POISSON LIE GROUPS
21
skew-Hermitian, C is unitary and b−= b−†
+ . The monodromy relation (12) implies
b†b = Ce2XC−1 = h†h
(18)
where b := b+ and h is the Hermitian matrix CeXC−1. Now let h = kan be the Iwasawa
decomposition of h. Clearly h†h = (an)†an and so, from (18), we deduce b = an. Thus
bδ(CeXC−1) = log(a) = log(δ(b)) = πiΛ,
and by deﬁnition Λ = δ(J). Hence if we deﬁne ψ(X) = C−1 we have established 1).
The real analyticity of ψ is clear: it is the restriction of a holomorphic map. Property 2)
is also straightforward: from Lemma 31 we know the map bνJ : K →K∗× K is injective.
Projecting further onto the K factor yields an injective map prK ◦bνJ : K →K (since the
monodromy relation determines the K∗component from the K component). This map is
onto for degree reasons and a diﬀeomorphism since it is the restriction of a biholomorphic
map. Finally from 2) of Lemma 31, observe that φX is just the composition of prK ◦bνJ
with the inversion map K →K.
□
Let us brieﬂy continue the story to motivate Theorem 2. After Duistermaat, the next
step was taken by Lu and Ratiu [18] who gave P a Poisson structure by identifying it
with the Poisson Lie group K∗: The Cartan decomposition G = KP combined with
the Iwasawa decomposition G = KAN identiﬁes P with AN, and in turn K∗∼= AN.
Then the symplectic leaves are the orbits C ⊂P and bδ is a moment map for the dressing
action of the maximal torus TK of K: Kostant’s non-linear convexity theorem may now
be deduced from the Atiyah, Guillemin and Sternberg convexity theorem.
It was conjectured in [18] that there is in fact a TK-equivariant Poisson diﬀeomorphism
k∗∼= K∗.
(So Kostant’s non-linear convexity theorem is reduced to the linear case.)
This was proved explicitly for K = SU(2) by P. Xu and then in general by Ginzburg-
Weinstein [13], building on Duistermaat’s indirect homotopy argument mentioned above.
Theorem 2 here points out that such diﬀeomorphisms arise naturally as monodromy maps
for irregular singular connections on the unit disc.
7. Frobenius Manifolds and Poisson Lie groups
Now we will consider the space U+ of Stokes matrices arising in the theory of Frobe-
nius manifolds. Our aim is to prove Theorem 3 which stated that the standard Poisson
structure on G∗induces the Dubrovin-Ugaglia Poisson structure on U+.
Proof (of Theorem 3).
The space U+ appears by restricting the monodromy map to
the skew-symmetric (complex) matrices, as can be seen from the following:
Lemma 33. The monodromy map ν intertwines the following involutions
ig∗: g∗→g∗;
iG∗: G∗→G∗,
B 7→−BT
(b−, b+, Λ) 7→(bT
+, bT
−, −Λ).
of g∗and G∗. In other words: ν ◦ig∗= iG∗◦ν.
22
P. P. BOALCH
Proof.
This is similar to Lemma 29; just modify the involutions appearing there
to be i(z) = −z, F ι := i∗(F −T), Aι := −i∗(AT), and then the proof goes the same: The
original fundamental solutions Φ, Ψ become Ψι, Φι. (Using the fact that, under ι, the
function zΛ on Sect0 becomes (zΛ)ι = z−Λe−πiΛ on Sectl.) The lemma is now immedi-
ate: for example the relation Ψb+ = Φ along the direction θ implies ΦιbT
+ = Ψι along −θ.□
Thus the map U+֒ →G∗; S 7→(ST, S, 0) identiﬁes U+ with the ﬁxed point set of the
involution iG∗of G∗. (Note that U+ is not embedded as a subgroup.) Let h ⊂g denote
the set of skew-symmetric matrices and identify h∗with h using the trace: B ↔Tr(B · ).
Then Lemma 33 implies the monodromy map restricts to a map
ν|h∗: h∗→U+.
This is generically a local analytic isomorphism and the Dubrovin-Ugaglia Poisson struc-
ture on U+ is characterised by the fact that ν|h∗is a Poisson map for any value of the
irregular type A0.
(The diagonal entries of A0 are the ‘canonical coordinates’ in the
language of Frobenius manifolds.) Thus we have a commutative diagram:
g∗
ν
−→
G∗
x
x
h∗
ν|h∗
−→
U+
where the vertical maps are the inclusions. By Theorem 1 the top map is Poisson and
by deﬁnition the bottom map is Poisson (where g∗, h∗have their standard complex Pois-
son structures, U+ has the Dubrovin-Ugaglia structure and G∗has its standard Poisson
structure, but scaled by 2πi).
Now to complete the proof of the theorem we just need to make the simple observation
that the Poisson structure on h∗is ‘induced’ from that on g∗via the involution ig∗(in the
sense described after the statement of the theorem).
□
For example in the 4 × 4 case Ugaglia’s remarkable explicit description [23] of the
Dubrovin-Ugaglia Poisson structure on U+ is { · , · }DU = πi
2 { · , · } where { · , · } is deter-
mined by the following formulae for its values on coordinate functions:
S :=
 1 u v w
0 1 x y
0 0 1 z
0 0 0 1

{u, z}
= 0
{v, y}
= 2uz −2xw
{w, x}
= 0
{u, v} = 2x −uv
{u, w} = 2y −uw
{x, u} = 2v −xu
{y, u} = 2w −yu
{v, w} = 2z −vw
{v, x} = 2u −vx
{z, v} = 2w −zv
{w, y} = 2u −wy
{w, z} = 2v −wz
{x, y} = 2z −xy
{z, x} = 2y −zx
{y, z} = 2x −yz.
Remark 34. Although our proof is transcendental in nature, the relationship between the
Poisson structures on G∗and U+ is entirely algebraic. Indeed, as a plausibility check for
Theorem 1 of this paper, in [6] we used a computer algebra program (Mathematica) to
derive Ugaglia’s formula above, from the Poisson structure on G∗.
STOKES MATRICES AND POISSON LIE GROUPS
23
References
1. A. Yu. Alekseev and A. Z. Malkin, Symplectic structures associated to Lie-Poisson groups, Comm.
Math. Phys. 162 (1994), no. 1, 147–173.
2. M.F. Atiyah, Convexity and commuting Hamiltonians, Bull. London Math. Soc. 14 (1982), 1–15.
3. D.G. Babbitt and V.S. Varadarajan, Local moduli for meromorphic diﬀerential equations, Ast´erisque
169-170 (1989), 1–217.
4. W. Balser, B.J.L. Braaksma, J.P. Ramis, and Y. Sibuya, Multisummability of formal power series
solutions of linear ordinary diﬀerential equations, Asymptotic Analysis 2 (1991), 27–45.
5. W. Balser, W.B. Jurkat, and D.A. Lutz, Birkhoﬀinvariants and Stokes’ multipliers for meromorphic
linear diﬀerential equations, J. Math. Anal. Appl. 71 (1979), 48–94.
6. P.P. Boalch, Symplectic geometry and isomonodromic deformations, D.Phil. thesis, Oxford Univer-
sity, 1999, (http://www.sissa.it/˜boalch).
7.
, Symplectic manifolds and isomonodromic deformations, Submitted to Adv. in Math., March
2000.
8. R. Bott and L. W. Tu, Diﬀerential forms in algebraic topology, second ed., Graduate Texts in Math-
ematics, vol. 82, Springer Verlag, 1995.
9. C. De Concini, V. G. Kac, and C. Procesi, Quantum coadjoint action, J. Amer. Math. Soc. 5 (1992),
no. 1, 151–189.
10. V. G. Drinfel’d, Quantum groups, Proc. ICM Berkeley, vol. 1, 1986, pp. 798–820.
11. B. Dubrovin, Geometry of 2D topological ﬁeld theories, In: Integrable Systems and Quantum Groups
(M.Francaviglia and S.Greco, eds.), vol. 1620, Springer Lect. Notes Math., 1995, pp. 120–348.
12. J.J. Duistermaat, On the similarity between the Iwasawa projection and the diagonal part, Mem. Soc.
Math. France (1984), no. 15, 129–138.
13. Viktor L. Ginzburg and A. Weinstein, Lie-Poisson structure on some Poisson Lie groups, J. Am.
Math. Soc. 5 (1992), no. 2, 445–453.
14. V. Guillemin and S. Sternberg, Convexity properties of the moment mapping, Invent. Math. 67 (1982),
491–513.
15. W. Jurkat, D. Lutz, and A. Peyerimhoﬀ, Birkhoﬀinvariants and eﬀective calculations for meromor-
phic linear diﬀerential equations 1., J. Math. An. Appl. 53 (1976), 438–470.
16. B. Kostant, On convexity, the Weyl group and the Iwasawa decomposition, Ann. Sci. Ecole Norm.
Sup. (4) 6 (1973), 413–455.
17. M. Loday-Richaud, Stokes phenomenon, multisummability and diﬀerential Galois groups, Ann. Inst.
Fourier 44 (1994), no. 3, 849–906.
18. J-H. Lu and T. Ratiu, On the nonlinear convexity theorem of Kostant, J. Am. Math. Soc. 4 (1991),
no. 2, 349–363.
19. B. Malgrange, Sommation des series divergentes, Exposition. Math. 13 (1995), 163–222.
20. B. Malgrange and J.-P. Ramis, Fonctions multisommables, Ann. Inst. Fourier (Grenoble) 42 (1992),
no. 1-2, 353–368.
21. J. Martinet and J.P. Ramis, Elementary acceleration and multisummability, Ann. Inst. Henri
Poincar´e, Physique Th´eorique 54 (1991), no. 4, 331–401.
22. R.M. Range, Holomorphic functions and integral representations in several complex variables, Grad-
uate Texts in Mathematics, vol. 108, Springer, Berlin, 1986.
23. M. Ugaglia, On a Poisson structure on the space of Stokes matrices, Internat. Math. Res. Notices 9
(1999), 473–493, math.AG/9902045.
24. W. Wasow, Asymptotic expansions for ordinary diﬀerential equations, Wiley Interscience, New York,
1976.
25. N.M.J. Woodhouse, Twistor spaces for the general isomonodromic deformation problem, Preprint,
Oxford University, May 2000 (arXiv:nlin.SI/0007024).
S.I.S.S.A., Via Beirut 2-4, 34014 Trieste, Italy
E-mail address: boalch@sissa.it
