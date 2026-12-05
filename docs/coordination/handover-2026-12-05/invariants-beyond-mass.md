---
thread: Find invariants beyond mass as trace
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMN84PzJ7cA7NmN6ZR4YBgvQ
state: review_ready
updated: 2026-12-05T09:10Z
---
# Find invariants beyond mass as trace

## Goal and state
Find algebraic invariants on SU_q(2)/Bring beyond mass-as-Markov-trace and say what each computes. Derived and in Lean (QOU/MassTheory/InvariantsBeyondMassTrace.lean L1–L13, sorry-free; GenerationOrderEnergyChart.lean): block determinants read only writhe; no fixed-strand trace separates electron from stabilised meson; the annular HOMFLY class (N31) separates all three same-link pairs; triality 3 | a−b for singlets; antiparticle mass = mass at 1/q (N32); spin split; e < μ < τ in the energy chart for all q ≥ 1; Jac(Bring) ~_Q (50a)^4 (strand curve ~ colour curve); 3-strand spectrum fixed by mass + writhe; H^0(K^2) of Bring has no S5 invariant. All seven leads are done in this thread; none is unstaffed.

## Open PRs and branches
- litlfred/qou#11489 Invariants beyond the mass trace; N31 annular label, N32 antiparticle readout at 1/q — open, mergeable clean, CI no failures (head 3dcdfd81d, main merged in Dec 5)
  reset; cd ~/space_cats/qou && git fetch && git switch claude/invariants-beyond-mass-trace-2026-12-04 && git pull

## Next derivation step
Derive the m_K/m_π channel premise (V2 ⊠ Sym² W3*, now a Selected row) from the annular labels of the pion and kaon braid words; that is the only route found for N31 to change a scored row (lead 6 was negative). Secondary: four-strand spectrum (first n where it can carry information beyond mass and writhe).

## Waiting on Carl (cards and taps)
- Nothing open in this thread.
- Recorded: N31 card cmsg_01CLiYvjTLE97k3bqmy2GDQMLxqmikqNa5nPsvDHgqBTMv tapped "Named conditional beside mass" (20:22Z Dec 4); meson antiquark reading card cmsg_01CLiYvjTLE97k3bqmy2GDQMLZJTTuQMyeJcp5cBNrgyzE, then re-asked, final tap "Record both, adopt none" (21:32Z); N32 "Yes, antiparticles read at 1/q" (21:54Z). Exact tap rows in docs/coordination/owner-rulings.md on the PR branch.
- Open for Carl (not on a card): whether observed mass should be read in the energy chart U = −q∂_q log m (generation order holds there, reverses for raw mass).

## Beans
- qou-wp3y meson/electron coincidence (epic, owned by mass-tower ledger thread) — N31 is the separating label.
- qou-q377 hypercharge second invariant (Milnor) — context only.

## Notes for the next session
Audit docs/audits/2026-12-04-invariants-beyond-mass-trace.md §1–18 (mirror /mnt/project-files/invariants-beyond-mass-2026-12-04/invariants.md + probes). Memory note /channel_private/invariants-beyond-mass-trace.md. Lean: scripts/lean-toolchain-cache-restore.sh, scripts/lean-cache-restore.sh, then PATH=/root/.elan/toolchains/leanprover--lean4---v4.24.0/bin scripts/lean-verify.sh <file> (L12 decide +kernel ~1.5 min). KG: bash .github/mount-from-lock.sh && bun install, then scripts/gen-block-jsonld.sh --check. Named-choice ratchet: python3 scripts/named-choices-ratchet.py (23 active, N1–N33). Push needs add_repo litlfred/qou.
