# Is the light neutron-rich excess a missing bulk symmetry cost? (preregistration)

Date 2026-12-18. Owner tap 16:04Z ("Both, quartets first": this is the second part). Carl asked 16:06Z why the base
overbinds neutron-rich light nuclei. Committed before the arms are scored. Diagnostic only; production is unchanged.

Seen before writing (disclosed in DIAGNOSTIC-light-band.md): the QL-L2 light-band split by |N − Z|.

## Candidate (corpus only)
The derived kinetic half of the corpus symmetry term A16 (ACCURACY assumptions ledger): E_sym = a_kin·D²/A with
D = |N − Z| and a_kin = ε_F/3 = 11.6732 MeV at r₀^FCC (#13387). The ledger value is fixed in advance; the 13.1426 MeV
FCC value in davies-nix-droplet-qalpha-slope.witness.json is reported as a sensitivity, not chosen between.
The D(D+4) half and the κ denominator are readings and are not used.

## Arms (2542 nuclides; base QL-L2 from RESULTS-loop-half.md)
- S: QL-L2 − a_kin·D²/A (11.6732).
- S′: the same with 13.1426 (sensitivity only).

## Predictions (before the run)
1. Light A ≤ 20, |N − Z| ≥ 5: the signed median of S falls below +10 % (from +20.9 %).
2. Above A = 150 the signed median of S falls below −4 %: the bond network's like weight w < 1 already carries the
   bulk symmetry cost, so adding the kinetic term double-counts there.

## Interpretation (fixed now)
- If 1 and 2 both hold: the light excess is a symmetry cost the base lacks only where the like weight cannot supply it
  (few contacts per neutron), and a bulk D²/A term is not the right form; a surface or drip-line form is needed.
- If 1 holds and 2 fails: the kinetic term is missing everywhere, and the like weight does not carry it.
- If 1 fails: the light excess is not a bulk symmetry cost.
