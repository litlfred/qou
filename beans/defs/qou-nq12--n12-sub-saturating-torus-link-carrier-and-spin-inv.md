---
# qou-nq12
$schema: bean/1.0.0
title: "N12: Sub-saturating torus-link carrier and spin-involution sector assignments of the electroweak triplet…"
status: todo
type: task
priority: normal
tags:
    - named-choices
    - decision-log
created_at: 2026-12-11T16:30:00Z
updated_at: 2026-12-20T16:20:00Z
parent: qou-nt05
blocked_by:
    - qou-nq34
    - qou-nq46
targets:
    - 'thm:higgs-plancherel-and-spectral-quartic'
    - 'prop:even-twist-action-convexity'
---

Open question DR-1105 in the decision log (decisions/records/DR-1105.json): can named choice N12 be derived, merged or retired, or must it stay a choice?

Register row: folio/quantum-observable-universe/introduction/intro-named-choices.md (group "Electroweak and antiparticles"). Rests on: N34, N46. Changing or retiring the choice needs the owner's card.

## 2026-12-20 — status from main (EW lane drain, thread "Derive the electroweak triplet N12")
Since this bean was opened, main has narrowed N12 twice (owner-rulings rows 2026-12-19): the H-even / B-odd bar split is derived from N32 plus the antiparticle ruling (`MathlibExt/BarParityCoupling.lean`), and the H/Z ordering collapses into the Higgs quartic premise 6m_H = [3]_q v (`MathlibExt/HiggsZOrdering.lean`); audit docs/audits/2026-12-19-n12-hb-split-derived.md. What N12 still chooses: the quartic premise (stated in thm:higgs-plancherel-and-spectral-quartic) and the T(3,5) reading (role label per 2026-12-13 ruling). The swap test (docs/audits/2026-12-15-n12-higgs-slot-swap-test.md, PR 14762) found no proved result forcing H = T(2,8) independently. Blocker qou-nq46: N46 cannot be derived from the axioms (Bichon: every rank n ≥ 2 occurs), so N12 cannot be fully derived while it rests on N46. Remaining derivable target: the quartic premise.

## 2026-12-20 — distinct genera derived as an action maximum (thread "Formalise least action as a categorical principle", PR #16259)
Owner "Do so" (15:46Z). `prop:even-twist-action-convexity` items 5–7 (Lean `ew_triple_unique_maximiser`): among three carriers of positive genus ≤ 3 with total genus 6, {T(2,4), T(2,6), T(2,8)} is the unique maximiser of the total even-twist Markov trace for real q > 1 ({T(2,6)}×3 is the minimiser). The N12 row now says distinctness is not assumed; what N12 chooses here is the count three and that carriers maximise (not minimise) the action. Complements the axiom check (rank two + axiom 5 fix each T(2,2k) by k alone).
