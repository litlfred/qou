# Results 2: commutator search for a Hecke-kernel braid in B₅

Preregistration: [`PREREGISTRATION-commutator-search.md`](PREREGISTRATION-commutator-search.md)
(commit 56109ad, pushed before the search code existed). Producer:
[`commutator_search.py`](commutator_search.py) with [`garside.py`](garside.py); output
[`commutator_search.result.json`](commutator_search.result.json). Re-run (about 20 s):
`nice -n 15 python3 commutator_search.py`.

## Outcome (bounded negative)

No γ in either family gives a non-trivial element of ker(B₅ → H₅(q)).

| family | words tested | commute with β₅ in (3,2) and (2,2,1) at q=2 mod p₁ | also at q=3 mod p₂ | of these, commute with β₅ in B₅ |
|---|---|---|---|---|
| F1: freely reduced γ, length 1–6 | 156,864 | 372 | 372 | 372 (all are the trivial braid) |
| F2: g⁻¹β₅g, freely reduced g of length 0–4 | 3,201 | 25 | 25 | 25 |

Every screen hit is explained inside B₅ itself: the 372 F1 hits are words equal to 1 in B₅
(far-commutation and braid-relation words such as σ₃⁻¹σ₁⁻¹σ₃σ₁), and the 25 F2 conjugates
commute with β₅ in B₅. So every commutator [γ, β₅] in these families that is trivial in H₅(q)
is already trivial in B₅. Every other word was excluded rigorously: a non-commuting
specialisation certifies non-commutation over ℚ(q).

Equality in B₅ is decided exactly by the left-greedy Garside normal form (unique, so
equal normal forms ⇔ equal braids); `garside.selftest()` checks it against random
insertions of the braid and free relators before use.

## Deviation from the preregistration

The preregistration gave 137,256 words for F1; the correct count of freely reduced words of
length 1–6 on 8 letters is 8·(7⁶−1)/6 = 156,864. The search covered all of them. The
pre-stated tests and decision rule were applied unchanged.

## What this does and does not say

It rules out Bigelow-style commutators [γ, β₅] with |γ| ≤ 6 and conjugate-commutators with
conjugator length ≤ 4. It says nothing about longer γ; Hecke faithfulness at n = 5 stays open,
and `conj:gauge-hecke-realization` keeps its status. In Bigelow's B₄ argument the device works
because the (2,2) module factors through B₃, where (σ₁σ₂)³ is central; no H₅ module other than
the hooks and (5),(1⁵) factors through a smaller braid group, which is consistent with the absence
of short hits here.
