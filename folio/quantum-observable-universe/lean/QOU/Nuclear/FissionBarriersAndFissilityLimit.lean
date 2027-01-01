import MathlibContrib.Algebra.Order.FissionBarriersAndFissilityLimit

/-!
# `QOU.Nuclear.FissionBarriersAndFissilityLimit` (import shim)

**Status (owner card 2027-01-01, "Move them to comparisons").** Not derived from QOU;
comparison only. The probe this file backs builds its shell table with a Strutinsky smoothing
of order 4 and width 6/5 ħω₀, which QOU does not derive. Under the owner ruling of 2026-12-15
("No standard fix (a Strutinsky order or plateau width, a textbook pairing G) enters a
derivation unless QOU itself drives it") no derivation may cite this module, its probe, its
witness or its audit page. The theorems below are true algebra; any "zero fit" reading of the
numbers they are attached to is withdrawn, and the scorecard shows those numbers as comparisons.


This module moved to `MathlibContrib.Algebra.Order.FissionBarriersAndFissilityLimit` in the `MathlibContrib` package of
litlfred/mathlib4 (epic qou-tcvs). This module re-exports it, so existing
`import QOU.Nuclear.FissionBarriersAndFissilityLimit` lines keep working.
-/
