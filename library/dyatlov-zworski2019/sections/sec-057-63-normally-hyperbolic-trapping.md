---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-057-63-normally-hyperbolic-trapping
section_title: "Normally hyperbolic trapping"
section_number: 6.3
pages: 400-411
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
6. NORMALLY HYPERBOLIC TRAPPING
6.3. NORMALLY HYPERBOLIC TRAPPING
In this section, we consider systems whose trapped trajectories form a nor-
mally hyperbolic set – see the deﬁnition below. This gives a class of exam-
ples with nonempty trapped sets where it is typically impossible to describe
individual resonances yet one can make precise statements about their dis-
tribution. That is due to the ﬁne structure of the trapped set. One setting
where normally hyperbolic sets appear are Kerr(–de Sitter) black holes (see
Exercise 5.16 for a special case). Another comes from molecular dynamics.
The main result of this section is a resonance free strip given in Theo-
rem 6.16.
We work in the setting of Euclidean Schr¨odinger operators (6.0.5) or
asymptotically hyperbolic Laplacians (6.0.6).
To formulate the assump-
tions on the trapped set, we use the material of §6.1, in particular the sets
Γ±
J , KJ ⊂T ∗M deﬁned in (6.1.4) using the Hamiltonian ﬂow etHp (here
M = Rn in the Euclidean case).
Assume that
(6.3.1)
[α′, β′] ⊂(α, β) ⊂(0, ∞)
are such that:
(A1) Γ±
(α,β) ⊂T ∗M are C∞orientable hypersurfaces intersecting trans-
versely, that is
T(x,ξ)(T ∗M) = T(x,ξ)Γ+
(α,β) + T(x,ξ)Γ−
(α,β)
for all (x, ξ) ∈K(α,β);
(A2) K(α,β) is symplectic, that is the restriction ω|TK(α,β) is a nondegenerate
2-form, where ω is the standard symplectic form on T ∗M.
We next want to make a hyperbolicity assumption on the ﬂow near the
trapped set. Roughly speaking, it states that every Hamiltonian trajectory
in p−1([α′, β′]) converges exponentially fast to Γ± as t →±∞. However, it
is more convenient to use the linearization of the ﬂow. By (A1), there exist
deﬁning functions ϕ± of Γ± in some open set
U ⊂p−1((α, β)),
K[α′,β′] ⊂U,
namely
ϕ± ∈C∞(U; R);
(6.3.2)
{ϕ± = 0} = Γ± ∩U;
(6.3.3)
dϕ±̸ = 0
on Γ± ∩U.
(6.3.4)
Note that for (x, ξ) ∈Γ±∩U, T(x,ξ)Γ± is the kernel of dϕ±(x, ξ). Therefore,
for each
(x, ξ) ∈K ∩U,
v ∈T(x,ξ)(T ∗M),
6.3. NORMALLY HYPERBOLIC TRAPPING
401
the quantity |⟨dϕ±(x, ξ), v⟩| measures the distance from v to T(x,ξ)Γ±. The
distance from the propagated vector detHp(x, ξ)v to TetHp(x,ξ)Γ± is given by
the quantity
(6.3.5)
|⟨dϕ±(etHp(x, ξ)), detHp(x, ξ)v⟩| = |⟨d(ϕ± ◦etHp)(x, ξ), v⟩|.
Since Γ± are invariant under the ﬂow etHp and ϕ±|Γ± = 0, we also have
ϕ± ◦etHp|Γ± = 0. Hence (6.3.4) shows that d(ϕ± ◦etHp)(x, ξ) is a is a non-
zero multiple of dϕ±(x, ξ) and it makes sense to divide these vectors by each
other. At t = 0 the multiple is equal to 1 which means that
(6.3.6)
d(ϕ± ◦e±tHp)(x, ξ)
dϕ±(x, ξ)
> 0.
The following assumption says that (6.3.5) decays exponentially as t →±∞:
(A3) There exist constants C, ν > 0 such that for all (x, ξ) ∈K ∩U,
(6.3.7)
d(ϕ± ◦e±tHp)(x, ξ)
dϕ±(x, ξ)
≤Ce−νt,
t ≥0.
It is easy to see that the constant ν in assumption (A3) is independent of
the choice of the deﬁning functions ϕ±. Deﬁne the minimal expansion rate
νmin > 0
as the supremum of all values of ν for which there exists a constant C such
that (6.3.7) holds.
DEFINITION 6.15. We say that the trapping is normally hyperbolic
near p−1([α′, β′]) if (A1), (A2) and (A3) hold for some α, β satisfying (6.3.1).
REMARKS. 1. For normally hyperbolic trapped sets, we have the follow-
ing stable/unstable decomposition:
(6.3.8)
T(x,ξ)(T ∗M) = T(x,ξ)K ⊕E+(x, ξ) ⊕E−(x, ξ),
(x, ξ) ∈K[α′,β′],
where E±(x, ξ) are spanned by the Hamiltonian vector ﬁelds of ϕ±:
E±(x, ξ) := RHϕ±,
T(x,ξ)Γ± = T(x,ξ)K ⊕E±(x, ξ).
Since the ﬂow etHp consists of symplectomorphisms,
(6.3.9)
v = Hϕ±(x, ξ) =⇒detHp(x, ξ)v = Hϕ±◦e−tHp(etHp(x, ξ)).
(See [Zw12, Theorem 2.10].) Since K is invariant under the ﬂow it follows
that the decomposition (6.3.8) is also invariant.
The diﬀerential of etHp expands vectors in E+ and contracts vectors in
E−: for some ν > 0
(6.3.10)
|detHp(x, ξ)v| ≤Ce−ν|t||v|,
v ∈E±(x, ξ),
∓t ≥0.
402
6. NORMALLY HYPERBOLIC TRAPPING
x
V (x)
1
x
ξ
Γ+
Γ−
Γ−
Γ+
K
Figure 6.2. A barrier-top potential and the corresponding phase space
dynamics, with the sets Γ±
[1−δ,1+δ] shown by solid lines.
In fact, in the notation of (6.3.9), the bound (6.3.7) gives
|detHp(x, ξ)v|
|v|
=

Hϕ±◦e−tHp(etHp(x, ξ))

|Hϕ±(etHp(x, ξ))|
· |Hϕ±(etHp(x, ξ))|
|Hϕ±(x, ξ)|
≤
max
(y,η)∈K∩U

d(ϕ± ◦e−tHp)(y, η)
dϕ±(y, η)

 · maxK∩U |Hϕ±|
minK∩U |Hϕ±|
≤Ce−ν|t|,
∓t ≥0.
The properties (6.3.8), (6.3.10), with E± of possibly higher dimensions, de-
ﬁne a more general concept of normally hyperbolic trapping where Γ± need
not be smooth, see Nonnenmacher–Zworski [NZ15] and the references there.
2. Under an additional assumption, called r-normal hyperbolicity (roughly
speaking, the expansion rates in the directions transversal to K are more
than r-fold bigger than the expansion rates along K, here r ≥1), normally
hyperbolic structures are stable under smooth perturbations of the sym-
bol p, with the resulting submanifolds Γ± of class Cr – see Hirsch–Pugh–
Shub [HPS77]. For r-normally hyperbolic trapped sets under additional
pinching conditions there exist bands of resonances with a Weyl law in the
ﬁrst band – see Dyatlov [Dy15a, Dy16]. Such band structures are also
known for Pollicott–Ruelle resonances of contact Anosov ﬂows where the
trapping is also normally hyperbolic – see Faure–Tsujii [FT13].
6.3. NORMALLY HYPERBOLIC TRAPPING
403
EXAMPLES. 1. Consider the Schr¨odinger operator (6.0.1) on R such that
the potential V ∈C∞
c (R; R) has the following properties:
V (0) = 1,
V ′(0) = 0,
V ′′(0) < 0,
V (x) < 1
for x̸ = 0.
See Figure 6.2. The trapping is normally hyperbolic for energies in [1−δ, 1+
δ], if δ > 0 is small enough. In fact, the sets Γ±
[1−δ,1+δ] and K[1−δ,1+δ] are
given by
Γ±
[1−δ,1+δ] = {ξ = ± sgn(x)
p
1 −V (x)},
K[1−δ,1+δ] = {(0, 0)}.
Since V (x) = 1−1
2|V ′′(0)|x2 +O(x3), the deﬁning functions of Γ±
[1−δ,1+δ] are
smooth (we take the positive square root).
Note that Γ±
E = ∅for 0 < |E −1| ≤δ and that we can take
ϕ±(x, ξ) = ξ ∓sgn(x)
p
1 −V (x).
Since p = ϕ+ϕ−+ 1, we ﬁnd
Hpϕ± = ∓{ϕ+, ϕ−}ϕ±;
{ϕ+, ϕ−}|(0,0) =
p
−2V ′′(0).
We see that (6.3.7) is satisﬁed, and
νmin =
p
−2V ′′(0).
2. Consider the operator (6.0.6) where the manifold (M, g) is the hyperbolic
cylinder studied in (5.1.4). Denote by ξ, η the momenta corresponding to
the coordinates v, θ, then
p = ξ2 +
η2
cosh2 v.
The incoming/outgoing tails and the trapped set at positive energies are
Γ±
(0,∞) = {ξ = ±|η| tanh v, η̸ = 0},
K(0,∞) = {v = ξ = 0,
η̸ = 0}.
Consider the following deﬁning functions of Γ±:
ϕ± = ξ ∓|η| tanh v.
Since p = ϕ+ϕ−+ η2 and {η2, ϕ±} = 0, we have
Hpϕ± = ∓{ϕ+, ϕ−}ϕ±;
{ϕ+, ϕ−}|K(0,∞) = 2√p.
We see that (6.3.7) is satisﬁed on p−1((α, β)) for α > 0, and
νmin = 2√α.
We now state the main result of this section, which is a resonance free
strip of width just below νmin/2:
404
6. NORMALLY HYPERBOLIC TRAPPING
THEOREM 6.16 (Spectral gap for normally hyperbolic trapping).
Assume that the operator P is given by (6.0.5) or (6.0.6) and has normally
hyperbolic trapping near p−1([α′, β′]). Fix ε, C0 > 0, χ ∈C∞
c (M). Then for
h small enough, the following estimates hold:
∥χR(z, h)χ∥L2→L2 = o(h−2),
z ∈[α′, β′] + ih
h
−νmin
2
+ ε, C0
i
;
(6.3.11)
∥χR(z, h)χ∥L2→L2 ≤C log(1/h)
h
,
z ∈[α′, β′].
(6.3.12)
REMARKS. 1. The estimate (6.3.12) is optimal as shown by Theorem 7.1
in the following chapter.
2. The proof of Theorem 6.16 in fact gives bounds of the form (6.3.11) on
the inverse of the complex scaled operator Pθ −z (in the Euclidean setting)
or the modiﬁed Laplacian eP(z) (in the asymptotically hyperbolic setting) –
see (6.3.26) and (6.3.28) below.
The starting point of the proof of Theorem 6.16 is the following con-
struction of deﬁning functions of Γ± adapted to the ﬂow:
LEMMA 6.17 (Adapted deﬁning functions). Fix ε > 0 and let the
assumptions (A1)–(A3) above hold. Then there exists a neighbourhood U ⊂
T ∗M of K[α′,β′] and functions ϕ± satisfying (6.3.2)–(6.3.4) such that:
(1) for δ > 0 small enough
(6.3.13)
Uδ := {|ϕ+| < δ, |ϕ−| < δ, p ∈(α′ −δ, β′ + δ)} ⋐U;
(2) there exist c± ∈C∞(U; R) such that
(6.3.14)
Hpϕ± = ∓c±ϕ±,
c± ≥νmin −ε
on U;
(3) {ϕ+, ϕ−} ≥1 in U.
Proof. 1. We show existence of ϕ+, the case of ϕ−being similar. Fix a
function eϕ+ on some neighbourhood U of K[α′,β′] satisfying (6.3.2)–(6.3.4).
We can choose U so that K ∩U is invariant under the ﬂow etHp.
Since Γ+ is invariant under the ﬂow, the function Hp eϕ+ vanishes on Γ+.
Therefore, for some ˜c+ ∈C∞(U; R)
Hp eϕ+ = −˜c+ eϕ+
in U.
In K ∩U we have (recall that eϕ+|K∩U = 0)
∂td(eϕ+ ◦etHp) = d
 (Hp eϕ+) ◦etHp
= −(˜c+ ◦etHp)d(eϕ+ ◦etHp).
Therefore, for all T > 0 we have in K ∩U (recall (6.3.6))
−1
T log d(eϕ+ ◦eTHp)
deϕ+
= ⟨˜c+⟩T := 1
T
Z T
0
˜c+ ◦etHp dt.
6.3. NORMALLY HYPERBOLIC TRAPPING
405
By taking any smooth extension of ˜c+ outside of U the right hand side is
deﬁned in all of U.
2. By (6.3.7) and for T large enough,
(6.3.15)
⟨˜c+⟩T ≥νT −log C
T
> νmin −ε
in K ∩U.
We now solve
Hpf+ = ⟨˜c+⟩T −˜c+
in U
by putting
f+ := 1
T
Z T
0
(T −t)(˜c+ ◦etHp) dt,
f+ ∈C∞(U; R).
3. Now, put
ϕ+ := e−f+ eϕ+.
Then
Hpϕ+ = −c+ϕ+,
c+ = ˜c+ + Hpf+.
From (6.3.15) we obtain
c+ = ⟨˜c+⟩T > νmin −ε
in K ∩U.
Shrinking U, we can make sure that this inequality holds on all of U, and
that gives (6.3.14). By taking δ small enough Uδ is contained in any given
small neighbourhood of K[α′,β′] and hence (6.3.13) holds as well.
4. By assumption (A2), K ∩U is a symplectic submanifold given by ϕ+ =
ϕ−= 0 and hence for v ∈T(x,ξ)K, ω(v, Hϕ±(x, ξ)) = ⟨dϕ±, v⟩= 0. Since
Hϕ±(x, ξ) span a complement of T(x,ξ)K (see (6.3.8)) the symplectic form
has to be non-degenerate on that span:
0̸ = ω(Hϕ+, Hϕ−) = Hϕ+ϕ−= {ϕ+, ϕ−} at (x, ξ) ∈K[α′,β′].
Shrinking U and multiplying ϕ+ by a constant, we obtain {ϕ+, ϕ−} ≥1
in U.
□
We now construct an auxiliary pseudodiﬀerential operator. Fix δ > 0
such that the set Uδ deﬁned in (6.3.13) is compactly contained in U. Take
an operator
Θ+ ∈Ψcomp
h
(M),
Θ∗
+ = Θ+,
σh(Θ+) = ϕ+
in Uδ.
We will henceforth argue in the Euclidean setting (6.0.5), with M = Rn;
at the end of this section, we explain what changes are necessary for the
asymptotically hyperbolic setting. Let Pθ be the complex scaled operator,
see §6.2.1. We choose the constant r1 in (6.2.4) so that U ⊂{r < r1}; then
Pθ = P + O(h∞)Ψ−∞
microlocally in U.
(See Deﬁnition E.29.)
406
6. NORMALLY HYPERBOLIC TRAPPING
The key component of the proof is a bound on Θ+u for quasimodes
u of the operator Pθ −z.
That bound implies that ∥Θ+u∥= O(h)∥u∥
microlocally in Uδ/4 ⊃K[α′,β′] when (Pθ −z)u = 0. That reﬁnes (6.2.14) in
our current setting as we can get closer to Γ+: the symbol σh(Θ+) vanishes
simply on Γ+ rather than being supported away from it.
LEMMA 6.18 (Auxiliary pseudodiﬀerential bound). Assume that
u ∈L2(Rn), (Pθ −z)u = f ∈L2(Rn), and
(6.3.16)
z ∈[α′, β′] + ih

−(νmin −2ε), C0

.
Then for each A ∈Ψcomp
h
(Rn) such that WFh(A) ⊂Uδ/4 (see (6.3.13)),
(6.3.17)
∥AΘ+u∥L2 ≤Ch−1∥f∥L2 + Ch∥u∥L2,
where the constant C is undependent of u, z, h.
REMARK. The region (6.3.16) is larger than the one in (6.3.11), since
νmin is not divided by 2. In fact, under additional assumptions one may
establish a second resonance free strip deeper than the one in (6.3.11) –
see [Dy15a, Dy16] and [B∗16]. It can then be used to obtain resonance
asymptotics in a band – see [Dy15a, Theorem 2].
Proof. 1. Fix an operator
(6.3.18)
Z+ ∈Ψcomp
h
(Rn),
Z∗
+ = Z+,
σh(Z+) = c+
in Uδ.
By (6.3.14), we have for some R+ ∈Ψcomp
h
(Rn),
[Pθ −z, Θ+] = ihZ+Θ+ + h2R+ + O(h∞)Ψ−∞
microlocally in Uδ.
Thus we have microlocally in Uδ
(Pθ −z)Θ+u = Θ+f + ihZ+Θ+u + h2R+u + O(h∞)∥u∥L2.
Therefore, for each B1 ∈Ψcomp
h
(Rn) such that WFh(B1) ⊂Uδ, we have
(6.3.19)
∥B1(Pθ −ihZ+ −z)Θ+u∥L2 ≤C∥f∥L2 + Ch2∥u∥L2.
2. We will apply Lemma E.49, which is a positive commutator estimate,
to the equation (6.3.19) to estimate Θ+u. The part of the right-hand side
localized away from Γ+ will be estimated by Proposition 6.9.
3. We ﬁrst construct the escape function g. Take cutoﬀfunctions
χ1 ∈C∞
c
 (−δ, δ); [0, 1]

,
χ1 = 1
near [−δ/2, δ/2];
χ2 ∈C∞
c
 (α′ −δ, β′ + δ); [0, 1]

,
χ2 = 1
near [α′ −δ/2, β′ + δ/2],
and deﬁne
g = χ1(ϕ+)χ1(ϕ−)χ2(p) ∈C∞
c (Uδ; [0, 1]),
g = 1
in Uδ/2.
6.3. NORMALLY HYPERBOLIC TRAPPING
407
We additionally require that tχ′
1(t) ≤0. Then
Hpg = c−ϕ−χ′
1(ϕ−)χ2(p) ≤0
on U ∩{|ϕ+| ≤δ/2}.
Since U ∩Γ+ = U ∩{ϕ+ = 0}, the closure of {Hpg > 0} is a compact subset
of Uδ \ Γ+. Thus there exists an operator
(6.3.20)
B ∈Ψcomp
h
(Rn),
WFh(B) ⊂Uδ \ Γ+,
Hpg ≤0
in a neighbourhood of T ∗Rn \ ellh(B).
We also ﬁx an operator
B1 ∈Ψcomp
h
(Rn),
WFh(B1) ⊂Uδ,
supp g ⊂ellh(B1).
4. Put P := Pθ −ihZ+ −z. Then by (6.3.14), (6.3.16) and (6.3.18)
σh(h−1 Im P) = −c+ −Im z
h
≤−ε
in Uδ.
Combining this with (6.3.20), we get
Hpg + σh(h−1 Im P)g ≤−εg
in a neighbourhood of T ∗Rn \ ellh(B).
This implies the condition (E.4.29), where k = 2 and we put s =
1
2 for
convenience: the choice of s and the factor ⟨ξ⟩−1 do not matter since our
operators A, B, B1 are compactly microlocalized.
Applying Lemma E.49 to (6.3.19), we obtain the following bound for
each A ∈Ψcomp
h
(Rn) with WFh(A) ⊂Uδ/2:
(6.3.21)
∥AΘ+u∥L2 ≤C∥BΘ+u∥L2 + Ch−1∥f∥L2
+ Ch∥u∥L2 + Ch1/2∥B1Θ+u∥L2
5. We now upgrade the Ch1/2 term in (6.3.21) to Ch as follows. Repeating
the argument in steps 3–4 with δ/2 in place of δ, we see that there exist
B′, B′
1 ∈Ψcomp
h
(Rn) such that
WFh(B′) ⊂Uδ/2 \ Γ+,
WFh(B′
1) ⊂Uδ/2,
and (6.3.21) holds with B, B1 replaced by B′, B′
1 and each A ∈Ψcomp
h
(Rn)
such that WFh(A) ⊂Uδ/4.
Estimating ∥B′
1Θ+u∥L2 by the original esti-
mate (6.3.21), we get
∥AΘ+u∥L2 ≤C∥B′Θ+u∥L2 + Ch1/2∥BΘ+u∥L2
+ Ch−1∥f∥L2 + Ch∥u∥L2.
Finally, by (6.2.14) in Proposition 6.9 (here WFh(BΘ) ∩Γ+ = ∅and same
for B′)
∥B′Θ+u∥L2 + ∥BΘ+u∥L2 ≤Ch−1∥f∥L2 + ChN∥u∥L2.
Combining the latter two estimates, we obtain (6.3.17).
□
408
6. NORMALLY HYPERBOLIC TRAPPING
s
bρ(s)
ρ
−ρ
δ/5
−δ/5
ρ
−ρ
Figure 6.3. The function bρ used in the proof of Lemma 6.19.
The next step is to deduce from (6.3.17) partial regularity of semiclassical
measures associated to O(h2) quasimodes of the operator P −z:
LEMMA 6.19. Consider sequences
(6.3.22)
hj →0,
zj ∈[α′, β′] + ihj

−(νmin −2ε), C0

;
uj ∈L2(Rn),
fj := (Pθ(hj) −zj)uj ∈L2(Rn);
∥uj∥L2(Rn) = 1,
∥fj∥L2(Rn) = O(h2
j)
and assume that uj converges to some measure µ on T ∗Rn in the sense
of (6.2.28).
Then there exists a constant C such that, with Uρ deﬁned
in (6.3.13),
(6.3.23)
µ(Uρ) ≤Cρ,
ρ > 0.
Proof. 1. Fix an operator A ∈Ψcomp
h
(Rn) with WFh(A) ⊂Uδ/4 and A =
I + O(h∞) microlocally near Uδ/5. By Lemma 6.18, we have
∥AΘ+uj∥L2 = O(hj).
Applying (E.3.10) from Theorem E.44 to the operator P := AΘ+, where
σh(AΘ+) = ϕ+ near Uδ/5, we see that there exists a constant C such that
(6.3.24)

Z
T ∗Rn{ϕ+, b} dµ

 ≤C sup |b|
for all b ∈C∞
c (Uδ/5).
By (6.2.14) (see Step 1 of the proof of Theorem 6.11), we also have
(6.3.25)
µ(T ∗Rn \ Γ+
[α′,β′]) = 0.
2. Since ∥uj∥L2 = 1, we have µ(Uρ) ≤1 for all ρ (as follows from (6.2.28) and
the operator norm bound (E.1.55)). Therefore, it suﬃces to prove (6.3.23)
for ρ small enough, in particular for ρ < δ/10.
6.3. NORMALLY HYPERBOLIC TRAPPING
409
Take a function (see Figure 6.3)
bρ ∈C∞
c
 (−δ/5, δ/5); R

,
bρ(s) = s for |s| ≤ρ;
sup |bρ| ≤2ρ,
b′
ρ ≥−20ρ
δ .
We apply (6.3.24) to
b := bρ(ϕ−)χ3(ϕ+)χ4(p)
where
χ3 ∈C∞
c ((−δ/5, δ/5); [0, 1]),
χ3 = 1
near 0;
χ4 ∈C∞
c ((α′ −δ/5, β′ + δ/5); [0, 1]),
χ4 = 1
near [α′, β′].
By (6.3.25) and since b = bρ(ϕ−) near Γ+
[α′,β′] and {ϕ+, ϕ−} ≥1, we have
for some ρ-independent constant C
Cρ ≥
Z
T ∗Rn{ϕ+, bρ(ϕ−)} dµ
=
Z
Uρ
b′
ρ(ϕ−){ϕ+, ϕ−} dµ +
Z
T ∗Rn\Uρ
b′
ρ(ϕ−){ϕ+, ϕ−} dµ
≥µ(Uρ) −Cρ,
proving (6.3.23).
□
We are now ready to prove Theorem 6.16 in the Euclidean setting:
Proof of Theorem 6.16. 1. Without loss of generality we assume that ε is
small. Choose the complex scaled operator Pθ as explained before Lemma 6.18.
We ﬁrst show the bound for small enough h
(6.3.26) ∥(Pθ −z)−1∥L2→L2 = o(h−2),
z ∈[α′, β′] + ih
h
−νmin
2
+ ε, C0
i
and to do this we argue by contradiction.
Hence, assume that (6.3.26) does not hold. Then there exist sequences
hj, zj, uj, fj satisfying (6.3.22) and Im zj ≥hj(−νmin/2 + ε).
By Theo-
rem E.42, we may pass to a subsequence to make uj converge to some
measure µ in the sense of (6.2.28). Passing to a further subsequence, we can
also make sure that (6.2.29) holds, that is,
Re zj →E ∈[α′, β′],
Im zj
hj
→ν ∈
h
−νmin
2
+ ε, C0
i
.
2. By Theorem 6.11, we have for each t ≥0,
(6.3.27)
µ(T ∗Rn \ Γ+
E) = 0,
µ(e−tHp(Uδ)) = e2νtµ(Uδ) > 0.
On the other hand, by (6.3.14) (recall the deﬁnition (6.3.13) of Uδ)
e−tHp(Uδ ∩Γ+
E) ⊂Uδ exp(−(νmin−ε)t),
t ≥0.
410
6. LOGARITHMIC RESONANCE FREE REGIONS
Therefore, by Lemma 6.19
µ(e−tHp(Uδ)) ≤Ce−(νmin−ε)t,
t ≥0.
Since ν ≥−νmin/2 + ε, this contradicts (6.3.27) for suﬃciently large t > 0,
ﬁnishing the proof of (6.3.26).
3. The bound (6.3.11) follows immediately from (6.3.26) as explained in the
proof of Theorem 6.10. Finally, to prove (6.3.12) we use the upper half-plane
bound, ∥R(z, h)∥L2→L2 = d(z, Spec(P))−1 ≤1/ Im z, to obtain
∥χR(z, h)χ∥L2→L2 ≤C
γh,
Im z = γh > 0.
By Lemma D.1 applied to
Ω= [α′, β′] + ih
h
−νmin
2
+ ε, γ
i
we get for γ < νmin/2 −ε, a γ-independent constant C, and z ∈[α′, β′],
∥χR(z, h)χ∥L2→L2 ≤Chθ−2γ−θ,
θ =
νmin/2 −ε
νmin/2 −ε + γ .
Since θ ≥1 −Cγ, we get
∥χR(z, h)χ∥L2→L2 ≤Ch−1−Cγγ−1.
Putting
γ :=
1
log(1/h),
we obtain ∥χR(z, h)χ∥≤Ch−1 log(1/h) for z ∈[α′, β′], proving (6.3.12).
□
REMARK. For the asymptotically hyperbolic case (6.0.6), the proof of
Theorem 6.16 should be modiﬁed as follows. Instead of the complex scaled
operator Pθ −z, we use the modiﬁed Laplacian eP(z) introduced in (6.2.32).
We choose the deﬁning function x1 so that x1 = 1 near U, so that by (6.2.33)
eP(z) = P −z + O(h∞)
microlocally on U.
We replace Proposition 6.9 by Proposition 6.12 and Theorem 6.11 by The-
orem 6.14. Repeating the argument of this section, we obtain the following
bound for s satisfying (6.2.34) with C0 := νmin/2 and z satisfying the con-
dition in (6.3.11):
(6.3.28)
∥eP(z)−1∥¯Hs−1
h
(X)→¯Hs
h(X) = o(h−2).
As in the proof of Theorem 6.13, this implies the cutoﬀbound
(6.3.29)
∥χR(z, h)χ∥Hs−1
h
→Hs
h = o(h−2).
Using the fact that P −z is elliptic at ﬁber inﬁnity similarly to (6.2.25), we
can upgrade (6.3.29) to a bound Hs−2
h
→Hs
h for all s ∈R, in particular
