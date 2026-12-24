---
# idt1
$schema: bean/1.0.0
title: 'Binding strong-core rewire: σ/σ⁻¹ → gg color-tube W (keystone-gated, 754x step 5b)'
status: scrapped
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - needs-owner
created_at: 2026-06-30T23:51:28Z
updated_at: 2026-11-29T10:26:47Z
parent: qou-v2om
---


## Context (2026-06-30, bean 754x step 5b — deferred)

Bean 754x diagnosed that production `B_sym`'s like-nucleon bond assignment
`p-p↦σ, n-n↦σ⁻¹` is the **flavor-only projection** of the color-tube `W_{c₁c₂}`
weighting and over-breaks strong charge symmetry by ~78% (570× the derived 0.14%
p/n split). The gg-production test collapsed it to 0; the Coulomb kill-switch
confirmed the mirror split is Coulomb on a charge-symmetric core.

**Step 5A (DONE, merged):** the additive Coulomb EM term is wired
(`computations/coulomb_energy.py` + dashboard `E_C` column).

**Step 5B (THIS bean, GATED):** replace the σ/σ⁻¹ strong core with the gg
charge-symmetric core using the full **9-channel color-tube weight `W_{c₁c₂}`**.
- BLOCKED on the keystone: `W_{c₁c₂}` is gated on `conj:s5-so3-fiber-action`
  (= bean s013 / s5bb — the `bwS0=d_q/D` realization). Do NOT wire a bare-σ_avg
  stopgap: it zeroes the **derived 0.14% flavor split** the owner directed be kept;
  the full `W` preserves it.
- Scope when unblocked: production change touching ~72 producers / ~840 muon-q₀
  witnesses ⇒ explicit owner sign-off + a witness-migration plan (NOT an idle drain).
- Kill-switch on completion: the isovector residual `b → 0`
  (`BindingIsovectorChiralResidue.lean`); a chiral derivation leaving `b≈−1.7` is wrong.

### Cross-refs
- Bean 754x (parent finding), `inter-nucleon-channel-color-tube.md`
- Bean s013 / s5bb (the keystone `W` this depends on)
- `docs/coordination/s5-so3-keystone.md` §"Binding-side test routed in"

- **Round 90 (`https://github.com/litlfred/qou/pull/8410`, head `507a878f2b14ab11470e7af5019207b486d15e86`)**: Formalized theorem + 80-dps witness (`status: in-progress`).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


## 2026-12-15 — round 3 slice 01 triage (thread "Probe lattice stiffness and anisotropy")
Status unchanged. Math or content, not a chore. Physics/research group: card "Run preregistered probes on three production-relevant research gaps now?" posted in the thread (rec. A: dn2m, edt7, 48is probes; others get one-line scopes).


## 2026-12-15 — one-line scope (owner card "A. Probe 3 production gaps", thread "Probe lattice stiffness and anisotropy")
Scope: Binding strong-core rewire: σ/σ⁻¹ → gg color-tube W (keystone-gated, 754x step 5b). Status todo; last recorded section before today: "2026-11-29 — claim released (owner card: reset claims quiet > 3 h)". Research or derivation, with no chore part; it stays open until a thread claims it.

## 2026-12-22 drain lane D3: re-measured

The keystone this item was gated on is done (`s013`, `s5bb` completed). The production strong part is now `tetrahedral_3d_simplicial_binding.strong_contact_budget_mev`, which weights p-p and n-n edges the same (`b_like`) and applies the mirror rule, so the σ/σ⁻¹ over-breaking diagnosed in 754x is not in the live strong core. The specific W_{c1c2} rewire was never done. Whether to close this as superseded is offered on an owner card in thread "Prove the 3D binding network conjectures".

## 2026-12-22 closed as superseded (owner card, thread "Prove the 3D binding network conjectures")

The owner tapped "Do all three" on "Act on three old work items from the drain queue?", which includes closing this item as superseded. Evidence: the keystone it waited on is done (`s013`, `s5bb` completed), and the production strong part `tetrahedral_3d_simplicial_binding.strong_contact_budget_mev` weights p-p and n-n edges the same (`b_like`) and applies the mirror rule, so the over-breaking this rewire targeted is gone. Nothing deleted.
