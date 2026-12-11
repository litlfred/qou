---
doc_id: arxiv-1606.00639v2
doc_title: "Product blocking measures and a particle system proof of the Jacobi triple product Márton Balázs∗ Ross Bowen †"
section_id: sec-015-6-general-proofs
section_title: "General proofs"
section_number: 6
pages: 10-14
source_pdf: arxiv-1606.00639v2.pdf
source_sha256: 2797fddb31cd1d60
toc_source: outline
doc_brief: "Product blocking measures and a particle system proof of the Jacobi triple product Márton Balázs∗ Ross Bowen † — We review product form blocking measures in the general fram ework of nearest neighbor"
---
We start with showing that under the attractivity condition s the dynamics is well-
deﬁned.
Proof of Lemma 2.1. We emphasize again that by construction our state space is
countable. Hence we can directly apply the theory of countab le Markov chains with-
out the need of using heavy analytic tools like semigroup and generator machinery. In
10
particular, we do not need to look at Feller property; our pro cesses indeed might fail
to be Feller (using the discrete topology of the countable st ate space) with attractivity
being the only assumption on the jump rates. Nevertheless th e inﬁnitesimal descrip-
tion gives a unique deﬁnition of the Markov process as soon as one demonstrates that
the rates are non-explosive, see [22, Chapter 2.5]. Hence we turn to proving this using
the attractivity assumption only.
• When both ωmax and ωmin are ﬁnite, then the jump rates are uniformly bounded
and no explosion can occur.
• When both are inﬁnite, by (2.2) and (2.1) both ℓ and r are ﬁnite. If r = 0 = ℓ,
then our process is a two-sided birth and death process with d ecreasing birth
rates towards positive values and decreasing death rates to wards negative values,
and no explosion can occur. Otherwise, without loss of gener ality, we assume
r > 0, and for the process ω(t) evolving according to the above dynamics, deﬁne
the height function initially by
h 1
2
(0) : = 0; hk+ 1
2
(0) : =



h 1
2
(0) +
0∑
i=k+1
ωi(0), for ℓ − 1 ≤ k < 0,
h 1
2
(0) −
k∑
i=1
ωi(0), for 0 < k ≤ r.
Increasing hk+ 1
2
by one for a ω → ωk,k+1 jump and decreasing it for a ω →
ωk+1,k jump (including the boundary jumps!) will then keep the abov e display
for all later times t. Now notice that max ℓ− 1≤ k≤ r hk+ 1
2
(t) increases by rates
bounded by ( r − ℓ) · p(0, 0) + qℓ(0) + pr(0) and similarly, min ℓ≤ k<r hk+ 1
2
(t) de-
creases by rates bounded by ( r − ℓ) · q(0, 0) + pℓ(0) + qr(0), again no explosion
can occur.
• When ωmax = ∞ but ωmin is ﬁnite, then r < ∞, and the total number of
particles, ∑ r
i=ℓ(ωi(t) − ωmin) starts with a ﬁnite value at time zero. It can
only increase at the boundary (or boundaries, if ℓ > −∞) with rate at most
qr(ωr(t)) ≤ qr(ωmin) (or also pℓ(ωℓ(t)) ≤ pℓ(ωmin), if ℓ > −∞), and again no
explosion can occur. The case ωmin = −∞ and ωmax ﬁnite is handled similarly.
Next we prove the stationarity result for the distribution µc.
Proof of Theorem 3.1. The statement has two main parts. First, the measure µc is
concentrated on Ω and second, it is stationary and reversibl e for our dynamics.
For the ﬁrst part, the interesting case is when ℓ = −∞ or r = ∞. In these cases
ωmin or ωmax, respectively, are ﬁnite and we need to show that Np or Nh, respectively,
are µc-a.s. ﬁnite. For ﬁnite ωmin or ωmax the marginal (3.2) can be rewritten into,
respectively,
(6.1) µθ(z) = eθ(z− ωmin)/f(z)!∑
y∈ I
eθ(y− ωmin)/f(y)! = e− θ(ωmax− z)/f(z)!∑
y∈ I
e− θ(ωmax− y)/f(y)! .
We show that for ℓ = −∞ and ωmin > −∞, Np is µc-a.s. ﬁnite, the case r = ∞ and
ωmax < ∞ is very similar. Deﬁne Ai, i ≤ 0, as the event that there is a particle at
position i:
Ai : = {z : zi ⁄= ωmin}.
11
Then
µc{Ai} =
ωmax
∑
z=ωmin+1
eθi(z− ωmin)/f(z)!
∑
y∈ I
eθi(y− ωmin)/f(y)! = e θi
ωmax− 1∑
x=ωmin
eθi(x− ωmin)/f(x + 1)!
∑
y∈ I
eθi(y− ωmin)/f(y)!
≤ eθi
f (ωmin)
ωmax− 1∑
x=ωmin
eθi(x− ωmin)/f(x)!
∑
y∈ I
eθi(y− ωmin)/f(y)! ≤ eθi
f (ωmin) .
With the choices (3.3) this is summable for i ≤ 0, hence Borel-Cantelli ensures µc-a.s.
ﬁnitely many occurrence of the Ai’s which implies µc-a.s. ﬁniteness of Np.
We now turn to proving reversibility of µc w.r.t. the dynamics (notice that this
implies stationarity as well for any Markov chain). First no tice that µc(z) ⁄= 0 for any
z ∈ Ω. The generators Lℓ (when ℓ > −∞) and Lr (when r < ∞), and each summand
in Lbulk describe disjoint moves and their inverses, and reversibil ity follows from
µc(z)pℓ(zℓ) = µc(zℓ− 1,ℓ)qℓ(zℓ + 1) if ℓ > −∞,
µc(z)pr(zr) = µc(zr,r+1)qr(zr − 1) if r < ∞,
µc(z)p(zi, z i+1) = µc(zi,i+1)q(zi − 1, z i+1 + 1), ℓ − 1 < i < r.
Expanding these via the deﬁnitions, and simplifying the pro duct measure on all un-
changed bits of z gives
1
Z(θℓ)
eθℓ zℓ
f (zℓ)! pℓ(zℓ) = 1
Z(θℓ)
eθℓ(zℓ+1)
f (zℓ + 1)! qℓ(zℓ + 1)
1
Z(θℓ)
eθrzr
f (zr)! pℓ(zr) = 1
Z(θr)
eθr(zr− 1)
f (zr − 1)! qr(zr − 1)
eθizi eθi+1zi+1 ps(zi, z i+1 + 1)f (zi)
Z(θi)Z(θi+1)f (zi)!f (zi+1)! = eθi(zi− 1)eθi+1(zi+1+1)qs(zi, z i+1 + 1)f (zi+1 + 1)
Z(θi)Z(θi+1)f (zi − 1)!f (zi+1 + 1)!
which in turn directly follow from (3.3).
We proceed with investigating the doubly inﬁnite volume cas e and the conditional
distributions ν n.
Proof of Lemma 3.3. That the conditional distribution is well deﬁned follows fr om the
fact that µc is positive for all states in Ω, hence the condition is non-de generate. Using
the two forms (6.1) of the marginals, and (3.3), any state z with N (z) = n has
(6.2) ν n(z) =
(∏
i≤ 0
e(c+i(ln p− ln q))(zi − ωmin )
f (zi)!
)( ∏
i>0
e− (c+i(ln p− ln q))(ωmax − zi)
f (zi)!
)
∑
y : N(y)=n
(∏
i≤ 0
e(c+i(ln p− ln q))(yi − ωmin )
f (yi)!
)( ∏
i>0
e− (c+i(ln p− ln q))(ωmax − yi )
f (yi)!
) .
Notice that the products are ﬁnite, hence in this form the den ominators in (6.1) are
also ﬁnite and could already be cancelled. Next, separating the factors with c in
them gives e − cN (z) in the numerator, and e − cN (y) in each term of the sum in the
denominator. Since both are e − cn, they cancel out from νn(z).
We now start preparing the proof of Lemma 5.1 while keeping ge neral ﬁnite ωmin
and ωmax for the rest of this section. Deﬁne the shift by an integer j as
(τ jz)i : = zi+j, and abbreviate τ : = τ 1.
12
Then a simple calculation gives
(6.3) N (τ z) =
∞∑
i=1
(ωmax − zi+1) −
0∑
i=−∞
(zi+1 − ωmin) = N (z) − (ωmax − ωmin),
and recursively
(6.4) N (τ jz) = N (z) − j · (ωmax − ωmin).
To prepare the proof of the Jacobi triple product, we investi gate how µc reacts to
shifts, still in the doubly inﬁnite volume case.
Lemma 6.1. For any i ∈ Z and z ∈ Ω ,
(6.5) µc(τ jz) =
(q
p
) (ωmax− ωmin) j2 − j
2 − N(z)j
· ec(ωmax− ωmin)j · µc(z).
Proof. The starting point is the ﬁnite-product expansion, as seen i n (6.2), of
µc (τ z)
µc(z) ,
where again the normalizations could be cancelled out in thi s way of writing the
products:
µc(τ z)
µc(z) =
(∏
i≤ 0
e(c+i(ln p− ln q))(zi+1 − ωmin )
f (zi+1)!
)( ∏
i>0
e− (c+i(ln p− ln q))(ωmax − zi+1)
f (zi+1)!
)
(∏
i≤ 0
e(c+i(ln p− ln q))(zi − ωmin )
f (zi)!
)( ∏
i>0
e− (c+i(ln p− ln q))(ωmax − zi)
f (zi)!
)
=
(∏
j≤ 0
e(c+(j− 1)(ln p− ln q))(zj − ωmin )
f (zj )!
)( ∏
j>0
e− (c+(j− 1)(ln p− ln q))(ωmax − zj )
f (zj )!
)
(∏
i≤ 0
e(c+i(ln p− ln q))(zi − ωmin )
f (zi)!
)( ∏
i>0
e− (c+i(ln p− ln q))(ωmax − zi)
f (zi)!
)
· ec(z1− ωmin)
f (z1)! · f (z1)!
e− c(ωmax− z1)
= e (ln p− ln q)N(z)+c(ωmax− ωmin) =
(p
q
) N(z)
ec(ωmax− ωmin).
Applying this now for τ jz in combination with (6.4) gives
µc(τ j+1z) =
(p
q
) N(z)− j(ωmax− ωmin)
ec(ωmax− ωmin) · µc(τ jz),
the solution of which, with initial data µc(τ 0z) = µc(z), is (6.5).
From now on, Greek quantities will denote random variables d istributed according
to the measures they are featured in. Formula (6.5) gives par tial information on the
distribution of N (ω) under the measure µc.
Corollary 6.2. For any j, n ∈ Z,
µc{
N (ω) = n−j(ωmax−ωmin)
}
=
(q
p
) (ωmax− ωmin) j2 − j
2 − nj
ec(ωmax− ωmin)j µc{N (ω) = n}.
13
Proof. Notice τ j is one-to-one, and recall (6.4).
µc{N (ω) = n − j(ωmax − ωmin)} =
∑
z : N(z)=n− j(ωmax− ωmin)
µc(z)
=
∑
y : N(y)=n
µc(τ jy)
=
(q
p
) (ωmax− ωmin) j2 − j
2 − nj
ec(ωmax− ωmin)j ∑
y : N(y)=n
µc(y)
=
(q
p
) (ωmax− ωmin) j2 − j
2 − nj
ec(ωmax− ωmin)jµc{N (ω) = n}.
We can now also see how the conditional distributions ν n react to shifts.
Corollary 6.3. For any n, j ∈ Z, and z ∈ Ω with N (z) = n,
ν n− j(ωmax− ωmin)(τ jz) = ν n(z).
Proof. Just apply the deﬁnitions and the above.
νn− j(ωmax− ωmin)(τ jz) =
µc(τ jz)
µc{
N (ω) = n − j(ωmax − ωmin)
}
=
µc(z)
µc{
N (ω) = n
} = ν n(z).
