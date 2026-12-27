---
# qou-geo4
$schema: bean/1.0.0
title: 'Bring geometry: the S₃ monodromy of the degree-3 map against the S₃ inside A₅ and the three braid strands'
status: completed
type: task
priority: normal
tags:
    - bring-geometry
created_at: 2026-12-27T04:20:00Z
updated_at: 2026-12-27T04:25:00Z
parent: qou-geoc
---

Recovered by the audit (loose end). `2026-12-06-bring-su2-hidden-u1-search.md` R8 says it is **not tested** whether the monodromy S₃ of the degree-3 map is the S₃ that normalises a ℤ₃ in A₅. `2026-12-06-g1-braid-block-vs-bring-s3.md` leaves the match of 3 strands with 3 sheets, and of θ with the ruling swap, as an open reading.
Known: the resolvent has genus 5, the Galois closure has genus 13 (`BringResolventWeyl`; the Riemann existence step is not formalised), and the degree-3 map has one non-classical Hopf–Galois structure (`GreitherPareigisDegreeThree`).
Known and different: the S₃ on the three Klein axes lies in S₅, not in A₅; and the fibre 3-fold cover S³ → L(3,1) is not the sheet 3.
Related: qou-mdod, qou-60sp, qou-gu23, qou-zcjg.

Notes of 2026-12-27: `/mnt/project-files/proton-twelve-2026-12-27/` (`joint-diagram.md`, `bring-tiling.md`, `pre-archimedean.md`, `reeb-charge.md`).

## Done when

Each pair of S₃'s is related by an explicit homomorphism or proved unrelated.

## Result, 2026-12-27 (proton-twelve thread; by hand, group theory and Lefschetz)

The three S₃'s, pairwise:

1. **Monodromy S₃ (sheets of the degree-3 map) against N_{A₅}(ℤ₃): unrelated, in fact commuting.** The degree-3 map is A₅-equivariant, so A₅ acts on its Galois closure Ĉ (genus 13). This gives an extension 1 → S₃ → G → A₅ → 1, with the deck S₃ normal. Since Aut(S₃) = Inn(S₃), G ≅ S₃ × C_G(S₃) with C_G(S₃) ≅ A₅. So the monodromy S₃ commutes with all of A₅ on Ĉ, and in particular with N_{A₅}(ℤ₃). There is no non-trivial homomorphism A₅ → S₃ (A₅ is simple). The odd elements of S₅ swap the two rulings, so they do not act on this Ĉ.
2. **The three strands' S₃ against N_{A₅}(ℤ₃): an explicit isomorphism, not equal subgroups.** Under the proton match (qou-geoj), the strands' S₃ is Sym{a, b, c} ⊂ S₅, which permutes three coordinates, contains transpositions and is not in A₅. N_{A₅}(⟨(abc)⟩) = ⟨(abc), (ab)(de)⟩. The map σ ↦ σ·(de)^{[σ odd]} is an explicit isomorphism between them. Here {d, e} = {the singled-out coordinate, the axis's coordinate}, so the twist is the transposition swapping the axis with the fifth coordinate.
3. **The three strands' S₃ against the monodromy S₃: no action, but a partial match.** The strands' S₃ contains odd elements, which swap the rulings, so it does not act on the sheets of one degree-3 map. Its even part ℤ₃ = ⟨(abc)⟩ ⊂ A₅ acts on Bring **freely**: by Lefschetz, with H⁰(K) = std ⊗ sgn (the paper, `bring-cone-2i-action`), the trace on H¹ is 2·1 = 2, so the number of fixed points is 2 − 2 = 0 (Bring/ℤ₃ has genus 2). So over each of its two fixed points on ℙ¹ (in the 20-orbit), it permutes the three sheets as a 3-cycle. That is a pointwise realisation of a monodromy 3-cycle by an automorphism, not an identification of the groups.

Verdict: each pair is either related by an explicit homomorphism (2) or proved unrelated as subgroups (1, and 3 apart from the pointwise 3-cycle).
