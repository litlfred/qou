---
doc_id: arxiv-math-0305113v3
doc_title: "6j SYMBOLS FOR Uq(sl2) AND NON-EUCLIDEAN TETRAHEDRA"
section_id: sec-012-45-all-edge-lengths-equal
section_title: "All edge lengths equal"
section_number: 4.5
pages: 22-24
source_pdf: arxiv-math-0305113v3.pdf
source_sha256: 7b42bc025aa8212e
toc_source: outline
doc_brief: "6j SYMBOLS FOR Uq(sl2) AND NON-EUCLIDEAN TETRAHEDRA — W e relate the semiclassical asymptotics of the 6 j symbols for the quantized enveloping algebra Uq(sl2) at q a root of unity (resp."
---
to a system of ﬁrst-order diﬀerence equations in the standard wa y. In fact, if v is the
vector formed from all 2 6 sets of labels of the form jab+δab, where δab = 0 or 1, then
the vector of the corresponding 2 6 6j symbols satisﬁes a ﬁrst order recursion in all
six variables jab. We call the ﬁrst-order systems corresponding to (21),(23) the ﬁrst-
order Schulten-Gordon diﬀerence equation and ﬁrst-order asym ptotic diﬀerence
equation, respectively. By Theorems 4.1.2 and 4.2.1, to show Theore m 1.0.1 (a)
it suﬃces to prove the claim for all components of v and a single set of values of
jab. We do so for the case that all edge lengths are equal. By 2.4.1 (k), a spherical
tetrahedron with edge lengths equal to l exists for 0 ≤ l ≤ arccos(−1/3). Let
h = h(k) be a function of k so that h > k p, for some p > 3. Choose r >> 0 so
that there exists j ∈ (0, (r − 2)/4) ∩ Z/2. For suﬃciently large k, there exists an
approximation γk(t) to the linear path lt, t ∈ [k/h(k), 1] such that
(a) γk(t) + δab/r(h(k)) is the set of edge lengths of a non-degenerate spherical
tetrahedron, for any choice of δab;
(b) γk is a lattice path for Z/2r(h(k)), that is, obtained by concatenating paths
between lattice points whose diﬀerence is a standard basis vector d ivided
by 2 r(h(k));
6j SYMBOLS FOR Uq(sl2) AND NON-EUCLIDEAN TETRAHEDRA 23
(c) γk(k/h(k))ab = (kj + 1
2 )/h(k) and γk(1)ab = (h(k)j + 1
2 )/h(k);
(d) the number of lattice points in γk is O(h(k)).
Let l(k, m), m = 0 , . . . , n(k) be the lattice points occurring in γ. Let Am be the
operator in the m-th term of the ﬁrst-order Schulten-Gordon diﬀerence equation ,
and A∞
m the operator in the m-th term in the asymptotic diﬀerence equation. On
an open cone containing l, we have an estimate
(|G+(lac, lab, lbc)||G+(lab, lbd, lad)|)
1
4 > C ‖l‖2.
By Remark 4.1.4 A−1
m A∞
m = I + ǫ(m) where ǫ(m) has coeﬃcients bounded by
(30) Ch −2‖l(k, m)‖−2.
Let
v(k, m) = A(k, m)A(k, m − 1) . . . A(k, 1)v(k, 0)
denote the solution to the Schulten-Gordon diﬀerence equation, a nd
v∞(m) = A∞(m)A∞(m − 1) . . . A∞(1)v(0)
the solution to the asymptotic equation. Then
v∞(m) = A(m)(I + ǫ(m))A(m − 1)(I + ǫ(m − 1)) . . . A(1)(I + ǫ(1))v(0)
= ( I + ǫ′(m))(I + ǫ′(m − 1)) . . .(I + ǫ(1))v(m)
where ǫ′(1), . . . , ǫ′(m) are operators with coeﬃcients also bounded by (30). The
norm of the product of error factors satisﬁes the estimate‖‖‖‖‖‖
ln


n(k)∏
m=1
(I + ǫ′(m))


‖‖‖‖‖‖
≤ C
n(k)∑
m=1
‖hl(k, m)‖−2
which goes to zero as k → ∞ . It follows that the components of v∞(m) are
asymptotic to those of v(m) as k → ∞. (The convergence of approximate solutions
of second order diﬀerence equations to actual solutions is discuss ed in much greater
generality in [18].)
A similar estimate holds for the right-hand side of (3). On the cone ge nerated
by a small neighborhood of l0
ab we have a bound
∂2θlab
∂lab
2 (l) < C ‖l‖−2.
Using Remark 4.2.2, the error factor approaches 1 as k → ∞, that is, the asymp-
totic 6j symbols approach an exact solution of the asymptotic diﬀerence eq uation.
To show that vk(n(k)) is asymptotic to v∞
k (n(k)) it remains to show that
each component of vk(0) is asymptotic to the corresponding component of v∞
k (0).
By Propositions 4.3.1, 4.4.1 it suﬃces to show that for any δab ∈ {0, 1},
{ kj + δ12 kj + δ23 kj + δ13
kj + δ34 kj + δ14 kj + δ24
}
q=1
∼
{ kj + δ12 kj + δ23 kj + δ13
kj + δ34 kj + δ14 kj + δ24
} ∞
q=1
.
For δab = 0 this is Roberts theorem [34]. To handle the remaining cases, we nee d
a generalization:
24 YUKA U. TAYLOR AND CHRISTOPHER T. WOODW ARD
Theorem 4.5.1. Let j12(k), . . . , j34(k) ∈ Z/2 be functions of k such that lab(k) =
2π(j12(k) + 1
2 )/k converge as k → ∞ to lab ∈ (0, π) the edge lengths of a non-
degenerate Euclidean tetrahedron.
{
j12(k) j23(k) j13(k)
j34(k) j14(k) j24(k)
}
q=1
∼
{
j12(k) j23(k) j13(k)
j34(k) j14(k) j24(k)
} ∞
q=1
.
Proof. It seems that this follows by the same method used by Roberts [34]. A lter-
natively, the 6 j symbols for q = 1 as a function of any jab satisfy the Schulten-
Gordon second-order diﬀerence equation up to an error term dep ending linearly
on an upper bound for ||G0(lab, lac, lbc)||G0(lab, lad, lbd)||−1/4. Let T +
E be the sub-
set of R6 consisting of edge lengths of non-degenerate tetrahedra, and K ⊂ T +
E
a compact subset. On kK , the 6 j symbols solve the diﬀerence equation up to an
error operator of order O(k−2), and so equal an exact solution up to O(k−1). Any
exact solution is a linear combination
2πr−3/2||G0(l)||−1/4(c1 cos(φ0 + π/4) + c2 sin(φ0 + π/4));
We wish to show that c1 = 1, c2 = 0. Let ab = 12 and suppose that jab(k) = kjab
for ab ⁄= 12. Roberts’ theorem applied to
{
kj12 kj23 kj13
kj34 kj14 kj24
}
gives
(31) c1 cos(φ0 + π/4) + c2 sin(φ0 + π/4) = cos( φ0 + π/4).
Roberts’ theorem applied to
{ k(j12 + 1) kj23 kj13
kj34 kj14 kj24
}
gives
(32) c1 cos(φ0 + θ12 + π/4) + c2 sin(φ0 + θ12 + π/4) = cos( φ0 + θ12 + π/4).
Since θ12 ∈ (0, π), the equations (31),(32) are linearly independent, hence c1 = 1
and c2 = 0. Applying the same argument to the variation in j23, j13 etc. proves
the theorem. □
This completes the proof of Theorem 1.0.1 (a). The argument used f or Theorem
4.5.1 applies to the 6 j symbols for q = exp(πi/r) and gives the following general-
ization of Theorem 1.0.1 (a).
Theorem 4.5.2. Let r > 2, j12(k), . . . , j34(k) ∈ [0, (r − 2)/2] ∩ Z/2 be functions
of k such that lab(k) = 2 π(j12(k) + 1
2 )/r(k) converge as k → ∞ to lab ∈ (0, π) the
edge lengths of a non-degenerate spherical tetrahedron.
{ j12(k) j23(k) j13(k)
j34(k) j14(k) j24(k)
}
q=exp(πi/r(k))
∼
{ j12(k) j23(k) j13(k)
j34(k) j14(k) j24(k)
} ∞
q=exp(πi/r(k))
.
