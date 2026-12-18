---
thread: Fix every open sign from deg-lex order
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMQzCabvey7HjkdtEQtCJndS
state: working
updated: 2026-12-11T14:12Z
---
# Fix every open sign from deg-lex order

## Goal and state
Epic qou-pm7s: does one ordering (deg-lex, time, Dirac) fix every open ± sign? Proved in Lean (`QOU/StandardModel/OneOrderingSignBits.lean`, sorry-free, no axioms): at real q₀ there are two independent bits, time χ (ε/GMO with Λ–Σ⁰, Gm orientation, crossing) and complex C (chirality, Bring orientation, Stokes ±i, Y with the T₃ order). On the unit circle they would be one bit. The product χ·C (q ↦ −q) is a word-level (−1)^length grading only, not a closure invariant, so it does not separate the meson from the electron (qou-wp3y stays open). Ledger: docs/audits/2026-12-04-one-ordering-sign-bits.md.

## Open PRs and branches
- litlfred/qou#11357 one-ordering sign bits — merged 2026-12-05. No open PRs.
  reset; cd ~/space_cats/qou && git fetch && git switch main && git pull

## Next derivation step
Derive the relative signs (the constant s(1) in `equivariant_sign_eq`) for each ledger row, so every open sign is written as (fixed relative sign) × χ or × C.

## Waiting on Carl (cards and taps)
- Card cmsg_01CLiYvjTLE97k3bqmy2GDQMPV4U6DhNXEb5g5aABgDmMR "How many sign bits should the open ± signs depend on?" — tapped by Carl 2026-12-04 16:27Z on that card: "Two bits, record both, adopt none" (row in docs/coordination/owner-rulings.md).
- Not asked yet: any chiral energy term on the χ·C grading (GMOR-type) would be a core-definition change and needs Carl's own tap.

## Beans
- qou-pm7s EPIC one ordering fixes every open sign — in progress (parent qou-5vkl); related qou-4065 (ε), qou-n24q / qou-h0zz (hypercharge), qou-wp3y (meson/electron).

## Notes for the next session
Memory note one-ordering-sign-bits. Lean verify: scripts/lean-toolchain-cache-restore.sh, scripts/lean-cache-restore.sh, then PATH=~/.elan/toolchains/leanprover--lean4---v4.24.0/bin scripts/lean-verify.sh <file>. No empirical values in proofs; data comparison is scoring only.
