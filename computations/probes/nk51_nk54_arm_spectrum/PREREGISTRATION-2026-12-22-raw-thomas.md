# N51 / N54 adoption on the raw-Thomas spectrum: preregistration (2026-12-22)

Written and committed before the production producer is changed or run. Issue #14615.

## Why a second run

The owner chose "Adopt both" on 2026-12-15 (N51 and N54 derived from the production arm's own
spectrum), and on 2026-12-22 "Redo it on current main". Since the first probe
(`PREREGISTRATION.md`, `RESULTS.md`), main replaced the Nilsson coefficient D_N = 11/500 (N50) by the
zero-fit raw Thomas value D(q_0) = (q_0 - 1)/(4 q_0^2) (commit b86e500629a). The derived doublet gaps
9(C - 2D)·ħω_0(A) and 11(C - 2D)·ħω_0(A) depend on D, so the numbers of the first probe do not carry
over. The rule is unchanged; only its input moved.

## The change (production, arm_4 and every arm sharing the level sets)

1. N51: the two-level gaps 27/26·E_TD (protons) and 33/26·E_TD (neutrons) are replaced by the arm's
   own spin-orbit doublet splittings 9(C - 2D)·ħω_0(A) (2f7/2 to 1h9/2) and 11(C - 2D)·ħω_0(A)
   (2g9/2 to 1i11/2), with C = C_K(q_0) and D = D(q_0) as in the producer.
2. N54: the N = 126 special case s_bcs = 1/20 is removed. Each level set straddles its closure with
   the arm's own hole level (proton 1h11/2, neutron 3p1/2), and every emitter uses the same BCS rule.

## Predictions (scored after the run; none is used to choose anything)

- P1. BCS residuals below 1e-90 for all six emitters (²¹⁰Po, ²¹²Po, ²¹⁴Po, ²²²Rn, ²²⁶Ra, ²³⁸U).
- P2. C - 2D > 0 at q_0, so both derived gaps are positive.
- P3. ²¹⁰Po gets a finite pair amplitude with 0.05 < s_bcs < 0.5, and its |dex| falls below the
  current 0.509.
- P4. The headline arm_4 medians (binding over 2548 nuclides, rest mass, Q_β, Q_α) equal the
  current witness to 30 significant digits: these rows do not read the α level sets.
- P5. The six-emitter median |dex| of arm_4 is at most the current 1.348, and at least 1.0
  (²²²Rn, ²²⁶Ra and ²³⁸U, at -2.2 to -2.5 dex, are untouched by N51 and N54).

A failed prediction is reported as failed. If P4 fails, the change is not adopted and the owner is
asked.
