---
doc_id: arxiv-1511.09168v2
doc_title: "MULTISPECIES TOTALLY ASYMMETRIC ZERO RANGE PROCESS"
section_id: sec-002-21-definition-of-n-tazrp
section_title: "Definition of n-TAZRP"
section_number: 2.1
pages: 3-4
source_pdf: arxiv-1511.09168v2.pdf
source_sha256: 9523f56c49eba4c7
toc_source: outline
---
site i∈ ZL is assigned with a local state σi = ( σ1
i , . . . , σn
i )∈ (Z≥0)n which is interpreted as an
assembly of n species of particles as
σ1
i
/bracehtipdownleft/bracehtipupright/bracehtipupleft /bracehtipdownright
1 . . .1
σ2
i
/bracehtipdownleft/bracehtipupright/bracehtipupleft /bracehtipdownright
2 . . .2 . . .
σn
i
/bracehtipdownleft/bracehtipupright/bracehtipupleft /bracehtipdownrightn . . . n (2.1)
The ordering of particles within a site does not matter. A local state α is speciﬁed uniquely either
by multiplicity representation α = ( α1, . . . , αn)∈ (Z≥0)n as above or multiset representation α =
(α1, . . . , αr)∈ [1, n]r with 1≤ α1≤···≤ αr≤ n. They are related by αa = #{j∈ [1, r]| αj = a}
and r =|α| := α1 +··· + αn.
Let ( α, β) and ( γ, δ) be pairs of local states. Let ( β1, . . . , βr) be the multiset representation of
β, hence 1 ≤ β1≤···≤ βr≤ n. For the two pairs we deﬁne > by
(α, β) > (γ, δ)
def
⇐⇒ γ = α∪{ β1, . . . , βk}, δ = (βk+1, . . . , βr) for some k∈ [1, r], (2.2)
where α∪{ β1, . . . , βk} is a union as a multiset. For instance in multiset representation we hav e1
(1356, 114) > (11356, 14), (111356, 4), (1113456,∅),
(235, 12446) > (1235, 2446), (12235, 446), (122345, 46), (1223445, 6), (12234456,∅),
(∅, 225) > (2, 25), (22, 5), (225,∅),
(344,∅) > none.
(2.3)
We let ( α, β)≥ (γ, δ) mean ( α, β) > (γ, δ) or ( α, β) = ( γ, δ).
By n-TAZRP we mean a stochastic process on ZL in which neighboring pairs of local states
(σi, σi+1) = ( α, β) change into ( γ, δ) such that ( α, β) > (γ, δ) with a uniform transition rate. For
example the ﬁrst line in (2.3) implies that the following local transitions t ake place with an equal
rate:
1356 114 11356 14
1
❄ ✲
1356 114 111356 4
11
❄ ✲
1356 114 1113456
114
❄ ✲
In general we let τ k
i : ( σ1, . . . , σL)↦→(σ′
1, . . . , σ′
L) denote the transition (2.2) in which smaller
species k particles move from the ( i + 1)-th site to the i-th site with no change elsewhere:
τ k
i : α1 . . . αs β1 . . . . . . . . βr
β1 . . . βk
❄
σi σi+1
✲ α1 . . . αs β1 . . . βk βk+1 . . . βr
σ′
i σ′
i+1 (2.4)
1 Here and in what follows, a multiset (set accounting for mult iplicity of elements), say {1,1,3,5,6}, is abbreviated
to 11356, which does not cause a confusion since all the examp les in this paper shall be concerned with the case
n ≤ 9.
4 ATSUO KUNIBA, SHOUYA MARUYAMA, AND MASATO OKADO
where 1≤ β1≤···≤ βr≤ n, k∈ [1, r], i∈ ZL, and σ′
j = σj for j⁄= i, i+ 1. For a later convenience
we extend τ k
i to all k∈ Z≥1 by setting τ k
i = 1 for k > r which means to move no particle.
This dynamics is totally asymmetric in that particles can hop only to the left adjacent site. Their
interaction is of zero range in that the hopping priority for smaller species particles is respected
only among those occupying the same site. There is no constraint on the status of the destination
site nor number of particles that hop at a transition. A pair ( α, β) of adjacent local states has |β|
possibilities to change into.
The n-TAZRP dynamics obviously preserves the number of particles of ea ch species. Thus we
introduce sectors labeled with multiplicity m = (m1, . . . , mn)∈ (Z≥0)n of the species of particles:
S(m) ={σ = (σ1, . . . , σL)| σi = (σ1
i , . . . , σn
i )∈ (Z≥0)n,
L∑
i=1
σa
i = ma,∀a∈ [1, n]}. (2.5)
A conﬁguration will also be written as σ = (σa
i ). A sector S(m) such that ma≥ 1 for all a∈ [1, n]
is called basic. Non-basic sectors are equivalent to a basic sector for n′-TAZRP with some n′ < n
by a suitable relabeling of species. Thus we shall exclusively deal with b asic sectors in this paper.
A local state σi in (2.5) can take N = ∏ n
a=1(ma + 1) possibilities in view of (2.1). Let {|σ⟩ =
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
in general much smaller than N L reﬂecting the constraint in (2.5).
Our n-TAZRP is a stochastic system governed by the continuous-time ma ster equation
d
dt|P (t)⟩ = HTAZRP|P (t)⟩,
where the Markov matrix has the form
HTAZRP =
∑
i∈ZL
hi,i+1, h |α, β⟩ =
∑
γ,δ
hγ,δ
α,β|γ, δ⟩. (2.6)
Here hi,i+1 is the local Markov matrix that acts as h on the i-th and the ( i + 1)-th components
nontrivially and as the identity elsewhere. If the transition rate of t he adjacent pair of local states
(α, β)→ (γ, δ) is denoted by w(αβ→ γδ), the matrix element of the Markov matrix is given by
hγ,δ
α,β = w(αβ→ γδ)− θ
(
(α, β) = ( γ, δ)
)∑
γ′,δ′ w(αβ→ γ′δ′). Our n-TAZRP corresponds to the
choice w(αβ→ γδ) = θ
(
(α, β) > (γ, δ)
)
, therefore the general formula, which is independent of
w(αβ→ αβ), gives
hγ,δ
α,β =



1 if ( α, β) > (γ, δ),
−|β| if ( α, β) = ( γ, δ),
0 otherwise .
The Markov matrix (2.6) is expressed as
HTAZRP =
∑
i∈ZL
∑
k≥1
(τ k
i − 1), (2.7)
which is actually a ﬁnite sum due to the convention explained after (2.4 ).
