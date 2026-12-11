---
# qou-s9zb
$schema: bean/1.0.0
title: 'Lean the q-deformed operator GMO: octet and isospin projectors of the weighted Murphy operator on the uud / uds weight blocks'
status: completed
type: task
priority: normal
tags:
    - 8f-flavour
    - 8f-lean
created_at: 2026-12-04T15:30:00Z
updated_at: 2026-12-11T14:06:00Z
parent: qou-8lxd
---

Opened by S1 of the stability epic (`qou-5vkl`), gap map `docs/audits/2026-12-04-eightfold-flavour-s1-gap-map.md` (PR #11307).

**Gap.** `docs/audits/2026-11-21-octet-gmo-operator-level.md` §4: the q-dependent GMO of the weighted Jucys–Murphy operator (`GMO/(Ξ − N) = q²h²(2q²+3)/((q²+3)(q⁴+q²+1))` for order u<d<s) and the wrong-way Λ–Σ ordering are exact **probe** output (`computations/flavour_strange_strand/octet_gmo_operator_probe.py`), not theorems. The Lean bridge `IsospinMurphyOctetThreeStrand.weightSpaceTrace_eq` covers the weight-space traces but not the octet and isospin projectors.

**Plan.** The Hecke action and the u–d U_q(sl₂) preserve weight spaces, so everything restricts to the 3-dim `uud`, `uus`, `uss` blocks and the 6-dim `uds` block. Define `P_oct = 1 − P_sym − P_anti` from the Hecke sums on each block, the isospin Casimir projector on the `uds` block, and prove `tr(Q M_w)/tr(Q)` closed forms over a `[Field K]` with the needed nonvanishing hypotheses on q. Then GMO(q) and `m_Λ − m_{Σ⁰}` are theorems.

**Tier.** Standard algebra on a fixed operator; the flavour order is an input (not derived). No measured value enters.

## 2026-12-04 — done on PR #11307 (head c3f8e32bb4cb61eb63b039f1cba2d55f58890eef)
`QOU/EightfoldWay/MurphyOctetQDeformedGmo.lean`, sorry-free, standard axioms. The probe's closed forms are reproduced exactly. Both time orientations are proved (owner card 2026-12-04, "Record both, adopt neither"). `signs_of_orientation` shows that one bit decides both the GMO sign and the Λ–Σ⁰ order. This completes when the PR merges.

## 2026-12-07 — closed on merge (thread "Derive the Standard Model scope", qou-0uga triage)

PR #11307 merged 2026-12-05T10:04Z; `QOU/EightfoldWay/MurphyOctetQDeformedGmo.lean` is on main, 0 sorry. The bean's own completion condition ("completes when the PR merges") is met.

## 2026-12-11 — completed
Landed with PR #11307 (merged 2026-12-05).
