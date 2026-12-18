---
thread: Derive the many-body binding coupler (mass-tower M1, ledger row U-mb)
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMMYngoapqu5FTabP33ffsDU
state: blocked
updated: 2026-12-11T14:20Z
---
# Derive the many-body binding coupler

## Goal and state
Find a derived many-body coupler (positive connected u₃, u₄) or a proved no-go that names the missing datum. Proved and merged (#11613, #11707, #11718, #11743): the centre chart is 1/(1+χ²) and fusion is a Markov kernel, so data processing holds (Lean CentreFusionDataProcessing, CouplerChartCancellation). The Brunnian B3-Bor letter gives a positive u₃, but every real-q₀ reading is presentation-dependent or collapses. The polar reading fails the braid relation. The unitary point q = e^{i log q₀} is consistent, and its u₃ is valid only through k = 3 (0.184 ³H, 0.165 ³He U-1 units, unconverged). Past that, the 9-cable channels reach [J+1]_q < 0 (J+1 > π/θ = 30.11), so the chart stops being a fidelity. The open datum is a positive state at |q| = 1 for every colour, which needs a root of unity and a level. That is a master-parameter question.

## Open PRs and branches
- litlfred/qou#13434 M1: u3 at the unitary shadow point (audit + probe) — MERGED 14:35Z Dec 11 (761ddf3d8b) (Carl tapped "Open the PR", cmsg_01CLiYvjTLE97k3bqmy2GDQMSrmqgiBzNxhEGwZYKHxAvU)
  reset; cd ~/space_cats/qou && git fetch && git switch claude/m1-unitary-u3-window-1796998300 && git pull

- litlfred/qou#13469 M1: closing-cell q² residue = skein change of basis σ = q − e (Lean ClosingCellCrossingSkein) — open, with merge steward (Carl tapped Open the PR, cmsg_01CLiYvjTLE97k3bqmy2GDQMEhwUzCPJdc7pcGbcPsrFWX)
  reset; cd ~/space_cats/qou && git fetch && git switch claude/m1-closing-cell-crossing-1797000572 && git pull

## Next derivation step
Cycle-closing cells (Carl's lead, card cmsg_01CLiYvjTLE97k3bqmy2GDQMVQJosC6xxNV3V5Bj92KtF7): factor reduced to letter choice crossing (z_D) vs cap (1/[2]); derive which letter a cycle-closing cell carries. Octahedra owned by strong-binding thread. Older: read the chart in the truncated (root-of-unity) unitary category as a shadow probe, at the level where π/θ is a whole number. Otherwise, bound the k ≥ 4 tail of the u₃ series without using the chart.

## Waiting on Carl (cards and taps)
- Card "Open a PR recording the unitary-point u3 result" — tapped Open the PR (cmsg_01CLiYvjTLE97k3bqmy2GDQMSrmqgiBzNxhEGwZYKHxAvU)
- Earlier taps: common strand space b = L (card cmsg_01CLiYvjTLE97k3bqmy2GDQM5b14PGe7UurfMxYtS4ShsZ), wired in #11613.

## Beans
- None of its own. Ledger row U-mb in docs/audits/2026-12-04-mass-tower-unknowns-ledger.md.

## Notes for the next session
Audit: docs/audits/2026-12-04-m1-centre-chart-fusion-loss.md §4b. The ⁴He k=5 block run takes 59 min, so run it in the foreground. The weight probe nests the block namespace as g["g"]. No AME values in proofs, and no choice made by a reading's miss.
