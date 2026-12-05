---
thread: Apply the horn split across QOU
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMAf5HYuzhcVFMdkoEGUMQ6y
state: review_ready
updated: 2026-12-05T09:10Z
---
# Apply the horn split across QOU

## Goal and state
This thread surveys where Gabriel's horn split (area = divergent divided-power part, volume = summable part) helps qou. Survey: /mnt/project-files/horn-survey-2026-12-04/survey.md.
- **Slot item, done (PR 11485).** Ring-level q-Pochhammer split, quotient forms behind Transcendental, slotE routed as a ConvergesTo cut.
- **q-ILP, done (PR 11511).**
  - Spectral arc enumerator: strand = U·(1, cos kθ, sin kθ).
  - Bond cubic (B−1)(B+q²)(B+q⁻²)=0, proved in Lean Core/BondCubic.lean.
  - Z(q₀) ∈ [3.21442812520884, 3.21442812523855].
  - Probe-B ⟨tr_D⟩ = 0.57716359 ± 2e-8 (labelled probe, not production).
- **Compute audit:** /mnt/project-files/horn-survey-2026-12-04/spectral-exploit-audit.md.

## Open PRs and branches
- **qou#11485** Slot horn split. Re-queued by the merge thread after #11444, which must merge first.
  reset; cd ~/space_cats/qou && git fetch && git switch claude/slot-horn-split-2026-12-04 && git pull
- **qou#11511** q-ILP horn tail + spectral enumerator + BondCubic. CI clean at 77427645; latest head is 5dea78c35.
  reset; cd ~/space_cats/qou && git fetch && git switch claude/q-ilp-horn-tail-2026-12-04 && git pull

## Next derivation step
Parked leads, in order:
1. Exact infinite-m tail of Z. Signs stabilise once the (−q²)^m root dominates; this needs vectorised arcs to beat 1e-10.
2. Sturmian (continued-fraction) sums for the infinite k₂ column. Structural only: the k tail is already 1e-11.
3. Twist-family colored Jones recurrence in the twist number n, from R-matrix eigen-powers. This helps the Whitehead hunt, which stalls at N = 16.
4. Reuse the arc enumerator in q_ilp_ehrhart_extend / q_ilp_partition_probe.

## Waiting on Carl (cards and taps)
- None open from this thread.

## Beans
- None filed by this thread. Work is tracked by PRs 11485 and 11511.

## Notes for the next session
- **Memory notes:** horn-split-survey.md, q-ilp-partition-function.md.
- **Lean check:** single-file `lean -o` with LEAN_PATH from scripts/lib/lean-env.sh lean_leanpath.
  - Overlay oleans go first in LEAN_PATH.
  - Core/CutLimit and LawvereCut oleans were missing from the cache and had to be built.
- **Probe-B results:** labelled per Ruling A, never wired into production.
- **python-flint 0.9:** use x*x, not abs(x)**2, on balls that contain 0 (the latter gives nan).
