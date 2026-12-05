---
thread: Build KZ monodromy tower instance (physics-gap front C)
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQM8Vd8Wy4vZEtgA29Ju9UkrZ
state: working
updated: 2026-12-05T09:10Z
---
# Build KZ monodromy tower instance (physics-gap front C)

## Goal and state
The goal was an instance of the KZ Step-2 class at generic κ. That is done and merged, in PRs #11624 and #11675 (merge commits 8e457006f4 and 569fdca2eb). Main now has:
- the level-wise class and its instance on the Jimbo image tower (convention D);
- "aether = KZ on ℂ² ⇒ z ∈ {q, q³/(q²+1)}";
- the κ-family shadow and the q = 1 transposition shadow εP;
- the colour-cubic Morse certificates and the square-root local model (Hensel over R⟦s⟧, s ↦ −s swaps the two meeting sheets);
- the conditional paper remark rem:kz-forces-convention-d.

Current work: draining the per-theorem strangler debt that #11624 and #11675 got in through admit lines. The request came from the "Keep every strangler closed" thread, and it is 9 above the baseline 8120.

## Open PRs and branches
- qou, branch claude/kz-strangler-drain (PR not opened yet). The algebra moves to HeckeTemperleyLieb/SeparatedLevelRelations (heckeMonodromy_of_heckeImages, tl_of_heckeImages, markov_param_dichotomy_of_heckeImages) and to BraidKnotOctonion/JimboImageTower (gA_quad/braid/far_comm, tower_heckeMonodromy, φW). The four KZ modules are then thinned to one archimedean step each, and ofGlobal moves to its own module.
  reset; cd ~/space_cats/qou && git fetch && git switch claude/kz-strangler-drain && git pull

## Next derivation step
1. Finish the drain PR and send it to the merge thread with the baseline shrink.
2. Open lead: the model choice "aether shadow = colour-cubic cover". It is not made and needs Carl's card.
3. The archimedean step loop monodromy = s ↦ −s (Puiseux) stays cited.

## Waiting on Carl (cards and taps)
- Card cmsg_01CLiYvjTLE97k3bqmy2GDQMHpdQ2oErjJsfUGJAKeUb52, "Add a paper remark that aether = KZ on C2 forces convention D?". Carl tapped "Add remark, labelled conditional" at 2026-12-05T01:24:36Z (verified tap; owner-rulings row added). Nothing else is open.

## Beans
- qou-d0qq (aether = KZ, named choice): open, not adopted.

## Notes for the next session
- Memory note: kz-monodromy-tower-front-c.md.
- Audit doc: docs/audits/2026-12-04-gg-gap-geometry-hecke.md §3–4c.
- Run scripts/strangler-ratchet-diff.py --base origin/main and scripts/transcendental-per-theorem-audit.py --check before every hand-over. Strangler-admit lines are not accepted as baseline growth.
- Lean: source scripts/lean-direct-env.sh; PATH needs /root/.elan/toolchains/leanprover--lean4---v4.24.0/bin.
