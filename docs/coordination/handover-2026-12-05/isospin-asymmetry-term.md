---
thread: Derive the isospin asymmetry term
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMR2g51AkAoBKHpRN1NPw6S3
state: review_ready
updated: 2026-12-05T09:06Z
---
# Derive the isospin asymmetry term

## Goal and state
Bean qou-o16c: derive the missing β⁻ isospin (asymmetry) term from the like/unlike bond classes. Result: at production weights it is not in the bond potential. Production's sublattice placement gives a near-constant, Wigner-like step (slope 5.8 vs need 56.3 in (N−Z−1)/A). Exchangeable occupation gives a_bond = we·e/2 + 3wf·f/4 + 3wt·τ/4 ≈ 4.1 MeV, proved in Lean over a comm ring. The quadratic asymmetry is mostly kinetic (the Pauli ladder, Conditional on main). Nothing wired.

## Open PRs and branches
- litlfred/qou#11744 Isospin term in the bond classes (qou-o16c) — open, review_ready, diagnostic only
  reset; cd ~/space_cats/qou && git fetch && git switch claude/isospin-bond-classes-o16c && git pull

## Next derivation step
Derive the Pauli-ladder spacing d without the radius law (now R = λ̄_π A^{1/3} + Fermi-gas continuum, both Readings), e.g. from the corpus oscillator shells with a derived ħω.

## Waiting on Carl (cards and taps)
- None. The occupation reading (fixed sublattice order vs exchangeable / most-bound) is a production-definition choice; not put on a card yet.

## Beans
- qou-o16c asymmetry — derivation recorded in PR 11744; pairing remainder is qou-r6r0 (tabulation thread).

## Notes for the next session
Audit copy /mnt/project-files/isospin-term-2026-12-05/isospin-bond-classes.md; memory note isospin-bond-classes-o16c. Tabulation data in /mnt/project-files/error-tabulation-2026-12-05/. Lean verify: scripts/lean-toolchain-cache-restore.sh + scripts/lean-cache-restore.sh, then source scripts/lean-direct-env.sh; lean FILE.
