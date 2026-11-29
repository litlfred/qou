---
doc_id: arxiv-0906.3494v2
doc_title: "THE THIRD ORDER HELICITY OF MAGNETIC FIELDS VIA LINK MAPS II"
section_id: sec-003-31-third-order-helicity
section_title: "Third order helicity"
section_number: 3.1
pages: 8-10
source_pdf: 0906.3494v2.pdf
source_sha256: 293479db6f86a30f
toc_source: outline
doc_brief: "THE THIRD ORDER HELICITY OF MAGNETIC FIELDS VIA LINK MAPS II — In this sequel we extend the derivation of the third order helicity to magnetic ﬁelds supported on unlinked domains in 3-space."
---
Theorem 3.1 (L1-Ergodic Theorem, [6]). Given a triple of volume preserving ﬂows B :=
(Bi, Ti) and a real valued L1-function F, consider ¯F : T 7→R, T = Q3
i=1 Ti which is called
a time average of F, and is deﬁned as follows
¯F(x, y, z) = lim
T→∞
1
T 3
Z T
0
Z T
0
Z T
0
F(Φ1(x, s), Φ2(y, t), Φ3(z, u)) ds dt du,
where Φi( · , · ) denotes the ﬂow of Bi. Then,
(a) ¯F(x, y, z) exists almost everywhere,
(b) ∥¯F∥L1(T ) ≤∥F∥L1(T ),
(c) ¯F is invariant under the action by the ﬂows of Bi,
(d) if T is of ﬁnite volume then
Z
T
¯F =
Z
T
F .
(3.1)
Proof of Theorem 2.2. We ﬁrst show (i), note that the following identity proven in Appendix
A of [21] is valid for any 3-form β on T and a triple of ﬁelds Bi on Ti:
(ιB3ιB2ιB1β) ∧ν1 ∧ν2 ∧ν3 = β(B1, B2, B3) ν1 ∧ν2 ∧ν3
= β ∧ιB1ν1 ∧ιB2ν2 ∧ιB3ν3 .
(3.2)
As a result
J
=
Z
T
ω1,2,3 ∧ιB1ν1 ∧ιB2ν2 ∧ιB3ν3 =
Z
T
ιB3ιB2ιB1ω1,2,3

ν1 ∧ν2 ∧ν3
=
Z
T
mB(x, y, z) ν1(x) ∧ν2(y) ∧ν3(z),
where mB := ω1,2,3(B1, B2, B3). Thanks to the assumptions on T , every triple of closed up
orbits { ¯
OB1
T (x), ¯
OB2
T (y), ¯
OB3
T (y)} is a 3-component Borromean link. By Key Lemma
¯µ123( ¯
OB1
T (x), ¯
OB2
T (y), ¯
OB3
T (y))
=
Z
¯
OB1
T
(x)× ¯
OB2
T
(y)× ¯
OB3
T
(y)
ω1,2,3
=
Z T
0
Z T
0
Z T
0
ω1,2,3(B1, B2, B3) ds dt du + (I)
(3.3)
=
Z T
0
Z T
0
Z T
0
mB(Φ1(x, s), Φ2(y, t), Φ3(z, u)) ds dt du + (I),
where (I) denotes integrals over short paths.
Remark 3.2. As a consequence of homotopy invariance proven in Proposition 4.1 and the
fact that any piecewise smooth link may be approximated by a smooth one, the integral
(4.19) is well deﬁned for piecewise smooth links such as { ¯
OB1
T (x), ¯
OB2
T (y), ¯
OB3
T (y)}.
THE THIRD ORDER HELICITY OF MAGNETIC FIELDS VIA LINK MAPS II.
9
Now, since short paths have bounded length we obtain
(3.4)
1
T 3(I) −→0,
as
T →∞.
Therefore, the expression in (3.3) for ¯µ123( ¯
OB1
T (x), ¯
OB2
T (y), ¯
OB3
T (y)) combined with Theorem
3.1 (a), (d) and Deﬁnition 2.1 yields
J =
Z
T
mB =
Z
T
¯mB = H123(B; T ),
where ¯mB is the time average of mB which we called in Deﬁnition 2.1 the asymptotic ¯µ123-
function. Observe that, thanks to (3.4), ¯mB is independent on the short path system cho-
sen, thus we veriﬁed existence of H123(B; T ) in the assumed setting, as well as the formula
H123(B; T ) = J .
The proof of (ii) is in the style of [7, 27], but adapted to our setting. For any given g ∈
SDiﬀ(R3), by deﬁnition, there exists a path t −→g(t) ∈SDiﬀ0(R3), such that
g(0) = idR
3,
g(1) = g .
Denote by V the divergence free vector ﬁeld on R3, given by V (x) = d
dtg(t, x)|t=0, i.e. g(t) is
a ﬂow of V . Let the push-forward ﬁelds Bi be
(3.5)
Bt
i := g(t)∗Bi .
It is well known [14, p. 224] that 2-forms: ιBt
iν are frozen in the ﬂow of V i.e.
(3.6)
d
dt
g(t)∗ιBt
iν

|t=0 = (∂t + LV )ιBt
iνi = 0.
The tangent bundle T(R3)3 has a natural product structure and we also have the path ˆg(t) =
(g(t), g(t), g(t)) in SDiﬀ0(R3×R3×R3), which leads to the vector ﬁeld ˆV = (V, V, V ) = d
dtˆg(t).
Equation (3.6) implies
(3.7)
(∂t + L ˆV )ιBtν = 0,
where
ιBtν := ιBt
1ν1 ∧ιBt
2ν2 ∧ιBt
3ν3 .
Remark 3.3. Notice that if we consider the action of Diﬀ0(R3) on forms ιBiνi by pullbacks:
(g, ιBiνi) −→(g∗)−1(ιBiνi), and let (ιBν)t := (g∗(t))−1ιBν we immediately obtain (∂t +
L ˆV )(ιBν)t = L ˆV (ιBν)t = 0.
Let T (t) := ˆg(t)(T ) ⊂Conf3(R3), we must show
d
dtH123(g(t)∗B, T (t)) = 0. Without loss
of generality we set t0 = 0, since for any t = t0 we may apply a pullback by ˆg(t0). Then
ˆg(0) = id(R
3)3 and we have
d
dt

H123(g(t)∗B, T (t))


t=0 = d
dt
Z
T (t)
ω1,2,3 ∧ιBtν =
Z
T (0)
d
dtˆg(t)∗ω1,2,3 ∧ιBtν

=
Z
T (0)
L∂t+ ˆV (ω1,2,3)

∧ιBtν,
(3.8)
where in the last identity we applied (3.7) and the product rule for the Lie derivative. Because
ω1,2,3 is time independent, and dω1,2,3 = 0, Cartan’s magic formula yields
L∂t+ ˆV (ω1,2,3)
=
L ˆV (ω1,2,3) = d(ι ˆV (ω1,2,3)) .
10
R. KOMENDARCZYK
Since Bt
i are tangent to the boundary of Ti(t) the same argument as in Remark 2.4 shows
that the right hand side of the previous equation vanishes. Thanks to Remark 3.3, we obtain
the second statement of (ii) analogously.
□
