---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-058-64-logarithmic-resonance-free-regions
section_title: "Logarithmic resonance free regions"
section_number: 6.4
pages: 411-416
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
411
giving the L2 bound (6.3.11). The bound (6.3.12) follows from (6.3.11) as
in the Euclidean case.
6.4. LOGARITHMIC RESONANCE FREE REGIONS
In the Euclidean case we have a semiclassical analogue of the results of §4.6
which provide logarithmic resonance free regions. These are not available
in the asymptotically hyperbolic setting since meromorphic continuation
presented in §5.6 proceeds strip-by-strip. It is an interesting question if the
same results hold in that case, possibly under some stronger assumptions
about the structure of inﬁnity.
The proof of existence of logarithmic resonance free regions uses the
concept of an escape function, that is a function G such that HpG0 > 0 on
the energy surface p−1(E). In §6.2 we used such functions implicitly when
citing propagation of singularities (Theorem E.47) – see Lemma E.48. In
§6.3 the use was more explicit in the use of Lemma E.49.
The simplest example of an escape function is given by the free Laplacian
in which case
p = |ξ|2,
G0(x, ξ) = χ(|ξ|/E)⟨x, ξ⟩,
E > 0,
χ ∈C∞
c ((1
2, 2); [0, 1]),
χ(1) = 1.
Then clearly
HpG0(x, ξ) = 2χ(|ξ|/E)|ξ|2 = 2E2 > 0 on p−1(E).
We now show that we can construct such G under the non-trapping
condition:
LEMMA 6.20 (Construction of an escape function). Suppose that
p(x, ξ) = |ξ|2
g + V (x), where V, gij −δij ∈C∞
c
and gij is positive deﬁnite.
Suppose that at E > 0, KE = ∅. Then for any R > 0 there exists G ∈
C∞
c (T ∗Rn; R) and δ > 0 such that
(6.4.1)
HpG(x, ξ) ≥1 for |p(x, ξ) −E| ≤δ,
|x| ≤R.
REMARK. It is convenient to take compactly supported G in which case
HpG ≥1 can only hold in a compact set. The proof can be modiﬁed to
show that we can construct G ∈S0
1,0(T ∗Rn; R) such that HpG ≥1 is valid
for all (x, ξ) satisfying |p(x, ξ) −E| ≤δ.
Proof. 1. From Proposition 6.3 we know that K[E−3δ,E+3δ] = ∅, for some
δ > 0. Proposition 6.4 then shows that Γ±
[E−3δ,E+3δ] = ∅as well.
Deﬁne
(6.4.2)
Σγ := {(x, ξ) : |p(x, ξ) −E| ≤2γ, |x| ≤R}.
412
6. LOGARITHMIC RESONANCE FREE REGIONS
Since the set Σ2δ, is compact this implies that for any R there exists T =
T(R) such for
(6.4.3)
|x(exp(tHp(x, ξ)))| > R,
|t| ≥T,
(x, ξ) ∈Σ2δ.
2. For ρ = (x, ξ) ∈Σδ we ﬁrst deﬁne Gρ ∈C∞
c (T ∗R), a local escape function
supported in a neighbourhood of the segment
Iρ = {exp(tHp)(ρ) : t ∈[−T, T]} ,
and which satisﬁes HpGρ ≥1 on the part of Iρ lying over
π∗B(0, R) = {(x, ξ) ∈T ∗Rn : |x| ≤R}
3. For that, let Γ be a hypersurface through ρ which is transversal to Hp.
For a neighbourhood Uρ of ρ we deﬁne
Vρ = {exp(t(Uρ ∩Γ)) : t ∈(−T −1, T + 1)}
⊂p−1((E −2δ, E + 2δ)).
If Uρ is suﬃciently small, Vρ is a neighbourhood of Iρ and we can identify
it with the product
Vρ ≃(−T −1, T + 1) × (Uρ ∩Γ),
(x, ξ) := exp(tHp)(m),
(x, ξ) ∈Vρ,
t ∈(−T −1, T + 1),
m ∈Uρ ∩Γ.
In view of (6.4.3)
(((−T −1, −T) ∪(T, T + 1)) × (Uρ ∩Γ))) ∩π∗B(0, R) = ∅.
Now let ϕρ ∈C∞
c (Uρ ∩Γ) be identically 1 near ρ, and let
χT ∈C∞
c ((−T −1, T + 1); [0, 1]),
χT (t) = t,
t ∈[−T, T].
Let also
ψ ∈C∞
c ((E −2δ, E + 2δ), [0, 1]) ,
ψ|[E−δ,E+δ] ≡1
and, using the product coordinates, put
(6.4.4)
Gρ(exp(tHp)(m)) := χT (t)ϕρ(m)ψ(p(m)) ,
Gρ ∈C∞
c (Vρ).
It follows that
(6.4.5)
HpGρ(exp(tHp)(m)) = χ′
T (t)ϕρ(m)ψ(p(m)),
satisﬁes
HpGρ = 1 on Vρ ∩{|x| < R}.
4. Since Σδ (see (6.4.2)) is compact, applying the previous argument for
every ρ ∈Σδ gives a Uρ, and a Vρ ⊂Uρ on which ϕρ = 1. Since {Vρ : ρ ∈Σδ}
6.4. LOGARITHMIC RESONANCE FREE REGIONS
413
covers the compact set Σδ, we can pass to a ﬁnite subcover, {Vρj :
j =
1, . . . , N}. We let
(6.4.6)
G =
N
X
j=1
Gρj.
The construction of Gρj’s now shows that
HpG(x, ξ) ≥1 ,
(x, ξ) ∈Σδ,
G ∈C∞
c (T ∗Rn),
(6.4.7)
concluding the proof.
□
We will now use the function G constructed in Lemma 6.20 to prove
THEOREM 6.21 (Logarithmic resonance free regions for non-trap-
ping perturbations). Suppose that P is given by (6.0.5) and that for some
E > 0 the trapped set at energy E deﬁned by in Deﬁnition 6.1 is empty:
KE = ∅.
Then there exists δ > 0 such that for each M > 0 there exists hM > 0 so
that for 0 < h < hM,
(6.4.8)
Res(P) ∩([E −δ, E + δ] −i[0, Mh log(1/h)]) = ∅.
In addition, we have a bound on the truncated resolvent: for χ ∈C∞
c (Rn),
(6.4.9)
∥χR(z, h)χ∥L2→L2 ≤C exp(C| Im z|/h)
h
,
z ∈[E −δ, E + δ] −i[0, Mh log(1/h)], 0 < h < hM.
REMARKS. 1. The idea of the proof is to conjugate the operator Pθ by
an exponential weight to deﬁne
e−t Oph(G)/hPθet Oph(G)/h = Pθ −it Oph(HRe pθG)
+ t Oph(HIm pθG) + O(t2)H2
h→L2,
with t = 2Mh log(1/h).
For z ∈[E −δ, E + δ] −i[0, Mh log(1/h)] the
properties of G constructed in Lemma 6.20 show that
Im σ

e−t Oph(G)/h(Pθ −z)et Oph(G)/h
≤0.
Hence we can apply propagation of singularities as in the proof of Proposi-
tion 6.12 to obtain a bound on the resolvent. For a toy model case of this
argument see Exercise E.28.
2. One can show invertibility of e−t Oph(G)/h(Pθ −z)et Oph(G)/h by estimating
the imaginary and real parts directly (analogously to the positive commu-
tator method used in the proof of Theorem E.47) – see [SZ07a, §4]. Here
we opted for a quicker hybrid approach.
414
6. LOGARITHMIC RESONANCE FREE REGIONS
Proof of Theorem 6.21. 1. Let G ∈C∞
c (T ∗Rn; R) be given by Lemma 6.20.
For t ∈R deﬁne the operator
Pθ(t) := e−t Oph(G)/hPθet Oph(G)/h : H2
h(Rn) →L2(Rn)
The operator Oph(G) is bounded (uniformly in h) on Hs
h(Rn) for any s and
hence
(6.4.10)
et Oph(G)/h = O(eC|t|/h) : Hs
h(Rn) →Hs
h(Rn).
Using the notation adA B := [A, B] and the identity eadAB = eABe−A,
Taylor’s formula shows that for any N ≥1,
Pθ(t) =
N
X
k=1
(−1)k
k!
(t/h)k adk
Oph(G) Pθ
+ (−1)N+1tN+1
N!hN+1
Z 1
0
(1 −τ)N 
e−tτ Oph(G)/h adN+1
Oph(G) Pθetτ Oph(G)/h
dτ.
Symbolic calculus gives,
adk
Oph(G) Pθ ∈hkΨcomp
h
(Rn),
k ≥1.
Also, in view of (6.4.10), for τ ∈[0, 1]
e−tτ Oph(G)/h 
adN+1
Oph(G) Pθ

etτ Oph(G)/h = O(hN+1e2C|t|/h)Hr
h→Hs
h,
for any r and s.
Since we can take N arbitrarily large, we see that for t satisfying
(6.4.11)
|t| ≤M1h log(1/h)
and any r and s we have
(6.4.12)
Pθ(t) = Pθ −(t/h) adOph(G) Pθ + e(t),
e(t) = O(t2)Hs
h→Hr
h.
2. We deﬁne the family of operators depending smoothly on t ∈R
ePθ(t) := Pθ −(t/h) adOph(G) Pθ ∈Ψ2
h(Rn),
Pθ(t) = ePθ(t) + e(t).
Let epθ(t) be the principal symbol of ePθ(t). Then for z ∈C
(6.4.13)
Re(epθ(t) −z) = Re pθ + tHIm pθG −Re z,
Im(epθ(t) −z) = Im pθ −tHRe pθG −Im z.
We now relate the parameters in the constructions of Pθ and G: we take
R := 2r1 in (6.4.1). Then there exists ε > 0 such that for
(6.4.14)
Re z ∈[E −δ, E + δ],
0 ≤−2 Im z ≤t ≤ε
the symbol epθ(t) −z has the following properties (see Deﬁnition E.31 for
ellh(•)):
6.4. LOGARITHMIC RESONANCE FREE REGIONS
415
(1) Im(epθ(t) −z) ≤0 near the characteristic set
{⟨ξ⟩−2(epθ(t) −z) = 0} = T
∗Rn \ ellh( ePθ(t) −z);
(2) for each (x, ξ) ∈T
∗Rn, there exists T ≥0 such that ϕ−T (x, ξ) ∈
ellh( ePθ(t) −z), where ϕ−T := exp(−T⟨ξ⟩−1HRe epθ(t)).
Indeed, for t = 0 (and thus Im z = 0) these follow from Lemma 6.8 and (6.2.16).
In the latter statement we used that Γ+
[E−δ,E+δ] = ∅recalled in Step 1.
To deduce from here the case t > 0 we ﬁrst note that by Lemma 6.8 for
Re z ∈[E −δ, E + δ]
{⟨ξ⟩−2(pθ −Re z) = 0} ⊂{|x| < 2r1} ∩p−1(Re z),
HRe pθG = HpG
on
{⟨ξ⟩−2(pθ −Re z) = 0}.
Thus by Lemma 6.20 we have
HRe pθG ≥1
on
{⟨ξ⟩−2(pθ −Re z) = 0}.
Since epθ −z = pθ −Re z + O(ε), for ε small enough each point (x, ξ) in
{⟨ξ⟩−2(epθ −z) = 0} is close to the set {⟨ξ⟩−2(pθ −Re z) = 0}, which implies
HRe pθG(x, ξ) ≥1
2. Since t
2 + Im z ≥0 we obtain property (1) above.
For property (2) it suﬃces to use that HRe epθ(t) = HRe pθ +O(ε) and thus
ϕ−T (x, ξ) = exp(−T⟨ξ⟩−1HRe pθ)(x, ξ) + O(ε).
3.
Using properties (1)–(2) above, the elliptic estimate (Theorem E.33),
and propagation of singularities (Theorem E.47) similarly to Steps 2–3 of
the proof of Proposition 6.9 we get the following: for z, t satisfying (6.4.14)
and all u ∈C∞(Rn) ∩L2(Rn) we have
(6.4.15)
∥u∥L2 ≤Ch−1∥( ePθ(t) −z)u∥L2 + O(h∞)∥u∥L2
where the constants are uniform in z, t.
We now put t = ¯t := 2Mh log(1/h) and assume that
z ∈[E −δ, E + δ] −i[0, Mh log(1/h)].
Applying (6.4.15) and using (6.4.12) we see that
(6.4.16)
∥u∥L2 ≤Ch−1∥(Pθ(¯t) −z)u∥L2 + O(h log2(1/h))∥u∥L2.
For h small enough we can absorb the O(h log2(1/h)) term into the left-hand
side, which gives invertivibility of
Pθ(¯t) −z : H2(Rn) →L2(Rn).
