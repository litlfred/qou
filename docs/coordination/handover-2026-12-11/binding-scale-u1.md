---
thread: Derive the binding scale under U-1
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMNS1zWWBhziPv9Zd2ASVaRY
state: review_ready
updated: 2026-12-11T14:12Z
---
# Derive the binding scale under U-1

## Goal and state
This thread began as M4, the E₀ tower sum. Those PRs merged: 11633, 11668, 11692. The per-state β reading (11699/11700) and the witness regeneration (11751) are on main.

It then moved to binding under U-1.
- The production binding deficit is A-dependent. Light nuclei are fine, and heavy ones are 25–31 % short in the strong part.
- No unit can fix it.
- The port cap equals the Lean pair-exchange bound.
- The strand algebra has no dependence on coordination.
- The q₀ readout ceiling allows at most ×1.28 per nucleon from ⁴He to Pb.

Carl chose "Add a derived kinetic term". That route came out negative: at the corpus surface (D12, 2.31 fm) the ETF kinetic surface term is −20.1 MeV (ξ = 1/9) or −8.8 MeV (ξ = 1).

## Open PRs and branches
- qou#13430 "Kinetic surface term at the corpus surface: sign and size (diagnostic)". Open. Lean `QOU/Nuclear/KineticSurfaceSign.lean` (sorry-free, ratchet clean) and audit `docs/audits/2026-12-05-kinetic-surface-term-sign.md`. It was opened before the 2026-12-07 "ask before any math PR" rule reached this thread, so it needs Carl's yes to proceed.
  reset; cd ~/space_cats/qou && git fetch && git switch claude/kinetic-surface-sign-1796462946 && git pull

## Next derivation step
None in this thread's lane. The strong deficit belongs to thread "Derive the missing strong binding" (bean qou-h1e0, octahedral cavities: Turaev–Viro weight of an octahedron). A kinetic cost could only come from a non-local (shell / finite-A) term.

## Waiting on Carl (cards and taps)
- "Which reading should the heavy-nucleus binding fix follow?" Tapped "Add a derived kinetic term" (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMHHXqJYKy8gZHn11EydQyek, 2026-12-05 09:26Z). Result: negative (PR 13430).
- Per-state normalisation: tapped (card cmsg_01CLiYvjTLE97k3bqmy2GDQME7M5jDmrTtdWQQQr6e6fNF).
- PR 13430: Carl tapped "Keep it for merge" (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM56egWN3H74GTjRFyLbzoqf, 14:10:55Z); handed to the merge thread.

## Beans
- qou-y3bm, qou-mc6a, qou-b7w0: done/noted. qou-6tos: scrapped.
- Binding: qou-h1e0 (strong deficit, other thread).

## Notes for the next session
- Full working: /mnt/project-files/binding-unit-m4-2026-12-05/note.md (§1–§11).
- Full Python environment for witnesses: pip install scipy clarabel mpmath==1.4.1; build pyhecke_native with `maturin build --release` in crates/pyhecke-native.
- No empirical values in proofs; never choose readings by their miss.
