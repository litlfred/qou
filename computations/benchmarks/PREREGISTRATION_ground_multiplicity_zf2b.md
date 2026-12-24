# Preregistration addendum: zf2b ground multiplicity (milestone qou-zfm0)

Written 2026-12-19, before the target data are read into any script. This
adds a route to the zf2b row of `PREREGISTRATION_blocked_zfm0.md`. It moves
no bar: that row says "reported as a count; no bar", and that stands.

## Observable

For each neutral atom Z = 1..36, the spin multiplicity 2S+1 of the ground
term. The reported number is the count of Z whose predicted 2S+1 equals the
NIST value. A second count reports exact matches of the ground
configuration (subshell occupations). Both are dimensionless integers.

## Route (one route only)

Route M+H1:

1. Fill order: the Madelung (n+l, then n) order 1s 2s 2p 3s 3p 4s 3d 4p.
   **Status: Selected input.** `rem:shell-filling-rule-aufbau-hund` records
   the Madelung order as an open derivation target, so it is taken as given.
2. Inner shells full before valence: **Conditional** on
   `conj:shell-filling-cost-separation`.
3. Within the one open subshell, electrons go unpaired first (maximal S):
   **Conditional** on `conj:shell-filling-pairing-gap` (Hund's first rule).

Prediction: with k electrons in an open subshell of 2l+1 orbitals, the
number of unpaired electrons is min(k, 2(2l+1) - k), and 2S+1 is that
number plus 1. A closed-shell atom gives 1.

Hund's second and third rules (L and J) have no QOU route. They are
reported as "no route", not counted.

## Dataset

NIST Atomic Spectra Database, Ionization Energies form (ASD v5.12),
neutral rows of spectra H-Kr, columns "Ground Shells", "Ground Config."
and "Ground Level". Query, fetched once by curl and not mirrored into
the repository:

    https://physics.nist.gov/cgi-bin/ASD/ie.pl?spectra=H-Kr&units=1&format=3&order=0&at_num_out=on&sp_name_out=on&ion_charge_out=on&shells_out=on&conf_out=on&level_out=on&e_out=0

The script hardcodes, per Z, only the multiplicity digit read from the
Ground Level string (for example "2S<1/2>" gives 2) and the
configuration string, with the citation.

## Pass test

None, as the zf2b row says. The count and the list of misses are the
result. The known exceptions in this range (Cr, Cu) are not removed from
the denominator.
