---
thread: Derive per-fermion braid words
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMW9xr4MSJ1UyGuGXs9FuHxW
state: review_ready
updated: 2026-12-05T09:12Z
---
# Derive per-fermion braid words

## Goal and state
8-fold + SM derivation, focused on per-fermion braid words and the hypercharge sign bit (bean qou-h0zz).
Done: S5xC2 action on the quaternion cone via 2I (Bring's reflection c = -1, cone chirality blind to it, scope-(a) negative).
u/d share one B3 strand word per generation, differ by K = q^{2T3}; under word x weight masses det(M_u M_d) is a square (arg det M = 0 over ordered rings).
Top row (gen-3 T3 = +1/2) derived from the U_q(sl2) fibre: E v- = v+. Table 4 NOT changed.
Open: hypercharge sign value; colour inputs (C),(W); word masses, mu_u, mu_d.

## Open PRs and branches
- qou#11335 Bring cone: S5 x C2 action through 2I — open, for merge management
  reset; cd ~/space_cats/qou && git fetch && git switch claude/8fold-bring-cone-2i-action-2026-12-04 && git pull
- qou#11730 Quark words: shared u/d words make det square + top row from weight symmetry — open, for merge management
  reset; cd ~/space_cats/qou && git fetch && git switch claude/8fold-ud-quark-words-2026-12-05 && git pull

## Next derivation step
If Carl restores the top row: edit knot-particle-dictionary-table4-data.md (+ owner-rulings row), then wire det square into the strong-CP block (thread "Derive colour SU(3) and strong CP").
Otherwise: search for a cone/bundle on Bring where c is non-central (hypercharge sign).

## Waiting on Carl (cards and taps)
- card cmsg_01CLiYvjTLE97k3bqmy2GDQMYMXEmNbE894YQZnMGiPe92 "Restore the top quark row in Table 4?" — open (dictionary change, needs Carl's own tap; overrides his Dec 3 "keep top deprecated")
- tapped: "Build the action via 2I" (Dec 4), "Derive separate u and d words" (card cmsg_01CLiYvjTLE97k3bqmy2GDQM8hwjfL6qB33vdKJk6vBDUz), "Derive the top row" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMNqBy5EknxnoxoUQipuj8TG)

## Beans
- qou-h0zz braid words per chiral fermion — open (keep open while hypercharge-sign conjecture is open)
- qou-3aii strong-CP epic — informed (colour thread owns it)

## Notes for the next session
QuarkBraidChargeObstruction.lean still uses superseded u = sigma, d = sigma^-1 reading (left unchanged; retiring needs a card).
Lean check: scripts/lean-overlay-env.sh check $PWD/<file>; decide +kernel over S5 is slow (~3.5 min).
gen-block-jsonld refuses (thousands of rewrites) if platform mounts are stale: run scripts/mount-fsh-guts.sh first.
