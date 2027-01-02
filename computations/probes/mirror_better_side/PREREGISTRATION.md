# The better of the two fillings in the production arm: what it does to the scores

Written before the first scored run, 2027-01-01. Diagnostic only, nothing is wired.

**Change.** For `A <= 16` the production arm evaluates the strong part with the preferred places filled by the smaller
nucleon count. Replace it by the larger of that value and the value with the same places filled in the opposite order.
Everything else is the production script.

**Known before this run.** The strong parts themselves (no measured energy): only the mirror pairs with
`(Z, N) = (5,6), (6,7), (6,8), (7,8)` change, by 4.17, 3.26, 7.47 and 4.23 MeV.

**Predictions.**
- B1. The binding median over the measured nuclei moves by at most 0.002 percentage points.
- B2. The beta median moves by at most 0.15 percentage points.
- B3. The alpha median and the six half-lives do not move at all: no parent or daughter has `A <= 16`, except where the
  alpha list holds one; then by at most 0.01 percentage points.

The rule is not accepted or refused on these numbers. It is a question of whether the fixed side is needed.

**Note, 2027-01-01.** Both changes were wired into the producer after these runs, so the patching script here applies only
to the producer as it stood at commit f2bdac9e74.
