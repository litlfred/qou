---
# qou-0ho8
$schema: bean/1.0.0
title: 'conj:four-term-pair-nucleon: derive the proton and neutron words from three photon pair productions'
status: completed
type: task
priority: normal
tags:
    - tracking
    - stabilization
created_at: 2026-12-27T19:55:54Z
updated_at: 2027-01-02T10:28:00Z
parent: qou-5vkl
targets:
    - 'conj:four-term-pair-nucleon'
---

This is the tracking bean for `conj:four-term-pair-nucleon` (`folio/quantum-observable-universe/knots-particles-confinement/four-term-pair-nucleon.md`). It was created at the coordinator's request on 2026-12-27, after the split on PR #20785 (bean qou-prop3b).

**Proved.** The character values of the two words are proved in `prop:nucleon-word-characters`, Lean `QOU.Confinement.four_term_pair_nucleon`.

**Still conjectural:**
1. That three γγ pair productions with the four-term photon `1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹` produce these proton and neutron words. The quark flavours (the up, down and mixed letters) are supplied by hand, not derived.
2. The two-dimensional character χ₍₂,₁₎ of the words has no product form, so tr_M (≈ 0.544 for the proton and 0.415 for the neutron, at q₀) is computed rather than given in closed form.
3. The selection of the Borromean confinement word 𝓑₃ by minimum action, as the block states it.

## Done when
- [x] The derivation, or a scoped refutation, is recorded.
- [x] The conjecture is then promoted, retired or restated.

Do not complete this bean while the conjecture is open.

## 2027-01-02 (thread "Settle the particle and molecule conjectures", PR 22796)
`conj:four-term-pair-nucleon` becomes `def:four-term-pair-nucleon` (flavours are input). chi_(2,1) has a product form for both words (`prop:nucleon-word-two-dim-character`).

Merged in PR 22796 (d97a984b7b), 2027-01-02. The conjecture is restated as a definition, so this bean is done. The page still says what is not proved: the flavours are input, and the selection of the Borromean word by least action.
