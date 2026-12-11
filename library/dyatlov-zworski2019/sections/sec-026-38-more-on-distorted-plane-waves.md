---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-026-38-more-on-distorted-plane-waves
section_title: "More on distorted plane waves"
section_number: 3.8
pages: 165-169
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
165
3.8. MORE ON DISTORTED PLANE WAVES
Distorted plane waves were already deﬁned in (3.7.1) were used to deﬁne
the scattering matrix. Here we will study them further.
We start with an explicit form of Stone’s formula. Its abstract form for
PV given in (B.1.12) follows from general spectral theory but the results of
§3.6 give us an analogue of Theorem 3.4 which was stated for P0 = −∆.
THEOREM 3.47 (Stone’s formula for PV ). Let V ∈L∞
comp(Rn; R).
For λ ∈R \ {0} and ω ∈Sn−1 deﬁne e(λ, ω, x) by (3.6.2):
(3.8.1)
e(λ, ω, x) := e−iλ⟨x,ω⟩−RV (λ)(V e−iλ⟨•,ω⟩)(x).
Then
(3.8.2)
e(λ, x, ω) = e(−λ, x, ω),
and
(3.8.3) RV (λ, x, y)−RV (−λ, x, y) = i
2
λn−2
(2π)n−1
Z
Sn−1 e(λ, ω, x)e(λ, ω, y)dω.
The Schwartz kernel of spectral measure of PV corresponding to the contin-
uous spectrum is given by
dEλ(λ, x, y) =
Z
Sn−1 e(λ, ω, x)e(λ, ω, y)dω λn−1dλ
(2π)n ,
PV =
K
X
k=1
Ekuj ⊗¯uj +
Z ∞
0
λ2dEλ,
I =
K
X
k=1
uk ⊗¯uk +
Z ∞
0
dEλ,
(3.8.4)
where uk’s are normalized eigenfunctions of PV corresponding to eigenvalues
Ek, EK < Ek−1 ≤· · · ≤E1 ≤0.
INTERPRETATION. The functions deﬁned in (3.8.1) (and earlier in
(3.6.2)) are called distorted plane waves. That is because exp(−iλ⟨ω, x⟩) is
a free plane wave in the sense that its inverse Fourier transform in λ is equal
to 2πδ(t −⟨ω, x⟩) which is a plane wave in the direction of ω: a wave in the
sense of solving the wave equation, (∂2
t −∆)be = 0.
Formula (3.8.3) combined with (B.1.12) provides a description of the
continuous spectral measure of PV in terms of distorted plane waves. As we
will see in Theorem 3.49 the scattering matrix intertwines e(−λ, −•, x) and
e(λ, •, x).
REMARK. The deﬁnition (3.8.1) shows that λ 7→λ
n−1
2 e(λ, ω, x) extends
to a meromorphic family for λ ∈C:
(3.8.5)
λ
n−1
2 e(λ, ω, x) ∈C∞(Rλ × Sn−1
ω
; H2
loc(Rn
x)),
166
3. MORE ON DISTORTED PLANE WAVES
This follows from Theorem 3.23.
When n = 3, then the term Π0 does does not contribute a pole of order
two, λ−2, in (3.8.1) as Π0(V ) = 0 – see Step 1 of the proof of Lemma
3.18. But, due to a possible resonance at 0, we may have a singularity λ−1
canceled by λ
n−1
3
= λ.
For n ≥5 there is Π0(V ) may not be zero and hence we may have a
pole λ−2. Since n−1
2
≥2 it is cancelled by λ
n−1
2
and λ 7→λ
n−1
2 e(λ, ω, x) is
smooth.
Proof of Theorem 3.47. 1. To see (3.8.2) we note that self-adjointness of PV
shows that for Im λ > 0, RV (λ)∗= RV (−¯λ). Combining this with (3.2.4)
we obtain
RV (λ)¯u = RV (λ)∗u = RV (−¯λ)u,
and this remains valid for λ ∈R and u ∈L2
comp. Hence, for λ ∈R,
e(λ, ω, x) = eiλ⟨x,ω⟩−RV (λ)

V eiλ⟨x,ω⟩

= eiλ⟨x,ω⟩−RV (−λ)

V eiλ⟨x,ω⟩
= e(−λ, ω, x).
2. We now note that (3.8.3) is equivalent to
(3.8.6)
⟨(RV (λ) −RV (−λ))ϕ, ϕ⟩= i
2
λn−2
(2π)n−1
Z
Sn−1

Z
Rn e(λ, ω, x)ϕ(x)dx

2
dω,
for any ϕ ∈C∞
c (Rn).
For Im λ < 0, RV (−λ)∗= RV (¯λ) and hence by analytic continuation,
(3.8.7)
⟨RV (−λ)ϕ, ϕ⟩= ⟨ϕ, RV (¯λ)ϕ⟩,
λ ∈C.
If supp ϕ ⊂BR := B(0, R) then, using (3.8.7) and (PV −λ2)RV (±λ)ϕ =
ϕ, we obtain
⟨(RV (λ) −RV (−λ))ϕ, ϕ⟩= ⟨RV (λ)ϕ, ϕ⟩−⟨ϕ, RV (λ)ϕ⟩
= ⟨RV (λ)ϕ, ϕ⟩L2(BR) −⟨ϕ, RV (λ)ϕ⟩L2(BR)
= ⟨RV (λ)ϕ, (PV −λ2)RV (λ)ϕ⟩L2(BR)
−⟨(PV −λ2)RV (λ)ϕ, RV (λ)ϕ⟩L2(BR)
= ⟨∆RV (λ)ϕ, RV (λ)ϕ⟩L2(BR)
−⟨RV (λ)ϕ, ∆RV (λ)ϕ⟩L2(BR).
3.8. MORE ON DISTORTED PLANE WAVES
167
3. Since RV (λ)ϕ(x) ∈C∞(Rn\supp V ) we can apply Green’s formula which
shows that the left hand side of (3.8.6) is equal to
2i Im
Z
∂B(0,R)
∂r [RV (λ)ϕ] (y)RV (λ)ϕ(y)dS(y),
(3.8.8)
where dS(y) is the standard measure on the sphere ∂B(0, R).
Hence we need to ﬁnd asymptotics of the resolvent kernels. The answer
is given in the following analogue of (3.1.20):
LEMMA 3.48. Suppose that V ∈L∞
comp(Rn; R) and λ ∈R \ {0}.
For
y ∈Rn we have
(3.8.9)
RV (λ, rω, y) = eiλr
r
n−1
2
λ
n−3
2 cne(λ, y, ω) + O(r−n+1
2 ),
r →∞,
cn = 1
4π
 1
2πi
 1
2 (n−3)
,
with a full (diﬀerentiable) expansion in powers of 1/r valid uniformly for y
in compact subsets of Rn.
Proof. 1. We recall that
RV (λ) = R0(λ) −R0(λ)V RV (λ).
Since
RV (λ, rω, y) = RV (λ)(δ(• −y))(rω),
δ(• −y) ∈E′(Rn)
we can apply Theorem 3.5 to see that
λ−n−3
2 c−1
n e−iλrr
n−1
2 RV (λ, rω, y) = e−iλ⟨y,ω⟩
−
Z
Rn e−iλ⟨y′,ω⟩V (y′)RV (λ, y′, y)dy′ + O(r−1),
with a full asymptotic expansion in powers of r.
2. The symmetry of RV (λ, y, y′) (see (3.2.4)) shows that the integral on the
right hand side is equal to RV (λ)(V e−iλ⟨•,ω⟩)(y) which means that the right
hand side is equal to e(λ, y, ω) + O(1/r).
□
4. We complete the proof of (3.8.6), and hence of (3.8.3) by inserting (3.8.9)
into (3.8.8) and letting R →∞. More precisely,
r∂r [RV (λ)ϕ] (Rω)RV (λ)ϕ(Rω) =
i|cn|2R−n+2λn−2

Z
Rn e(λ, ω, y)ϕ(y)dy

2
+ O(R−n+1).
168
3. MORE ON DISTORTED PLANE WAVES
Hence the integral in (3.8.8) is equal to
2i|cn|2λn−2
Z
Sn−1

Z
Rn e(λ, ω, y)ϕ(y)dy

2
dω + O(R−1).
Inserting the value of cn from (3.8.9) and letting R →∞gives (3.8.6) and
that is equivalent to (3.8.3).
5. To obtain (3.8.4) we apply Stone’s formula given in Theorem B.10.
□
The scattering matrix intertwines distorted plane waves:
THEOREM 3.49. In the notation of Theorem 3.47 deﬁne
(3.8.10)
EV (λ)f(ω) :=
Z
Rn e(λ, ω, x)f(x)dx,
f ∈L2
comp(Rn),
EV (λ) : L2
comp(Rn) →L2(Sn−1). Then,
(3.8.11)
EV (λ) = S(λ)JEV (−λ)
where S(λ) is the scattering matrix and Jf(θ) = f(−θ). In other words,
(3.8.12)
S(λ)e(−λ, −•, x) = e(λ, •, x).
INTERPRETATION. With EV (λ) : L2
comp(Rn) →L2(Sn−1). Theorem
3.47 can be stated as follows:
(3.8.13)
RV (λ) −RV (−λ) = i
2
λn−2
(2π)n−1 EV (¯λ)∗EV (λ),
λ ∈C,
dEλ = λn−1
(2π)n EV (λ)∗EV (λ),
λ > 0.
In fact, using (3.8.2) and (3.8.3) we see that
(3.8.14)
RV (λ) −RV (−λ) = i
2
λn−2
(2π)n−1 EV (−λ)∗EV (−λ),
λ ∈R \ {0},
and changing λ to −λ gives (3.8.13) for λ real once we remember that n is
odd. We then continue both sides meromorphically noting that λ 7→EV (¯λ)∗
is meromorphic.
We can use (3.8.11) to obtain a formula in which the singularities are
“pushed into” the scattering matrix:
RV (λ) −RV (−λ) = i
2
λn−2
(2π)n−1 EV (¯λ)∗S(λ)JEV (−λ),
λ ∈C.
This means that for Im λ < 0, except for S(λ), all the factors on the right
hand side are holomorphic (except for ﬁnitely many poles coming from neg-
ative eigenvalues).
