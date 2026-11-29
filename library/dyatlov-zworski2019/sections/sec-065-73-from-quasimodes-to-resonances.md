---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-065-73-from-quasimodes-to-resonances
section_title: "From quasimodes to resonances"
section_number: 7.3
pages: 445-454
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
445
7.3. FROM QUASIMODES TO RESONANCES
In this section we will again consider operators of the form (7.2.1), P(h) =
−h2∆g + V , with V ∈C∞
c (Rn; R) and gij −δij ∈C∞
c (Rn; R). The results
hold in greater generality – see §6.6 for references but the ideas behind the
proofs are the same as in the arguments presented in this section.
In the presence of classical trapping it is sometimes easy to construct
approximate solutions to (P(h) −E(h))u(h) = 0, where E(h) is an energy
level. That means ﬁnding u(h) ∈C∞
c (Rn) such that
(7.3.1)
(P(h) −E(h))u(h) = ε(h),
∥u∥L2 = 1,
where ε(h) = O(h∞) or ε(h) = O(e−S0/h), S0 > 0.
EXAMPLE. Suppose that for E > 0 the energy surface of P(h) = −h2∆+
V ,
ΣE = {(x, ξ) : |ξ|2 + V (x) = E},
satisﬁes
ΣE = Σ0 ∪Σ∞,
Σ0, Σ∞are closed in T ∗Rn, Σ0 ∩Σ∞= ∅,
Σ0̸ = ∅,
Σ0 ⋐π−1(B(0, R)),
supp V ⊂B(0, R),
(x, ξ) ∈Σ∞=⇒| exp(tHp)(x0, ξ0)| →∞,
(7.3.2)
see Fig. 7.1 for an example. (Here, as always, π : T ∗Rn →Rn is the natural
projection, π(x, ξ) = x.)
Since Σ0 and Σ∞are disjoint, there exist open sets Ω0 ⋐Ω1 ⋐Rn such
that
π(Σ0) ⊂Ω0,
V |Ω1\Ω0 > E.
We can then ﬁnd V1 ∈C∞(Rn; R) with the following properties:
V1(x) = V (x), x ∈Ω1,
V1(x) > E, x /∈Ω0,
V1(x) = α|x|2, |x| > R,
for some α > 0. The operator
P1(h) = −h2∆g + V1
is essentially self-adjoint and has discrete spectrum – see for instance [Zw12,
6.3]:
(P1(h) + V1)uj(h) = Ej(h)),
∥uj(h)∥L2 = 1,
j ∈N,
and
(7.3.3)
|{Ej(h)}∞
j=0 ∩[E −δ, E + δ]| = 1 + o(1)
(2πh)n
Z
||ξ|2g+V (x)−E|≤δ
dxdξ,
see [Zw12, Theorems 6.8, 14.11].
446
7. FROM QUASIMODES TO RESONANCES
E
H2 + CO
H2 + CO
C
O
H
H
reaction coordinate
Figure 7.1. An example of a potential for which the assumption of the
example in §7.3 are satisﬁed. It is a classical example from molecular
dynamics: a cross-section of the energy surface of formaldehyde, H2CO.
That molecule, considered as a resonant state, has a very long lifetime
at energy E due to the strong barrier. That is not surprising considering
the well known properties of formaldehyde.
The eigenfunctions of P1(h) are exponentially small in the classically
forbidden region V1(x) > E + ε, ε > 0 thanks to Agmon estimates – see
[Zw12, Theorem 7.4]. In particular, δ small enough,
(7.3.4)
∥uj(h)∥H2
h(Rn\Ω0) = O(e−S0/h),
for Ej(h) ∈[E −δ, E + δ].
Let χ ∈C∞
c (Rn; [0, 1]) satisfy
χ(x) = 1, x ∈Ω0,
supp χ ⊂Ω1.
We then see from (7.3.4) and the fact that V coincides with V1 in Ω1,
(7.3.5)
(P(h) −Ej(h))(χuj(h)) = O(e−S0/h)L2,
that is, (7.3.1) is satisﬁed with
u(h) := χuj(h)/∥χuj(h)∥,
ε(h) = O(e−S0/h).
Here we notice that (7.3.4) implies that ∥χuj∥L2 = 1 + O(e−S0/h).
From (7.3.3) we see that we have obtained ∼h−n quasimodes.
□
If P1(h) = −h2∆g + V is an operator on a compact manifold, or P1(h)
is the operator in the example above, then the spectrum of P1(h) is dis-
crete.
Existence of a quasimode (7.3.1) and the spectral theorem imme-
diately imply that there exists an eigenvalue of P1(h), E0(h), such that
|E(h) −E0(h)| ≤∥ε(h)∥L2.
If E0(h) > 0 then we know Theorem 4.18 that we cannot have L2 solu-
tions to (P(h)−E0(h))u0(h) = 0 yet existence of a quasimode (7.3.1) should
imply existence of a long living quantum state. That is indeed the case as
shown in the next result:
7.3. FROM QUASIMODES TO RESONANCES
447
THEOREM 7.6 (From quasimodes to resonances). Suppose that there
exists a family u(h) ∈C∞
c (Rn) such that supp u ⊂U ⋐Rn where U is
independent of h and that for some E(h) = E0 + o(1), E0 > 0,
(P(h) −E(h))u(h) = ε0(h),
∥u(h)∥L2 = 1,
ε0(h) = O(h∞)L2
or ε0(h) = O(e−S0/h)L2, S0 > 0..
Then for 0 < h < h0 there exists z(h) ∈Res(P(h)) such that
|z(h) −E(h)| ≤ε(h),
ε(h) = O(h∞) or ε(h) = O(e−S/h), ∀S < S0,
(7.3.6)
respectively.
EXAMPLE. Suppose that P(h) = −h2∆+V where V satisﬁes the assump-
tion (7.3.2) of the example in the beginning of this section. The construction
of quasimodes (7.3.5) in that example, Theorem 7.6 and (7.3.3), show that
there exist E(h) = E + o(1), and
z(h) ∈Res(P(h)),
|E(h) −z(h)| ≤e−S/h,
S > 0.
In many cases very precise form of E(h) can be given by using semiclassical
spectral theory for P1(h) – see for instance [DS99, Chapter 3] and references
given there. Resonances obtained this way are sometimes called shape res-
onances and, as we indicated already, they can be analyzed more precisely
under stronger assumptions – see [FLM11] and references given there.
Other constructions can be use to obtain quasimodes and consequently
resonances. For instance we can take P(h) = −h2∆g and construct quasi-
modes associated to elliptic geodesics – see Fig. 7.2 for an illustration and
[TZ98],[St99] for references. In particular, the same construction can be
used for obstacle problems.
□
REMARKS. 1. Under additional assumptions much ﬁner estimates on
the location of z(h) are possible. One can already see this in the simple
example presented in Theorem 2.27. For the analysis of the general “well-
in-the-island” case see Helﬀer–Sj¨ostrand [HS86] and for recent advances
and references see Fujiie–Lahmar-Benbernou–Martinez [FLM11], Grigis–
Martinez [GM14] and Dalla Venezia–Martinez [DM17].
2. The estimate in (7.3.6) can be improved and the localization of the imagi-
nary part is much better than the localization of the real part [TZ98],[St99].
That can be seen from the proof below.
3. Theorem 7.6 does not address the issue of multiplicities and hence we
cannot immediately deduce from (7.3.3) that we have ∼h−n resonances
close to the real axis. That was remedied by Stefanov in [St99] and we
outline his argument in Exercise 7.1.
448
7. FROM QUASIMODES TO RESONANCES
Figure 7.2. A surface with a Euclidean end (the “stand”). The elliptic
trajectory around the largest cross-section generates real quasimodes.
The hyperbolic trajectory around the “neck” does not produce reso-
nances near the real axis – that is related to the results of §6.3.
The following lemma will play a crucial role in the proof of Theorem 7.6:
LEMMA 7.7 (Semiclassical maximum principle). Suppose H is a
Hilbert space and that z 7→Q(z, h) ∈L(H), 0 < h < 1, is a holomorphic
family of operators in a neighbourhood of
z ∈Ω(h) := (2a(h) −b(h), 2b(h) −a(h)) + i(−δ(h)h−L, δ(h)),
a(h) < b(h),
0 < δ(h) < 1,
(b(h) −a(h))2 ≥Ch−3Lδ(h)2,
(7.3.7)
for some L > 0 and C > 0. Then,
∥Q(z, h)∥≤exp(Ch−L),
z ∈Ω,
and
∥Q(z, h)∥≤1/ Im z,
Im z > 0, z ∈Ω,
(7.3.8)
7.3. FROM QUASIMODES TO RESONANCES
449
implies
(7.3.9)
∥Q(E, h)∥≤eC+1δ(h)−1,
a(h) < E < b(h).
Proof. We apply Lemma D.1 to the holomorphic family
F(z, h) := Ff,g(z, h) = ⟨Q(z −a(h)+b(h)
2
, h)g, f⟩H,
∥f∥H = ∥g∥H = 1,
with
R = b(h) −a(h),
δ+ = δ(h),
δ−= δ(h)h−L,
M = M−= exp(Ch−L),
M+ = 1/δ(h).
The assumption (D.1.3) is veriﬁed as
R2δ−2
−= (b(h) −a(h))2δ(h)−2h2L ≥Ch−L = log M.
Hence (D.1.4) shows that for Im z = 0, |z| ≤R
|F(z, h)| ≤eeCh−Lδ+/(δ++δ−)δ−δ−/(δ++δ−)
+
= eeC/(1+hL)δ(h)−1/(1+hL) ≤eC+1δ(h)−1.
(7.3.10)
Since ∥Q(z, h)∥= supf,g |Ff,g(z, h)|, the lemma follow.
□
REMARK. The proof shows that we also have
(7.3.11)
∥Q(z, h)∥≤e2C+2δ(h)−1 for | Re z| ≤R and | Im z| ≤δ(h).
That follows from using (D.1.5) applied with |y| ≤δ+ = δ(h). This remark
will be useful in §7.5.
Proof of Theorem 7.6. 1. We argue by contradiction. Suppose
χ ∈C∞
c (Rn; [0, 1]),
χ(x) = 1, x ∈U.
Then for complex scaling starting outside of U,
χ(P(h) −E(h))−1χε0(h) = χ(Pθ(h) −E(h))−1χ(P(h) −E(h))u(h)
= χ(Pθ(h) −E(h))−1(Pθ(h) −E(h))u(h)
= χu(h) = u(h).
Hence if we show that
(7.3.12)
Res(P(h)) ∩D(E(h), ε(h)) = ∅
implies
(7.3.13)
∥χ(P(h) −E(h))−1χ∥L2→L2 < 1
2∥ε0(h)∥−1,
we obtain a contradiction to ∥u(h)∥= 1.
2. We can assume that for some c0
∥ε0(h)∥≥e−c0/h
450
7. FROM QUASIMODES TO RESONANCES
E(h)
1
2ε(h)
ε(h)
h−n−1δ(h)
δ(h)
1
2ε(h)
Res P(h)
Figure 7.3. The two discs D(E(h), 2−jε(h)), j = 0, 1 used in the proof
of Theorem 7.6: absence of resonances in D(E(h), ε(h)) and Theorem
7.5 imply bounds on the resolvent in D((E(h), 1
2ε(h). We can then place
a rectangle [E(h) −1
4ε(h), E(h) + 1
4ε(h)] + i[−h−n−1δ(h), δ(h)] inside of
that disc and apply Lemma 7.7.
and then put
ε(h) = h−2(n+1)∥ε0(h)∥.
We note that (7.3.6) holds and that
(7.3.14)
log(1/ε(h)) ≤C1/h.
To deduce (7.3.13) from (7.3.12) with this choice of ε(h) we will use Lemma
7.7.
Theorem 7.5 and (7.3.14) show that for for some constant C,
∥χR(z, h)χ∥L2→L2 ≤AeAh−n log(2/ε(h)) ≤CeCh−n−1,
for
z ∈D(E(h), ε(h)) \
[
w∈Res(P(h))
D(w, 1
2ε(h)).
The assumption (7.3.12) then gives
∥χR(z, h)χ∥L2→L2 ≤CeCh−(n+1),
z ∈D(E(h), 1
2ε(h)),
∥χR(z, h)χ∥L2→L2 ≤1/ Im z,
Im z > 0,
where the last inequality comes from self-adjointness of P(h):
∥(P(h) −z)−1∥L2→L2 = 1/ Im z,
Im z > 0.
7.3. FROM QUASIMODES TO RESONANCES
451
(a)
(b)
(c)
(d)
Figure 7.4. Examples of one-dimensional potentials illustrating condi-
tion (7.3.2): the component of inﬁnity is non trapping (that is (7.3.2)
holds) in cases (a),(b),(c) but not (d).
3. We can now apply Lemma 7.7 with
Q(z, h) = χR(z, h)χ,
δ(h) = M∥ε0(h)∥,
M ≫1,
a(h) = E(h) −1
4ε(h), b(h) = E(h) + 1
4ε(h),
The assumptions (7.3.7) are satisﬁed as
(1
2ε(h))2 = 1
4h−4(n+1)∥ε0(h)∥2 ≥Ch−3(n+1)M2∥ε0(h)∥2
= Ch−3(n+1)δ(h)2,
if h is small enough. (There is no push for optimality here.) Thus (7.3.9)
gives (7.3.13) if M is chosen large enough:
∥χ(P(h) −E(h))−1χ∥= ∥χR(E(h), h)χ∥≤eC+1δ(h)−1
= eC+1M−1∥ε0(h)∥−1 ≤1
2∥ε0(h)∥−1.
Returning to Step 1 of the proof we have obtained the needed contradiction
to the assumption (7.3.12).
□
We conclude this section by describing a dichotomy for imaginary parts
of resonances in the case a potential barrier for which the component of
inﬁnity is non-trapping. This phenomenon of resonances splitting into those
close to the real axis and those far away occurs in many other settings,
for instance in transmission problems, see Sj¨ostrand–Vodev [SV97] and
Galkowski [Ga19].
452
7. FROM QUASIMODES TO RESONANCES
THEOREM 7.8 (Dichotomy for resonance widths). Suppose that
P(h) = −h2∆+ V satisﬁes (7.3.2) for some E > 0.
Then there exist δ > 0, S > 0 such that for every M there exists h0 > 0,
so that for 0 < h < h0,
(7.3.15) z ∈Res(P(h)),
| Re z −E| < δ =⇒



Im z > −e−S/h
or
Im z < −Mh log(1/h).
for 0 < h < h0.
REMARKS. 1. Condition (7.3.2) means that the inﬁnity component of
the energy surface p = E is non trapping – see Fig. 7.4.
2. We have a stronger conclusions than (7.3.15): all resonances with Im z >
−e−S/h come from quasimodes localized in p−1(E) \ Σ∞and hence can be
related to eigenvalues of the reference problem P1(h) presented in the ﬁrst
example – see Exercise 7.3.
Proof. 1. Let Pθ(h) be the complex scaled operator obtained by considering
P(h) as a black box Hamiltonian – see §4.5. In particular, Pθ(h) coincides
with P(h) near supp V and supp(gij −δij). If z ∈Res(P(h)) we consider
the corresponding resonant state
(7.3.16)
(Pθ(h) −z)uθ = 0,
∥uθ∥L2(Γθ) = 1.
2. Let χ ∈C∞
c (Rn; [0, 1]) satisfy
(7.3.17)
χ(x) = 1 near π(Σ0) and χ(x) = 0 near π(Σ∞).
That is possible as Σ0 and Σ∞are closed and disjoint. Condition (7.3.17)
implies that
(7.3.18)
V (x) > E for x ∈supp dχ .
We ﬁrst claim that for z and uθ satisfying (7.3.16) and some S > 0 we
have the following dichotomy for small enough h:
(7.3.19)
∥χuθ∥< e−S/h or
Im z > −e−S/h.
3. To prove (7.3.19) use self-adjointness of P(h) to write
−2i Im z∥χuθ∥2 = ⟨(P(h) −z)χuθ, χuθ⟩−⟨χuθ, (Pθ(h) −z)χuθ⟩
= ⟨[P(h), χ]uθ, χuθ⟩.
In view of (7.3.18), Agmon estimates (see [Zw12, Theorem 7.4]) show that
∥[P(h), χ]uθ∥< e−2S/h∥uθ∥
7.3. FROM QUASIMODES TO RESONANCES
453
for some S > 0 and h small enough. Hence
| Im z|∥χuθ∥< e−2S/h,
and (7.3.19) follows.
4. We now show that for any M > 1 here exists h0 such that for 0 < h < h0,
(7.3.20)
∥χuθ∥< e−S/h =⇒Im z < −Mh log(1/h).
In view of (7.3.19) that will prove the theorem.
To establish (7.3.20) we use (7.3.2) to ﬁnd V0 ∈C∞
c (Rn; R) such that
(7.3.21)
supp(V −V0) ⊂supp χ,
V0(x) > E,
x /∈π(Σ∞),
where χ satisﬁes (7.3.17). That means that V0 “ﬁlls in” the ﬁnite components
of the energy surface of V . (Its role is the opposite to that of V1 in the ﬁrst
example of this section.) Then
{(x, ξ) : |ξ|2
g + V0(x) = E} = Σ∞
and the assumption (7.3.2) shows that
|ξ|2
g + V0(x) = E =⇒
|π exp(tHp0)(x, ξ)| →∞,
t →±∞,
where p0(x, ξ) = |ξ|2
g + V0(x). That means that the energy level E is non-
trapping for P0(h). If P0,θ(h) is the corresponding scaled operator. From
(6.4.17) we see that
(7.3.22)
∥(P0,θ(h) −z)−1∥≤h−C0M,
z ∈[E −δ, E + δ] −i[0, Mh log(1/h)],
for 0 < h < h0.
5.
Suppose that (7.3.20) is false that is, ∥χuθ∥< e−S/h and Im z ≥
−Mh log(1/h). Because of (7.3.21) we can choose eχ ∈C∞
c (Rn; [0, 1]) such
that χ = 1 on a neighbourhood of supp eχ and
(Pθ(h) −z)(1 −eχ) = (P0,θ(h) −z)(1 −eχ).
Hence
(1 −eχ)uθ = (P0,θ(h) −z)−1(P0,θ(h) −z)(1 −eχ)uθ
= (P0,θ(h) −z)−1(Pθ(h) −z)(1 −eχ)uθ
= (P0,θ(h) −z)−1[Pθ(h), eχ]uθ.
(7.3.23)
We can ﬁnd open sets U ⊂W such that supp deχ ⊂U and W ⋐{χ = 1}.
Semiclassical elliptic estimates (see [Zw12, Theorem 7.1]) and ∥χuθ∥<
454
7. FROM QUASIMODES TO RESONANCES
e−S/h then give
∥[Pθ(h), eχ]uθ∥L2 ≤Ch∥uθ∥H1
h(U)
≤Ch∥(Pθ(h) −z)uθ∥L2(W) + Ch∥uθ∥L2(W)
≤Ch∥χuθ∥≤Ce−S/h.
Combined with (7.3.22) and (7.3.23) this gives
1 = ∥uθ∥≤∥(1 −eχ)uθ∥+ ∥eχuθ∥
≤∥(1 −eχ)uθ∥+ e−S/h ≤2e−S/h
which provides an obvious contradiction for h small enough.
□
