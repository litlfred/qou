---
# qou-jlyg
$schema: bean/1.0.0
title: 'Binding gaps: what each needs; the ruled bond letter is an anti-exchange of order h³'
status: todo
type: task
tags:
    - github-issue
    - filed-2026-12-22
created_at: 2026-12-22T11:22:24Z
updated_at: 2026-12-29T20:30:00Z
parent: qou-0uga
---

Mirrors GitHub issue https://github.com/litlfred/qou/issues/11077 (#11077). Filed 2026-12-22 when the owner chose "File all of them" for open research with no bean. Read the issue for its current state before working; if it is already done, close both with quoted evidence.

2026-12-29 (thread 'Derive the isospin symmetry term', PR #21597): the contact-graph route gives the classical T(T+1)/A law exactly (Lean QOU/Nuclear/SymmetrisedBondSum.lean, sorry-free), coefficient g·k/(A−1). Preregistered run with g = κ = 2α ln q₀, k = 12: 9.8× short of 23 MeV. Against the production virial half (a_kin = 11.673) the needed per-bond exchange energy is g ≈ 3.89 MeV ≈ 1.04α, an order-h⁰ log ratio ≈ 1 between the two exchange channels of one contact. This is gap A, quantified; not derived. Audit docs/audits/2026-12-29-q-isospin-row-and-the-symmetry-term.md.

2026-12-29 20:30Z (thread 'Derive the isospin symmetry term'): checked the coordinator's new inputs against the per-contact exchange energy g. The target is a log ratio of about 1.04 between the two exchange channels of one contact (about 4.98 × 2 ln q0). Exact sympy, Hecke (2,1) block at the proton q0:
(a) A double braiding σ0² has eigenvalues q², q⁻², log ratio 4 ln q0 = 0.417.
(b) The nucleon word N = (σ0σ1⁻¹)³ = [σ0², σ1²] has eigenvalues of modulus 1: 0.99709 ± 0.07620i. Its log-modulus ratio is 0, so it is a pure phase of about 0.076 rad, of order h². It adds no real log energy; writhe 0 says the same.
(c) The ruling that the full turn acts on W×F does not change the ratio either. For any fundamental ⊗ fundamental, R has eigenvalues q and −q⁻¹, whatever the dimension, so a double braiding gives 4 ln q per contact.
Reaching 1.04 would take about 2.5 double braidings per contact, or a Casimir difference of about 5. Choosing either would be selection against the target. The gap is unchanged: g ≈ α is not derived.

