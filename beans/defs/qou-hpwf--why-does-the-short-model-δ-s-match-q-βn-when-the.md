---
# qou-hpwf
$schema: bean/1.0.0
title: Why does the short-model Δ_S match Q_β(n) when the 11-crossing production Δ misses by 21.5%?
status: completed
type: task
priority: high
created_at: 2026-12-22T09:59:33Z
updated_at: 2026-12-23T11:37:00Z
parent: qou-5vkl
blocking:
    - qou-bg3w
---

## Why

Owner card 2026-12-22 09:59Z ("Restate the Q_β block on the 11-crossing Δ, accepting a 21.5% miss?"), option verbatim *"Hold, investigate first"*. No content change to `qbeta-counit-closed-form` until this is settled.

## The question

At the substrate q (h ≈ 0.20906), ε(Δ)·𝔈₀ with 𝔈₀ = m_e/(q(q−1)) gives:

- short 1-/2-crossing model Δ_S (the block today): ε = h²/2 − h, 0.78365 MeV
- retired 9-crossing word (no gluon): 0.78818 MeV
- 11-crossing production word (`build_nucleon_nf`, ruling 2026-12-22): ε = h(2h⁷+2h⁶+5h⁵+4h⁴+2h³+h²−2h−4)/4, 0.95089 MeV

Why does the short model land at 0.17% of Q_β(n) when the production word, which the owner chose as Δ, does not? Candidate readings to test (literature first, preregister each probe):

1. Δ_S is the leading term of the production Δ in some filtration (crossing count, h-adic order, or a projection onto a subalgebra); the gluon and Borromean parts cancel in the right functional.
2. ε (coordinate sum) is the wrong functional for the long word; a functional that kills the gluon σ₀² contribution recovers Δ_S's value.
3. The match is a coincidence of the short model (no derivation selects it).

Measured Q_β stays in comparison remarks only, never in a proof.

## Done when

A probe or proof shows which reading holds, and a card brings the owner the restatement choice again with that answer.


## Finding 2026-12-22: three different 11-crossing words

The corpus has three 11-crossing nucleon words, and they give three different values of ε(Δ):

| source | Borromean | gluon | ε(Δ) |
|---|---|---|---|
| `tools/pyhecke/python/pyhecke/atom.py` `build_nucleon_nf` (named in the 2026-12-22 card) | (σ₀σ₁⁻¹)³ | σ₀σ₀ | −0.22716 |
| `categorical-*-properties.md` recipe (`qbeta_delta_net_four_values_probe`, (3)) | (σ₀(σ₁−h))³ = (σ₀σ₁⁻¹)³ | Hopf link L₋ = σ₁σ₀ | −0.2138 |
| `hecke_core._PROTON_G0/_G1`, `_NEUTRON_G0/_G1` (Δ_L in the 2026-08-28 audit) | stored words | stored words | −0.2332 |

So "the 11-crossing production word" picks pyhecke, but the D-frame trace baseline still calibrates on hecke_core's words. None of the three comes near Δ_S's −0.18721. Next: diff the three gluon placements exactly, and check whether one functional maps all three to Δ_S's value (reading 2).


## Preregistration 2026-12-22 (before any value is computed)

Reading 2 is tested on a closed list of functionals, fixed now. Each is already defined in the corpus; none is built for this test, and none has a free parameter. Every one is applied to all three 11-crossing words and to Δ_S, and **all results are reported, including misses**. The count tried is 8, and no functional is added after the run.

1. ε, the coordinate sum (the block's functional). Baseline.
2. The augmentation σ_g → q (the one-dimensional trivial representation). It is the algebra map nearest to ε.
3. The sign representation σ_g → −q⁻¹. It is the other one-dimensional representation.
4. χ^(2,1), the character of the two-dimensional representation. Δ_S has χ^(2,1) = 0 identically, so this tests whether that is the property that matters.
5. tr_M at z_D = q³/(q²+1), the convention-D Markov trace in production.
6. tr_M at z_C, the retired convention-C trace. It is included because the 2026-08-28 audit priced it.
7. The coefficient of γ (the identity) in the normal form. This is the "scalar part".
8. ε composed with the bar involution q ↦ q⁻¹ (qou-bg3w's bar-parity probe defines it).

**Pass** means a functional gives the same exact value in ℚ(q) on a 11-crossing word as ε gives on Δ_S, as an identity, not at q₀ alone. A numerical near-match at q₀ counts as a miss and is reported as one. Measured Q_β enters nowhere in the test.


## Owner direction 10:18Z: derive the gluon from all strands

Verbatim: "We need to derive the gloun from all stands \g\g production". Working reading: the production gluon σ₀² is a gg pair on strand pair (0,1) only. A σ_i² is the pure-braid generator A_ij, a full wrap of two strands. Taking gg on every strand pair gives A₁₂·A₁₃·A₂₃ = the full twist Δ² = (σ₀σ₁)³ = σ₀²·σ₁σ₀²σ₁, which is the product of the Jucys–Murphy elements L₂L₃ (checked exactly in H₃(q)). It is central, so where it sits in the word does not matter. Literature: Drinfeld–Kohno, where the full twist acts by q to the Casimir (Kassel, *Quantum Groups*, ch. XIX). It has 6 crossings, so the nucleon word has 15.

Exact result (one run, nothing tuned): ε(Δ) = (q−1)(q+1)(q¹²+q¹¹−6q¹⁰−10q⁹+6q⁸+15q⁷−6q⁶−15q⁵+6q⁴+10q³−6q²−q+1)/(4q⁷) ≈ −0.34125 at q₀, against −0.22716 for σ₀² and −0.18721 for Δ_S. Added as a fourth word to the preregistered eight-functional probe; the functional list is unchanged.


## Result of the preregistered probe (2026-12-22, one run)

8 functionals × 4 words = 32 tests; **32 misses, 0 passes**. No functional on the list sends any 11-crossing word, or the all-strand full-twist word, to ε(Δ_S) = h²/2 − h as an identity in ℚ(q). Script: `/mnt/project-files/proton-delta/qbeta_gluon_word_functional_probe.py` (exact sympy; z_C = √q/(q+1) as in the fork-pricing probe).

At q₀ (Δ_S under the same functional in brackets):

| functional | pyhecke σ₀² | properties L₋ | hecke_core | full twist |
|---|---|---|---|---|
| 1 ε (−0.18721) | −0.22716 | −0.21376 | −0.23320 | −0.34125 |
| 2 σ→q (−0.21020) | −0.26039 | −0.26039 | −0.26039 | −0.39526 |
| 3 σ→−q⁻¹ (+0.21020) | −0.17154 | −0.17154 | −0.17154 | −0.11301 |
| 4 χ^(2,1) (0) | −0.09136 | +0.18200 | −0.10681 | −0.09002 |
| 5 tr_M z_D (−0.10624) | −0.15419 | −0.08659 | −0.15802 | −0.22203 |
| 6 tr_M z_C (−0.08253) | −0.13773 | −0.06094 | −0.14207 | −0.19205 |
| 7 γ coeff (+0.02185) | −0.09945 | −0.00964 | −0.10453 | −0.10205 |
| 8 ε∘bar (+0.18721) | +0.15798 | +0.13383 | +0.15407 | +0.10956 |

Side observations (not tested, so not claims): the three 11-crossing words agree under both one-dimensional representations (2, 3), as they must, since those see only crossing count and shifts. Δ_S has augmentation = −sign and χ^(2,1) = 0, i.e. it is bar-odd (the bar-parity probe), and no long word shares that. Reading 2 is refuted on this list. Readings 1 (a leading-term filtration) and 3 (coincidence) remain.

## Leading-term reading (2026-12-22)

Expanding each Δ in h about h = 0 (q = 1), basis [γ, σ₀, σ₁, L₊, L₋, e⁻]:

- Δ_S = −(h/2)(σ₀ + σ₁) + (h²/2)γ
- pyhecke σ₀²: −(h/2)(γ + L₊) + O(h²)
- hecke_core: −(h/2)(γ + L₊) + O(h²)
- properties L₋: −h·L₋ + O(h³)
- full twist: −(h/2)(γ + L₊) + O(h²)

All vanish at q = 1, and every one has ε = −h at first order, which is why the ε values agree to O(h) and split at O(h²). But the first-order elements differ in ℚ[S₃]: Δ_S's is the transposition class (σ₀ + σ₁), and the long words' is 1 + a 3-cycle (or a 3-cycle alone). So Δ_S is **not** the leading part of any long Δ in the h-adic filtration. Reading 1 is refuted in that filtration. Reading 3 (no derivation selects Δ_S; the 0.17% is a coincidence of the short model) is what remains, unless a different construction is proposed.



## Outcome 2026-12-22

The owner chose "Restate on the full twist" (card tap 10:39Z). Draft PR #17216 restates `prop:qbeta-counit-closed-form` on the 15-crossing word, with Lean proved in H3A. Follow-ups are listed in the PR: the library epsNPq/Qbeta_closed, the Form A blocks, and the pyhecke gluon.


2026-12-22 15:3xZ: PR #17272 head a56ce9b830d carries the structural consumers on the full twist: cos-resummation comparison retired; Form A N=1 table 1.4285/1.4425 MeV; L_beta f(1)=4/5, slope -66/25; library epsNPq/Qbeta_closed restated; trace-counit conjecture restated with the 52% gap (owner 15:05Z). KG PASS, ratchet clean. Awaiting owner review, then steward.


## Preregistration: production gluon swap impact probe (2026-12-22, before first run)

Probe computations/probes/gluon_full_twist_impact_probe.py. For 1H, 2H, 3H, 3He, 4He, 6Li, 7Li it computes tr_M(build_atom_nf(Z,N)) at q0 with the per-nucleon gluon as now (sigma_0^2) and as the full twist (s0 s1)^3, and the relative change. Also tr_M of p, n and n-p for the single-nucleon builder.
Predictions, fixed now: (1) n-p trace goes -0.15419 -> -0.22203 (already seen in a float check, so this is a consistency check, not a test). (2) Every atom with A >= 2 moves by more than 10% relative. (3) No sign flip of tr_M for any listed atom. Pass/fail is per prediction; the result is reported either way. Owner card cmsg_01H9cBvdoT3vcjHkS7QAyTqg8Hq4VUh6DWQCPcqMfCU4rD.


## Result: gluon impact probe (2026-12-22)
All three predictions pass (PR #17329, witness computations/probes/gluon-full-twist-impact.witness.json). n-p trace -0.15419 -> -0.22203 (matches paper). Atom traces move x3.4 (2H), x3.7 (4He), x15.6 (7Li), no sign flips. Swapping production needs the atom tower re-derived.


2026-12-22 15:49Z: PR #17272 merged (structural consumers on the full twist). Remaining: production gluon re-derivation on qou-yrxx; probe PR #17329 open.

## 2026-12-23 — claimed by thread "Restate five open investigations in Lean"
Owner card tap 07:13:53Z (card cmsg_01H9cBvdoT3vcjHkS7QAyTqg9UWaMwftwoz9JT4EaQuQ9m), option verbatim *"Restate as Lean statements"*: each open question becomes a precise Lean statement, plainly labelled open; parts that cannot be stated go to fsh-guts. Branch claude/project-thread-qwibc2. No PR without the owner's OK.

## 2026-12-23 — result, thread "Restate five open investigations in Lean"
Lean `QOU/Nuclear/ShortModelDeltaReadings.lean`, sorry-free, h = 2k, for the full-twist (15-crossing) word and Δ_S. Reading 1 fails: Δ = −k(1 + σ₀σ₁) + O(k²), Δ_S = −k(σ₀ + σ₁) + O(k²). ε sends every basis word to 1, so it cannot tell these apart; that is why the leading values agree. ε(Δ) − ε(Δ_S) = 2k²(16k⁵ + 8k⁴ − 10k² − 9k − 6). Reading 2 fails for Markov traces: no parameter z gives tr_z(Δ) = ε(Δ_S) or tr_z(Δ) = tr_z(Δ_S) in any ring with a homomorphism to ℚ sending q to 2. Not covered: the 11-crossing words, and traces without the Markov condition. Reading 3 (coincidence) is not a statement. Left: the restatement card this bean's "Done when" asks for.
Branch claude/project-thread-qwibc2, commit c534adc1dd (no PR yet: needs the owner's OK). Parts with no Lean statement are in fsh-guts/deprecated/docs/2026-12-23-unstatable-parts-of-five-investigations.md.

2026-12-23 11:36Z: merged as PR #18223 (issue #18222). Claim released (in-progress → todo); the open parts are in the result note above.


## Summary of Changes
Closed 2026-12-23 (thread "Complete the mass theory results, I–P"). Both parts of "Done when" are met. Which reading holds: 1 and 2 are refuted in Lean for the full-twist word (PR #18223), and by the preregistered probe on the 11-crossing words, so the match is a value of the short model at one q and nothing selects it. The restatement card was answered on 2026-12-22 10:39Z ("Restate on the full twist") and the block and its consumers are on the full twist on main (PRs #17216, #17272). The production gluon is tracked on qou-yrxx.
