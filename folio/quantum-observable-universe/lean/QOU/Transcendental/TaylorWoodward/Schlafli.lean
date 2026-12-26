/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.Schlafli.GvolDeriv

/-!
# Schläfli's formula for the volume as a Gaussian integral

`gvol y = 2 √gram * ∫ exp (-∑ cosh l_ij s_i s_j)` over the positive orthant of `ℝ⁴`. Its derivative in one edge is
half of the sum of the edge lengths times the derivatives of the exterior angles (`schlafli`).
-/
