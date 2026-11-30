---
doc_id: arxiv-1604.08304v4
doc_title: "STOCHASTIC R MATRIX FOR Uq(A(1) n )"
section_id: sec-008-34-continuous-time-markov-chains
section_title: "Continuous time Markov chains"
section_number: 3.4
pages: 11-14
source_pdf: arxiv-1604.08304v4.pdf
source_sha256: cd1ce8a4348f752c
toc_source: outline
---
(40) with the homogeneous choice of the parameters µ1 = · · · =µL =µ. We write the relevant Markov
transfer matrix (37) as
τ (λ|µ) := T(λ|µ,...,µ ), (41)
which forms a commuting family [ τ (λ|µ),τ (λ′|µ)] = 0. The matrix elements of (41) are sums of products
of Φ q(γ|β;λ,µ ) (26) where the arrays like β,γ are n-component ones. The discrete time Markov process
(40) can be converted to a continuous time process by taking the e ither limit λ → 1 or λ →µ as we shall
explain below.
First we treat the case λ → 1. The relevant limiting formulas are as follows 7:
Φq(γ|β; 1 + ∆ ,µ ) = Φ q(γ|β; 1,µ ) + ∆ Φ ′
q(γ|β; 1,µ ) +O(∆ 2),
Φq(γ|β; 1,µ ) = δγ,0, S(1,µ )γ,δ
α,β =δδ
α+βδγ,0, (42)
Φ ′
q(γ|β; 1,µ ) := ∂Φq(γ|β;λ,µ )
∂λ
⏐⏐⏐⏐
λ=1
=
{
−qξµ|γ| (q)|γ |−1
(µq|β |−|γ |;q)|γ |
∏ n
i=1
(βi
γi
)
q if |γ|> 0,
∑ |β|−1
i=0
µqi
1−µqi if |γ| = 0,
(43)
where 0 = (0,..., 0) ∈ Zn and ξ is given by (20). By the deﬁnition Φ ′
q(γ|β; 1,µ ) = 0 unless γ ≤β. From
(42), the element of τ (λ|µ) (deﬁned and depicted similarly to (34) and (35)) is expanded as
τ (λ = 1 + ∆ |µ)α1,...,αL
β1,...,βL = ✲✻0 0 · · ·
β1
α1
✲✻0 0
βi
αi
✲✻ 0 · · ·
βi+1
αi+1
✲✻0 0
βL
αL
+ ∆
∑
i∈ZL
∑
γi∈Zn
≥0
✲✻0 0 · · ·
β1
α1
✲✻◦0 γi
βi
αi
✲✻ 0 · · ·
βi+1
αi+1
✲✻0 0 + O(∆ 2).
βL
αL
(44)
The vertices here denote S(λ = 1,µ )γ,δ
α,β. The ﬁrst term leads to τ (1|µ) = idW ⊗L owing to S(1,µ )0,αi
0,βi =δαi
βi
by (42). In the second term, the mark ◦ signiﬁes the unique vertex corresponding to the derivative (43).
Its “vertex weight” is equal to ∂
∂λ S(λ,µ )γi,αi
0,βi |λ=1 =δαi+γi
βi Φ ′
q(γi|βi; 1,µ ) calculated in (43). Introduce the
local (adjacent) transition rate w
(
(α,β ) → (ρ,σ )
)
by
−ǫµw
(
(α,β ) → (ρ,σ )
)
=
∑
γ∈Zn
≥0
✲✻◦0 γ
α
ρ
✲✻ 0
β
σ
= ✲✻◦0 σ −β = δρ+σ
α+β Φ ′
q(α −ρ|α; 1,µ ).
α
ρ
(45)
Here ǫ = ±1 has been inserted to distinguish the two regimes of the model as we shall explain below.
The extra minus sign is included in view of that in (43). The rate satisﬁe s
−ǫµ
∑
ρ,σ∈Zn
≥0
w
(
(α,β ) → (ρ,σ )
)
=
∑
ρ∈Zn
≥0
θ(ρ ≤α +β)Φ ′
q(α −ρ|α; 1,µ ) =
∑
γ∈Zn
≥0
Φ ′
q(γ|α; 1,µ ) = 0, (46)
where the last equality follows by diﬀerentiating (31) with respect to λ and setting λ = 1 afterwards.
According to a general construction, we introduce the matrix h(µ) ∈ End(W ⊗W ) by
h(µ)|α,β ⟩ =
∑
ρ,σ∈Zn
≥0
h(µ)ρ,σ
α,β|ρ,σ ⟩,
h(µ)ρ,σ
α,β =w
(
(α,β ) → (ρ,σ )
)
−δρ
αδσ
β
∑
ρ′,σ′∈Zn
≥0
w
(
(α,β ) → (ρ′,σ ′)
)
= −ǫµ−1δρ+σ
α+β Φ ′
q(α −ρ|α; 1,µ ),
(47)
The last equality is due to (45) and (46). For an interpretation as a lo cal Markov matrix in a continuous
time process, the h(µ) should satisfy
7The small expansion parameter ∆ here should not be confused w ith the coproduct in (1).
12 A. KUNIBA, V. V. MANGAZEEV, S. MARUYAMA, AND M. OKADO
(i)’ Non-negativity;h(µ)ρ,σ
α,β ≥ 0 for (ρ,σ ) ⁄= (α,β ),
(ii)’ Sum-to-zero property;∑
ρ,σh(µ)ρ,σ
α,β = 0,
which are analogue of (i) and (ii) mentioned after (38) for the discre te time case. We see that (i)’ holds
if 0 <q ǫ,µǫ< 1 from the explicit formula (43). The property (ii)’ is obvious by the c onstruction.
Now the expansion (44) is expressed as
τ (λ = 1 + ∆ |µ) = idW ⊗L −ǫµ∆ H +O(∆ 2), H =
∑
i∈ZL
h(µ)i,i+1, (48)
where h(µ)i,i+1 is the local Markov matrix (47) acting on the i-th and the ( i + 1)-th sites. Picking the
O(∆) terms in the time-scaled master equation |P (t −ǫµ∆) ⟩ =τ (λ = 1 + ∆ |µ)|P (t)⟩ and applying (48),
we obtain the continuous time master equation:
d
dt |P (t)⟩ =H|P (t)⟩. (49)
The local Markov matrix (47) acts on the neighboring sites as follows :
h(µ)|α,β ⟩ = −ǫµ−1 ∑
γ∈Zn
≥0
Φ ′
q(γ|α; 1,µ )|α −γ,β +γ⟩, ❄
α β
γ
(50)
It deﬁnes a stochastic dynamics among n species of particles on a one-dimensional lattice. There is no
constraint on the particles for sharing the same site. They jump on ly to the right adjacent site without
any constraint on their occupancy at the destination site either. I f there are αa particles of species a at
the departure site and γa(≤αa) of them are moving out together, the associated transition rate is
−ǫµ−1Φ ′
q(γ|α; 1,µ ) = ǫq
∑
1≤i<j≤n(αi−γi)γjµγ1+···+γn−1(q)γ1+···+γn−1
(µqα1+···+αn−γ1−···−γn;q)γ1+···+γn
n∏
i=1
(αi
γi
)
q
(51)
for a nontrivial case, i.e. if γ1 + · · · +γn ≥ 1. For ǫ = ±1 and the parameters q and µ such that
0 ≤qǫ,µǫ < 1, it deﬁnes a new n-species TAZRP.
When µ = 0, the local transition rate (51) is nonzero only for |γ| = 1 or γ = 0 (no transition). In the
former case it simpliﬁes to
1 −qαb
1 −q q
∑ b−1
j=1αj
ifǫ = 1 and the species of the single particle to hop is b, i.e. γb = 1. It coincides with the rate in [31, p1]
upon reversing the labeling of the species. The single species case n = 1 further goes back to the q-boson
model [28]. When n = 1 and ǫ = 1, the formula (51) for general µ is proportional to the rate given in
[30, p2] under the identiﬁcation µ =s/(1 −q +s).
Next, we proceed to another continuous time Markov chain which ar ises from (41) at λ = µ. As it
turns out, this is closer to the usual derivation of spin chain Hamilton ians (cf. [1, Chap. 10.14]) than
λ = 1. The relevant limiting formulas read
Φq(γ|β;µ + ∆ ,µ ) = Φ q(γ|β;µ,µ ) + ∆ Φ ′
q(γ|β;µ,µ ) +O(∆ 2),
Φq(γ|β;µ,µ ) = δγ,β, S(µ,µ )γ,δ
α,β =δδ
αδγ
β, (52)
Φ ′
q(γ|β;µ,µ ) := ∂Φq(γ|β;λ,µ )
∂λ
⏐⏐⏐⏐
λ=µ
=
{
µ−1qξ (q)|β |−|γ |−1
(µq|γ |;q)|β |−|γ |
∏ n
i=1
(βi
γi
)
q if |β|> |γ|,
µ−1∑ |β|−1
i=0
−1
1−µqi if |β| = |γ|,
(53)
where ξ is again given by (20). The result (52) is depicted as a local shift:
S(µ,µ )γ,δ
α,β = ✲✻α γ
β
δ
STOCHASTIC R MATRIX 13
Consequently the expansion of τ (λ|µ) in the vicinity of λ =µ takes the form
τ (λ =µ + ∆ |µ)α1,...,αL
β1,...,βL
= ✲✻ · · ·
β1
α1
✻
βi
αi
✻
βi+1
αi+1
✲✻ · · ·
βi+2
αi+2
✲✻
βL
αL
+ ∆
∑
i∈ZL
✲✻ · · ·
β1
α1
✻
βi
αi
✻⋄
βi+1
αi+1
✲✻ · · ·
βi+2
αi+2
✲✻
βL
αL
+O(∆ 2).
(55)
All the matrices appearing here as coeﬃcients of ∆ k (k = 0, 1, 2,... ) commute with each other. The ﬁrst
term τ (µ|µ) gives the ZL-cyclic shift operator of the chain. In the second term, the verte x marked with
⋄ signiﬁes ∂
∂λ S(λ,µ )αi+2,αi+1
βi,βi+1 |λ=µ =δαi+1+αi+2
βi+βi+1 Φ ′
q(αi+2|βi+1;µ,µ ) calculated in (53).
Introduce the matrix ˆh(µ) ∈ End(W ⊗W ) by ˆh(µ)|α,β ⟩ =∑
γ,δ
ˆh(µ)γ,δ
α,β|γ,δ ⟩ with the elements
ǫµ−1ˆh(µ)γ,δ
α,β = ✲✻⋄α
β
γ
δ = δγ+δ
α+β Φ ′
q(δ|β;µ,µ ),
where ǫ = ±1 is inserted again to label the two regimes of the model. We remark th at the positions of
γ and δ in this diagram have been interchanged from those in (54). From (53 ) we see that ˆh(µ)γ,δ
α,β ≥ 0
for (α,β ) ⁄= (γ,δ ) if 0 ≤ qǫ,µǫ < 1. Moreover ∑
γ,δ
ˆh(µ)γ,δ
α,β = 0 holds by the reason similar to the last
equality in (46). Thus ˆh(µ) can be interpreted as a local Markov matrix. The expansion (55) is neatly
presented by switching to the transfer matrix in the “moving frame ” ˆτ (λ|µ) := τ (µ|µ)−1τ (λ|µ) as
ˆτ (λ =µ + ∆ |µ) = idW ⊗L +ǫµ−1∆ ˆH +O(∆ 2), ˆH =
∑
i∈ZL
ˆh(µ)i,i+1, (56)
ˆh(µ)|α,β ⟩ =ǫµ
∑
γ∈Zn
≥0
Φ ′
q(β −γ|β;µ,µ )|α +γ,β −γ⟩, ❄
α β
γ
(57)
where the sum is ﬁnite because the summand is zero unless γ ≤β. From the time-scaled master equation
|P (t +ǫµ−1∆) ⟩ = ˆτ (λ =µ + ∆ |µ)|P (t)⟩, we get the continuous time master equation
d
dt |P (t)⟩ = ˆH|P (t)⟩. (58)
The rate for the nontrivial transition γ1 + · · · +γn ≥ 1 is given by
ǫµΦ ′
q(β −γ|β;µ,µ ) = ǫ q
∑
1≤i<j≤nγi(βj −γj )(q)γ1+···+γn−1
(µqβ1+···+βn−γ1−···−γn ;q)γ1+···+γn
n∏
i=1
(βi
γi
)
q
(59)
when γa(≤ βa) among the βa particles of species a in the departure site are hopping to the left. For
ǫ = ±1, it deﬁnes another n-species TAZRP depending on the parameters q andµ such that 0 ≤qǫ,µǫ < 1.
To summarize so far, we have extracted the continuous time Marko v matrices H in (48) and ˆH in (56)
from τ (λ|µ) (41) by the prescription so called Baxter’s formula:
H = −ǫµ−1∂ logτ (λ|µ)
∂λ
⏐⏐⏐⏐
λ=1
, ˆH = ǫµ∂ logτ (λ|µ)
∂λ
⏐⏐⏐⏐
λ=µ
, (60)
where the former may also be presented as H = −ǫµ−1 ∂
∂λτ (λ|µ)|λ=1 in view of τ (1|µ) = idW ⊗L . By the
construction [H, ˆH] = 0 holds. The H (resp. ˆH) represents the n-species TAZRP in which particles hop
to the right (resp. left) with the local transition rate (51) (resp. (59)). They admit two regimes ǫ = ±1
in which the parameters q and µ should be taken in the range 0 ≤qǫ,µǫ < 1.
It turns out that the two models can be identiﬁed through a certain transformation. To explain it, let
us exhibit the regime/parameter dependence as H(ǫ,q,µ ) and ˆH(ǫ,q,µ ). The key to the equivalence is
14 A. KUNIBA, V. V. MANGAZEEV, S. MARUYAMA, AND M. OKADO
the identity
µ−1Φ ′
q−1 (γ|β; 1,µ −1) = Φ ′
q(β −γ|β;µ,µ ), (61)
which can be directly checked from (43) and (53). Comparing (50) a nd (57) by applying (61), one ﬁnds
that the two Markov matrices are linked as
µ−1H(−ǫ,q −1,µ −1) = P ˆH(ǫ,q,µ )P−1. (62)
Here P = P−1 ∈ End(W ⊗L) is the “parity” operator reversing the sites as P|σ1,...,σ L⟩ = |σL,...,σ 1⟩
which adjusts the directions of γ-arrows in (50) and (57). Thus studying either one of H or ˆH for the
two regimes ǫ = ±1 is equivalent to treating the two models concentrating on either on e of the regimes.
It is intriguing that two members in the commuting family {τ (λ|µ)} with respect to λ are linked by the
relation like (62). We will explain the coincidence of the spectra implied b y it also at the level of Bethe
ansatz around (76).
Remark 9. For any a,b ∈ R≥0, the combination H(a,b,ǫ,q,µ ) = aH(ǫ,q,µ ) + b ˆH(ǫ,q,µ ) satisﬁes
H(a,b, −ǫ,q −1,µ −1) = PH(µb,µa,ǫ,q,µ )P−1 and possesses the spectrum obtained by superposing (76)
correspondingly. For 0 ≤qǫ,µǫ < 1, it deﬁnes a Markov matrix of the integrable asymmetric zero rang e
process in which the particles can hop to the both directions.
Let us include a comment on the model corresponding to ˆH(1,q, 0). From (59), the relevant transition
rate is
lim
µ→0
µΦ ′
q(β −γ|β;µ,µ ) =



q
∑
1≤i<j≤nγi(βj−γj )(q)γ1+···+γn−1
n∏
i=1
(βi
γi
)
q
if |γ| ≥ 1,
−(β1 + · · · +βn) if γ = 0.
(63)
It deﬁnes a one-parameter family of integrable n-species TAZRP for 0 ≤ q <1. In particular at q = 0,
the local dynamics is frozen to the situation ∑
1≤i<j≤nγi(αj −γj) = 0. To digest this constraint, let s
be the minimum of the species of the particles that are jumping out. N amely,s ∈ [1,n ] is the smallest
among those satisfying γs> 0. Then the above condition implies γa =αa for all a ∈ [s + 1,n ]. It means
that all the particles with species larger than s must also be jumping out simultaneously. In other words,
larger species particles always have the priority in the multiple particle jumps, and all such events have
an equal rate. Such a stochastic dynamics exactly coincides with th e n-species TAZRP in [17] with the
homogeneous choice of the parameters w1 = · · · = wn therein. Thus (63) can be viewed as deﬁning an
integrableq-melting of it.
Remark 10. Our particle interpretation here and the previous subsection is ent irely based on regarding
the ﬁrst n components in the arrays α = (α1,...,α n+1) as the number of n species of particles. However
it is a matter of option which components one regards so. Changing t hem would lead to apparently
diﬀerent variety of stochastic dynamics of multispecies particle sys tems.
