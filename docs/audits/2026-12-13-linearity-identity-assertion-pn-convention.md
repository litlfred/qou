# `linearity_identity_exact_in_reduced_basis` fails because of the p-n convention, not because of `pyhecke_native`

Date: 2026-12-13. Probe: `computations/a_operator/A_operator_extract_reduced.py`.
Witness: `computations/a_operator/A-operator-extract-reduced.witness.json`.

## Claim

The assertion `linearity_identity_exact_in_reduced_basis` is **false under the canonical
p-n convention (`bring_color_weighted`) whether or not `pyhecke_native` is installed**.
The committed witness shows it true (22 of 22) only because it was computed on 2026-08-23,
before the probe started importing `pn_interface_offset_from_h` (owner ruling 2026-08-15 R3,
reaffirmed 2026-08-26). The assertion encodes the colour-blind `strict_averaged` offset `-h/2`.

## Evidence (measured this session, 2026-12-13, main at 30ec9b1788d)

| run | pn offset | `pyhecke_native` | assertion | `linearity_coeff_diff_norm` at lambda=[9] |
|---|---|---|---|---|
| committed witness (2026-08-23) | `-h/2` (pre-import) | 0.9.0 | **22 of 22 true** | 1.11e-15 |
| canonical, no native | `bring_color_weighted` | absent | **0 of 22 false** | 7.190163e-05 |
| canonical, with native 0.9.0 | `bring_color_weighted` | present | **0 of 22 false** | 7.190163e-05 |
| `PN_CONVENTION = "strict_averaged"`, no native | `-h/2` | absent | **22 of 22 true** | below 1e-10 |

Native versus no native gives the same number to the digits printed, so the wheel is not the
cause. Environment: python 3.13.18, numpy 2.5.3, scipy 1.18.1, mpmath 1.3.0 (the committed
witness was python 3.11.15, numpy 2.4.6, scipy 1.17.1), so a library version difference is also
ruled out as the cause, because the strict-averaged run passes on the new stack.

## Why

The three interfaces are `pp = (1, 0)`, `nn = (1, -H)`, `pn = (1, d_pn)`. The character is
affine in the offset, so `pn = (pp + nn)/2` holds exactly only when `d_pn = -H/2`. The canonical
offset differs from `-H/2` by `h*delta/4 = 7.190163e-05` (comment at
`tools/pyhecke/python/pyhecke/constants.py:361-362`), and the measured coefficient difference at
lambda=[9] is that same number, 7.190163e-05.

## What this means

- The assertion is a test of the colour-blind convention, so under the canonical convention it
  reports a difference that is the colour weighting itself, not an extraction defect.
- `all_interfaces_extract_below_1e-12` still passes (22 of 22), so the reduced-basis extraction is sound.
- The committed witness (`computedAt` 2026-08-23) is older than the `pn_interface_offset_from_h` import in the
  probe (owner ruling reaffirmed 2026-08-26). I did not verify the script hash.
- The `pyhecke_native` hypothesis from the mass-producer thread is not supported.

## Proposed fix (not applied; needs the owner)

Replace the fixed `/2` by the weight the convention implies: `t = d_pn / (-H)` (about 0.49967
here), and assert `coeffs_pn == (1 - t) * coeffs_pp + t * coeffs_nn`. This is exact for any
affine offset and keeps the test meaningful under both conventions. I have not run this change.
The alternative is to keep the assertion and pin the probe to `strict_averaged`, which would
again compute the colour-blind convention the file's own comment says not to use. Either way the
witness needs a regeneration (about 5 minutes), and the raw-float64 ratchet reports 175 float
fields for it.

## Literature

None needed: this is an internal convention and arithmetic check.
