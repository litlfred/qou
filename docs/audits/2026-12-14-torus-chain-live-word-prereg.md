# Preregistration: torus chain conjecture on the live canonical word

Written 2026-12-14 16:45Z, before the probe first runs. Thread "Prove the torus chain conjecture".

## Why
conj:canonical-closure-torus-chain (bean qou-72du) states a chain form for "the canonical word".
Its probe `the_canonical_closure_is_a_chain_of_torus_links_probe.py` builds the word with
`intra_order="grouped"`, the pre-2026-09-05 ordering. The live default (owner ruling 2026-09-05,
bean qou-hu1f) is `"borromean"`: each nucleon core is the alternating (σ₀σ₁⁻¹)³.
Read by hand from `atom_canonical_crossings(1,0)`, the live proton block is
`0+ 1- 0+ 1- 0+ 1- 0+ 0~ 1~ 0+ 0+`, which interleaves generators 0 and 1.

## Inputs
Only the integer braid words from `atom_canonical_crossings(Z, N, intra_order=...)` (signs only,
the averaged letters `~` resolved to a chosen sign). No q value, no measured value, no fit.

## Predictions (fixed now)
P1. Live word: NOT a chain form, for every (Z,N) with A ≤ 12, on both uniform branches.
P2. Live word: permutation component count μ = A + 1 on both uniform branches, A ≤ 12
    (per nucleon block the permutation is s₁, so the components are {0}, {3k+1,3k+2,3k+3}, {3A-2,3A-1}).
P3. Grouped word: chain form holds and μ = A + 1 (reproduces the existing probe).
P4. For each of the 4 sign choices of a nucleon block's two averaged letters (proton and neutron):
    the 3-strand closure is a non-split 2-component link. Recorded, not predicted: its SnapPy
    identification, volume, and whether it is 2-bridge (bridge index from LinkInfo / an
    alternating-ness test: 2-bridge links are alternating, so a non-alternating link has bridge 3).
P5. A ≤ 3, uniform branches: SnapPy `deconnect_sum` of the live closure gives exactly A
    nucleon summands.

## What a result would mean
P1 true: the conjecture's chain form is a statement about the superseded grouped word only.
P2, P5 true and every nucleon piece of bridge 3: b(L) = 3A − (A−1) = 2A+1 would still follow
on the live word, given Schubert–Doll additivity of bridge number for links (cited).
A nucleon piece of bridge 2 would make that count wrong, and the statement would change.

## Outcome (added after the run, 2026-12-14)
Probe: `computations/probes/torus_chain_live_word_probe.py`.
- P1, P2, P3: true for all 12 isotopes on both branches.
- P4: every resolution is a non-split hyperbolic 2-component link. Uniform branches:
  proton L9n10 (σ) / L9a21 (σ⁻¹); neutron L11a252 (σ) / L11n202 (σ⁻¹). Mixed proton
  branch (−1,+1) gives L7a6. L9n10, L11n202 are non-alternating, so not 2-bridge.
  L9a21 (det 50) and L11a252 (det 124) are not isometric to any b(p,q) of their determinant;
  the positive control L7a6 matches b(14,q). So every uniform-branch piece has bridge number 3.
- P5: true as to the A nucleon summands; SnapPy's `deconnect_sum` also returns 0-crossing
  unknot summands, which are trivial. Recorded as an amendment, not as a pass on the letter
  of P5.
