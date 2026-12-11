---
doc_id: arxiv-1606.00639v2
doc_title: "Product blocking measures and a particle system proof of the Jacobi triple product Márton Balázs∗ Ross Bowen †"
section_id: sec-011-5-models-we-first-stand-up-and-then-cover
section_title: "Models we first stand up and then cover"
section_number: 5
pages: 9-10
source_pdf: arxiv-1606.00639v2.pdf
source_sha256: 2797fddb31cd1d60
toc_source: outline
doc_brief: "Product blocking measures and a particle system proof of the Jacobi triple product Márton Balázs∗ Ross Bowen † — We review product form blocking measures in the general fram ework of nearest neighbor"
---
We now explain how a simple combinatorial transformation ex tends our results to
models which are not directly covered by the assumptions we m ade on the dynamics.
This is also an important step in our probabilistic proof of t he Jacobi triple product.
In this section we consider models ω(t) ∈ Ω with ωmin = 0, ωmax = ∞, θmin = −∞,
θmax < ∞, ℓ = −∞ and r = 0. We set
(5.1) θi = θmax + (i − 1) · (ln p − ln q) ( i ≤ 0),
and on the right boundary
pr(y) = lim
z→∞
p(y, z ), qr(y) = lim
z→∞
q(y, z ).
We also assume that these limits are non-zero for all y > 0, see the remark after
Theorem 3.1. Notice that we have Np(z) < ∞ for z ∈ Ω under this setup.
Next we construct another particle system η(t) from ω(t) and a ﬁxed integer n.
This is done by deﬁning the lay-down operation Ln : Ω → {0, 1}Z; z ↦→a, where a is
deﬁned as follows. Set
(5.2) r0(z) = n − Np(z) + 1, and ri+1(z) = ri + z− i(z) + 1 ( i ≥ 0)
and
(
Ln(z)
)
k = ak =
{
1, if k = ri(z) for some i ≥ 0,
0, otherwise.
In words, the conﬁguration Ln(z) has a leftmost particle at position n − Np(z) + 1, and
gap sizes equal to particle numbers on consecutive sites (fr om right to left) of z (laying
z down). Figure 1 demonstrates Ln(z) and how the original zi variables appear, it is
assumed that no particles are present left of what we see.
Z
• • • • • • • • • •
r0 r1 r2 r3 r4 r5 r6 r7 r8 r9
z0 = 2 z− 1 = 0 z− 3 = 1 z− 5 = 1 z− 8 = 0
Figure 1: The conﬁguration Ln(z). The arrow indicates the move z → z− 3,− 2
or equivalently r3 → r3 + 1.
Lemma 5.1. The function Ln is actually a bijection from Ω to
(5.3) H n : = {a ∈ {0, 1}Z : N (a) = n}.
Its inverse, the stand-up operation U is given by the following procedure. First, ﬁnd
the leftmost particle in a ∈ H n:
R0(a) = min {k : ak = 1},
9
which is ﬁnite by N (a) = n > −∞. Then set recursively
Ri+1(a) = min {k > R i(a) : ak = 1}, (i ≥ 0).
Finally, let (
U(a)
)
i = R1− i(a) − R− i(a) − 1 ( i ≤ 0).
We postpone the proof to Section 7.
We now trace how individual moves of the process ω(t) happen in η(t) : = Ln(ω(t)).
A possible step ω → ω0,1 can happen on the right boundary, which simply decreases
ω0 by one. This step happens with rate pr(ω0), and the result is a decrease of Np(ω)
by one. This moves the leftmost particle of η, r0 to the right by one while nothing else
moves in η. The step ω → ω1,0 with rate qr(ω0) has the reverse eﬀect. Other steps are
of the form ω → ω− i,− i+1 for i > 0, happening with rate p(ω− i, ω − i+1), or the reverse
ω → ω− i+1,− i, with rate q(ω− i, ω − i+1). These do not aﬀect Np(ω), and simply move
the ith particle of η, ri by one step to the right or left, respectively. One such step i s
indicated in Figure 1. This way an interacting particle syst em η(t) is constructed, and
picking ω in its unique blocking measure, η ∈ H n is also automatically in a stationary
blocking distribution.
