---
# qou-az9l
$schema: bean/1.0.0
title: 'Working assumption: braid-built n-p vanishes at q=1 (isospin breaking is O(h)); prove and formalise in general'
status: completed
type: task
priority: normal
created_at: 2026-11-22T09:23:07Z
updated_at: 2026-12-22T22:28:45Z
parent: qou-10v9
---

Owner 2026-11-22 (thread, PR #8804): siblings work under this working assumption and track this bean for proving and formalising it.

STATEMENT. Every n - p term built from the braid algebra (words in sigma_i^{+-1}, the gamma-gamma vertex V = sigma_0 sigma_1^-1, hol = V^3, the jet derivative D = (hol-1)/q + (1-q^-1)T3, all powers, any number of strands) vanishes at q = 1. So m_p = m_n in the classical limit and the size of m_n - m_p comes from O(h) terms, h = q - q^-1.

SCOPE (read before using). Electromagnetic terms built with alpha_EM (alpha = q^-1/([9][10]), alpha*QPair*hol) are NOT braid-built and do NOT vanish at q = 1 (PR #8804 s40: exactly -m_e/720). The assumption covers the braid part only.

PROVED (sorry-free, lean-direct, standard axioms):
- QOU/MassTheory/FlipSymmetryAtOne.lean: mirror-block traces of (hol - 1)^k agree for hol any product of strand permutations, all n, k.
- QOU/MassTheory/FlipSymmetryAtOneBridge.lean: at q = 1, h = 0 the Hecke generator (both letters) is the strand swap and D = hol - 1; blockTr_jetD_pow_word_at_one for every braid word.
- Numerics: H3 jet tower k=0..8 (s37), H6 two nucleons (s38), operator charge Q = log V/2pi i (s38).

OPEN (what remains to prove/formalise):
1. Generator and inverse letter are inverse for general q (h = q - qinv, q*qinv = 1) in Lean; that gen matches the corpus Rc.
2. The statement for the K-weighted / Markov-trace (convention D) sector maps, not only plain block traces.
3. Statement for operator-valued charges (log V) - functional calculus of a flip-equivariant matrix stays flip-equivariant.
4. Caution: on the section-35 muon map (pole hbar_q^-2) O(h) terms become 1/h divergent; the assumption does not say those maps are finite.
5. p <-> n orientation is an underived label (X V X = P V^-1 P); the assumption is symmetric under it.

Refs: PR #8804 LITERATURE-COMPARISON.md s37-s41.


Prior art: QOU/MassTheory/QOneFlipSymmetry.lean (s34) proves the n = 3 weight-space version (flip_A_i_one, trace_word_flip) and the charge condition q_u^2 = q_d^2 (self/pair_charge_equal_iff). FlipSymmetryAtOne(Bridge) generalise it to all n on C2^n.


2026-11-22, from the n-p cell thread (PR #8955, via coordinator): the assumption holds in E0 units. The cell term 2 ln q and both vertex splits vanish at q = 1. Caveat: E0 = m_e/(q(q-1)) has a pole at q = 1, so the MeV cell term 2 E0 ln q tends to 2 m_e, not 0. This is the same class as item 4 (unit maps with poles turn O(h) terms into nonzero or divergent limits); the defect is in the unit map, not in the braid functional. Gap bean qou-sgav.


2026-11-22 (issue #9002, branch claude/np-gap-q-one-unit-map-2026-11-22): PROVED for the closure mass of def:mass-identity. At q = 1 the mass is 2^(components of the closure) (Lean CategoricalMassAtOne.card_fixedColouring / mass_at_one, given the q = 1 bridge), so m_p = m_n = 8 for beta_Bor and its mirror. The Borromean rings are amphichiral, so the closure mass gives no n-p split at any q. Item 4 (E0 pole): the pole is the c_q^2 of comparing an energy with a mass. Through def:mass-energy the cell is 2 m_e hbar_q ln q, which vanishes at q = 1 (Lean cell_mass_eq, hbar_log_bounds) and is -99.18 % against CODATA at q0. Audit docs/audits/2026-11-22-np-gap-at-q-one-unit-map.md.

## 2026-11-22 tracker hygiene (qou-w3yy, owner-approved)

Parent set to `qou-10v9`: no parent (fell into roadmap Miscellaneous). No change to this bean's scope or status.


## 2026-12-03 — tracker drain (thread "Drain the bean tracker", session https://claude.ai/code/session_0151ZZJypLeTKo9DvKHHZBmx)

Status in-progress -> todo. No update since 2026-11-30 or earlier and no live owner in the 2026-12-03 swarm status (/mnt/project-files/swarm-status/status.md, section 4). Not closed: the bean's own open items still stand. Nothing in the body was changed. Re-claim with `beans update <id> --status in-progress` when working it.



## 2026-12-15 — re-checked against the V(2)³ bond ruling (milestone drain qou-sfms, batch A, theme card 'bond' option A)
Partly answered for one letter: the holonomy V³ (V = σ_sσ_{s+1}⁻¹) satisfies V³ = 1 + ε²(T_ab − T_ba) + O(ε³) in H₃ (Lean V_cubed in QOU/Nuclear/V23GapOrder.lean, PR 14511), and the V(2)³ isospin splitting starts at h³. The general statement for every braid-built n−p term is still open.
Context: owner ruling 2026-12-14 (V(2)³ is the bond letter, read on spin); PR https://github.com/litlfred/qou/pull/14511 (isospin gap is order h³: (16/9)h³ ≤ Δw ≤ 4h³ on (1, 111/100], leading term ε³ times the q = 1 exchange expectation of s₂₃). Status unchanged.
Thread: session https://claude.ai/code/session_01Qmmkt5ZMWZazqDu6gwQaua



## 2026-12-15 — bond theme, manager option A (milestone drain qou-sfms, round 2, batch compute-binding)
RE-SCOPED, stays open: for hol = V³ with V = σ_sσ_{s+1}⁻¹ the q = 1 vanishing is now explicit (V³ = 1 + ε²(T_ab − T_ba) + O(ε³), Lean QOU/Nuclear/V23GapOrder.lean, PR 14545, gap from h³). Open items 1–5 above are unchanged.
Context: owner ruling 2026-12-14 (V(2)³ is the bond letter); PR https://github.com/litlfred/qou/pull/14511 (V(2)³ isospin gap is order h³); bond-switch check, draft PR https://github.com/litlfred/qou/pull/14588 (production already uses V(2)³; the spin reading made binding worse, median 0.556% → 3.37%, so production keeps its j-parity split; this corrects the 'read on spin' wording of the earlier note). Session https://claude.ai/code/session_01Qmmkt5ZMWZazqDu6gwQaua

## 2026-12-19 (thread "Finish Δm_np and β-decay readout PRs")
Item 1 first half PROVED: QOU/MassTheory/FlipSymmetryGenInverse.lean (gen_sq, gen_mul_invLetter, invLetter_mul_gen, gen_invLetter_of_mul_inv), generic CommRing, sorry-free, lean-direct exit 0. Draft PR #15821, issue #15820. Adds a Matrix crossing (same class as #15489's card). Second half (gen matches corpus Rc) and items 2-5 still open.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claimed
Thread "Clear stalled milestone items, part 1", session https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE. Working open items 1 (second half), 2 and 3 in Lean: weighted traces, functions of the braid matrix, and the O(h) form (difference of mirror traces lies in the ideal generated by q-1 and h).

## 2026-12-22 proved (Lean, not yet in a PR)
QOU/MassTheory/FlipSymmetryFirstOrder.lean, over any commutative ring with q*qi = 1, stated over Module.End. sub_one_dvd_sectorTr_sub: for every braid word on n strands, every T3 and every polynomial f, the K-weighted traces of f(D) over the sectors m and n-m differ by a multiple of q-1 (open item 2, and the O(h) form). genEnd_eq_Rcheck: the generator is Jimbo's R-check on its two strands (item 1, second half). sectorTr_eq_of_bicommutant: at q = 1 any operator in the bicommutant, such as a logarithm of the vertex, has equal mirror traces (item 3). Items 4 and 5 are cautions, not proof obligations. Saved: /mnt/project-files/r5-f6a-work/FlipSymmetryFirstOrder.lean; owner card posted for the PR (thread "Clear stalled milestone items, part 1").

## 2026-12-22 closed
Merged in PR #17637. Mirror sector traces of every braid word, weighted by K and any polynomial in the jet derivative, differ by a multiple of q − 1 (FlipSymmetryFirstOrder.sub_one_dvd_sectorTr_sub); at q = 1 the same holds for the bicommutant. Items 4 and 5 are cautions, not obligations.

## Summary of Changes
Mirror sector traces of every braid word, weighted by K and any polynomial in the jet derivative, differ by a multiple of q − 1 (FlipSymmetryFirstOrder.sub_one_dvd_sectorTr_sub); at q = 1 the same holds for the bicommutant. Items 4 and 5 are cautions, not obligations.
