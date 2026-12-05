---
thread: Derive the E0 tower sum and filament length
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMNS1zWWBhziPv9Zd2ASVaRY
state: working
updated: 2026-12-05T09:06Z
---
# Derive the E0 tower sum and filament length

## Goal and state
This is mass-tower sibling M4. It is derived (sorry-free, over CommRing):
- The tower factor 1/(1−ℏ²) = q²/(2q−1), from the corpus Frobenius dual, which pairs each level with weight +ℏ^{2n}.
- The step is forced to be ℏ_q, and only the generator q has a full unit tower (TowerGeneratorUniqueness).
- L_q is only the dictionary between the algebraic and geometric charts.

On the β gap:
- The classical value is 3/4 = 2·(3/8).
- C3, the β energy scale, holds exactly when an independent n–p splitting exists (QBetaScaleDatum).
- Every derived unit has g(1) = 1.
- [2]³ is forced only for the Markov trace.

Carl then chose the per-state (÷ dim W) normalisation. The remaining open task is to regenerate the stored witnesses after PR 11700 lands.

## Open PRs and branches
Merged: 11633, 11668, 11692.
- qou#11700 "Q_β scored row: per-state normalisation" — open, labelled do-not-merge, stacked on #11699 (M6). The merge thread is landing it after Carl's "Merge all three".
  reset; cd ~/space_cats/qou && git fetch && git switch claude/qbeta-d1-per-state-1796435601 && git pull

## Next derivation step
1. Once #11700 is on main, branch from main and run `python3 computations/m_p_substrate_identity_50dps.py`. It needs scipy, clarabel, mpmath 1.4.1 and a pyhecke_native wheel; build the wheel with `maturin build --release` in crates/pyhecke-native.
2. Then run `python3 -u computations/canonical_isotope_witness.py --max-z 118`.
3. Open a PR and report before/after. Expected from the PR 11700 computation: m_n −486 → +177 ppm; Q_β 0.34988 → 0.94834 MeV; about +0.62 MeV per neutron.

## Waiting on Carl (cards and taps)
- Per-state normalisation: tapped. Card cmsg_01CLiYvjTLE97k3bqmy2GDQME7M5jDmrTtdWQQQr6e6fNF, answered 01:43:48Z, recorded in owner-rulings.
- "Merge all three" (11686, 11699, 11700): relayed by the hub at 08:30Z. I have not seen Carl's message id.
- No other cards are open. g(1): there is no derived candidate, so there is no card.

## Beans
- qou-y3bm (tower series): notes added; derived via the Frobenius dual.
- qou-mc6a (L_q): answered, dictionary only.
- qou-b7w0: overclaims fixed.
- qou-6tos: scrapped (PR 11670).

## Notes for the next session
- Memory note: e0-tower-sum-m4.md.
- The β gap at q0 is ×2.236002 under the Markov reading. It is not √5; don't revisit that.
- The strangler base-ring ratchet blocks [Field] and field_simp: use CommRing with an explicit inverse.
- Do not choose readings by their miss against Q_β.
