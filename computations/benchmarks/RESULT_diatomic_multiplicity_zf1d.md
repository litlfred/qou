# Result: zf1d sign bit and homonuclear diatomic ground multiplicity (milestone qou-zfm0)

Preregistration: [`PREREGISTRATION_diatomic_multiplicity_zf1d.md`](PREREGISTRATION_diatomic_multiplicity_zf1d.md)
(commit feafea1da, pushed before the targets were read). Script:
[`diatomic_multiplicity_zf1d.py`](diatomic_multiplicity_zf1d.py). Witness:
[`diatomic-multiplicity-zf1d.witness.json`](diatomic-multiplicity-zf1d.witness.json).
Target: NIST Chemistry WebBook, diatomic constants (Huber and Herzberg 1979), X-state term
symbols, accessed 2026-12-19.

## Route and status

Route MO+H1: textbook valence MO order (Selected input, fixed by the atom), with Hund's first
rule in the open degenerate shell (Conditional on `conj:shell-filling-pairing-gap`).

## Numbers

- **S1 (zf1d sign bit): pass.** O2 is predicted as pi_g^2 with 2S+1 = 3; NIST gives X 3Sigma_g-.
  As the preregistration says, this is not a blind test for O2.
- **C1: 15/16** ground multiplicities match. The miss is **Si2**: predicted pi_u^4 (singlet),
  NIST X 3Sigma_g-, which comes from sigma_g^2 pi_u^2. In Si2 the sigma_g' and pi_u levels are
  close enough that one pair moves to sigma_g', which the fixed order cannot produce. This is the
  diatomic counterpart of the Cr miss in zf2b: the order of two nearly degenerate levels is an
  input, and the pairing gap decides between them.

Unscored control, computed after the run: filling paired-first gives a singlet for every
molecule (all have an even number of electrons) and matches 11/16. Hund 1 adds B2, O2, Al2 and
S2 (4 of the 5 triplets).

## What this does not show

The singlet ratio T(b 1Sigma_g+)/T(a 1Delta_g), the other half of zf1d, is not touched. It needs
a two-electron exchange integral in the pi_g pair. The MO order is an input, so the count tests
Hund 1 given that order, not the order itself.

## Bean

qou-zf1d stays open for the singlet ratio.
