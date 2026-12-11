---
doc_id: arxiv-1602.00764v1
doc_title: "INHOMOGENEOUS GENERALIZATION OF MULTISPECIES TOTALLY ASYMMETRIC ZERO RANGE PROCESS"
section_id: sec-002-21-definition-of-n-itazrp
section_title: "Definition of n-iTAZRP"
section_number: 2.1
pages: 2-4
source_pdf: arxiv-1602.00764v1.pdf
source_sha256: 861a472e1d7c54fe
toc_source: outline
---
site i ∈ ZL is assigned with a local state σi = ( σ1
i , . . . , σn
i ) ∈ (Z≥0)n which is interpreted as an
assembly of n species of particles as
σ1
i
/bracehtipdownleft /bracehtipupright/bracehtipupleft /bracehtipdownright
1 . . .1
σ2
i
/bracehtipdownleft /bracehtipupright/bracehtipupleft /bracehtipdownright
2 . . .2 . . .
σn
i
/bracehtipdownleft /bracehtipupright/bracehtipupleft /bracehtipdownrightn . . . n (2.1)
The ordering of particles within a site does not matter. A local state α is speciﬁed uniquely
either by multiplicity representation α = (α1, . . . , αn) ∈ (Z≥0)n as above or multiset representation
α = ( α1, . . . , αr) ∈ [1, n]r with 1 ≤ α1 ≤ · · · ≤ αr ≤ n. For example the 4-iTAZRP local state
(3, 0, 2, 1) in the former is (1 , 1, 1, 3, 3, 4) in the latter. In general they are related by αa = #{j ∈
[1, r] | αj = a} and r = |α| := α1 + · · · + αn.
Let ( α, β) and ( γ, δ) be pairs of local states. Let ( β1, . . . , βr) be the multiset representation of
the β, hence 1 ≤ β1 ≤ · · · ≤ βr ≤ n. For the two pairs we deﬁne > by
(α, β) > (γ, δ)
def
⇐ ⇒γ = α ∪ {βk, βk+1, . . . , βr}, δ = (β1, β2, . . . , βk−1) for some k ∈ [1, r], (2.2)
where α ∪ {βk, βk+1, . . . , βr} is a union as a multiset. For instance in the multiset representation
we have2
(124, 2335) > (1245, 233), (12345, 23), (123345, 2), (1223345, ∅),
(235, 12446) > (2356, 1244), (23456, 124), (234456, 12), (2234456, 1), (12234456, ∅),
(∅, 255) > (5, 25), (55, 2), (255, ∅),
(3446, ∅) > none.
(2.3)
Let w1, . . . , wn ∈ R>0 be parameters. By inhomogeneous n-species totally asymmetric zero range
process (n-iTAZRP) we mean a stochastic process on ZL in which neighboring pairs of local states
(σi, σi+1) = ( α, β) change into ( σ′
i, σ′
i+1) = ( γ, δ) such that ( α, β) > (γ, δ) with the transition rate
wβk in the situation (2.2) depicted as
α1 . . . α s β1 . . . . . . . . βr
βk . . . βr
❄
σi = α σi+1 = β
rate wβk
✲ α1 . . . αs βk . . . βr β1 . . . βk−1
σ′
i = γ σ′
i+1 = δ
Here 1 ≤ β1 ≤ · · · ≤ βr ≤ n, i ∈ ZL and k ∈ [1, r] is arbitrary. Note that βk = min( γ \α) in the
multiset representation. Thus the rate can take arbitrary values depending on the minimum of the
species of the particles that have hopped to the left. As an example , the ﬁrst line in (2.3) implies
2 Here and in what follows, a multiset (set accounting for mult iplicity of elements), say {1, 1, 3, 5, 6}, is abbreviated
to 11356, which does cause a confusion since all the examples in this paper shall be concerned with the case n ≤ 9.
INHOMOGENEOUS TAZRP 3
that the following local transitions take place with the respective ra te:
local transitions rate
124 2335 1245 233 w5
5
❄ ✲
124 2335 12345 23 w3
35
❄ ✲
124 2335 123345 2 w3
335
❄ ✲
124 2335 1223345 w2
2335
❄ ✲
This dynamics is totally asymmetric in that particles can hop only to the left adjacent site. Their
interaction is of zero range in that the hopping priority for larger species particles is respected only
among those occupying the same departure site and no constraint is imposed on the status of the
destination site nor the number of particles that hop at a transition . It is inhomogeneous for n ≥ 2
in that the transition rate depends on those hopping particles. A pa ir (α, β) of adjacent local states
has |β| possibilities to change into. (The symbol |β| has been deﬁned after (2.1).) This model was
ﬁrst introduced in [16] and further studied in [17] for the homogene ous case w1 = · · · = wn = 1 in
the opposite convention that smaller species particles have the prio rity to move.
The n-iTAZRP dynamics obviously preserves the number of particles of ea ch species. Thus the
problem splits into sectors labeled with multiplicity m = (m1, . . . , mn) ∈ (Z≥0)n of the species of
particles:
S(m) = {σ = (σ1, . . . , σL) | σi = (σ1
i , . . . , σn
i ) ∈ (Z≥0)n,
L∑
i=1
σi = m}. (2.4)
A sector S(m) such that ma ≥ 1 for all a ∈ [1, n] is called basic. Non-basic sectors are equivalent
to a basic sector for n′-iTAZRP with some n′ < n by a suitable relabeling of species and wk’s.
Henceforth we shall exclusively deal with basic sectors in this paper .
A local state σi in (2.4) can take N = ∏ n
a=1(ma + 1) possibilities in view of (2.1). Let {|σ ⟩ =
|σ1, . . . , σL⟩} be a basis of ( CN )⊗L. Denoting by P(σ1, . . . , σL; t) the probability of ﬁnding the
system in the conﬁguration σ = (σ1, . . . , σL) at time t, we set
|P (t)⟩ =
∑
σ ∈S(m)
P(σ1, . . . , σL; t)|σ1, . . . , σL⟩.
This actually belongs to a subspace of ( CN )⊗L of dimension # S(m) = ∏ n
a=1
(L+ma−1
ma
)
which is
in general much smaller than N L reﬂecting the constraint in (2.4).
Our n-iTAZRP is a continuous-time Markov process governed by the mast er equation
d
dt |P (t)⟩ = HiTAZRP|P (t)⟩,
where the Markov matrix has the form
HiTAZRP =
∑
i∈ZL
hi,i+1, h |α, β⟩ =
∑
γ,δ
hγ,δ
α,β|γ, δ⟩. (2.5)
Here hi,i+1 is the local Markov matrix that acts as h on the i-th and the ( i + 1)-th components
non-trivially and as the identity elsewhere. If the transition rate of the adjacent pair of local
states ( α, β) → (γ, δ) is denoted by w(αβ → γδ), the matrix element of the h is given by hγ,δ
α,β =
4 ATSUO KUNIBA, SHOUYA MARUYAMA, AND MASATO OKADO
w(αβ → γδ) − θ
(
(α, β) = ( γ, δ)
) ∑
γ′,δ′ w(αβ → γ′δ′). Our n-iTAZRP corresponds to the choice
w(αβ → γδ) = θ
(
(α, β) > (γ, δ)
)
wmin(γ\α), therefore the general formula, which is independent of
w(αβ → αβ), gives
hγ,δ
α,β =



wmin(γ\α) if ( α, β) > (γ, δ),
−g(β) if ( α, β) = ( γ, δ),
0 otherwise .
(2.6)
g(β) = w1β1 + · · · + wnβn for β = (β1, . . . , βn) in multiplicity representation . (2.7)
