---
doc_id: jensen-nenciu2006a
doc_title: "The Fermi Golden Rule and its Form at Thresholds in Odd Dimensions"
section_id: sec-003-4-continuum-eigenvalues
section_title: "Continuum eigenvalues"
section_number: 4
pages: 15-19
source_pdf: jensen-nenciu2006a.pdf
source_sha256: e99a95b9c1173bf1
toc_source: inferred
doc_brief: "The Fermi Golden Rule and its Form at Thresholds in Odd Dimensions — Let H be a Schr¨odinger operator on a Hilbert space H, such that zero is a non- degenerate threshold eigenvalue of H with"
---
Continuum eigenvalues
While the starting formulae are again (2.9) and (2.14), here we assume that G(z) is uni-
formly bounded and smooth (in the norm topology) in
Da = {z | |z| < a, Im z̸ = 0}
(4.1)
for some a > 0. We use the standard notation, Cn,θ, 0 ≤θ ≤1, n = 0, 1, ... for the
class of functions whose nth derivative is uniformly H¨older continuous of order θ in Da. In
particular, C0,1 is the class of uniformly Lipschitz continuous functions in Da. Suppose
now that G(z) ∈Cn,θ with n + θ > 0. Then for x ∈(−a, a) and ε suﬃciently small one
can deﬁne (recall (2.14))
F±(x, ε) = lim
η↘0 F(x ± iη, ε) = R(x, ε) ± iI(x, ε).
(4.2)
Since for suﬃciently small ε, R(−a, ε) > 0, R(a, ε) < 0, and R(x, ε) is continuous, the
equation
R(x, ε) = 0
(4.3)
has at least one solution in (−a, a). Moreover, from the fact that (see (2.14))
R(x, ε) = εb −x −ε2S(x, ε),
(4.4)
where (uniformly for ε suﬃciently small) S(x, ε) ∈Cn,θ, it is easy to see that any solution
equals εb+O(ε2). In addition, for n+θ < 1 (see also [6, Proposition 12]) any two solutions
x1
0(ε), x2
0(ε) satisfy |x1
0(ε) −x2
0(ε)| ≤Cε
2
1−θ , while for n + θ ≥1 the solution is unique.
Let now x0(ε) be one of the solutions of (4.3) and, as before, deﬁne Γ(ε) by
Γ(ε) = −I(x0(ε), ε).
(4.5)
15
Notice that under our conditions
0 ≤Γ(ε) ≤Cε2.
(4.6)
We are now in a position to formulate the analogue of the ﬁrst part of Theorem 3.7 for
embedded eigenvalues.
Theorem 4.1. Assume that G(z) is in Cn,θ on Da. For suﬃciently small ε we have the
following two results:
(i) Assume n = 0, 0 < θ < 1, and
Γ(ε) ≥Cεγ with 2 ≤γ <
2
1 −θ.
(4.7)
Then we have
|⟨Ψ0, e−itH(ε)Ψ0⟩−e−it(x0(ε)−iΓ(ε))| ≤C
1
1 −θεδ,
(4.8)
where
δ = 2 −γ(1 −θ) > 0.
(4.9)
(ii) For n + θ ≥1 we have
|⟨Ψ0, e−itH(ε)Ψ0⟩−e−it(x0(ε)−iΓ(ε))| ≤C
(
ε2|ln ε|
for n = 0, θ = 1,
ε2
for n + θ > 1.
(4.10)
Proof. The proof is similar to the proof of Theorem
3.7, but somewhat simpler, since
now we assume smoothness in a whole neighborhood of zero, and not just an asymptotic
expansion around zero.
Part (i): Choose in this case (notice that for suﬃciently small ε we have Iε ⊂(−a, a))
Iε = [x0(ε) −Γ(ε)
εδ , x0(ε) + Γ(ε)
εδ ],
(4.11)
and take, as before,
L±(x, ε) = −(x −x0(ε)) ± iI(x0(ε), ε).
(4.12)
Now we estimate directly |F±(x, ε) −L±(x, ε)| on Iε.
Since we have F±(x0(ε), ε) =
L±(x0(ε), ε), from (4.4) and H¨older continuity one has on Iε that
|F±(x, ε) −L±(x, ε)| ≤Cε2|x −x0(ε)|θ
(4.13)
In particular, from (4.7), (4.9), and (4.11), for all x ∈Iε we have
|F±(x, ε) −L±(x, ε)| ≤Cε2
Γ(ε)
εδ
θ
16
≤CΓ(ε)
ε2
Γ(ε)1−θεδθ ≤CΓ(ε)ε2−(1−θ)γ−δθ = CΓ(ε)εδ(1−θ).
(4.14)
Since 0 < δ < 2, 0 < θ < 1, and |L±(x, ε)| ≥Γ(ε), from (4.14) one obtains that for all
x ∈Iε and ε suﬃciently small
|F±(x, ε)| ≥1
2|L±(x, ε)|.
(4.15)
Again we estimate the error when replacing F±(x, ε) with L±(x, ε). From (4.11), (4.13)
and (4.15):

Z
Iε
e−ixt

1
F±(x, ε) −
1
L±(x, ε)

dx

 ≤Cε2
Z
Iε
|x −x0(ε)|θ
(x −x0(ε))2 + Γ(ε)2dx
= Cε2
 1
Γ(ε)
1−θ Z
1
εδ
0
yθ
y2 + 1dy ≤C
ε2
1 −θ
 1
Γ(ε)
1−θ
(4.16)
which together with (4.7) and (4.9) gives

Z
Iε
e−ixt

1
F±(x, ε) −
1
L±(x, ε)

dx

 ≤C
εδ
1 −θ.
(4.17)
On the other hand, as in the proof of Lemma 3.6, we have

Z
R
−
Z
Iε

e−ixt
Γ(ε)
(x −x0(ε))2 + Γ(ε)2dx

 ≤Cεδ.
(4.18)
From the Lorentzian integral (3.61), (4.17), and (3.60) one obtains
|Agε(t) −e−it(x0(ε)−iΓ(ε))| ≤C
εδ
1 −θ,
(4.19)
which together with Hunziker’s argument (see the proof of Theorem 3.7) ﬁnishes the proof
of the ﬁrst part of the theorem.
Part (ii): At ﬁrst sight the proof of the second part seems a bit more delicate, since we
do not impose a lower bound as in (4.7) for Γ(ε). Since for all η > 0, Im F(x ± η, ε)̸ = 0
the idea is to make all the estimates in (2.9) before taking the limit η ↘0. So, consider
F±(x, η, ε) = F(x ± iη, ε) and subsequently (see (4.2), (4.3), (4.5)) R(x, η, ε), I(x, η, ε),
x0(η, ε), Γ(η, ε), L±(x, η, ε). Consider ﬁrst the Lipschitz case, i.e. n = 0, θ = 1. Fix ε
suﬃciently small. By choosing η as small as to assure that
Iη,ε = [x0(η, ε) −Γ(η, ε)
ε2|ln ε|, x0(η, ε) + Γ(η, ε)
ε2|ln ε|] ⊂(−a
2, a
2),
(4.20)
one can mimic closely the estimates in the previous case. The only diﬀerence is that the
integral
R
1
εδ
0
yθ
y2+1dy is replaced with
R
1
ε2|ln ε|
0
y
y2+1dy ≤C|ln ε| and that in (3.60) εδ is replaced
by ε2|ln ε|. One obtains that (uniformly as η ↘0)

 1
2πi
Z
Iη,ε
dx e−ixt
1
F(x + iη, ε) −
1
F(x −iη, ε)

−e−it(x0(η,ε)−iΓ(η,ε))

 ≤Cε2|ln ε|.
(4.21)
17
Taking η ↘0 in (4.21) and using limη↘0 x0(η, ε) = x0(ε) and limη↘0 Γ(η, ε) = Γ(ε), one
obtains
|Agε(t) −e−it(x0(ε)−iΓ(ε))| ≤Cε2|ln ε|,
(4.22)
and again Hunziker’s argument ﬁnishes the proof.
In the last case, namely n + θ > 1, a more careful estimate is nedeed in order to kill
the factor |ln ε|, and we follow the proof of Lemma 3.5 in estimating the error due to the
replace of F±(x, η, ε) with L±(x, η, ε). In this case we take (with a suitably small C)
Iη,ε = [x0(η, ε) −C Γ(η, ε)
ε2
, x0(η, ε) + C Γ(η, ε)
ε2
] ⊂(−a
2, a
2).
(4.23)
In the proof of Lemma 3.5 one then makes the changes necessary to take into account that
here
sup
x∈Iη,ε

 d
dxI(x, η, ε)

 ≤Cε2;
sup
x∈Iη,ε

 d2
dx2 I(x, η, ε)

 ≤Cε2,
|1 + d
dxF±(x0(η, ε), η, ε)| ≤Cε2,
to obtain that

Z
Iη,ε
e−ixt

1
F±(x, η, ε) −
1
L±(x, η, ε)

dx

 ≤Cε2.
(4.24)
The rest of the argument remains unchanged.
Remark 4.2. The regularity properties of G(z) assumed above can be obtained using the
Mourre method. See for example [27] and [2].
Remark 4.3. In the case n + θ ≥1, if actually Γ(ε) = 0, then x0(ε) will be an embedded
eigenvalus, which can be seen as in [27] or [7].
Remark 4.4. Estimates uniform in time on the remainder term in the formula (1.1) for
the survival probability in the non-analytic case can also be obtained from the general
results in [6, 24, 33, 35]. Our estimates improve the previous ones; for example in the
diﬀerentiable case (i.e. n + θ > 1) we have an estimate of order ε2, while all the previous
results we are aware of have only an estimate of order ε. Actually in this case, as it can be
seen from the discussion in [15], our result is optimal in the sense that a better estimate
cannot hold, unless one replaces Ψ0 with a better adapted wave function.
Remark 4.5. Aside from the condition that uniformly on Da, ε∥G(z)∥≤1
2 one can replace
in all estimates leading to Theorem 4.1 ε by ˜ε = ε∥AΨ0∥. This might be important in the
cases when ∥AΨ0∥is very small, see [24].
18
