---
doc_id: arxiv-1506.04490v3
doc_title: "MULTISPECIES TASEP AND COMBINATORIAL R"
section_id: sec-015-52-generalized-dynamics
section_title: "Generalized dynamics"
section_number: 5.2
pages: 14-14
source_pdf: arxiv-1506.04490v3.pdf
source_sha256: 7b609a820af97cbd
toc_source: outline
---
Ti and τi in Proposition 3.4 from the viewpoint of crystal base theory. Let Bl,s (1 ≤ l < L, s ≥ 1) be
the crystal of the irreducible Uq( ˆslL) module (so-called Kirillov-Reshetikhin module) corresponding
to the l × s rectangular shape Young diagram [18, 23]. Elements of Bl,s are labeled with the semi-
standard tableaux on the Young diagram with entries {1, . . . , L}. The family Bl,s includes Bl (2.1)
as Bl, 1 = Bl, and again there is a bijection Bl,s ⊗ Bl′,s ′
→ Bl′,s ′
⊗ Bl,s called the combinatorial
R. For an arbitrary pair of ( l, s) and ( l′, s′), an algorithm for ﬁnding the image of the R is known
[23] which reduces to the NY-rule for s = s′ = 1.
Associated with any crystal Br,s we introduce the maps T = T r,s : B(m) ⊗ Br,s → Br,s ⊗ B(m)
and Tu : B(m) → B (m) for each u ∈ Br,s by a scheme similar to (3.14) and (3.16). Namely we set
T (b1 ⊗ · · · ⊗ bn ⊗ u) = u′ ⊗ b′
1 ⊗ · · · ⊗ b′
n and Tu(b1 ⊗ · · · ⊗ bn) = b′
1 ⊗ · · · ⊗ b′
n, where u′ ∈ Br,s
and b′
i ∈ Bli are obtained by sending u ∈ Br,s to the left through b1 ⊗ · · · ⊗ bn by a successive
application of the combinatorial R: Bli ⊗ Br,s → Br,s ⊗ Bli . Maps like Tu have been studied
extensively as a time evolution with carrier u in the context of integrable cellular automata known
as box-ball systems and their generalizations [14]. Based on computer experiments we pr opose
Conjecture 5.1. For σ ∈ S(m), let π−1(σ ) ⊂ B (m) denote the preimage of the map π (3.20).
Then the set π ◦ Tu
(
π−1(σ )
)
consists of a single element for any u ∈ Br,s .
Admitting the conjecture we are able to introduce a new time evolutio n τu on S(m) by τu :=
π ◦ Tu ◦ π−1. The deﬁnition is equivalent to replacing Ti and τi in the commutative diagram of
Proposition 3.4 by Tu and τu, respectively. The detail of the dynamics will be illustrated elsewher e.
The map T = T r,s is invertible as it is a composition of combinatorial R’s.
Now we introduce new stochastic processes on B(m) and S(m) analogous to the multiline process
and the n-TASEP, respectively. They are deﬁned by letting each state unde rgo the respective time
evolutions Tu and τu with an equal probability with respect to u ∈ Br,s . Then from the invertibility
of T , exactly the same argument as [11, p821] proves that the steady states are given by the uniform
probability distribution for the former and by (3.21) for the latter. In this way we ﬁnd a curious
feature of the probability distribution (3.21) that it yields a simultaneous steady state for the family
of stochastic processes on S(m) associated with the crystals Br,s as well as for the n-TASEP.
