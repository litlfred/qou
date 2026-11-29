---
doc_id: arxiv-1609.03550v3
doc_title: "MATHEMATICAL STUDY OF SCATTERING RESONANCES"
section_id: sec-007-22-meromorphic-continuation-and-definition-of-re
section_title: "Meromorphic continuation and definition of resonances"
section_number: 2.2
pages: 16-19
source_pdf: 1609.03550v3.pdf
source_sha256: d9b63faf88f4c84d
toc_source: outline
doc_brief: "MATHEMATICAL STUDY OF SCATTERING RESONANCES — 25 sections: Front matter; Introduction; Motivation from quantum mechanics"
---
PV := −∆+ V where V ∈L∞
comp(R3) is allowed to be complex valued. Since
PV −λ2 = (I + V R0(λ))(P0 −λ2)
(2.12)
the study of (PV −λ2)−1 reduces to the study of I + V R0(λ). For Im λ > 0
\
R0(λ)f(ξ) =
ˆf(ξ)
|ξ|2 −λ2,
where f 7→ˆf is the Fourier transform. This implies that
∥R0(λ)∥L2→L2 =
1
d(λ2, R+) ≤
1
|λ| Im λ,
Im λ > 0.
(2.13)
It follows that
Im λ ≫1 =⇒∥V R0(λ)∥L2→L2 < 1,
and hence
RV (λ) := (PV −λ2)−1
= R0(λ)(I + V R0(λ))−1
(2.14)
is a holomorphic family of operators from L2 to L2 when Im λ ≫1.
SCATTERING RESONANCES
17
We would like to continue RV (λ) as a meromorphic family of operators L2
comp(R3) →
L2
loc(R3). Because of (2.14) and Theorem 1 this follows from the following statement
(I + V R0(λ))−1 : L2
comp(R3) →L2
comp(R3)
is a meromorphic family of operators for λ ∈C.
(2.15)
Strictly speaking, we should really say that this family is a continuation of the holo-
morphic family of inverses deﬁned for Im λ ≫1. By a meromorphic family of operators
λ 7→A(λ) we mean a family which is holomorphic outside a discrete subset of C and
at any point λ0 in that subset we have
A(λ) =
J
X
j=1
Aj
(λ −λ0)j + A0(λ),
(2.16)
where Aj are operators of ﬁnite rank and λ 7→A0(λ) is holomorphic near λ0.
The proof of (2.15) relies on analytic Fredholm theory: suppose that K(λ) : L2 →L2
is a holomorphic family of compact operators for λ ∈C and that (I +K(λ0))−1 : L2 →
L2 exists at some λ0 ∈C. Then
λ 7→(I + K(λ))−1 is a meromorphic family operators for λ ∈C.
(2.17)
(See [DZ, Theorem C.5] for a general statement and a proof.)
It is tempting to apply (2.17) to obtain (2.15) but one immediately notices that
V R0(λ) is not deﬁned on on L2 once Im λ ≤0. To remedy this we introduce ρ ∈C∞
c (R3)
equal to 1 on supp V and write
I + V R0(λ) = (I + V R0(λ)(1 −ρ))(I + V R0(λ)ρ).
We consider this ﬁrst for Im λ ≫1 in which case R0(λ) is bounded on L2. Then
(I + V R0(λ)(1 −ρ))−1 = I −V R0(λ)(1 −ρ)
is a bounded operator L2 →L2 when Im λ > 0 and it continues holomorphically to C
as an operator L2
comp →L2
comp.
For Im λ ≫1, V R0(λ)ρ has small norm and we conclude that
(I + V R0(λ))−1 = (I + V R0(λ)ρ)−1(I −V R0(λ)(1 −ρ)),
(2.18)
is a bounded operator on L2 when Im λ ≫1 and we need to continue it as an operator
L2
comp →L2
comp
Hence to obtain (2.15) we need to show that
(I + V R0(λ)ρ)−1 : L2
comp(R3) →L2
comp(R3) is meromorphic in λ ∈C.
(2.19)
But now we can apply (2.17) with K(λ) := V R0(λ)ρ.
In fact, (2.10) shows that
if supp ρ ⊂B(0, R) then ρR0(λ)ρ : L2 →H1(B(0, R)).
The Rellich–Kondrachov
18
MACIEJ ZWORSKI
Theorem [DZ, Theorem B.3], shows that ρR0(λ)ρ is a compact operator. But then so
is V R0(λ)ρ = V (ρR0(λ)ρ). It follows from (2.17) that
(I + V R0(λ)ρ)−1 : L2(R3) →L2(R3)
is a meromorphic family for λ ∈C.
(2.20)
To obtain (2.15) we need to show that compactness of the support is preserved by
(I + V R0(λ)ρ)−1. To see this let χ ∈C∞
c (Rn) be equal to 1 on supp ρ. We claim that
(I + V R0(λ)ρ)−1χ = χ(I + V R0(λ)ρ)−1.
(2.21)
In fact, this is valid for Im λ ≫1 by expanding the inverse in Neumann series and
then it follows by analytic continuation. From (2.20) and (2.21) we obtain (2.19) which
then gives (2.15).
Combining (2.14) and (2.18) with (2.15) we proved
Theorem 2. The operator RV (λ) deﬁned in (2.14) continues to a meromorphic family
RV (λ) : L2
comp(R3) −→L2
loc(R3),
λ ∈C.
This gives a mathematical deﬁnition of scattering resonances:
Deﬁnition 1. Suppose that V ∈L∞
comp(R3) and that RV (λ) is the scattering resolvent
of Theorem 2. The poles of λ 7→RV (λ) are called scattering resonances of V . If
λ0 is a scattering resonance then, in the notation of (2.16) with A(λ) = R0(λ), the
multiplicity of λ0 is deﬁned as
m(λ0) = dim span

A1(L2
comp), · · · , AJ(L2
comp)
	
.
There are other equivalent deﬁnitions of multiplicity which use the special structure
of Aj’s in the case of a resolvent. For instance for λ0̸ = 0,
m(λ0) = rank A1
= rank
I
λ0
RV (λ)2λdλ,
(2.22)
where the integral is over a small circle containing λ0 but no other pole of RV . The
situation at 0 is more complicated – see [DZ, §3.3] which can serve as an introduction
to general theory of Jensen–Kato [JK79] and Jensen–Nenciu [JN01].
To see the validity of (2.22) we use the equation (P −λ2)RV (λ)f = f, f ∈L2
comp,
to see that near a pole λ0̸ = 0,
RV (λ) =
J
X
j=1
(PV −λ2
0)j−1Πλ0
(λ2 −λ2
0)j
+ A(λ, λ0),
Πλ0 =
1
2πi
I
λ0
RV (λ)2λdλ,
(2.23)
SCATTERING RESONANCES
19
where λ 7→A(λ, λ0) is holomorphic near λ0, (PV −λ2
0)JΠλ0 = 0 and PV −λ2
0 :
Πλ0(L2
comp) →Πλ0(L2
comp) – see [DZ, §3.2,§4.2]. This leads to
Deﬁnition 2. A function u ∈Πλ0(L2
comp(R3)) ⊂L2
loc(R3) is called a generalized reso-
nant state. If (PV −λ2
0)u = 0 then u is called a resonant state. This is equivalent to
u ∈(PV −λ2
0)J−1Πλ0(L2
comp(R3)).
Formula (2.14) and the expansion (2.23) give the following characterization (see [DZ,
Theorem 3.7, Theorem 4.9])
u is a resonant state for a resonance λ0
⇕
∃f ∈L2
comp(R3) u = R0(λ0)f,
(PV −λ2
0)u = 0.
(2.24)
The condition u = R0(λ)f is called the outgoing condition. In §2.6 we will see a more
complicated but much more natural characterization of outgoing states.
When V is real valued then PV is a self-adjoint operator (with the domain given by
H2(R3)). The poles of RV (λ) in Im λ > 0 correspond to negative eigenvalues of PV and
in (2.23) we have J = 1. This of course is consistent with (2.24) since for Im λ0 > 0,
R0(λ0)f ∈L2(R3).
