# Preregistration addendum 2: score F2 on finite-difference statistics

Written before any number below. Reason: on the F1 table the Pauli-ladder row is below AME2020 on all 2540 nuclides with
A ≥ 4, so an absolute-error rule penalises every subtractive term (audit follow-up). F2 claims a shape (curvature in
Z and N), so it is scored here on statistics that cancel any A-smooth term. Recommended option on the owner card of
2026-12-07 ~08:30Z; this run proceeds while the card is open and wires nothing unless the owner picks that option.

## Arms
Conditional ladder row on the F1 table, ladder counting T (before) and P (after, A ≥ 4 only), as `PREREGISTRATION-A4.md`.

## Statistics (AME2020 the comparison side)
- D4: four-point diagonal Δ (as PR 12670) on S3 = odd-odd N = Z (13) and S2 = all odd-odd with four neighbours (509);
  miss = mean |Δ_arm − Δ_AME|.
- I3: isobaric three-point Wigner cusp at each odd-odd N = Z nuclide with A ≥ 6 and both isobaric neighbours:
  W = B(Z, Z) − ½[B(Z−1, Z+1) + B(Z+1, Z−1)]; miss = mean |W_arm − W_AME|.

## Predictions
- V1: D4 miss on S3 falls. V2: I3 miss falls. V3: D4 miss on S2 does not rise.

## Rule
F2 passes the difference score iff V1, V2 and V3 hold. Wiring still needs the owner's pick on the card.
