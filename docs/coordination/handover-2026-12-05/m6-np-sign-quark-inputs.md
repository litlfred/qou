---
thread: Derive the n–p splitting sign and quark inputs (mass-tower M6)
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMDgXZ91LRCHGmrLsGzZwCCR
state: review_ready
updated: 2026-12-05T09:15Z
---
# Derive the n–p splitting sign and quark inputs (M6)

## Goal and state
Derive the sign of m_n − m_p and reduce μ_u, μ_d. The sign is DERIVED: it is one label bit, and the β⁻ positive crossing of def:beta-decay-skein forces m_n > m_p (merged #11677). The label switch (Carl's tap) is merged (#11686). μ_u, μ_d reduce to one scale plus the bit; the ratio q₀² = 1.232 is not adopted. The SIZE is open. The sector fixes the strong count at 2 (t = 3 − h⁴[3]_q, Lean), so the gap is in the unit U(q₀) (E₀/electron-mass thread) and the EM length (CAL-3 m_π). The β reading normalisation is per-state (÷3) once a mass is a state on its sector; the Markov restriction is not unital (Lean).

## Open PRs and branches
- qou#11699 per-state sector masses (Carl's ruling) — do-not-merge, awaiting Carl's review
  reset; cd ~/space_cats/qou && git fetch && git switch claude/sector-per-state-m6 && git pull
- qou#11717 size: EM accounting, sector no-go, CAL-3 note, β normalisation — awaiting review
  reset; cd ~/space_cats/qou && git fetch && git switch claude/np-size-em-accounting-m6 && git pull
- qou#11679 bean notes (base cat/cat-harness/beans) — open

## Next derivation step
Nothing is left in the sector. The next lever is the unit U(q₀). The electron-mass/E₀ thread owns it, so don't re-derive it here. Optionally, prove the premise "mass = state on the sector" from the mass identity.

## Waiting on Carl (cards and taps)
- Label switch: TAPPED (msg cmsg_01CLiYvjTLE97k3bqmy2GDQMV7BL3MbWDpdcywduxxggtH, card cmsg_01CLiYvjTLE97k3bqmy2GDQMQPb4t4Nn6xfPSXzLAiCUWc); merged in #11686.
- Per-state sector masses: TAPPED (card cmsg_01CLiYvjTLE97k3bqmy2GDQME7M5jDmrTtdWQQQr6e6fNF); in #11699, review pending.
- Size lever: TAPPED "Strong unit from the sector" (card cmsg_01CLiYvjTLE97k3bqmy2GDQM5U9D7QtwX47HuymVA5Bci6) and wrote "All" (msg cmsg_01CLiYvjTLE97k3bqmy2GDQM5WcY7ybeunCzLLnm9jhrra); done in #11717.
- D1 scored-row switch to per-state: M4 PR 11700 (stacked on 11699), Carl's review.

## Beans
- qou-q6pp, qou-ha6c, qou-mbfv, qou-pm7s — notes in #11679.

## Notes for the next session
Memory: /channel_private/np-sign-label-bit-m6.md. The audit with all sections is docs/audits/2026-12-05-np-splitting-sign-is-one-label-bit.md. The Lean files are NPSplittingSignOrientation, NucleonSectorCountRigidity and BetaReadingNormalisationForced (all comm ring) and SectorStateNormalisation (#11699). Lean recipe: `source scripts/lean-direct-env.sh`, elan bin v4.24.0; for an import of CentreAveragingRing, build its olean with `lean -o` first. The pm7s ledger row moves into the one-ordering audit when #11357 merges.
