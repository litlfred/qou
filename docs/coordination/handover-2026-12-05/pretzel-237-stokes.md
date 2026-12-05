---
thread: Pretzel (−2,3,7) holomorphic blocks and Stokes matrix
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMJeCvfhVMkHaGRVdH8L8dr6
state: working
updated: 2026-12-05T09:10Z
---
# Pretzel (−2,3,7) holomorphic blocks and Stokes matrix

## Goal and state
Find the integer Stokes matrix S⁺(x;0) of the (−2,3,7) pretzel (GGM Conj 4 analogue). Done and merged: six closed-form blocks from the 1-dim level-2 index, certified at every flux (PR #9778). New on Dec 5: the GZ quadratic relation is lifted to x ≠ 1 as a q-series orthogonality. With descendant blocks (pole-value insertions s^a, s̃^b), O_ab(x) = Σ_α θ_α c_α B^α_a(x;q) B^α_b(x;q⁻¹) is q-independent and Hankel, h(a+b), with entries in ℤ[χ], χ = x + 1/x. The 6×6 window a,b ∈ {−3..2} has det −1 (unimodular). S⁺(x;0) itself is still not extracted.

## Open PRs and branches
- qou branch claude/pretzel-237-orthogonality-2026-12-05: Lean det = −1, probe, witness, audit (PR being opened)
  reset; cd ~/space_cats/qou && git fetch && git switch claude/pretzel-237-orthogonality-2026-12-05 && git pull

## Next derivation step
Use the orthogonality to write the q⁻¹-side blocks as W(x;q)⁻¹·H(x), then match the q → 1 asymptotics of the six blocks in the four regions to the Φ_σ series. That gives the region matrices M_R(x;q) and then S⁺(x;0).

## Waiting on Carl (cards and taps)
- Route to S⁺(x;0): Carl wrote "Go" (msg cmsg_01CLiYvjTLE97k3bqmy2GDQMJaeMU7mPyUXgC65fv5nFwz), read as go on the recommended route (lift the GZ quadratic relation).

## Beans
- qou-x3iv (Route C level-2 fusion) — Part 19 to be appended
- qou-m3ad, qou-gz37 — notes

## Notes for the next session
Scratch code /tmp/claude-0/w/{desc.py,dser.py,hank.py} (ephemeral; the probe in the PR is the durable copy). Entries with |a| or |b| ≥ 3 at large a+b lose precision in the Fourier fit; trust only the window. No empirical input anywhere: pure q-series.
