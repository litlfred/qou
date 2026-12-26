/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.SlowOscillation.OscBound

/-!
# Recurrences with slowly varying coefficients: the oscillating solution and its error

On an open set `U` of `ℝ × P` let `c` be a smooth function with `c ^ 2 < 1`, and `Φ` a function whose derivative in
the first coordinate is `arccos c`. Then `osc c Φ h y = (1 - c y ^ 2) ^ (-1/4) * cos (Φ y / (2 h) + π / 4)` solves
`u (x + 2h) + u (x - 2h) = 2 c(x) u x` up to `O(h²)`, uniformly near a compact set (`osc_bound`).
-/
