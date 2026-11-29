---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-023-35-complex-valued-potentials-with-no-resonances
section_title: "Complex valued potentials with no resonances"
section_number: 3.5
pages: 139-141
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
5. Going back to (3.4.10) and (3.4.12) we obtain
sk((V R0(λ)ρ)n+1) ≤C3 exp

C3|λ| −k
1
n−1 /C3

+ C3k−n+1
n .
In particular,
(3.4.15)
sk((V R0(λ)ρ)n+1) ≤



C4 exp(C4|λ|) ,
k ≤C4|λ|n−1
C4k−n+1
n ,
k ≥C4|λ|n−1 .
Returning to (3.4.9) we use (3.4.15) as follows
|H(λ)| ≤
Y
k≤Ck|λ|n−1
exp(C4|λ|)

exp
X
k≥C4|λ|n−1
C4k−(n+1)/n


≤exp(C5|λ|n) ,
which completes the proof.
□
REMARK. The exponent n in (3.4.7) is optimal as shown by the case of
radial potentials. Let V (x) = v(|x|)(R−|x|)0
+, where v is a C2 even function,
and v(R) > 0. Then, see [Zw89a],
(3.4.16)
X
{mR(λ) : |λ| ≤r} = CRrn(1 + o(1)) .
The constant CR and its appearance in (3.4.7) is explained and discussed in
[St06].
3.5. COMPLEX VALUED POTENTIALS WITH NO
RESONANCES
As we have seen in Theorem 2.16 one dimensional complex valued compactly
supported non-zero potentials always have inﬁnitely many resonances with
a counting functions satisfying a nice asymptotic formula. The situation is
dramatically diﬀerent in higher dimensions where complex valued potentials
may have no resonances at all.
THEOREM 3.29 (Complex valued potentials with no resonances).
Let (r, θ, x′) be cylindrical coordinates in Rk+2, where k ≥1 is odd:
x = (x1, x2, x′) ,
x1 = r cos θ ,
x2 = r sin θ ,
x′ ∈Rk .
Suppose that V ∈L∞
comp(Rk+2; C) is of the following form:
V (x) = eiθmW(r, x′) ,
W ∈L∞
comp([0, ∞) × Rk) .
140
3. COMPLEX VALUED POTENTIALS WITH NO RESONANCES
Then, if m̸ = 0, the resolvent RV (λ) is entire in C, that is the operator
−∆+ V has no resonances.
REMARK. We can easily place conditions on W so that
V ∈C∞
c (R2+k; C) .
Before starting the proof we need two simple lemmas
LEMMA 3.30 (Fourier decomposition of the resolvent). Let Πℓbe
the projection onto the ℓ’th Fourier mode:
(3.5.1)
Πℓu(r, θ, x′) := eiℓθ 1
2π
Z 2π
0
u(r, ϕ, x′)e−iℓϕdϕ .
Then for ρ ∈C∞
c (R2+k), ρ = ρ(r, x′), we have
(3.5.2)
∥ΠℓρR0(λ)ρΠℓ∥L2→L2 ≤CeC(Im λ)−
⟨ℓ⟩
,
ℓ∈Z .
Proof. 1. Because we chose ρ to be independent of θ, Πℓcommutes with
ρR0(λ)ρ. Put
u := ρR0(λ)ρΠℓf ,
f ∈L2 .
Then (3.1.12) gives
(3.5.3)
∥u∥H1 ≤CeC(Im λ)−∥f∥L2 .
2. On the other hand
∥u∥2
H1 ≥⟨−∆u, u⟩
=
Z
Rn−2
Z ∞
0
Z 2π
0
(D2
r −(i/r)Dr −∆x′ + ℓ2/r2)u)¯udθrdrdx′
=
Z
Rk
Z ∞
0
Z 2π
0
(|Dru|2 + |Dx′u|2 + ℓ2/r2)u)¯udθrdrdx′
≥⟨(ℓ2/r2)u, u⟩L2 ≥ℓ2∥u∥2
L2/C ,
where the last inequality followed from the fact that r is bounded on the
support of u by maxx∈supp ρ |x| so that ℓ2/r2 ≥ℓ2/C. Combining this with
(3.5.3) proves (3.5.2).
□
The next lemma is an elementary statement about sequences:
LEMMA 3.31 (Two sided sequences). Let {aj}∞
j=−∞be a sequence
satisfying aj →0, j →±∞. Suppose that for some m ∈Z \ {0} and J ∈N
we have the following property: for each j there exists Cj ≥0 such that
(3.5.4)
|aj+m| ≤Cj|aj| ,
and
Cj ≤1 for |j| ≥J,
