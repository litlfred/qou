---
doc_id: jensen-nenciu2006a
doc_title: "The Fermi Golden Rule and its Form at Thresholds in Odd Dimensions"
section_id: sec-004-5-examples
section_title: "Examples"
section_number: 5
pages: 19-21
source_pdf: jensen-nenciu2006a.pdf
source_sha256: e99a95b9c1173bf1
toc_source: inferred
doc_brief: "The Fermi Golden Rule and its Form at Thresholds in Odd Dimensions — Let H be a Schr¨odinger operator on a Hilbert space H, such that zero is a non- degenerate threshold eigenvalue of H with"
---
Examples
As examples we consider one and two channel Schr¨odinger operators in odd dimensions. We
shall restrict ourselves to the “physical” dimensions one and three. In the three dimensional
case we consider various cases for both one and two channel Schr¨odinger operators. In the
one dimensional case with local potentials we only consider the two channel case.
We
obtain explicit examples with gν̸ = 0 for ν arbitrarily large. In each case we ﬁnd ν and gν,
which gives the leading term in ε of Γ(ε) (see (3.63)).
In the one channel case
H = −∆+ V (x),
(5.1)
(Wf)(x) = W(x)f(x),
(5.2)
in L2(Rm), m = 1, 3, with V, W satisfying
⟨·⟩βV ∈L∞(Rm),
(5.3)
⟨·⟩γW ∈L∞(Rm),
(5.4)
and β, γ are suﬃciently large, in order to obtain the expansions below (see [19]), and
we suppose that the singularity of (H + κ2)−1 at κ = 0 is coming from the existence of
a nondegenerate eigenvalue at the threshold and/or a zero resonance. Note that we can
allow singularities in V and W, but we have decided to omit the technicalities involved in
dealing with such singularities.
In the two channel case we consider examples of a nondegenerate bound state of zero
energy in the “closed” channel decaying due to the interaction with an odd dimensional
Schr¨odinger operator in the open channel. Since only the bound state in the closed channel
is relevant in the forthcoming discussion, we shall take C as the Hilbert space representing
the closed channel, i.e. H = L2(Rm) ⊕C. As the unperturbed Hamiltonian we take
H =

−∆+ V
0
0
0

,
(5.5)
where V satisﬁes (5.3), and as the perturbation we take
W =

W11
|W12⟩⟨1|
|1⟩⟨W12|
b

,
(5.6)
which is a shorthand for
W

f(x)
ξ

=
"
W11(x)f(x) + W12(x)ξ
R
W12(x)f(x) + bξ
#
.
(5.7)
Here we assume
⟨·⟩γW11 ∈L∞(Rm),
⟨·⟩γ/2W12 ∈L∞(Rm),
(5.8)
and furthermore that W11 is real-valued. In order to satisfy (3.1) we assume b > 0 in (5.6).
19
We use the following factorization of W. To simplify the notation below we introduce
the weight function
ργ = ⟨·⟩−γ/2.
(5.9)
In the one channel case we write
W = ργCργ,
(5.10)
i.e., C is the bounded operator of multiplication with ⟨x⟩γW(x). Writing the polar decom-
position for C (with a self-adjoint D satisfying D2 = I) as
C = |C|1/2D|C|1/2,
(5.11)
we have in this case
A = |C|1/2ργ.
(5.12)
In the two channel case let
B =

ρ−γ
0
0
1

,
(5.13)
and
C = BWB = |C|1/2D|C|1/2,
(5.14)
where D is deﬁned to be the identity on Ker C, such that D is self-adjoint with D2 = I.
The operator C is bounded and self-adjoint, and we take
A = |C|1/2B−1,
(5.15)
i.e.
W = B−1|C|1/2D|C|1/2B−1.
(5.16)
Now, since |C|1/2 is bounded, it is clear from (3.3) and (5.15) that we need the expansion
of
B−1(H + κ2)−1B−1 =
"ργ(−∆+ V + κ2)−1ργ
0
0
1
κ2
#
,
(5.17)
which, together with the fact that in our case
P0 =
0
0
0
1

,
(5.18)
reduces the problem of writing down (3.3) to the expansion of the resolvent in the scalar
case. Summing up, in all cases the needed expansion of (H +κ2)−1 follows at once from the
expansion of ργ(−∆+ V + κ2)−1ργ. The expansions of (−∆+ V + κ2)−1 near κ = 0 have
been written down in [18, 17, 25, 19]. For the ﬁrst example, although one can take the
nedeed results from [18], for the reader’s convenience we rederive them in the Appendix
following the approach in [19] used in the rest of the paper . For the second example
we need to carry the computations further than was done in [19], in order to get explicit
expressions for the coeﬃcients. The last example has not been treated previously, so we
give some details of the computations.
20
