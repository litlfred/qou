---
thread: Resolve the mu-p anchor tension
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMMWUL92qQkLnKyxe6Hq9kTw
state: review_ready
updated: 2026-12-05T09:06Z
---
# Resolve the mu-p anchor tension

## Goal and state
The goal is to close the +211.2 ppb muon carrier gap at the proton pin, where Vol(4₁)/ℏ_q² misses and the proton and muon pins sit 11.6 ppb apart, without fitting. q₀ stays proton-pinned. If the muon relation is held exact, the 6 = |S₃| in m_p/m_e = 2(M·F_Bor − 6) has to equal 6 − 1.885·w², where w = q + q⁻¹ − 2. So it must fall, and it must have no linear w term. The muon factor M must also fall. A sorry-free Lean proof shows that every bar-even Laurent dressing with non-negative coefficients is at least its classical value, so all Hecke, Poincaré and quantum-integer lifts go the wrong way. Negatives in the same PR:
- six Schur-element lifts (scope a);
- the E_Z centre-averaged lift, which is 6 + 2w (excluded by the proof above);
- every Garoufalidis–Zagier descendant and rational-point series, conditional on Vol(4₁) being transcendental (Lean).
CAL-2 is unchanged.

## Open PRs and branches
- litlfred/qou#11735 "μ–p residual: positive bar-even dressings go the wrong way (scope b)". CI is green, it is mergeable, and it is not merged (awaiting Carl's review).
  reset; cd ~/space_cats/qou && git fetch && git switch claude/mu-p-positive-dressing-no-go && git pull

## Next derivation step
Find a signed lift of 6 (antisymmetriser or sign-character) that has its own structural reason for a zero linear w term. The −1.885 w² is only a check; never choose a candidate by its miss. The other open class is non-algebraic objects: Borel sums and optimal truncation of the 4₁ series.

## Waiting on Carl (cards and taps)
- Card cmsg_01CLiYvjTLE97k3bqmy2GDQMT2BJw5a9drT3Fnu3a4X14K "Which mu-p lead next?" was closed by the agent as "Both", on the coordinator's standing-rule relay. It is NOT Carl's tap.
- No tap from Carl in this thread.

## Beans
- qou-6gf9: GAP-A-4 muon correction prunes. Open, with new negatives in #11735.
- qou-2002: anchors / μ-p pin tension epic. Open.

## Notes for the next session
- Audit: docs/audits/2026-12-05-mu-p-positive-dressing-no-go.md (main section plus addenda 1–3).
- Lean: QOU/BraidsAndKnots/MuPPositiveDressingNoGo.lean and QOU/Transcendental/BraidsAndKnots/MuPGZDescendantConditional.lean.
- Probe: computations/probes/mu_p_positive_dressing_probe.py.
- Lean setup: scripts/lean-cache-restore.sh, then scripts/setup-lean-toolchain.sh, export PATH=/root/.elan/bin:$PATH, then scripts/lean-verify.sh F.lean.
- Earlier routes: docs/audits/2026-11-29-closing-the-muon-carrier-gap.md.
