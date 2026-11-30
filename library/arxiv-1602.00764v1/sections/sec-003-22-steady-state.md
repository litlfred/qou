---
doc_id: arxiv-1602.00764v1
doc_title: "INHOMOGENEOUS GENERALIZATION OF MULTISPECIES TOTALLY ASYMMETRIC ZERO RANGE PROCESS"
section_id: sec-003-22-steady-state
section_title: "Steady state"
section_number: 2.2
pages: 4-6
source_pdf: arxiv-1602.00764v1.pdf
source_sha256: 861a472e1d7c54fe
toc_source: outline
---
|PL(m)⟩ =
∑
σ ∈S(m)
P(σ )|σ ⟩
up to a normalization, called the steady state , which satisﬁes HiTAZRP|PL(m)⟩ = 0 hence is time-
independent. From (2.5) we see that P(σ ) is the (unique up to overall) solution to the linear
equation
∑
i∈ZL
∑
σ′
i,σ′
i+1
hσi,σi+1
σ′
i,σ′
i+1
P(σ1, . . . , σi−1, σ′
i, σ′
i+1, σi+2, . . . , σL) = 0 ∀(σ1, . . . , σL) ∈ S(m), (2.8)
where σ′
i, σ′
i+1 range over (Z≥0)n. In what follows we shall take P(σ )’s to be the degree (n−1)(L−1)
homogeneous polynomials in Z≥0[w1, . . . , wn]3 such that
∑
σ ∈S(m)
P(σ )|w1=···=wn=1 =
n∏
a=1
(L − 1 + ℓa
ℓa
)
,
where ℓa is speciﬁed in (4.1) and the right hand side is # B(m) (4.2). This is natural in view
of Theorem 4.1 and agrees with [16]. The unnormalized P(σ ) will be called the steady state
probability by abusing the terminology.
For n = 1, all the local transitions have the common rate w1 hence there is actually no inhomo-
geneity. The steady state is trivial under the present periodic bou ndary condition in that all the
conﬁgurations σ = (σ1, . . . , σL) ∈ (Z≥0)L in a given sector are realized with the equal probability.
This can be seen by noting that the numbers of conﬁgurations jump ing into and out the σ are
both equal to σ1 + · · · + σL. The relation (2.8) reduces to ∑
i∈ZL
∑
α,β hσi,σi+1
α,β = 0 which is valid
because of ∑
α,β hγ,δ
α,β = (γ − δ)w1. The steady states for the n-iTAZRP with n ≥ 2 are nontrivial.
Example 2.1. We present the steady state in small sectors of 2-iTAZRP and 3-iTA ZRP in the
form
|PL(m)⟩ = |ξL(m)⟩ + C|ξL(m)⟩ + · · · + CL−1|ξL(m)⟩
respecting the symmetry HiTAZRPC = CHiTAZRP under the ZL cyclic shift C : |σ1, σ2, . . . , σL⟩ ↦→
|σL, σ1, . . . , σL−1⟩. The choice of the vector |ξL(m)⟩ is not unique. We employ multiset represen-
tation like |∅, 3, 122⟩, which would have looked as |000, 001, 120⟩ in the multiplicity representation
for the 3-iTAZRP.
3That such a choice is possible will be shown by Theorem 3.1 and Lemma 3.2.
INHOMOGENEOUS TAZRP 5
For the 2-iTAZRP one has
|ξ2(1, 1)⟩ = (w1 + w2)|∅, 12⟩+ w2|1, 2⟩,
|ξ3(1, 1)⟩ = (w2
1 + w1w2 + w2
2)|∅, ∅, 12⟩+ w2
2|∅, 1, 2⟩+ w2(w1 + w2)|∅, 2, 1⟩,
|ξ4(1, 1)⟩ = (w1 + w2)(w2
1 + w2
2)|∅, ∅, ∅, 12⟩+ w3
2|∅, ∅, 1, 2⟩+ w2
2(w1 + w2)|∅, 1, ∅, 2⟩
+ w2(w2
1 + w1w2 + w2
2)|∅, ∅, 2, 1⟩,
|ξ2(2, 1)⟩ = (2w1 + w2)|∅, 112⟩+ (w1 + w2)|1, 12⟩+ w2|2, 11⟩,
|ξ3(2, 1)⟩ = (3w2
1 + 2w1w2 + w2
2)|∅, ∅, 112⟩+ (w2
1 + w1w2 + w2
2)|∅, 1, 12⟩+ w2(2w1 + w2)|∅, 2, 11⟩
+ w2
2|∅, 11, 2⟩+ (2w2
1 + 2w1w2 + w2
2)|∅, 12, 1⟩+ w2(w1 + w2)|1, 1, 2⟩,
|ξ2(1, 2)⟩ = (w1 + w2)|∅, 122⟩+ w2|1, 22⟩+ w2|2, 12⟩,
|ξ3(1, 2)⟩ = (w2
1 + w1w2 + w2
2)|∅, ∅, 122⟩+ w2
2|∅, 1, 22⟩+ w2(w1 + w2)|∅, 2, 12⟩+ w2
2|∅, 12, 2⟩
+ w2(w1 + w2)|∅, 22, 1⟩+ w2
2|1, 2, 2⟩,
|ξ2(3, 1)⟩ = (3w1 + w2)|∅, 1112⟩+ (2w1 + w2)|1, 112⟩+ w2|2, 111⟩+ (w1 + w2)|11, 12⟩,
|ξ3(3, 1)⟩ = (6w2
1 + 3w1w2 + w2
2)|∅, ∅, 1112⟩+ (3w2
1 + 2w1w2 + w2
2)|∅, 1, 112⟩
+ w2(3w1 + w2)|∅, 2, 111⟩+ (w2
1 + w1w2 + w2
2)|∅, 11, 12⟩
+ (3w2
1 + 3w1w2 + w2
2)|∅, 12, 11⟩+ w2
2|∅, 111, 2⟩
+ (5w2
1 + 3w1w2 + w2
2)|∅, 112, 1⟩+ (2w2
1 + 2w1w2 + w2
2)|1, 1, 12⟩
+ w2(2w1 + w2)|1, 2, 11⟩+ w2(w1 + w2)|1, 11, 2⟩,
|ξ3(2, 2)⟩ = w2(w1 + w2)|1, 1, 22⟩+ w2(w1 + w2)|1, 2, 12⟩+ w2
2|1, 12, 2⟩+ w2
2|2, 2, 11⟩
+ (w2
1 + w1w2 + w2
2)|∅, 1, 122⟩+ w2(2w1 + w2)|∅, 2, 112⟩+ w2
2|∅, 11, 22⟩
+ w2(w1 + w2)|∅, 12, 12⟩+ w2(2w1 + w2)|∅, 22, 11⟩
+ w2
2|∅, 112, 2⟩+ (2w2
1 + 2w1w2 + w2
2)|∅, 122, 1⟩+ (3w2
1 + 2w1w2 + w2
2)|∅, ∅, 1122⟩,
|ξ2(1, 3)⟩ = w2|1, 222⟩+ w2|2, 122⟩+ w2|12, 22⟩+ (w1 + w2)|∅, 1222⟩,
|ξ3(1, 3)⟩ = w2
2|1, 2, 22⟩+ w2
2|1, 22, 2⟩+ w2
2|2, 2, 12⟩+ w2
2|∅, 1, 222⟩+ w2(w1 + w2)|∅, 2, 122⟩
+ w2
2|∅, 12, 22⟩+ w2(w1 + w2)|∅, 22, 12⟩+ w2
2|∅, 122, 2⟩+ w2(w1 + w2)|∅, 222, 1⟩
+ (w2
1 + w1w2 + w2
2)|∅, ∅, 1222⟩.
For instance the both |P2(1, 2)⟩ = |ξ2(1, 2)⟩ + C|ξ2(1, 2)⟩ and |P2(2, 1)⟩ = |ξ2(2, 1)⟩ + C|ξ2(2, 1)⟩
consist of the six states with the following probability and the transit ion rate.
6 ATSUO KUNIBA, SHOUYA MARUYAMA, AND MASATO OKADO
(∅, 122)
(1, 22)
(12, 2)(22, 1)
(2, 12)
(122, ∅)
✻·····························································❄·
❄
✲
❄
❄
✲
✲
✲
✲
❄
✲
❄
❄
······················ ❄·
······················❄·
·················································· ❄·
················································❄·
w1 + w2
w1 + w2
w2
w2
w2
w2
w2
w2
w2
w2
w2
w2
w1
w1
w1
w1
w1
(∅, 112)
(1, 12)
(11, 2)(12, 1)
(2, 11)
(112, ∅)
✻·····························································❄·
❄
✲
···························❄· ✻·················································❄·
✻·················································❄·
❄
✲
❄
✲
···························❄·
······················ ❄·
······················❄·
·················································· ❄·
················································❄·
2w1 + w2
2w1 + w2
w2
w1 + w2
w1 + w2
w2
w2
w1
w1
w1
w2
w1
w1
w1
w1
w1
w1
w2
Dashed and solid arrows denote the transitions with rate w1 and w2, respectively. One can check
the steady state condition directly from these diagrams.
For the 3-iTAZRP one has
|ξ2(1, 1, 1)⟩ = w2(w1 + w2 + w3)|1, 23⟩ + w2w3|2, 13⟩+ (w1 + w2)w3|3, 12⟩
+ (w1 + w2)(w1 + w2 + w3)|∅, 123⟩,
|ξ3(1, 1, 1)⟩ = w2
2w2
3|1, 2, 3⟩+ w2w3(w2
1 + w1w2 + w2
2 + w1w3 + w2w3)|1, 3, 2⟩
+ w2
2(w2
1 + w1w2 + w2
2 + w1w3 + w2w3 + w2
3)|∅, 1, 23⟩
+ w2w3(w1w2 + w1w3 + w2w3)|∅, 2, 13⟩+ (w2
1 + w1w2 + w2
2)w3(w1 + w2 + w3)|∅, 3, 12⟩
+ (w2
1 + w1w2 + w2
2)w2
3|∅, 12, 3⟩+ w2
2w3(w1 + w2 + w3)|∅, 13, 2⟩
+ w2(w1 + w2)(w2
1 + w1w2 + w2
2 + w1w3 + w2w3 + w2
3)|∅, 23, 1⟩
+ (w2
1 + w1w2 + w2
2)(w2
1 + w1w2 + w2
2 + w1w3 + w2w3 + w2
3)|∅, ∅, 123⟩,
|ξ2(2, 1, 1)⟩ = (w1 + w2)(2w1 + w2 + w3)|1, 123⟩+ w2w3|2, 113⟩+ (2w1 + w2)w3|3, 112⟩
+ w2(2w1 + w2 + w3)|11, 23⟩+ (w1 + w2)w3|12, 13⟩
+ (2w1 + w2)(2w1 + w2 + w3)|∅, 1123⟩,
|ξ2(1, 2, 1)⟩ = w2(w1 + 2w2 + w3)|1, 223⟩+ w2(w2 + w3)|2, 123⟩+ (w1 + w2)w3|3, 122⟩
+ w2(w1 + w2 + w3)|12, 23⟩+ w2w3|13, 22⟩+ (w1 + w2)(w1 + 2w2 + w3)|∅, 1223⟩,
|ξ2(1, 1, 2)⟩ = w2(w1 + w2 + w3)|1, 233⟩+ w2w3|2, 133⟩+ (w1 + w2)w3|3, 123⟩
+ (w1 + w2)w3|12, 33⟩+ w2w3|13, 23⟩+ (w1 + w2)(w1 + w2 + w3)|∅, 1233⟩.
For the homogeneous case where all the wi’s are equal, the states having the largest probability
are Ci|∅, . . .∅, all⟩(i ∈ ZL), which is a symptom of condensation [7, 9]. See [16, eq.(4.11)].
