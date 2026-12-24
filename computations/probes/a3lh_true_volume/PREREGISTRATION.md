# Preregistration: the A3/A4 probes on a true volume (`qou-a3lh`), 2026-12-24

Owner card, 2026-12-24 01:25:15Z, option "Recompute a true volume". Written and
committed before any A3 or A4 probe is run on the new input.

## The input being replaced

`VOL = {D, T: 12.776, 3He, 4He: 12.554}`: SnapPy's sum over a degenerate
triangulation of the pre-2026-09-05 word, whose letters were grouped by
generator. It is not a volume.

## The new input

The atom word has two averaged letters `(σ + σ⁻¹)/2` in each nucleon block, so it
names a family of braids, one per choice of sign, and not one link. For each
choice the closure is a connected sum of the nucleon-block closures, and
`v₃ · linkVol` is additive over the blocks (`LinkVolume.linkVol_join`). The
average over the choices is linear (`BranchMeanVolume.branch_mean_linkVol`):

    Vol(Z, N) = Z · V̄_p + N · V̄_n,

with `V̄_p`, `V̄_n` the means over the four choices in one block.

- **Arm M (reported).** `Vol = Z V̄_p + N V̄_n`.
- **Arm C (sensitivity).** `Vol = (Z + N) · 8G`: only the confinement core
  `(σ₀σ₁⁻¹)³` of each block, whose closure is the Borromean rings
  (`LinkVolume.borromean_linkVol`).

The free proton and neutron in the A4 probes keep their recorded value `8G`.

## What is measured

1. The four closure volumes of each block, at 50 digits, and the volume of all 16
   sign choices of the free deuteron word against the block sums.
2. Every A3 and A4 probe that read 12.776 or 12.554, run on arm M, with its old and
   new headline numbers side by side; arm C as sensitivity.
3. The closure on which the amplitude `A(K)` was accepted
   (`delta_lambda_z4N_phase4.py`): largest relative error of
   `Vol/[8]_q · [3]_q^{2(Z-1)} (q^{1/2}+q^{-1/2})^{4N}` against its recorded targets.
   It was accepted at 3 %.

## Rules

- No constant in `A(K)` is refitted to the new volumes.
- If item 3 fails its own 3 % bound, `A(K)` has lost its support and the result is
  reported as a failure of the route as computed, not as a disproof of any other
  use of the volume.
- Measured binding energies are read only as the comparison the probes already make.
- Precision: `mpmath`; the volumes come from SnapPy's quad-double arithmetic.
