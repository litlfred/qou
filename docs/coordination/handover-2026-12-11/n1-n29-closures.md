---
thread: Close and group the N1–N29 items
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQM3dM5XdoumN32uZQPbGUW5X
state: blocked
updated: 2026-12-11T14:12Z
---
# Close and group the N1–N29 items

## Goal and state
Strangle the named-choice register (folio/quantum-observable-universe/introduction/intro-named-choices.md) to zero under milestone bean qou-nt00 "N-table to zero". Ratchet `scripts/named-choices-ratchet.py --check` (strict lean-qa gate `named-choices`); main baseline now 13 active (N1 N12 N18 N20 N24 N26 N28 N32 N34 N37 N45 N46 N47; other threads have since added and retired IDs). All of this thread's work is merged: grouped table and closures (#11326), action typing (#11349), milestone beans (#11332), Route A antiparticle = dual weights (rebuilt into merge train #11812), qou-nt10 positron sweep (#11774), bean nt10 (#11723).

## Open PRs and branches
- None open. All local branches are pushed (claude/named-choices-grouped, claude/action-typing-table, claude/borromean-two-routes, claude/beans-ntable-milestone, claude/beans-nt10); all merged or superseded.
  reset; cd ~/space_cats/qou && git fetch && git switch main && git pull

## Next derivation step
If Carl adopts the pure-braid constituent principle: rewrite N26 as "a bound state of n constituents is the shortest pure n-braid with given pairwise linking", retire N8 (n = 1, unknot) and N3 (n = 3, pairwise lk 0 ⇒ Borromean, by thm:borromean-word-minimal), lower the ratchet baseline. Probe: computations/probes/named-choices/constituent_principle_check.py.

## Waiting on Carl (cards and taps)
- BLOCKED ON: "Replace N26 with the pure-braid constituent principle?" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMJeC13xntygaUp9hWbqQAwN) — open, no tap. Rec: adopt, derive N8 and N3.
- Tapped: "All three" (card cmsg_01CLiYvjTLE97k3bqmy2GDQM2DyLeGY3uQxbWv6hx62Vo8); "Both: restate now, research" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMByqiMkfdP9a8wCdEtNuck1); "Research both first" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMMBnKCzBETRKgSuCSmbwwWw); "Route A: weights flip" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMVVEJG5TwpcR4vgvXy3MP7b).

## Beans
- qou-nt00 milestone N-table to zero — in progress
- qou-nt01–nt07 group epics — open
- qou-nt09 Clifford route (R_∫ in D²) — todo
- qou-nt10 Route A downstream sweep — landed in #11774 (close the bean if still open)

## Notes for the next session
Memory /channel_private/named-choices-register.md. Open tensions from the pure-braid principle: why a charged lepton is two constituents with generation = lk; why baryon pairs are unlinked (N2 per pair?); e⁻ and π⁺ share σ0². Carl: no tables in the intro narrative; tables fine in physics sections.
