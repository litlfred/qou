---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-038-44-plane-waves-and-the-scattering-matrix
section_title: "Plane waves and the scattering matrix"
section_number: 4.4
pages: 258-275
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
In this section we deﬁne the scattering matrix for a black box operator.
Since we will deal with exact formulas and not asymptotic properties we
only consider the case h = 1. All the formulas remain valid for operator
P(h) with the obvious rescaling:
−h2∆⇝−∆,
P(h) ⇝h−2P(h),
λ ⇝λ/h.
Our presentation will be close to that in §§3.6 and 3.7. As did previ-
ous section of this chapter it will also depend on the properties of the free
resolvent from §3.1.
4.4.1. Outgoing solutions. The plane waves,
e0(λ, ω) = e0(λ, ω, x) = e−iλ⟨x,ω⟩,
(−∆−λ2)e0 = 0,
are important from both physical and mathematical points of view – see for
instance the spectral decomposition of −∆in (3.4). Motivated by Figure 3.4
we now want to consider solutions to (P −λ2)w = 0 which are sums of plane
wave (away from the black box) and of an outgoing wave.
In the notation of §4.1 let χ ∈C∞
c (Rn, [0, 1]) be equal to 1 near B(0, R0).
Let
R(λ) : Hcomp →Dloc
be the extension of (P −λ2)−1 from Im λ > 0, given in Theorem 4.4.
For λ ∈R \ {0} we then deﬁne distorted plane waves
e(λ, ω) = (1 −χ)e0(λ, ω) + w,
w := R(λ)

[−∆, χ]e−iλ⟨•,ω⟩
∈D∞
loc.
(4.4.1)
Note that in principle e could have poles in λ at places where R(λ) has real
poles. As we will see that cannot happen. The deﬁnition (4.4.1) should be
compared to the deﬁnition (3.8.1) in the case of potential scattering.
The regularity of w comes from (4.1.6):
(P + i)NR(λ)

[∆, χ]e−iλ⟨•,ω⟩
= R(λ)

(−∆+ i)N[∆, χ]e−iλ⟨•,ω⟩
∈R(λ)(Hcomp).
For λ ∈R \ ({0} ∪Res(P)) (and, as we will see for λ ∈R \ {0}) we have
(4.4.2)
(P −λ2)e(λ, ω) = 0,
e(λ, ω) −(1 −χ)e0(λ, ω) is outgoing.
4.4. PLANE WAVES AND THE SCATTERING MATRIX
259
Here the meaning of outgoing is the same as in deﬁnition (3.32) and Theorem
3.37 modiﬁed to the black box setting.
DEFINITION 4.16 (Outgoing solutions). Suppose P is a black box
Hamiltonian in the sense of Deﬁnition (4.1). For λ ∈R\{0} and f ∈Hcomp,
a solution to
(4.4.3)
(P −λ2)u = f,
is called outgoing if and only if there exists g ∈L2
comp(Rn) and R > R0 such
that
u|Rn\B(0,R) = (R0(λ)g) |Rn\B(0,R),
where R0(λ) is the free outgoing resolvent given in 3.1.
A solution u to (4.4.3) is called incoming if there exist g1 ∈L2
comp(Rn)
and R > 0 such that,
u|Rn\B(0,R) = (R0(−λ)g1) |Rn\B(0,R).
INTERPRETATION. From the asymptotics of the free resolvent given
in (3.1.20) if u is outgoing then
(4.4.4)
u(x) = eiλ|x|
|x|
n−1
2

h
 x
|x|

+ O
 1
|x|

,
with a full asymptotic expansion. Theorem 3.37 is easily adapted to the
black box case and it gives equivalent conditions for being an outgoing so-
lution.
The next result is the black box version of the Rellich uniqueness the-
orem. The proof is an adaptation of the proof of Theorem 3.35 (and that
proof can be read independently of the rest of §3.6 – see Exercise 4.4).
THEOREM 4.17 (Rellich’s uniqueness theorem). Suppose that P is
a black box Hamiltonian in the sense of Deﬁnition 4.1. Suppose that λ ∈
R \ {0} and that u ∈Dloc satisﬁes
(4.4.5)
(P −λ2)u = 0,
lim
R→∞
Z
∂B(0,R)
|(∂r −iλ)u|2dS = 0.
where the last integral makes sense for R > R0 as u|Rn\B(0,R0) ∈H2
loc(Rn \
B(0, R0)).
Then
(4.4.6)
u|Rn\B(0,R0) ≡0
We conclude from Theorem 4.17 that outgoing solutions to the homo-
geneous equation have to compactly supported and that the resonances on
R \ {0} are given by embedded eigenvalues.
260
4. BLACK BOX SCATTERING IN Rn
We say that E > 0 is an embedded eigenvalue of P if
(4.4.7)
(P −E)v = 0,
v ∈D,
v̸ = 0.
The multiplicity of that eigenvalue is the dimension of the spaces of solutions
of (4.4.7).
THEOREM 4.18 (Outgoing solutions at positive energies). Suppose
that P is a black box Hamiltonian and λ ∈R \ {0}. We have:
(i) if u satisﬁes (4.4.3) with f = 0 and is outgoing then uRn\B(0,R0) ≡0;
(ii) if λ is a pole of R(λ) then λ2 is an embedded eigenvalue of P and
mR(λ) is the multiplicity of that eigenvalue;
(iii) the distorted plane waves deﬁned in (4.4.1) are deﬁned for all λ ∈
R \ {0} and the the map
R \ {0} × Sn−1 ∋(λ, ω) 7→e(λ, ω) ∈D∞
loc
is real analytic.
Proof. 1. Part (i) is an immediate consequence of Theorem 4.17: if u =
R0(λ)f then (4.4.4) holds and the condition (4.4.5) is satisﬁed.
2. Self-adjointness of P shows that
R(ζ) = O(1/ Im ζ)H→H,
for Im ζ > 0, | Re ζ| > c > 0.
Hence the pole at λ must be simple, that is (P −λ2)Πλ = 0. Theorem 4.9
shows that all resonant states are outgoing and hence compactly supported.
More precisely, for χ0 ∈C∞
c (Rn) equal to 1 near B(0, R0) and χ ∈
C∞
c (Rn) equal to 1 on supp χ0 we use (4.2.31) to write
(1 −χ)Πλχ0 = R0(λ)[P, χ]Πλχ0.
This means that every element of Πλ(Hcomp) is outgoing and hence by part
(i) compactly supported. We conclude that
Πλ(Hcomp) ⊂D,
and each element is an eigenvector of P. The rank of Πλ is the the dimension
of the eigenspace.
3. Part (iii) of the theorem follows from part (ii) and (4.4.1): the singular
part R(λ) near a pole λ0 ∈R \ {0} is the projection onto an eigenspace and
all eigenvectors vanish in Rn \ B(0, R0). Hence, if
R(λ) =
Πλ0
λ2 −λ2
0
+ A(λ)
where A(λ) is holomorphic near λ0. It follows that
R(λ)

[−∆, χ]e−λ⟨•,ω⟩
= A(λ)

[−∆, χ]e−λ⟨•,ω⟩
4.4. PLANE WAVES AND THE SCATTERING MATRIX
261
is well behaved in λ.
□
EXAMPLES 1. Obstacle scattering. Suppose P is the Dirichlet (or
Neumann) realization of −∆on a connected set Rn\O, where O is a bounded
open set with a smooth boundary. Theorem 4.18 shows that there are no
resonances in R \ {0}: unique continuation for −∆−λ2 (see Lemma 3.34
for a proof which can be adapted to this situation) shows that any resonant
state would have to vanish on Rn \ O. Unlike in potential scattering (see
§3.3) there is also no resonance at 0 but that requires another argument:
THEOREM 4.19 (No zero resonance in obstacle scattering). Sup-
pose that P = −∆g is the Dirichlet or Neumann Laplacian for a metric g
on a connected set Rn \ O, n odd, where O is bounded and has a smooth
boundary. We assume that gij −δij ∈C∞
c (Rn \ O), that is P is a compact
metric perturbation of the Euclidean Laplacian.
Then the meromorphic extension of
R(λ) = (P −λ2)−1 : L2
comp(Rn \ O) →H2
loc(Rn \ O)
is holomorphic near 0.
In other words, 0 is not a resonance in obstacle
scattering.
Proof. 1. Let R(λ) := (−∆g−λ2)−1 where −∆g is the Dirichlet or Neumann
realization of the Laplacian on Rn \ O. We will consider the Neumann case,
the other one being similar.
Since
∥R(λ)∥L2→L2 =
1
d(λ2, [0, ∞)),
Im λ > 0,
we see that the pole 0 can have at most order 2:
R(λ) = A1
λ + A2
λ2 + A(λ),
where Aj are ﬁnite rank operators,
Aj : L2
comp(Rn \ O) →(H2
loc ∩H1
0,loc)(Rn \ O),
−∆Aj = 0,
and
A(λ) : L2
comp(Rn \ O) →(H2
loc ∩H1
0,loc)(Rn \ O)
is holomorphic near 0.
2. We now recall (4.2.30),
(1 −χ)R(λ)χ0 = R0(λ)[∆, χ]R(λ)χ,
262
4. BLACK BOX SCATTERING IN Rn
where χ0, χ ∈C∞
c (Rn), χ0 = 1 near O and χ = 1 on supp χ.
Hence
comparing the singular parts on each side we obtain
(1 −χ)A2χ0 = R0(0)[∆, χ]A2χ0
(1 −χ)A1χ0 = R0(0)[∆, χ]A1χ0 + ∂λR0(0)[∆, χ]A2χ0.
(4.4.8)
We note that if Aj̸ = 0 then [∆, χ]Ajχ0̸ = 0 by the unique continuation
property of −∆(see Lemma 3.34).
We conclude that if 0 is a pole of R(λ) then there exists u ∈H2
loc, u̸ = 0,
(obtained using the ﬁrst equation in (4.4.8) if A2̸ = 0, and the second one if
A2 = 0) such that
(4.4.9)
−∆gu = 0,
∂νu|∂O = 0,
u(x) = O(r2−n),
∂ru(x) = O(r1−n),
r := |x| →∞,
where ∂νu is the outward normal derivative of u for O. The behaviour as
r →∞comes from the asymptotics of R0(0) – see Theorem 3.3.
3. We now apply the divergence theorem to ¯uu: writing BR = B(0, R),
Z
BR\O
|∇u|2dx = −
Z
BR\O
∆u¯u −
Z
∂O
∂νu¯udS +
Z
∂BR
∂ru¯udS
= O(R3−2n)
Z
∂BR
dS = O(R2−n) →0,
R →∞.
Since n ≥3, ∇u ≡0 and as u →0, r →∞, u ≡0. (In the case of the
Dirichlet boundary condition we could simply invoke the maximum princi-
ple.)
□
2. Scattering on ﬁnite volume surfaces. This is the case of scattering
on X given by (4.1.22). Then n = 1 and outside of the black box P = −∂2
s
on L2([a, ∞)) – see (4.1.13).
It is clear that for λ2 > 0 any solution to
(−∂2
s−λ2)a0(s) = 0 (we use the notation preceding (4.1.14)), a0 ∈L2([a, ∞))
has to be identically 0. Hence, in agreement with Theorem 4.18, 1l[a,∞) u = 0.
The next result is a an adaptation of Theorem 3.47 to the black box
setting. The proof is left as Exercise 4.5.
For simplicity we make the reality assumption (4.4.11). To formulate it
we assume that there exists an involution of H (see (4.1.1)), u 7→¯u such
that
(4.4.10)
zu = ¯z¯u,
(¯u)|Rn\B(0,R0) = u|Rn\B(0,R0),
⟨¯u, ¯v⟩H = ⟨v, u⟩H.
THEOREM 4.20 (Stone’s formula for black box Hamiltonians).
Suppose that P is a black a box Hamiltonian satisfying
(4.4.11)
P(¯u) = Pu,
4.4. PLANE WAVES AND THE SCATTERING MATRIX
263
where u 7→¯u is an involution satisfying (4.4.10).
For λ ∈R \ {0} and ω ∈Sn−1 deﬁne e(λ, ω) by (4.4.1) (see (iii) of
Theorem 4.18). Then e(λ, ω) = e(−λ, ω), and for f ∈Hcomp,
(4.4.12)
(R(λ) −R(−λ))f = i
2
λn−2
(2π)n−1
Z
Sn−1 e(λ, ω)⟨f, e(λ, ω)⟩dω.
The spectral measure of P corresponding the continuous spectrum is given
by
⟨dEλ f, g⟩= λn−1
(2π)n
Z
Sn−1⟨e(λ, ω), g⟩⟨e(λ, ω), f⟩dω,
(4.4.13)
and
P =
K+
X
k=K−
Ekuj⟨•, uj⟩+
Z ∞
0
λ2dEλ,
I =
K
X
k=1
uk⟨•, uk⟩+
Z ∞
0
dEλ,
where uk’s are normalized eigenfunctions of P corresponding to eigenvalues
Ek, Ek ≤Ek+1, where K± can take values ±∞.
4.4.2. The Fermi Golden Rule. We now present a result about per-
turbation of embedded eigenvalues in the black box setting. Our principal
example is that of scattering on ﬁnite volume surfaces (4.1.22) which is a
black box perturbation of −∂2
s on a a half-line.
Other examples can be
constructed using hypoelliptic operators, see also Exercise 4.1.
We consider a smooth family of black box Hamiltonians acting on a ﬁxed
Hilbert space H and self-adjoint with the same domain D:
P(s) ∈C∞((−s0, s0); L(D, H)),
P(s)∗= P(s),
P(s)(¯u) = (P(s)u).
(4.4.14)
Here u 7→¯u is an involution satisfying (4.4.10). We will denote
P := P(0),
˙P := ∂sP(s)|s=0 : D →HR0.
The fact that the image of the derivative is in HR0 follows from (4.1.5).
We start with a lemma which will be proved in §4.5.5:
LEMMA 4.21 (Smoothness of simple resonances). Suppose that P(s)
is a family of black box Hamiltonians (4.4.14) and that λ ∈R\{0} is a simple
eigenvalue of P = P(0). Let u be the eigenstate corresponding to λ. Then
there exist s1 > 0, ε1 > 0 and
u(s) ∈C∞((−s1, s1); Dloc),
λ(s) ∈C∞((−s1, s1); C),
u(0) = u,
λ(0) = λ,
(4.4.15)
such that λ(s), is the unique resonance of P(s) in D(λ, ε1) and u(s) is a
corresponding resonance state.
264
4. BLACK BOX SCATTERING IN Rn
REMARK. The statement remains true for resonances λ̸ = 0 – see the
proof in §4.5.5 and [St94] for a yet more general version.
One can also
study the perturbation of the zero resonance or zero eigenvalue but that
involves more analysis – see §3.3.
We now present a condition which guarantees dissolution of an embedded
eigenvalue to a resonance under a perturbation:
THEOREM 4.22 (The Fermi Golden Rule for embedded eigenval-
ues). Suppose that λ2 > 0 is an embedded eigenvalue of P = P(0) where
s 7→P(s) satisﬁes (4.4.14) and (P −λ2)u = 0, ∥u∥H = 1.
Then in the notation of (4.4.15),
(4.4.16)
Im ¨λ = −
λn−3
4(2π)n−1
Z
Sn−1 |⟨˙Pu, e(λ, ω)⟩|2dω,
where e(λ, ω) is the distorted plane wave deﬁned in (4.4.1).
Proof. 1. Let HR := HR0 ⊕L2(B(0, R) \ B(0, R0)) for some R > R0. Let
z(s) = λ(s)2 and u(s) be given by Lemma 4.21. Then
(4.4.17)
Im z(s)∥u(s)∥2
HR = −Im
Z
∂B(0,R)
u(s)∂ru(s)dS.
We have already seen this in (2.8.17) for one dimensional problems. In the
black box case, choose χ ∈C∞
c (B(0, R)) such that χ = 1 near B(0, R0).
Dropping the dependence on s and using self-adjointness of P we see that
for any v ∈Dloc,
Im⟨(P −z)v, v|B(0,R)⟩= Im⟨Pv, v|B(0,R)⟩−Im z∥v∥2
HR
= Im⟨Pχv, χv⟩+ Im (⟨Pχv, (1 −χ)v⟩+ ⟨P(1 −χ)v, χv⟩)
+ Im⟨P(1 −χ)v, (1 −χ)v|B(0,R)⟩−Im z∥v∥2
HR
= Im⟨P(1 −χ)v, (1 −χ)v|B(0,R)⟩−Im z∥v∥2
HR
= −Im
Z
B(0,R)
∆((1 −χ)v)(1 −χ)¯vdx −Im z∥v∥2
HR
= −Im
Z
∂B(0,R)
∂rv¯vdS −Im z∥v∥2
HR.
(4.4.18)
Putting v = u gives (4.4.17) since the the left hand side vanishes.
2. Since Im z(s) ≤0 it follows that Im ˙z = 0 ( ˙z := ∂sz(s)|s=0 and Im z(0) =
0). Also, from Theorem 4.18,
(4.4.19)
u(0)|Rn\B(0,R0) = 0 and ∥u(0)∥HR = ∥u(0)∥H = 1.
We now diﬀerentiate (4.4.17) twice with respect to s.
Using Im z(0) =
Im ˙z(0) = 0, u(0)|Rn\B(0,R0) = 0 and (4.4.18) with v = ˙u, we obtain (at
4.4. PLANE WAVES AND THE SCATTERING MATRIX
265
s = 0),
Im ¨z = Im z ∂2
s∥u(s)∥2
HR|s=0 + 2 Im ˙z ∂s∥u(s)∥2
HR|s=0
−Im
Z
∂B(0,R)
 2∂r ˙u ˙u + ∂r¨u¯u + ∂ru¨u

dS
= −2 Im
Z
∂B(0,R)
∂r ˙u¯˙udS
= 2 Im⟨(P −z) ˙u, ˙u|B(0,R)⟩.
(4.4.20)
Also, diﬀerentiating (P(s) −z(s))u(s) = 0 gives
(4.4.21)
(P −z) ˙u = ˙zu −˙Pu.
Since u ∈HR0 and ˙P : D →HR0 we see that the right hand side in (4.4.21)
is in HR0. In particular, we can drop the restriction to B(0, R) on the right
hand side of (4.4.20).
3. We now claim that ˙u is outgoing in the sense of Deﬁnition 4.16. To see
that we observe from (4.2.31) (applied with Mλ(s) = 1 as our resonances are
simple) that
(1 −χ)u(s) = R0(λ)[P, χ]u(s),
z = λ2,
where χ as in (4.4.18).
From (4.4.19) we see that [P, χ]u(0) = 0 and
[ ˙P, χ]u(0) = 0. Hence
(1 −χ) ˙u = R0(λ)[P, χ] ˙u.
To ﬁnd an expression for ˙u we ﬁrst observe that ˙zu−˙Pu = 0 is orthogonal
to u. In fact, if χ is as in (4.4.18) then χ ˙u ∈D and χ ≡1 near supp u. Then,
⟨˙zu −˙Pu, u⟩= ⟨(P −z) ˙u, u⟩
= ⟨(P −z)(χ ˙u), u⟩
= ⟨χ ˙u, (P −z)u⟩= 0.
(4.4.22)
In view of this orthogonality property we deﬁne v := R(λ)( ˙zu −˙Pu)
which is another outgoing solution to (4.4.21). Theorem 4.18 shows that
v−˙u must be compactly supported and from the simplicity of the eigenvalue
it follows that v −˙u = αu, α ∈C. Because of(4.4.22) this means that we
can replace ˙u with v in (4.4.20) which gives
Im ¨z = 2 Im⟨˙zu −˙Pu, R(λ)( ˙zu −˙Pu)⟩,
z = λ2.
Noting that
(R(λ) −R(−λ))u = 0,
R(λ)∗= R(−λ),
we obtain
Im⟨˙zu, R(λ) ˙zu⟩= | ˙z|2⟨u, (R(λ) −R(−λ))u⟩/2i = 0.
266
4. BLACK BOX SCATTERING IN Rn
Since Im ˙z = 0 we also have
Im(⟨˙zu, R(λ) ˙Pu⟩+ ⟨˙Pu, ˙zR(λ)u⟩) = ˙z Im(−⟨R(λ) ˙Pu, u⟩+ ⟨˙Pu, R(λ)u⟩)
= ˙z Im⟨˙Pu, (R(λ) −R(−λ)u⟩
= 0.
Hence (4.4.12) gives
2λ Im ¨λ = 2 Im⟨˙Pu, R(λ) ˙Pu⟩
= 1
i

⟨˙Pu, R(λ) ˙Pu⟩−⟨˙Pu, R(−λ) ˙Pu⟩

= −1
2
λn−2
(2π)n−1
Z
Sn−1 |⟨˙Pu, e(λ, ω)⟩|2dω.
This proves (4.4.16).
□
REMARK. Formally (4.4.20) follows from diﬀerentiating 0 = ⟨(P(s) −
z(s))u(s), u(s)⟩but we have to be careful as for s̸ = 0, u(s) will not, typically,
be in H. The use of (4.4.17) (and of its derivation (4.4.18) based on Green’s
formula) remedies this problem. The complex scaling method described in
§4.5 allows a more direct argument which can be adapted to the case of long
range perturbations.
EXAMPLE. Suppose that (X, g) is the manifold given by (4.1.22). As
explained before that deﬁnition, we put the scattering problem for −∆g in
the black box formalism with n = 1 (and Rn replaced by a ﬁnite union of
half lines). We then deﬁne the analogues of e(λ, ω) (the sphere at inﬁnity,
Sn−1, is replaced by Z/NZ), ej(λ, x), j = 1, · · · , N,
(−∆g −1
4 −λ2)ej(λ, x) = 0,
1
bℓ
Z bℓ
0
ej|Xℓdθ = er/2 
e−iλrδℓj + sℓj(λ)eiλr
.
(4.4.23)
Let us consider a conformal change of the metric which results in the
family
P(t) = e
1
2 tf(−∆g −1
4)e
1
2 tf,
f ∈C∞
c (X0; R).
The conjugation of the Laplacian, e−1
2 tf(etf∆g)e
1
2 tf, was introduced to ﬁx
the Hilbert space on which the operators P(t) are self-adjoint. We then see
that the assumption (4.4.14) are satisﬁed.
4.4. PLANE WAVES AND THE SCATTERING MATRIX
267
Suppose that E = λ2 + 1
4 > 1
4 is an embedded eigenvalue of −∆g and u
is the corresponding normalized eigenfunction. Then (4.4.16) gives
Im ¨λ = −1
4λ2
N
X
ℓ=1

⟨1
2(f(∆g + 1
4) + (∆g + 1
4)f)u, eℓ(λ)⟩

2
= −1
4λ2
N
X
ℓ=1
|⟨fu, eℓ(λ)⟩|2.
(4.4.24)
This can be used to show that for a generic f ∈C∞
c (Ω; R), where ∅̸ = Ω⊂X0
is an open set, there are no embedded eigenvalues. First one shows that for
a generic f all the embedded eigenvalues are simple and that follows from
showing generic simplicity of eigenvalues for the reference operator, that is
for the pseudo-Laplacian in Example 2 in §4.3. Then (4.4.24) can be used
to show that any ﬁnite number of eigenvalues become resonances under a
perturbation – see [CdV83] for details (a less direct argument than (4.4.24)
is used there). See also the proof Theorem 2.25 for an example of the scheme
for proving generic results.
4.4.3. Deﬁnition of the scattering matrix. We now use the plane waves
(4.4.1) to deﬁne the scattering matrix and to obtain its representation. This
is very similar to what has been done in §3.7 and we leave the proofs as
exercises for the reader. The ﬁrst result is an adaptation of the boundary
pairing result of Theorem 3.39. The proof is left as an exercise.
THEOREM 4.23 (Boundary pairing for black box Hamiltonians).
Let P be a black box Hamiltonian in the sense of Deﬁnition 4.1.
Suppose that uℓ∈Dloc, ℓ= 1, 2 satisfy
(P −λ2)uℓ= Fℓ∈Hcomp,
λ ∈R \ {0},
1lRn\B(0,R0) uℓ(rθ) = r−n−1
2

eiλrfℓ(θ) + e−iλrgℓ(θ)

+ O(r−n+1
2 ),
θ ∈Sn−1,
with fℓ, gℓ∈C∞(Sn−1), and the expansion valid also for derivatives with
respect to ∂r. Then
(4.4.25)
2iλ
Z
Sn−1
 g1¯g2 −f1 ¯f2

dω = ⟨F1, u2⟩H −⟨u1, F2⟩H.
The interesting case comes from considering Fℓ≡0 in which case the in-
coming or outgoing data can be prescribed. The proof again follows directly
from the proof of Theorem 3.42.
THEOREM 4.24 (Prescribing incoming data in black box scatter-
ing). Let P be a black box Hamiltonian in the sense of Deﬁnition 4.1. Then
268
4. BLACK BOX SCATTERING IN Rn
for λ ∈R \ {0} and any g ∈C∞(Sn−1) there exist unique f ∈C∞(Sn−1)
and v ∈Dloc such that
(P −λ2)v = 0,
1lRn\B(0,R0) v(rθ) = r−n−1
2

eiλrf(θ) + e−iλrg(θ)

+ O(r−n+1
2 ).
(4.4.26)
Using this two theorems we can now deﬁned the absolute and relative
scattering matrices for black box scattering – see Deﬁnition 3.40 for more
motivation.
DEFINITION 4.25 (Scattering matrix). In the notation of Theorem
4.24, the map
(4.4.27)
Sabs(λ) : C∞(Sn−1) →C∞(Sn−1),
Sabs(λ) : g 7−→f,
is called the absolute scattering matrix. By Theorem 4.23 it extends to a
unitary transformation
Sabs(λ) : L2(Sn−1) →L2(Sn−1).
The scattering matrix is deﬁned as
(4.4.28)
S(λ) = in−1Sabs(λ)J,
Jg(θ) := g(−θ).
Representation of the Schwartz kernel of S(λ) in terms of the resolvent
is again the same as in §3.7:
THEOREM 4.26 (Description of the scattering matrix). Let P be a
black box Hamiltonian. For ρ ∈C∞
c (Rn) deﬁne
Eρ : L2(Rn) →L2(Sn−1) ,
Eρ(λ)(x, ω) := ρ(x)e−iλ⟨x,ω⟩.
Choose χi ∈C∞
c (Rn; [0, 1]), i = 1, 2, 3, such that for some R1 > R0,
χi|B(0,R1) = 1,
χi+1|supp χi = 1,
i = 1, 2.
Then the scattering matrix is given by
(4.4.29)
S(λ) = I + anλn−2Eχ3(λ)[∆, χ1]R(λ)[∆, χ2]Eχ3(¯λ)∗,
where R(λ) is the extension of (P −λ2)−1 and an := (2π)−n+1/2i.
EXAMPLES. 1. Obstacle scattering. Suppose P = −∆O, the Dirichlet
Laplacian on a connected set Rn \O where O is bounded and ∂O is smooth.
Then comparison of (4.4.29) with (4.4.1) (used with χ = χ2 and noting that
(1 −χ2)[∆, χ1] ≡0 shows that
SO(λ) = I + AO(λ),
AO(λ, ω, θ) = anλn−2
Z
Rn e−iλ⟨x,ω⟩[−∆, χ1]e(λ, −θ, x)dx,
(4.4.30)
4.4. PLANE WAVES AND THE SCATTERING MATRIX
269
where e(λ, θ, x) is the unique function satisfying
(−∆−λ2)e(λ, θ, x) = 0,
e(λ, θ, •)|∂O = 0,
e(λ, θ, x) = e−iλ⟨x,θ⟩+
eiλ|x|
|x|(n−1)/2

h( x
|x|) + O( 1
|x|)

.
We now apply Green’s formula in (4.4.30) noting that, because of support
properties of χ1, we can change the domain of integration to Rn \ O:
Z
Rn\O
e−iλ⟨x,ω⟩[−∆, χ1]e(λ, −θ, x)dx
=
Z
Rn\O
e−iλ⟨x,ω⟩(χ1(x)∆e(λ, −θ, x) −∆(χ1(x)e(λ, −θ, x))) dx
=
Z
Rn\O

−λ2e−iλ⟨x,ω⟩χ1e(λ, −θ, x) −e−iλ⟨x,ω⟩∆(χ1(x)e(λ, −θ, x)

dx
=
Z
Rn\O

∆e−iλ⟨x,ω⟩χ1e(λ, −θ, x) −e−iλ⟨x,ω⟩∆(χ1(x)e(λ, −θ, x))

dx.
Applying Green’s formula gives the following representation of AO in terms
of the normal derivative of the plane wave at the boundary:
AO(λ, ω, θ) =
iλn−2
2(2π)n−1
Z
∂O
e−iλ⟨x,ω⟩∂νe(λ, −θ, x)dS(x).
2. Surfaces with cusps. We now consider the case of scattering on sur-
faces (4.1.22). We will also compute the scattering explicitly in the case of
scattering on the modular surface X = SL2(Z)\H2.
In the case of surface with N cusps the scattering matrix appears in
(4.4.23). If we compare that expansion with the expansion in Theorem 4.24
we see that we need to replace Sn−1 with the discrete set of points, Z/NZ:
the boundaries of the cusps at inﬁnity. Then the scattering matrix acts on
L2(Z/NZ) ≃CN is in fact a matrix:
(4.4.31)
S(λ) : CN →CN,
S(λ)uj =
N
X
ℓ=1
sjℓ(λ)uℓ,
with sjℓ(λ)’s given by (4.4.23).
3. The modular surface. The discrete group
SL2(Z) =
a
b
c
d

: a, b, c, d ∈Z,
ad −cb = 1

acts on
(H2, g) :=

{(x, y) : x, y ∈R, y > 0} , dx2 + dy2
y2

,
270
4. BLACK BOX SCATTERING IN Rn
0
1
−1
Figure 4.2.
The shaded region is the fundamental domain (4.4.33)
of SL2(Z) used in Example 3. Every region determined by circles and
lines is a fundamental domain.
by linear fractional transformations
x + iy = z 7→az + b
cz + d.
The action of SL2(Z) is then generated by two transformations
(4.4.32)
S(z) := −1
z ,
T(z) := z + 1,
and the famous fundamental domain of its action is given by
{(x, y) : −1
2 < x < 0, (1 −x2)
1
2 < y} ∪
{(x, y) : 0 ≤x ≤1
2, (1 −x2)
1
2 ≤y},
(4.4.33)
see Figure 4.2 and [Ah78, §7.2] for an elementary presentation. The surface
X is given by SL2(Z)\H2. (The compact part X0 is not smooth as there
are two conic singularities but that does not cause trouble in the analysis
and we neglect this point.) Functions on X can be identiﬁed with functions
on H2 invariant under the action of SL2(Z). That only needs to be checked
for the two generators (4.4.32).
We now want to give a (relatively) explicit construction of the general-
ized plane waves e(x, λ) given by (4.4.1) in general (with no dependence on
ω) and (4.4.23) (with N = 1) for the case of surfaces with cusps. In keeping
with traditional notation we will put
(4.4.34)
s = 1
2 −iλ,
ys = er/2e−iλr,
y1−s = er/2eiλr,
y = er.
4.4. PLANE WAVES AND THE SCATTERING MATRIX
271
We then deﬁne, for c, d ∈Z,
B(z, s) :=
X
(c,d)̸=(0,0)
ys
|cz + d|2s ,
z = x + iy ∈H2.
We ﬁrst note that the sum converges for Re s ≫1 and that
ys
|cz + d|2s = γ∗(ys),
γ =
a
b
c
d

.
Since −∆g(ys) = −y2∂2
y(ys) = s(s −1)ys, it follows that
−∆gB(z, s) = s(1 −s)B(z, s),
Re s ≫1.
We also see that
B(z + 1, s) = B(z, s),
B(−1/z, s) = B(z, s).
In fact, the ﬁrst identity is obvious and for the second we note that
B(−1/z, s) =
X
(c,d)̸=0
(Im(−1/z))s
| −c/z + d|2s =
X
(c,d)̸=0
ys
|dz −c|2s = B(z, s).
Hence, B(z, s) deﬁnes a function on X = SL2(Z)\SL2(R).
We now look at B(z, s) in
X0 ≃{(x, y) : −1
2 < x ≤1
2,
y > 2}
We write
B(z, s) =
X
d̸=0
|d|−2sys +
X
c̸=0
ys
|cz + d|2s =: 2ζ(2s)ys + w(x, y, s).
As in (4.4.23), we calculate the “scattering” component of w:
Z
1
2
−1
2
w(x, y, s)dx =
Z
1
2
−1
2
X
c̸=0
ys
|cz + d|2s
=
Z
1
2
−1
2
X
c̸=0
X
k∈Z
|c|−1
X
ℓ=0
ys
((c(x + k) + ℓ)2 + c2y2)s
=
X
c̸=0
|c|−1
X
ℓ=0
Z
R
ys
c2s((x + ℓ)2 + y2)s dx
=
X
c̸=0
1
|c|2s−1 y1−s
Z
R
1
(1 + x2)s dx
= 2ζ(2s −1)π
1
2 Γ(s −1
2)
Γ(s)
y1−s.
(4.4.35)
272
4. BLACK BOX SCATTERING IN Rn
Here we used some facts about beta functions: with the substitution t =
x2/(1 + x2), dx = 1
2t−1/2(1 −t)−3/2dt,
Z
R
1
(1 + x2)s dx = 2
Z ∞
0
1
(1 + x2)s dx =
Z 1
0
t−1
2 (1 −t)−3
2 +sdt
= Γ(1
2)Γ(s −1
2)
Γ(s)
= π
1
2 Γ(s −1
2)
Γ(s)
,
see for instance [H¨oI, (3.4.8),(3.4.9)].
Putting,
e(z, s) :=
1
2ζ(2s)B(z, s),
Re s ≫1
we have found a function on X such that
(4.4.36)
(−∆g −s(1 −s))e(z, s) = 0,
Re s ≫1,
Z
1
2
−1
2
e(z, s)|X1dx = ys + ζ(2s −1)
ζ(2s)
π
1
2 Γ(s −1
2)
Γ(s)
y1−s.
The second term on the right hand side of the last equality is in L2(X1, d Volg),
d Volg = y−2dxdy for Re s ≫1. If χ ∈C∞
c ([0, ∞)) is equal to 1 for y < 2
then proceeding as in (4.4.35) we see that
e(z, s) −(1 −χ(y))ys ∈L2(X, d Volg),
Re s ≫1.
But, as in the construction of e(y, λ) in (4.4.1) this means that
e(z, s) = (1 −χ(y))ys + (−∆g −s(1 −s))−1([−∆g, χ]ys).
The meromorphic continuation of (−∆g −s(1 −s))−1 = (−∆g −1
4 −λ2)−1
shows that e(z, s) is meromorphic in C with no poles for Re s = 1
2, s̸ = 1
2.
Returning to (4.4.23) and (4.4.31) (and keeping in mind the change of
convention (4.4.34)) we obtain the scattering matrix for the modular surface
– in this case a number:
S(λ) = π
1
2
Γ(−iλ)ζ(2iλ)
Γ(1
2 −iλ)ζ(1 −2iλ).
The unitarity (modulus one) on the real axis follow from general scattering
theory or from the properties of the Riemann zeta function and the Gamma
function.
Theorem 4.27 below shows that the resonances of P = −∆g −1
4 are
given by λ such that
λ2 ∈Specpp(P) or Γ(1
2 −iλ)ζ(1 −2iλ) = 0.
4.4. PLANE WAVES AND THE SCATTERING MATRIX
273
The latter condition means that 1 −2iλ is a non-trivial zero of the zeta
function. Hence, the Riemann hypothesis states that all resonances which
do not come from eigenvalues lie on the line
Im λ = −1
4.
4.4.4. Resonance multiplicities. The representation of the scattering
matrix given in Theorem 4.26 and the meromorphy of R(λ) show that S(λ)
forms a meromorphic family of operators on C (we assume here, as elsewhere,
that n is odd – otherwise we have to work with the logarithmic plane). The
unitarity relation shows that
S(λ)−1 = S(¯λ)∗,
λ ∈C.
We note that unitarity of S(λ) is valid for λ ∈R \ {0} by Theorem 4.23 and
remains valid at λ = 0 by continuity which follows from the fact that S(λ)
is meromorphic.
Deﬁnition 4.25 gives Sabs(λ) = Sabs(−λ)−1 and hence (see Theorem
3.43)
S(λ)−1 = JS(−λ)J,
Jf(θ) = f(−θ),
λ ∈C.
The set of poles is contained in the set of poles of R(λ) and the mul-
tiplicity is deﬁned using the Gohberg–Sigal theory in (4.4.37) below. The
precise relation between the multiplicities of the poles of S(λ) and R(λ) is
given as follows:
THEOREM 4.27 (Equivalence of multiplicities). Suppose P is a black
box Hamiltonian and S(λ) is its scattering matrix. Then
mS(λ) = emR(λ) −emR(−λ),
mS(λ) := −1
2π
I
λ
tr ∂ζS(ζ)S(ζ)−1dζ,
emR(λ) = rank 1lRn\B(0,R0) Πλ,
(4.4.37)
where the integral is over a positively oriented circle enclosing λ and not
other pole of S(λ) or S(λ)−1, and Πλ is given by (4.2.21).
REMARKS. 1. As always high multiplicities cause problems in the analy-
sis. We will prove the theorem under the assumption that mR(λ) = 1 when
λ /∈R. To get the general statement we can use the approach from Theorem
3.14 to perturb resonances or Theorem 4.39 in §4.5. A direct proof using
the method of complex scaling can be found in Nedelec [Ne04].
2. We note that emR(λ) = mR(λ) for λ2 /∈R – any compactly supported
resonant states have to be eigenfunctions. (See also Exercise 4.7). Hence
274
4. BLACK BOX SCATTERING IN Rn
(4.4.37) really means that
mS(λ) =

mR(λ)
Im λ < 0
−mR(λ)
Im λ > 0 ,
λ2 /∈R,
and the diﬀerence is relevant only on the imaginary axis.
An artiﬁcial example in which emR(λ) < mR(λ), λ ∈i(0, ∞) is given as
follows. Consider the Dirichlet realization of P = −∆+ V on Ω= Rn \ O,
where we assume that Ωhas two connected components, Ω1, Ω2, with Ω1
unbounded, Ω2 bounded and ∂Ωj smooth. We can ﬁnd V ∈C∞
c (Ω2) such
that that −∆+V with Dirichlet boundary conditions has an eigenvalue −t2,
t > 0. Then 0 = emR(it) < mR(it).
Proof. 1. Since S(λ) is unitary for λ ∈R we have mS(λ) = 0 for λ ∈R.
On the other hand for λ2 > 0 the only poles of R(λ) come from embedded
eigenvalues – see part (ii) of Theorem 4.18 and hence emR(λ) = emR(λ) = 0.
This means that we only need to establish (4.4.37) for λ ∈C \ R.
2.
We now prove the theorem under the assumption that mR(λ) = 1 –
see Remark 1 after the statement of the theorem on how to remove that
hypothesis.
3. From Theorem C.11 we recall that
mS(λ) = Nλ(S−1) −Nλ(S),
where, near λ, with invertible and holomorphic U(ζ), V (ζ),
S(ζ) = U(ζ)(P0 +
M
X
m=1
(ζ −λ)kmPm)V (ζ),
PmPℓ= δkm,
rank(I −P0) = M,
rank Pm = 1, m̸ = 0,
Nλ(S−1) = −
X
kℓ<0
kℓ,
Nλ(S) =
X
kℓ>0
kℓ.
(4.4.38)
Hence to prove (4.4.37) it is enough to show that
(4.4.39)
Nλ(S−1) = emR(λ).
From the discussion in Step 2, we can assume that emR(λ) ≤1. From (4.4.29)
and (4.4.38) we see that, under the simplicity assumption emR(λ) ≥Nλ(S−1).
4. To see that emR(λ) = 1 implies that S(ζ) has a pole at λ we write
1lRn\B(0,R0) Πλ 1lRn\B(0,R0) ϕ = u|Rn\B(0,R0)⟨ϕ, v|Rn\B(0,R0)⟩H,
ϕ ∈Hcomp,
where (P −λ2)u = 0, (P ∗−¯λ2)v = 0. From (4.4.29) we see that
S(ζ) = anζn−2 F ⊗G
ζ2 −λ2 + T(ζ),
