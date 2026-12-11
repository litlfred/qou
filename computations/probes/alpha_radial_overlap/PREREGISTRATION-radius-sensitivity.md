# Preregistration: is the quasi-spin Z trend a barrier-radius artefact?

Written 2026-12-11, before any code for this test exists or runs.

## Why

The diffuse-edge test (§5 of the 2026-12-11 audit) moved nothing. The residual
−0.209, −0.116, −0.031, +0.026 dex (Po, Rn, Ra, Th) still tracks the Q gap between
the two members of each pair. The low-Q member feels the touching radius more
strongly than the high-Q one, so a radius scale error would show up as exactly this
kind of ΔQ-correlated trend.

## Test (diagnostic only)

Recompute the four residuals with the point-charge Gamow WKB at the three touching
coefficients the corpus already has, none tuned here:
c_fcc = 0.82900 (baseline), c = q₀² (owner-confirmed Coulomb cell), c = 1.

- **H1:** with c = q₀² the spread (max − min) is at most 0.118 dex.
- **H2 (report only):** the spread at c = 1.

Owner rule: no alternative is chosen by its miss. Whatever the result, no radius is
adopted or rewired; the result only says whether the trend is radius-like.
