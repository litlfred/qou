# Preregistration: the per-strand factor [2]/2 as a loop-value ratio (pass 6)

Written 2026-12-07, before any computation for this pass. Follows pass 5 (PR #12774), where
the per-strand release factor [2]/2 = 1 + P/2 was a postulate.

## Rule, fixed now

L1. V = σ₀σ₁⁻¹ has return order 3: perm(V³) = id. The returned state is the identity on the
    3 strands, so its closure has one loop per strand (3 cycles).
L2. Each loop carries the quantum dimension of the fundamental, [2] = 2 + P. Its P = 0
    (classical, uniform-state) value is 2.
L3. The release factor is the ratio of quantum to classical trace of the returned identity:
    qtr(1₃)/tr_cl(1₃) = [2]³/2³ = ([2]/2)³. The excess per loop, P/2, is the pressure per
    strand, since P = [2] − 2 by definition (prop:tower-quantum-pressure).

## Checks

C1. Count the cycles of perm(V³) from the braid word. Predict 3.
C2. Read the Q_β cell's current normalisation in `computations/derived_masses.py`. The
    per-state ruling (2026-12-05) already multiplies by [2]³/3. Predict: L3 adds a second
    factor [2]³, so the corrected cell carries [2]⁶. Report this, whether or not it looks
    natural. L3 is not independent of the normalisation choice.
C3. Decoy family: the ratios [n]/n (n = 2..6) of the irreducible quantum dimensions, and
    their products up to 3 factors, times q⁻². Count how many land within 0.01 % of F_req.
    If more than one lands, the [2]/2 hit is not selective.

## Out of scope

No measured value enters Lean. F_req is a comparison target only.
