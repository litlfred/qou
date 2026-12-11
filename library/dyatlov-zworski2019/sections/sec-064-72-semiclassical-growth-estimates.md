---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-064-72-semiclassical-growth-estimates
section_title: "Semiclassical growth estimates"
section_number: 7.2
pages: 440-445
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
7. SEMICLASSICAL GROWTH ESTIMATES
End of proof of Theorem 7.1. 5. We apply the lemma to b = at which
together with (7.1.16) gives
⟨aw
t (x, hD)u0, u0⟩= at(x0, ξ0) + O(h
1
2 ) = 1 + O(h
1
2 ),
again uniformly for 0 < t < α log(1/h). Hence (7.1.14) holds. Using (7.1.13)
we obtain
∥χϕ(P) exp(−itP/h)u0∥2
L2
tx ≥α
2 log 1
h ,
which is (7.1.8) with K(h) = c log(1/h), as needed for (7.1.1).
□
7.2. SEMICLASSICAL GROWTH ESTIMATES
In this section we present local bounds on the resolvent and on the number
of resonances for operators of the form
(7.2.1)
P = P(h) = −h2∆g + V,
where g is a smooth Riemannian metric on Rn satisfying gij −δij ∈C∞
c (Rn)
and V ∈C∞
c (Rn; R). If n is odd global bounds for compact black box per-
turbations were already presented in §4.3. The advantage of the argument
here is that it applies to more general operators and to even dimensions –
see §7.6 for pointers to the literature. We will also use some methods of the
proof in §7.4 devoted to a local semiclassical trace formula for resonances.
THEOREM 7.4. Suppose that P(h) is given by (7.2.1) and that the set of
resonances of PV is denoted Res(P(h)).
If Ω⋐{Re z > 0} then
(7.2.2)
| Res(P(h)) ∩Ω| ≤CΩh−n.
Proof. The proof is based on the characterization of resonances using the
complex scaling method and then comparing the scaled operator Pθ with an
operator ePθ such that ePθ −z is invertible for z ∈Ω.
1. We ﬁrst choose 0 < θ < π/4 such that Ω⋐{arg z > −2θ}. By Theorem
4.38 the resonances of P coincide with the eigenvalues of the scaled operator
Pθ (we recall that Pθ −z is a Fredholm operator for z in a neighbourhood of
Ω). Let χ ∈C∞
c (Rn; R) be equal to 1 on B(0, R2), where R2 will be chosen
suﬃciently large. We then deﬁne
(7.2.3)
ePθ := Pθ −iMχ(hD)χ(x)2χ(hD),
where to deﬁne χ(hD) and χ(x) we identiﬁed Γθ with Rn using (4.5.5).
2. We claim that if M and R2 in the deﬁnition of ePθ are large enough then
(7.2.4)
( ePθ −z)−1 = O(1) : L2(Γθ) →L2(Γθ).
7.2. SEMICLASSICAL GROWTH ESTIMATES
441
To see this we calculate the semiclassical symbol of ePθ (see §E.1.1) using the
identiﬁcation of Γθ with Rn:
Rn ∋x 7−→x + i∂xFθ(x),
where Fθ : Rn →R is a convex function in (4.5.6). We choose Fθ so that
Fθ(x) = 0 for |x| ≤R1 and that Γθ \ BCn(0, 2R1) = e2iθRn. With this
notation the symbol of ePθ, σh( ePθ), is given by



















|ξ|2
g + V (x) −iMχ(x)2χ(ξ)2,
|x| ≤R1,
((I + iF ′′
θ (x))−1ξ) · ((I + iF ′′
θ (x))−1ξ) −iMχ(x)2χ(ξ)2,
R1 ≤|x| ≤2R1,
e−2iθ|ξ|2 −iMχ(x)2χ(ξ)2,
|x| ≥2R1.
3. For z ∈Ω⋐{arg z > −2θ}, 0 < θ < π/4, we have
(7.2.5)
|e−2iθ|ξ|2 −z −iMχ(x)2χ(ξ)2| ≥(1 + |ξ|2)/C.
In fact, the left hand size cannot vanish since cos 2θ |ξ|2 = Re z > 0 implies
sin 2θ |ξ|2 + Im z + Mχ(x)2χ(ξ)2 > sin 2θ |ξ|2 −Re z tan 2θ = 0.
Hence the left hand side of (7.2.5) is bounded from below for ξ in compact
sets. Since for |ξ| →∞the asympotic behaviour is given by |ξ|2, (7.2.5)
holds.
To control σh( ePh) for |x| ≤R1 we choose R2 > R1 so that
|ξ| > R2/2 =⇒|ξ|2
g + V (x) > 1 + max
z∈ΩRe z.
If we also choose M > maxz∈Ω(−Im z) then for z ∈Ωand |x| ≤R1,
||ξ|2
g + V (x) −iMχ(x)2χ(ξ)2 −z| ≥(1 + |ξ|2)/C.
It remains to consider the symbol for R1 ≤|x| ≤2R1, where we assume
that R2 > 2R1. For that we go back to (4.5.16) in the proof of Theorem
4.32. It shows that with η = (I + (F ′′
θ )2)−1ξ, and for R1 ≤|x| ≤R2 (so that
χ(x) = 1),
σh( ePh −z) = |η|2 −|F ′′
θ (x)η|2 −i(2⟨F ′′
θ (x)η, η⟩+ Mχ(ξ)) −z
For |ξ| ≤R2 the term Mχ(ξ)2 = M provides a lower bound. For |ξ| ≥R2
have (note that since F ′′
θ (x) positive semideﬁnite |2⟨F ′′
θ (x)η, η⟩+ Mχ(ξ)| ≥
|2⟨F ′′
θ (x)η, η⟩|)
|σh( ePh −z)| ≥||η|2 −|F ′′
θ (x)η|2 −i(2⟨F ′′
θ (x)η, η⟩| −|z|
≥|ξ|2/C −|z| ≥(1 + |ξ|2)/C,
442
7. SEMICLASSICAL GROWTH ESTIMATES
if R2 is large enough.
We conclude that ePθ −z is elliptic as an element of Ψ2
h(Γθ). Theorem
E.32 then shows that for h suﬃciently small (7.2.4) holds.
4. For z ∈Ωwe can now write
Pθ −z = ( ePθ −z)(I + iM( ePθ −z)−1χ(hD)χ(x)2χ(hD))
=: ( ePθ −z)(I + K(z)),
(7.2.6)
where K(z) ∈Ψcomp
h
.
Using Theorem C.11 we conclude
1
2πi tr
I
z
(ζ −Pθ)−1dζ =
1
2πi tr
I
z
(I + K(ζ))−1K′(ζ)dζ =: mK(z),
where the integral is over a small circle around z, not containing any eigen-
values of Pθ other than possibly z. This means that the eigenvalues of Pθ
coincide with multiplicities with the zeros of det(I + K(z)). (The operator
χ(hD)χ(x)2χ(hD) is of trace class as χ ∈C∞
c (Rn)).
5. Hence the estimate (7.2.2) follows from the estimate on the number of
zeros of
k(z) := det(I + K(z)),
and for that we use Jensen’s formula applied as in (D.1.11):
(7.2.7)
X
z∈Ω
mK(z) ≤C sup
z∈Ω′ log |k(z)| −C log |k(z0)|,
where Ω⋐Ω′ ⋐Re z > 0 where Ω′ is a simply connected open set (for
instance a rectangle) and z0 ∈Ω′. We take Ω′ ⊂{−2θ < arg z < 2π −2θ}
with the property that (7.2.4) holds for z ∈Ω′ and that we can ﬁnd z0 ∈Ω′
with Im z0 > δ > 0. That is certainly possible following the argument in
step 2.
6. To apply (7.2.7) we ﬁrst estimates k(z) from above on Ω′ using (B.5.11):
| log k(z)| ≤∥K(z)∥L1
≤∥( ePθ −z)−1∥∥χ(hD)χ(x)2χ(hD)∥L1
≤C tr

χ(hD)χ(x)2χ(hD)

,
(7.2.8)
where the trace class norm equals to the trace as the operator is positive
semideﬁnite. Pseudodiﬀerential calculus [Zw12, Theorem 4.11] shows that
χ(hD)χ(x)2χ(hD) = c(x, hD), with c ∈S (R2n). Hence,
tr

χ(hD)χ(x)2χ(hD)

=
1
(2πh)n
ZZ
c(x, ξ)dxdξ = O(h−n).
We conclude that
(7.2.9)
log |k(z)| = O(h−n),
z ∈Ω′.
7.2. SEMICLASSICAL GROWTH ESTIMATES
443
7. It remains to obtain a lower bound at some z0 ∈Ω′ and we take z0 with
Im z0 > δ > 0. Arguing as in Step 2 we see that Pθ −z0 is elliptic as an
element of Ψ2
h(Γθ). Hence for h small enough
(7.2.10)
(Pθ −z0)−1 = O(1) : L2(Γθ) →L2(Γθ).
Using (7.2.6) we get
(I + K(z0))−1 = (Pθ −z0)−1( ePθ −z0)
= I −iM(Pθ −z0)−1(χ(hD)χ(x)2χ(hD))
:= I + eK(z0).
Using (7.2.10) and arguing as in Step 5 we see that
log | det(I + eK(z0))| ≤Ch−n.
But that gives,
(7.2.11)
log |k(z0)| = −log | det(I + eK(z0))| ≥−Ch−n.
Inserting this and (7.2.9) into (7.2.7) gives the bound (7.2.2).
□
The next result provides a bound on the cut-oﬀresolvent away from res-
onances. It will be crucial in showing that existence of a localized quasimode
implies existence of a resonance nearby – see §7.3.
THEOREM 7.5 (Exponential resolvent bounds). Suppose that P =
P(h) = −h2∆g + V where V ∈C∞
c (Rn; R) and gij −δij ∈C∞
c (Rn; R). Let
R(z, h) := (P(h) −z)−1, Im z > 0 be the outgoing resolvent which continues
meromorphically to Im z < 0.
Suppose that Ω⋐{Re z > 0}, χ ∈C∞
c (Rn; R) and that h 7→δ(h) is
a positive function. Then there exist constants A = A(Ω) and h0 = h0(Ω)
such that for 0 < h < h0,
∥χR(z, h)χ∥L2→L2 ≤A exp

Ah−n log
1
δ(h)

,
∀z ∈Ω\
[
w∈Res(P(h))
D(w, δ(h)).
(7.2.12)
REMARKS. 1. The proof of Theorem 7.5 combined with the methods of
§4.3 gives the same result for black box Hamiltonians. The assumptions on
P(h) can be weakened further and the bound holds in great generality – see
[TZ98].
2. If P = −∆g +V (or P is a general black box Hamiltonian independent of
h) then considering P(h) := h2P and rescaling provides the bound on the
444
7. FROM QUASIMODES TO RESONANCES
meromorphic continuation of the cut-oﬀresolvent (R(λ) = (P −λ2)):
∥χR(λ)χ|L2→L2 ≤A

exp A|λ|2 log
1
δ(λ)

,
| Re λ| > 1,
λ /∈
[
ζ2∈Res(P)
D(ζ, δ(ζ)).
(7.2.13)
3.
The bound on the number of resonances (7.2.2) shows that the sum
of radii of D(w, δ(h)), w ∈Ω′ ∩Res(P(h)), where Ω⋐Ω′ ⋐{Re z >
0}, is bounded by δ(h)h−n.
Hence if δ(h) = o(hn) we can always ﬁnd
Ω′, (h-independently) close to Ω, such that d(∂Ω′, Res(P(h))) > δ(h). In
particular, the estimate (7.2.12) holds for z ∈∂Ω′.
Proof. 1. Theorem 4.37 shows that for χ ∈C∞
c (B(0, R1)) (where R1 is as
in (4.5.1))
χR(z, h)χ = χ(Pθ −z)−1χ,
and hence the estimate above follows from the estimate on the norm of
(Pθ −z)−1, 0 < θ < π/4, z ∈Ω⋐{arg z > −2θ}.
2. Using (7.2.4) and (7.2.6) we write
∥(Pθ −z)−1∥L2(Γθ)→L2(Γθ) = ∥(I + K(z))−1( ePθ −z)−1∥L2(Γθ)→L2(Γθ)
≤C∥(I + K(z))−1∥L2(Γθ)→L2(Γθ).
To estimate the last norm we recall that K(z) is of trace class and hence we
can apply (B.5.21):
∥(I + K(z))−1∥L2(Γθ)→L2(Γθ) ≤det(I + K(z))−1 det(I + [K(z)∗K(z)]
1
2 ).
As in (7.2.8) we see that
det(I + [K(z)∗K(z)]
1
2 ) ≤C exp(Ch−n).
Hence the estimate (7.2.12) will follow from the corresponding estimate on
det(I + K(z))−1.
3. From (7.2.8), (7.2.11) and (D.1.13) we now obtain that for
z ∈Ω\
[
w∈Res(P(h))
D(w, δ)
we have the bound
∥log | det(I + K(z))| ≥−Ch−n log 1
δ ,
and, as we indicated above, that proves (7.2.12).
□
